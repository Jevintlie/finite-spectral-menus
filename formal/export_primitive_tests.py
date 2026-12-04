"""Reproduce interval-test words and bind the finite-word Lean checks to them."""
import argparse
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import runpy
import shutil
import struct
import sys
import tempfile
from unittest.mock import patch

from export_grid import table
from export_mirror import DATA, ROOT

TRACE = ROOT / 'primitive_words.json'


def word(x):
    return struct.unpack('<Q', struct.pack('<d', float(x)))[0]


def capture(current=False):
    # Keep all writes by the historical test script inside its temporary results directory.
    os.environ['OPENBLAS_NUM_THREADS'] = '1'
    os.environ['OMP_NUM_THREADS'] = '1'
    source = DATA.parent
    sys.path.insert(0, str(source))
    import numpy as np
    original = json.loads((DATA / 'interval_arithmetic_checks.json').read_text())
    trace = {'scalars': [], 'products': [], 'branches': [], 'objectives': []}
    def words(x):
        return np.asarray(x, dtype='<f8').view('<u8').tolist()
    with tempfile.TemporaryDirectory() as name:
        folder = Path(name)
        (folder/'results').mkdir()
        for filename, digest in original['source_sha256'].items():
            path = source / filename
            if not current and filename=='interval_verifier.py':
                path=DATA/'banded_certificates_v2/source_snapshot'/filename
            raw = path.read_bytes()
            if (not current or filename!='interval_verifier.py') and hashlib.sha256(raw).hexdigest() != digest:
                raise ValueError(f'Unrecognized original test source {filename}')
            shutil.copyfile(path,folder/filename)
        spec=importlib.util.spec_from_file_location('interval_verifier',folder/'interval_verifier.py')
        iv=importlib.util.module_from_spec(spec)
        spec.loader.exec_module(iv)
        script = str(folder/'check_interval_arithmetic.py')
        def wrap(op, fn):
            def record(a,b):
                lo,hi = fn(a,b)
                if sys._getframe(1).f_code.co_filename == script:
                    if op=='matmul':
                        trace['products'].append([words(a[0]),words(b[0]),words(lo),words(hi)])
                    else:
                        trace['scalars'].append([op,word(a[0]),word(b[0]),word(lo),word(hi)])
                return lo,hi
            return record
        original_ops={key:getattr(iv,key) for key in ('add','sub','mul','divide_positive','matmul')}
        orig_branch,orig_obj=iv.IntervalVerifier.branch,iv.IntervalVerifier.objective
        def branch(self,p,site):
            lo,hi=orig_branch(self,p,site)
            if sys._getframe(1).f_code.co_filename == script:
                trace['branches'].append([self.rank,words(self.a),words(self.c[site]),word(self.d[site]),
                                          word(p),word(lo),word(hi)])
            return lo,hi
        def objective(self,u,p,site):
            lo,hi=orig_obj(self,u,p,site)
            if sys._getframe(1).f_code.co_filename == script:
                trace['objectives'].append([self.rank,words(self.a),words(self.c[site]),word(self.d[site]),
                                            word(p),words(u),word(lo),word(hi)])
            return lo,hi
        try:
            for op,fn in original_ops.items():
                setattr(iv,op,wrap(op,fn))
            iv.IntervalVerifier.branch,iv.IntervalVerifier.objective=branch,objective
            with patch.dict(sys.modules,{'interval_verifier':iv}):
                runpy.run_path(script,run_name='__main__')
        finally:
            for op,fn in original_ops.items():
                setattr(iv,op,fn)
            iv.IntervalVerifier.branch,iv.IntervalVerifier.objective=orig_branch,orig_obj
        observed=json.loads((folder/'results/interval_arithmetic_checks.json').read_text())
        if current:
            original['source_sha256']['interval_verifier.py']=hashlib.sha256((folder/'interval_verifier.py').read_bytes()).hexdigest()
        if observed != original:
            raise ValueError('The original test produced different results')
    return trace


def lean(trace):
    scalars,products=trace['scalars'],trace['products']
    if (len(scalars),len(products),len(trace['branches']),len(trace['objectives']))!=(600,3,18,18):
        raise ValueError('Incomplete original test trace')
    lines=['import PrimitiveWords','','namespace SpectralMenus.PrimitiveTests',
           'open PrimitiveWords PivotBox', 'set_option maxRecDepth 8192',
           'set_option maxHeartbeats 0','']
    for start in range(0,600,12):
        tag='batch'+str(start//12)
        entries=['⟨.'+{'divide_positive':'div'}.get(op,op)+','+','.join(map(str,args))+'⟩'
                 for op,*args in scalars[start:start+12]]
        lines += [f'def {tag} : List Scalar := ['+',\n  '.join(entries)+']',
                  f'theorem {tag}_ok : {tag}.all scalarOK=true := by decide']
    batches=['batch'+str(i) for i in range(50)]
    lines += ['def scalarBatches : List (List Scalar) := ['+','.join(batches)+']',
              'theorem scalar_count : (scalarBatches.map List.length).sum=600 := by decide',
              'theorem all_scalars (batch : List Scalar) (hb : batch∈scalarBatches) (r : Scalar) (hr : r∈batch) :',
              '    Binary64.value r.lo ≤ RoundedOps.eval r.op (Binary64.value r.a) (Binary64.value r.b) ∧',
              '    RoundedOps.eval r.op (Binary64.value r.a) (Binary64.value r.b) ≤ Binary64.value r.hi := by',
              '  have ok : batch.all scalarOK=true := by',
              '    simp only [scalarBatches,List.mem_cons,List.not_mem_nil,or_false] at hb',
              '    rcases hb with '+'|'.join('rfl' for _ in batches),
              *['    · exact '+b+'_ok' for b in batches],
              '  exact (scalar_sound r (List.all_eq_true.mp ok r hr)).2.2.2.2']
    sizes=[]
    for index,(a,b,lo,hi) in enumerate(products):
        m,k,n=len(a),len(b),len(b[0])
        for key,mat,rows,cols in [('A',a,m,k),('B',b,k,n),('Lo',lo,m,n),('Hi',hi,m,n)]:
            if len(mat)!=rows or any(len(v)!=cols for v in mat):
                raise ValueError('Invalid captured matrix shape')
            tag=f'm{index}{key}'
            table(lines,tag,'Nat',[str(w) for v in mat for w in v])
        obj=f'run{index}'
        lines += [f'def {obj} : ProductRun := ⟨{m},{k},{n},'+
                  ','.join(f'(fun i j => m{index}{key} (i*{width}+j))'
                           for key,width in [('A',k),('B',n),('Lo',n),('Hi',n)])+'⟩',
                  f'theorem {obj}_checked : productOK {obj}=true := by decide',
                  f'theorem {obj}_entries (i : Fin {m}) (j : Fin {n}) :',
                  f'    let x := (matrixValue {m} {k} {obj}.a*matrixValue {k} {n} {obj}.b) i j',
                  f'    Binary64.value ({obj}.lo i j)≤x ∧ x≤Binary64.value ({obj}.hi i j) :=',
                  f'  (product_sound {obj} {obj}_checked i j).2.2']
        sizes.append(f'{obj}.m*{obj}.n')
    lines += ['theorem entry_count : '+'+'.join(sizes)+'=87 := by decide','','end SpectralMenus.PrimitiveTests','']
    return '\n'.join(lines)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--capture',action='store_true',help='run the original v9 NumPy/mpmath check')
    parser.add_argument('--check-current',action='store_true',help='compare the working verifier with all of the captured original words')
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    if args.capture or args.check_current:
        trace=capture(args.check_current)
        if args.check or args.check_current:
            if json.loads(TRACE.read_text())!=trace:
                raise SystemExit('Recaptured words differ from the recorded trace')
        else:
            TRACE.write_text(json.dumps(trace,separators=(',',':'))+'\n',encoding='utf8')
    else:
        trace=json.loads(TRACE.read_text())
    path=ROOT/'PrimitiveTests.lean'
    source=lean(trace)
    if args.check or args.check_current:
        if path.read_text(encoding='utf8')!=source:
            raise SystemExit('Binary64 test proofs differ from captured words')
    else:
        path.write_text(source,encoding='utf8')

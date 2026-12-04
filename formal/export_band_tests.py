"""Replay the rational inertia controls and recover their exact input matrices and binary64 words."""
import argparse
from decimal import localcontext
from fractions import Fraction as Q
import gzip
import importlib.util
from itertools import chain
import json
from math import lcm
from pathlib import Path
import shutil
import struct
import sys
import tempfile
from unittest.mock import patch

from export_dense_multi import emit_matrix, real
from export_grid import table
from export_mirror import DATA, ROOT

TRACE=ROOT/'band_test_inputs.json.gz'
REPORT=DATA/'banded_development_v2.json'


def word(x):
    return struct.unpack('<Q',struct.pack('<d',float(x)))[0]


def capture():
    sys.path.insert(0,str(DATA.parent))
    with tempfile.TemporaryDirectory() as tmp:
        base=Path(tmp)
        (base/'results').mkdir()
        script=base/'check_banded_verifier.py'
        shutil.copyfile(DATA.parent/script.name,script)
        spec=importlib.util.spec_from_file_location('band_checks',script)
        m=importlib.util.module_from_spec(spec)
        spec.loader.exec_module(m)
        exact,tree=m.exact_count,m.tree_sum
        original_band=m.BandedVerifier.objective
        original_dense=m.IntervalVerifier.objective
        original_tri=m.TridiagonalVerifier.branch
        cases,sums,band,dense,tri=[],[],[],[],[]
        def traced_count(h,shift):
            result=exact(h,shift)
            a=[[int(x) for x in line] for line in h]
            if any(float(x)!=float(y) for xx,yy in zip(a,h,strict=True) for x,y in zip(xx,yy,strict=True)):
                raise ValueError('Expected integral inertia control input')
            if not cases or a!=cases[-1]['matrix'] or len(cases[-1]['counts'])==6:
                cases.append({'matrix':a,'counts':[]})
            cases[-1]['counts'].append([word(shift),result])
            return result
        def traced_tree(a):
            ret=tree(a)
            if list(a[0])!=list(a[1]):
                raise ValueError('Expected point inputs in the exact summation controls')
            sums.append([list(map(word,a[0])),*map(word,ret)])
            return ret
        def traced_band(self,u,p,s):
            ret=original_band(self,u,p,s)
            def matrix(ab):
                return [[word(ab[abs(i-j),min(i,j)]) if abs(i-j)<len(ab) else 0 for j in range(self.n)] for i in range(self.n)]
            band.append([self.rank,matrix(self.ab),matrix(self.cb[s]),word(self.d[s]),word(p),
                         [[word(x) for x in line] for line in u],*map(word,ret)])
            return ret
        def traced_dense(self,u,p,s):
            ret=original_dense(self,u,p,s)
            dense.append(list(map(word,ret)))
            return ret
        def traced_tri(self,p,s):
            ret=original_tri(self,p,s)
            tri.append(list(map(word,ret)))
            return ret
        with patch.object(m,'exact_count',traced_count),patch.object(m,'tree_sum',traced_tree),\
             patch.object(m.BandedVerifier,'objective',traced_band),patch.object(m.IntervalVerifier,'objective',traced_dense),\
             patch.object(m.TridiagonalVerifier,'branch',traced_tri):
            m.run()
        if json.loads((base/'results'/REPORT.name).read_text())!=json.loads(REPORT.read_text()):
            raise ValueError('Current development outputs differ from the published records')
    return dict(cases=cases,sums=sums,objectives=band,dense_objectives=dense,path_branches=tri)


def factor(h,t):
    n=len(h)
    a=[[Q(t.denominator*x-(t.numerator if i==j else 0)) for j,x in enumerate(row)] for i,row in enumerate(h)]
    cols=[]
    coeff=[]
    for j in range(n):
        p=a[j][j]
        if not p:
            raise ArithmeticError('Unresolved exact LDL pivot')
        col=[Q(0)]*j+[Q(1)]+[a[i][j]/p for i in range(j+1,n)]
        scale=lcm(*(x.denominator for x in col))
        cols.append([int(x*scale) for x in col])
        coeff.append(p/scale**2)
        for i in range(j+1,n):
            for k in range(j+1,i+1):
                a[i][k]-=col[i]*col[k]*p
    z=lcm(*(x.denominator for x in coeff))
    return list(map(list,zip(*cols,strict=True))),[int(x*z) for x in coeff],z


def number(w):
    return Q(struct.unpack('<d',struct.pack('<Q',w))[0])


def count_sources(trace,report):
    at=0
    if len(trace['cases'])!=24 or len(report['exact_counts'])!=144:
        raise ValueError('Incomplete development count collection')
    for idx,case in enumerate(trace['cases']):
        h=case['matrix']
        n=len(h)
        name=f'BandTestCounts{idx}'
        lines=['import IntegerLDL','',f'namespace SpectralMenus.{name}',
               'open PackedBand PackedTrace PivotBox','set_option maxHeartbeats 0','set_option maxRecDepth 12000']
        if n==0 or any(len(row)!=n for row in h) or any(h[i][j]!=h[j][i] for i in range(n) for j in range(n)):
            raise ValueError('Invalid recovered integer matrix')
        width=report['exact_counts'][at]['bandwidth']
        if any(h[i][j] for i in range(n) for j in range(n) if abs(i-j)>width):
            raise ValueError('Band entries missing')
        emit_matrix(lines,'task',[[h[i][i-j] if j<=i else 0 for j in range(width+1)] for i in range(n)])
        lines+= [f'noncomputable def H := matrix {n} {width} task 1',
                 'theorem sym : H.IsHermitian := symmetric ..']
        for j,(tw,cnt) in enumerate(case['counts']):
            t=number(tw)
            record=report['exact_counts'][at]
            if (record['n'],record['bandwidth'],record['case'],Q(record['shift']),record['count'])!=(n,width,idx%4,t,cnt):
                raise ValueError('Count control mismatched the published record')
            at+=1
            l,d,z=factor(h,t)
            if sum(x<0 for x in d)!=cnt:
                raise ValueError('Exact signed coefficients contradict the reported count')
            emit_matrix(lines,'l'+str(j),l)
            table(lines,'d'+str(j),'Int',[f'({x})' for x in d])
            lines.extend([f'def ok{j} (i : Nat) := (List.range {n}).all fun k => decide (IntegerLDL.gram {n} l{j} d{j} i k=',
                          f'  {z}*({t.denominator}*coeff task {width} i k-(if i=k then ({t.numerator}) else 0)))',
                          *[f'theorem t{j}r{i} : ok{j} {i}=true := by decide' for i in range(n)],
                          f'theorem count{j} : (Finset.univ.filter fun i => sym.eigenvalues i<{real(t)}).card={cnt} := by',
                          f'  have rows (i : Fin {n}) : ok{j} i.val=true := by',
                          '    fin_cases i',*[f'    · exact t{j}r{i}' for i in range(n)],
                          f'  have raw := IntegerLDL.count (n:={n}) (w:={width}) task l{j} d{j} ({t.numerator}) {t.denominator} {z}',
                          '    (by decide) (by decide) (by',
                          f'      have h : ∀ k : Fin {n}, l{j} k.val k.val≠0 := by decide',
                          '      exact fun i hi => h ⟨i,hi⟩)',
                          f'    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))',
                          f'  have eq : (({t.numerator}:Int):ℝ)/(({t.denominator}:Int):ℝ)={real(t)} := by norm_num',
                          f'  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)'])
        yield name,'\n'.join([*lines,'',f'end SpectralMenus.{name}',''])


def sum_sources(trace,report):
    lines=['import WordSum','','namespace SpectralMenus.BandTestSums',
           'open Binary64 PrimitiveWords WordSum','set_option maxRecDepth 16000','set_option maxHeartbeats 0',
           'set_option exponentiation.threshold 2048']
    for j,((words,lo,hi),record) in enumerate(zip(trace['sums'],report['exact_sum_checks'],strict=True)):
        if len(words)!=record['n'] or word(float(number(hi)-number(lo)))!=word(record['width']):
            raise ValueError('Reduction length or recorded width differs')
        def node(first,count):
            key=f's{j}p{first}n{count}'
            if count<=32:
                part=words[first:first+count]
                z=sum(int(number(w)*2**1074) for w in part)
                source='['+','.join(map(str,part))+']'
                proof='by unfold Good; decide'
            else:
                mid=count//2
                a,u=node(first,mid)
                b,v=node(first+mid,count-mid)
                z=u+v
                source=f'{a}++{b}'
                proof=f'WordSum.join {a}_ok {b}_ok'
            lines.extend([f'def {key} : List Nat := {source}',
                          f'theorem {key}_ok : Good {key} {count} ({z}) := {proof}'])
            return key,z
        key,z=node(0,len(words))
        lines.extend([f'theorem sum{j} : {key}.length={len(words)} ∧ (∀ w ∈ {key},decode w=some (value w)) ∧',
                      f'    decode {lo}=some (value {lo}) ∧ decode {hi}=some (value {hi}) ∧',
                      f'    value {lo}≤({key}.map value).sum ∧ ({key}.map value).sum≤value {hi} :=',
                      f'  WordSum.enclosure {key}_ok (by decide)'])
    yield 'BandTestSums','\n'.join([*lines,'','end SpectralMenus.BandTestSums',''])


def site_sources(trace,report):
    from export_site_tests import generate
    branches,objectives=[],[]
    paths=iter(trace['path_branches'])
    for record,obj,dense in zip(report['enclosures'],trace['objectives'],trace['dense_objectives'],strict=True):
        bands=[[word(x) for x in record[k]] for k in ('band','dense')]
        if record['geometry']=='path':
            bands.append(next(paths))
        if word(record['p'])!=obj[4]:
            raise ValueError('Branch price differs from captured objective price')
        def intersection(intervals):
            return [max((x[0] for x in intervals),key=number),min((x[1] for x in intervals),key=number)]
        branches.append([*obj[:5],*intersection(bands)])
        objectives.append([*obj[:6],*intersection([obj[-2:],dense])])
    if len(branches)!=16 or next(paths,None) is not None:
        raise ValueError('Incomplete branch collection')
    with localcontext() as ctx:
        ctx.prec=80
        yield from generate(dict(branches=branches,objectives=objectives),prefix='BandTestSite')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--capture',action='store_true')
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    if args.capture:
        current=capture()
        if args.check:
            if current!=json.loads(gzip.decompress(TRACE.read_bytes())):
                raise SystemExit('Recovered band-test inputs differ')
        else:
            TRACE.write_bytes(gzip.compress(json.dumps(current,separators=(',',':')).encode(),mtime=0))
    trace=json.loads(gzip.decompress(TRACE.read_bytes()))
    report=json.loads(REPORT.read_text())
    for m,s in chain(count_sources(trace,report),sum_sources(trace,report),site_sources(trace,report)):
        path=ROOT/(m+'.lean')
        if args.check:
            if path.read_text(encoding='utf8')!=s:
                raise SystemExit(m+' differs from original band test inputs')
        else:
            path.write_text(s,encoding='utf8')

"""Check the actual binary64 and Decimal band-pivot histories of the 144 controls."""
import argparse
from fractions import Fraction
import gzip
import hashlib
import inspect
import json
from math import lcm
from pathlib import Path
import subprocess
import sys

from export_band_tests import REPORT, TRACE, number
from export_dense_multi import real
from export_grid import table
from export_mirror import DATA, ROOT
from replay_dense import lake_environment, replay_sources

HISTORIES=ROOT/'band_pivot_histories.json.gz'


def observe(function, shift, width, n, *, price=0., site=0):
    """Sample the original buffer immediately before each pivot is read."""
    source,first=inspect.getsourcelines(function)
    at,=[first+i for i,line in enumerate(source) if line.lstrip().startswith('pivot=')]
    decimal=function.__name__=='count_decimal'
    stages=[]
    samples={}
    def frame_trace(frame,event,arg):
        if event=='line' and frame.f_lineno==at:
            local=frame.f_locals
            k=local['i']
            if k!=len(stages):
                raise ValueError('Nonconsecutive pivot trace')
            stages.append(k)
            def save(i,j,time):
                gap=i-j
                if gap>function.__self__.width:
                    pair=(0,0)
                elif decimal:
                    pair=local['ab'][gap][j]
                else:
                    pair=[float(local[key][gap,j]) for key in ('lo','hi')]
                samples[i,gap,time]=tuple(map(Fraction,pair))
            if k==0:
                for i in range(n):
                    for j in range(max(0,i-width),i+1):
                        save(i,j,0)
            else:
                for i in range(k,min(n,k+width)):
                    for j in range(k,i+1):
                        save(i,j,k-max(0,i-width))
        return frame_trace
    def dispatch(frame,event,arg):
        return frame_trace if frame.f_code is function.__func__.__code__ else None
    previous=sys.gettrace()
    try:
        sys.settrace(dispatch)
        count=function(price,site,float(shift))
    finally:
        sys.settrace(previous)
    if len(stages)!=n:
        raise ValueError('Missing pivot stage')
    scale=lcm(shift.denominator,*(x.denominator for pair in samples.values() for x in pair))
    packed=[[i,g,t,int(lo*scale),int(hi*scale)] for (i,g,t),(lo,hi) in sorted(samples.items())]
    return [scale,count,packed]


def capture(trace,report):
    import numpy as np
    sys.path.insert(0,str(DATA.parent))
    from banded_verifier import BandedVerifier
    result=[]
    for idx,case in enumerate(trace['cases']):
        h=np.asarray(case['matrix'],dtype=float)
        n=len(h)
        v=BandedVerifier(-h,[np.eye(n)],[0.],min(n,3),2.)
        pairs=[]
        for j,(word,count) in enumerate(case['counts']):
            rec=report['exact_counts'][6*idx+j]
            if number(word)!=Fraction(rec['shift']) or n!=rec['n'] or count!=rec['count']:
                raise ValueError('Control and published record disagree')
            pair=[observe(fn,number(word),rec['bandwidth'],n) for fn in (v.count,v.count_decimal)]
            if any(item[1]!=count for item in pair):
                raise ValueError('Pivot histories report an incorrect count')
            pairs.append(pair)
        result.append(pairs)
    return result


def module(idx,j,method,n,w,shift,count,history):
    scale,found,data=history
    if count!=found or scale<=0 or (shift*scale).denominator!=1:
        raise ValueError('Invalid count or scale in history')
    samples={(i,g,t):(lo,hi) for i,g,t,lo,hi in data}
    name=f'History{method}Case{idx}Cut{j}'
    base=f'BandTestCounts{idx}'
    lines=['import ControlHistory',f'import {base}','',f'namespace SpectralMenus.{name}',
           f'open PivotBox BandCheck PackedBand {base}',
           'set_option maxRecDepth 16000','set_option maxHeartbeats 0','set_option exponentiation.threshold 8192']
    values=[]
    for i in range(n):
        for g in range(w+1):
            for t in range(w+1):
                active=g<=i and (t==0 or t<=i-g-max(0,i-w))
                if active:
                    lo,hi=samples.pop((i,g,t))
                else:
                    lo,hi=0,0
                values.append(f'(⟨{lo},{hi}⟩)')
    if samples:
        raise ValueError('Unconsumed pivot buffer entries')
    table(lines,'bounds','Bounds',values)
    cut=int(shift*scale)
    lines += [f'def store (i g t : Nat) := bounds ((i*{w+1}+g)*{w+1}+t)',
              f'def row := rowCheck {n} {w} (fun i g => -task i g) (fun _ _ => 0) store {scale} 0 ({cut})',
              *[f'theorem r{i} : row {i}=true := by decide' for i in range(n)],
              f'theorem count : (Finset.univ.filter fun i => sym.eigenvalues i<{real(shift)}).card={count} := by',
              f'  have rows (i : Fin {n}) : row i.val=true := by',
              '    fin_cases i',*[f'    · exact r{i}' for i in range(n)],
              f'  have h := ControlHistory.count (n:={n}) (w:={w}) task store {scale} ({cut}) (by decide)',
              '    (fun i hi => rows ⟨i,hi⟩)',
              f'  have e : ((({cut}):Int):ℝ)/(({scale}:Int):ℝ)={real(shift)} := by norm_num',
              '  dsimp only at h; rw [e] at h; exact h.trans (by decide)',
              '',f'end SpectralMenus.{name}','']
    return name,'\n'.join(lines)


def case_sources(i,report,histories):
    sources=[]
    assertions=[]
    for j,(rec,pair) in enumerate(zip(report['exact_counts'][6*i:6*i+6],histories[i],strict=True)):
        shift=Fraction(rec['shift'])
        for mode,history in zip(('Binary','Decimal'),pair,strict=True):
            name,src=module(i,j,mode,rec['n'],rec['bandwidth'],shift,rec['count'],history)
            sources.append((name,src))
            assertions.append(f'example : (Finset.univ.filter fun j => SpectralMenus.BandTestCounts{i}.sym.eigenvalues j<{real(shift)}).card={rec["count"]} := SpectralMenus.{name}.count')
    return sources,assertions


def verify_receipts(records):
    data=HISTORIES.read_bytes()
    digest=hashlib.sha256(data).hexdigest()
    histories=json.loads(gzip.decompress(data))
    report=json.loads(REPORT.read_text())
    if len(histories)!=24 or len(records)!=24 or len(report['exact_counts'])!=144:
        raise ValueError('Incomplete pivot history inventory')
    for i,rec in enumerate(records):
        sources,_=case_sources(i,report,histories)
        source_hash=hashlib.sha256()
        for name,source in sources:
            source_hash.update(name.encode()+b'\0'+hashlib.sha256(source.encode()).digest())
        if (rec['archive']!=f'band-pivot-control-{i}' or rec['archive_sha256']!=digest or
                rec['proof_sources_sha256']!=source_hash.hexdigest() or rec['modules']!=len(sources) or
                sorted(rec['axioms'])!=sorted(['propext','Quot.sound','Classical.choice'])):
            raise ValueError('Invalid pivot history receipt for case '+str(i))


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--capture',action='store_true')
    parser.add_argument('--check',action='store_true',help='compare newly captured histories to the frozen inputs')
    parser.add_argument('--replay',action='store_true')
    parser.add_argument('--case',type=int,choices=range(24))
    parser.add_argument('--report-dir',type=Path)
    args=parser.parse_args()
    trace=json.loads(gzip.decompress(TRACE.read_bytes()))
    report=json.loads(REPORT.read_text())
    if args.capture:
        result=capture(trace,report)
        if args.check:
            if json.loads(gzip.decompress(HISTORIES.read_bytes()))!=result:
                raise ValueError('Changed control histories')
        else:
            HISTORIES.write_bytes(gzip.compress(json.dumps(result,separators=(',',':')).encode(),mtime=0))
        print('Recovered both pivot histories for all 144 shifts',flush=True)
    if not args.replay:
        return
    data=HISTORIES.read_bytes()
    digest=hashlib.sha256(data).hexdigest()
    histories=json.loads(gzip.decompress(data))
    if len(histories)!=24 or len(report['exact_counts'])!=144:
        raise ValueError('Incomplete pivot controls')
    indices=range(24) if args.case is None else [args.case]
    subprocess.run(['lake','build','ControlHistory'],cwd=ROOT,check=True)
    env=lake_environment()
    for i in indices:
        subprocess.run(['lake','build',f'BandTestCounts{i}'],cwd=ROOT,check=True)
        sources,assertions=case_sources(i,report,histories)
        record=replay_sources(sources,{'artifact':f'band-pivot-control-{i}','artifact_sha256':digest},env,assertions)
        print(json.dumps(record),flush=True)
        if args.report_dir:
            args.report_dir.mkdir(parents=True,exist_ok=True)
            (args.report_dir/f'case{i}.json').write_text(json.dumps(record,indent=2)+'\n')


if __name__=='__main__':
    main()

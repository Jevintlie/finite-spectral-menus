"""Check saved certificates without importing or executing the menu solver."""
import os
os.environ['OPENBLAS_NUM_THREADS']='1'
os.environ['OMP_NUM_THREADS']='1'
from pathlib import Path
import hashlib
import json
import time
import numpy as np
from interval_verifier import IntervalVerifier
from tridiagonal_verifier import TridiagonalVerifier
from sparse_artifacts import load

ROOT=Path(__file__).resolve().parent
import argparse
parser=argparse.ArgumentParser()
parser.add_argument('--source',required=True)
parser.add_argument('--certificates',required=True)
args=parser.parse_args()
OUT=ROOT/args.certificates
records=json.loads((OUT/'summary.json').read_text())
if not (records['status']=='PASS' and records['rows']):
    raise ValueError('Expected a nonempty successful certificate collection.')
rows=[]
for certificate in records['rows']:
    start=time.perf_counter()
    if not (certificate['status']=='PASS_OUTWARD_BOUNDS'):
        raise ValueError('Unexpected certificate status.')
    path=ROOT/args.source/certificate['artifact']
    if not (hashlib.sha256(path.read_bytes()).hexdigest()==certificate['artifact_sha256']):
        raise ValueError('Archive SHA-256 differs from the certificate.')
    model_args,bases,segments=load(path)
    a=model_args['task'];c=model_args['costs'];d=model_args['overheads']
    rank=model_args['rank'];limit=model_args['upper']
    if certificate['verifier']=='tridiagonal':
        verifier=TridiagonalVerifier(a,c,d,rank,limit)
    else:
        if not (certificate['verifier']=='dense'):
            raise ValueError('Unexpected certificate verifier.')
        verifier=IntervalVerifier(a.toarray(),np.array([x.toarray() for x in c]),d,rank,limit)
    upper=verifier.menu_upper(bases,segments)['upper']
    k=len(bases)
    if not (upper<=certificate['upper']):
        raise ValueError('Recomputed upper bound exceeds the declared bound.')
    points=certificate['witness_points']
    if not (len(points)==k+1):
        raise ValueError('Expected one more witness than presets.')
    if not (all(0<=a<b<=verifier.upper for a,b in zip(points[:-1],points[1:]))):
        raise ValueError('Witnesses must increase within the price domain.')
    if not (len(certificate['pairs'])==k):
        raise ValueError('Expected one adjacent witness pair per preset.')
    margins=[]
    for i,pair in enumerate(certificate['pairs']):
        if not (pair['left']==points[i] and pair['right']==points[i+1]):
            raise ValueError('Pair endpoints differ from adjacent witnesses.')
        checked=verifier.pair_lower(pair['left'],pair['right'],pair['dual_prices'])
        if not (checked['lower']>certificate['lower']):
            raise ValueError('Missing strict exclusion at the declared lower bound.')
        margins.append(checked['lower']-certificate['lower'])
    if not (upper-certificate['lower']<=1.0001e-5):
        raise ValueError('Certificate gap exceeds the declared tolerance.')
    rows.append({'artifact':path.name,'lower':certificate['lower'],'upper':upper,
                 'gap':upper-certificate['lower'],'min_exclusion_margin':min(margins),
                 'seconds':time.perf_counter()-start})
report={'status':'PASS_STANDALONE_INTERVAL_VERIFICATION','cases':len(rows),'rows':rows,
        'solver_imported':False,'source_sha256':{
            p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in
            (Path(__file__),ROOT/'interval_verifier.py',ROOT/'tridiagonal_verifier.py')},
        'scope':'Continuous-price global bounds under the documented IEEE-754/input contract; not a novelty assessment.'}
(OUT/'standalone_verification.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps({k:v for k,v in report.items() if k!='rows'}),flush=True)

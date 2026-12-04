"""Stream strict eigenvalue-count proofs for the two 4,096-row path menus."""
import argparse
from fractions import Fraction
from functools import lru_cache
import hashlib
import json
from pathlib import Path
import zipfile

from export_mirror import DATA, ROOT, array
from export_path import bands, emit_table, pivot_boxes


@lru_cache(maxsize=1)
def inputs():
    n=4096
    rows=json.loads((DATA/'sparse_path_certificates_v1/summary.json').read_text())['rows']
    records=[]
    for method in ('sparse','tridiagonal'):
        filename=f'path_n{n}_r2_s2_seed6300_{method}.npz'
        archive=DATA/'sparse_scaling_v1'/filename
        record,=(r for r in rows if r['artifact']==filename)
        if hashlib.sha256(archive.read_bytes()).hexdigest()!=record['artifact_sha256']:
            raise ValueError(f'Archive digest mismatch: {filename}')
        records.append(record)
        with zipfile.ZipFile(archive) as z:
            if array(z,'rank',())!=[2] or array(z,'n',())!=[n]:
                raise ValueError('Path dimension or rank mismatch')
            mats=[bands(z,n,i) for i in range(3)]
            segment=array(z,'segments',(2,2))
            overhead=array(z,'d',(2,))
        if method=='sparse':
            shared=mats,segment,overhead
        elif (mats,segment,overhead)!=shared:
            raise ValueError('Distinct path problems or segment partitions')
    if segment!=[0,segment[1],segment[1],2]:
        raise ValueError('Invalid path partition')
    base=max(x.denominator for m in mats for row in m for x in row)
    ints=[[(int(x*base),int(y*base)) for x,y in m] for m in mats]
    return n,base,ints,segment[1],overhead,records


def data_module():
    n,base,mats,*_=inputs()
    lines=['import StreamSturm','', 'namespace SpectralMenus.LongPathData','open PivotBox SturmCheck',
           'set_option maxRecDepth 16000',f'def base : Int := {base}']
    for key,m in zip(('task','cost0','cost1'),mats):
        emit_table(lines,key,'Row',[f'({x},{y})' for x,y in m])
    return 'LongPathData','\n'.join([*lines,'','end SpectralMenus.LongPathData',''])


@lru_cache(maxsize=None)
def cuts(site,p):
    n,base,mats,*_=inputs()
    an,cn=p.denominator,p.numerator
    step,rem=divmod(base*an,2**40)
    if not step or rem:
        raise ValueError('Invalid eigenvalue grid')
    task,cost=mats[0],mats[site+1]
    radius=max(abs(cn*y-an*x)+2*abs(cn*f-an*e) for (x,e),(y,f) in zip(task,cost))*3//step+2
    @lru_cache(maxsize=None)
    def count(t):
        return pivot_boxes(task,cost,an,cn,t*step)[-1][2]
    pairs=[]
    for j in range(2):
        lo,hi=-radius,radius
        if count(lo)>j or count(hi)<=j:
            raise ArithmeticError('Eigenvalue search missed the spectrum')
        while hi-lo>1:
            m=(lo+hi)//2
            if count(m)<=j:
                lo=m
            else:
                hi=m
        pairs.append((lo*step,hi*step))
    return pairs


def prices():
    _,_,_,split,_,records=inputs()
    row=records[0]
    ws=list(map(Fraction,row['witness_points']))
    if ws[0]!=0 or not 0<ws[1]<ws[2]<=2:
        raise ValueError('Invalid path witnesses')
    # A lower bound at each menu endpoint uses every site. A single
    # attaining site suffices for an upper bound at a witness.
    specs=[('Split',split,(0,1),'Lo'),('Zero',ws[0],(0,),'Lo'),
           ('End',Fraction(2),(0,1),'Lo'),('Zero',ws[0],(0,),'Hi')]
    for i,p in enumerate(ws[1:]):
        def upper(j):
            return Fraction(sum(v[1] for v in cuts(j,p)),inputs()[1]*p.denominator)+p*inputs()[4][j]
        specs.append((f'Witness{i+1}',p,(min(range(2),key=upper),),'Hi'))
    for i,pair in enumerate(row['pairs']):
        if list(map(Fraction,(pair['left'],pair['right'])))!=ws[i:i+2]:
            raise ValueError('Mismatched dual interval')
        for site,price in enumerate(pair['dual_prices']):
            specs.append((f'Dual{i}S{site}',Fraction(price),(site,),'Lo'))
    return specs


def box(q):
    lo,hi,count=q
    return f'(⟨{lo},{hi},{count}⟩:PivotBox.Box)'


def count_module(tag,site,p,side,j):
    n,base,mats,*_=inputs()
    an,cn=p.denominator,p.numerator
    shift=cuts(site,p)[j][side=='Hi']
    history=pivot_boxes(mats[0],mats[site+1],an,cn,shift)
    count=history[-1][2]
    if (side=='Lo' and count>j) or (side=='Hi' and count<=j):
        raise ValueError('Incorrect eigenvalue index')
    name=f'LongPath{tag}Site{site}{side}{j}'
    lines=['import LongPathData','',f'namespace SpectralMenus.{name}',
           'open PivotBox SturmCheck LongPathData StreamSturm',
           'set_option maxRecDepth 20000','set_option maxHeartbeats 0',
           f'def rows := rowAt task cost{site} {an} {cn} ({shift})',
           f'theorem row0 : state rows 0=some {box(history[0])} := by decide']
    for start in range(0,n-1,16):
        end=min(start+16,n-1)
        lines += [f'theorem row{end} : state rows {end}=some {box(history[end])} :=',
                  f'  (state_advance rows {start} _ row{start} {end-start}).trans (by decide)']
    lines+= [f'noncomputable def price : ℝ := (({cn}:Int):ℝ)/(({an}:Int):ℝ)',
             f'noncomputable def threshold : ℝ := (({shift}:Int):ℝ)/((base:ℝ)*(({an}:Int):ℝ))',
             f'noncomputable def H := Pencils.pencil (matrix (fun i : Fin {n} => task i.val) base)',
             f'  (matrix (fun i : Fin {n} => cost{site} i.val) base) price',
             'theorem sym : H.IsHermitian := Pencils.symmetric_pencil (matrix_symmetric _ _) (matrix_symmetric _ _) price',
             f'theorem strict_count : (Finset.univ.filter fun k => sym.eigenvalues k<threshold).card={count} :=',
             f'  StreamSturm.pencil_count (n:={n}) task cost{site} base {an} {cn} ({shift}) (by decide) (by decide) (by decide) row{n-1}',
             '',f'end SpectralMenus.{name}','']
    return name,'\n'.join(lines)


def modules():
    yield data_module()
    for tag,p,sites,side in prices():
        for site in sites:
            for j in range(2):
                yield count_module(tag,site,p,side,j)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',type=Path,default=ROOT)
    parser.add_argument('--check',action='store_true')
    parser.add_argument('--first-count',action='store_true')
    args=parser.parse_args()
    selected=([data_module(),count_module('Split',0,inputs()[3],'Lo',0)] if args.first_count else modules())
    for module,source in selected:
        path=args.output/(module+'.lean')
        if args.check:
            if path.read_text(encoding='utf8')!=source:
                raise SystemExit(f'{module} differs from the original path data')
        else:
            path.write_text(source,encoding='utf8')

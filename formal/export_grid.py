"""Export exact packed-band eigenvalue certificates for the archived 128-row grid."""
import argparse
from fractions import Fraction
import hashlib
import json
import zipfile

from export_path import ROOT, DATA, array

N, W = 128, 11
SHA = 'fabd612280a25ce3b3eb7ff91fadb1677881843f75618657d180a535d4e18684'
ARCHIVE = DATA/'sparse_confirmation_v2'/'grid_n128_r2_s2_seed6400_sparse.npz'
# Proposed lower grid index for each eigenvalue at the archived segment boundary.
# Both neighbouring endpoints are checked using signed interval arithmetic.
LOWER_GRID = [[-2381796960720, -2203917876045], [-2377113033587, -2289503818461]]


def packed(z, m):
    prefix = f'x{m}_'
    ptr = list(map(int,array(z,prefix+'indptr',(N+1,))))
    if ptr[0]!=0 or any(l>h for l,h in zip(ptr,ptr[1:])):
        raise ValueError('Invalid CSR pointers')
    ix = array(z,prefix+'indices',(ptr[-1],))
    val = array(z,prefix+'data',(ptr[-1],))
    entries = {}
    for i in range(N):
        for k in range(ptr[i],ptr[i+1]):
            j = int(ix[k])
            if not 0<=j<N or abs(i-j)>W or (i,j) in entries:
                raise ValueError('Unexpected CSR structure')
            entries[i,j] = val[k]
    if any(v!=entries.get((j,i),0) for (i,j),v in entries.items()):
        raise ValueError('Asymmetric grid matrix')
    return [[entries.get((i,i-d),0) for d in range(W+1)] for i in range(N)]


def inputs():
    if hashlib.sha256(ARCHIVE.read_bytes()).hexdigest()!=SHA:
        raise ValueError('Grid archive digest mismatch')
    with zipfile.ZipFile(ARCHIVE) as z:
        if array(z,'n',())!=[N] or array(z,'rank',())!=[2]:
            raise ValueError('Unexpected grid shape')
        seg=array(z,'segments',(2,2))
        mats=[packed(z,m) for m in range(3)]
    record, = (r for r in json.loads((DATA/'banded_certificates_v2'/'summary.json').read_text())['rows']
               if r['artifact_sha256']==SHA)
    if seg!=[Fraction(s[k]) for s in record['upper_segments'] for k in ('left','right')]:
        raise ValueError('Segment boundary mismatch')
    base=max(x.denominator for mat in mats for row in mat for x in row)
    if any((x*base).denominator!=1 for mat in mats for row in mat for x in row):
        raise ValueError('Inexact grid conversion')
    return base,seg[1],[[[int(x*base) for x in row] for row in m] for m in mats]


def table(lines, name, typ, values):
    """Share constant subtrees and use a bounded term size for Lean elaboration."""
    cache = {}
    def node(v):
        if len(v)==1 or all(x==v[0] for x in v):
            return f'(.leaf {v[0]})'
        left,right=node(v[::2]),node(v[1::2])
        expr=f'(.fork {left} {right})'
        if len(v).bit_length()%3:
            return expr
        if expr not in cache:
            key=f'{name}Part{len(cache)}'
            cache[expr]=key
            lines.append(f'def {key} : Table {typ} := {expr}')
        return cache[expr]
    size=1 << (len(values)-1).bit_length()
    tree=node(values+[values[-1]]*(size-len(values)))
    lines += [f'def {name}Tree : Table {typ} := {tree}',f'def {name} := {name}Tree.get','']


def history(task,cost,am,cm,shift):
    state={}
    samples={}
    for i in range(N):
        for gap in range(min(i,W)+1):
            j=i-gap
            x=cm*cost[i][gap]-am*task[i][gap]-(shift if not gap else 0)
            state[i,j]=(x,x)
            samples[i,gap,0]=(x,x)
    count=0
    for k in range(N):
        p=state[k,k]
        if p[0]<=0<=p[1]:
            raise ArithmeticError(f'Unresolved pivot {k}')
        count+=p[1]<0
        for i in range(k+1,min(N,k+W+1)):
            for j in range(k+1,i+1):
                a=state[i,j]
                products=[y*z for y in state[i,k] for z in state[j,k]]
                floors=[v//q for q in p for v in (min(products),max(products))]
                ceils=[-((-v)//q) for q in p for v in (min(products),max(products))]
                b=a[0]-max(ceils),a[1]-min(floors)
                state[i,j]=b
                samples[i,i-j,k+1-max(0,i-W)]=b
    return samples,count


def data_file(base,p,mats):
    lines=['import PackedBand','','namespace SpectralMenus.GridData','open PivotBox PackedBand',
           '-- Raw CSR source SHA-256 '+SHA,'set_option maxRecDepth 4000',
           f'def base : Int := {base}',
           f'noncomputable def price : ℝ := ({p.numerator}:ℝ)/{p.denominator}']
    for name,mat in zip(['task','cost0','cost1'],mats):
        table(lines,name+'Rows','Int',[f'({x})' for row in mat for x in row])
        lines.append(f'def {name} (i d : Nat) : Int := {name}Rows (i*{W+1}+d)')
    for s in (0,1):
        lines += [f'noncomputable def H{s} := Pencils.pencil (matrix {N} {W} task base) (matrix {N} {W} cost{s} base) price',
                  f'theorem sym{s} : H{s}.IsHermitian := Pencils.symmetric_pencil (symmetric ..) (symmetric ..) price']
    return '\n'.join([*lines,'','end SpectralMenus.GridData',''])


def count_file(base,p,mats,site,rank,upper,*,floor_ticks=None,tag=''):
    tick=(LOWER_GRID[site] if floor_ticks is None else floor_ticks)[rank]+int(upper)
    t=Fraction(tick,2**40)
    for bits in (0,64,128,256,512):
        am=p.denominator*2**bits
        cm=p.numerator*2**bits
        shift=t*base*am
        if shift.denominator!=1:
            continue
        try:
            samples,count=history(mats[0],mats[site+1],am,cm,int(shift))
            break
        except ArithmeticError:
            continue
    else:
        raise ValueError('No sign-resolved grid history')
    if count!=rank+int(upper):
        raise ValueError('Grid proposal did not enclose the requested eigenvalue')
    name=f'Grid{tag}Site{site}'+('Hi' if upper else 'Lo')+str(rank)
    imports='import GridRates' if tag else 'import GridData'
    scope=' GridRates' if tag else ''
    sym=f'(GridRates.sym{site} GridRates.p{tag})' if tag else f'sym{site}'
    price=f'GridRates.p{tag}' if tag else 'price'
    lines=[imports,'',f'namespace SpectralMenus.{name}','open PivotBox BandCheck PackedBand GridData'+scope,
           'set_option maxRecDepth 12000','set_option maxHeartbeats 0','']
    data=[]
    for i in range(N):
        for d in range(W+1):
            for k in range(W+1):
                lo,hi=samples.get((i,d,k),(0,0))
                data.append(f'⟨{lo},{hi}⟩')
    table(lines,'bounds','Bounds',data)
    lines += [f'def store (i d k : Nat) : Bounds := bounds ((i*{W+1}+d)*{W+1}+k)',
              f'def test := rowCheck {N} {W} task cost{site} store ({am}) ({cm}) ({int(shift)})']
    def block(start,depth):
        if depth==0:
            ident=f'row{start}'
            lines.append(f'theorem {ident} : testBlock test {start} 0=true := by decide')
            return ident
        left=block(start,depth-1)
        right=block(start+2**(depth-1),depth-1)
        key=f'block{start}d{depth}'
        lines.append(f'theorem {key} : testBlock test {start} {depth}=true := Bool.and_eq_true_iff.mpr ⟨{left},{right}⟩')
        return key
    proof=block(0,7)
    lines += [f'theorem replay : testBlock test 0 7=true := {proof}',
              f'theorem strict_count : (Finset.univ.filter fun i => {sym}.eigenvalues i<({t.numerator}:ℝ)/{t.denominator}).card={count} := by',
              f'  have raw := pencil_count_rows (n:={N}) (w:={W}) task cost{site} store base ({am}) ({cm}) ({int(shift)}) (by decide) (by decide)',
              '    (fun i hi => block_sound test 0 7 replay i (Nat.zero_le _) hi)',
              f'  have eqp : (({cm}:Int):ℝ)/(({am}:Int):ℝ)={price} := by norm_num [{price}]',
              f'  have eqt : ((({int(shift)}:Int):ℝ)/((base:ℝ)*(({am}:Int):ℝ)))=({t.numerator}:ℝ)/{t.denominator} := by norm_num [base]',
              f'  have last : countNeg store {W} {N}={count} := by decide',
              '  dsimp only at raw; rw [eqp,eqt,last] at raw; exact raw','',f'end SpectralMenus.{name}','']
    return name,'\n'.join(lines)


def enclosures():
    names=[f'GridSite{s}{side}{j}' for s in range(2) for side in ['Lo','Hi'] for j in range(2)]
    lines=[*[f'import {name}' for name in names],'','namespace SpectralMenus.GridValue',
           'open GridData','']
    for s in range(2):
        for side,d in [('lo',0),('hi',1)]:
            t=[Fraction(i+d,2**40) for i in LOWER_GRID[s]]
            lines.append(f'noncomputable def {side}{s} (j : Fin 2) : ℝ := if j=0 then ({t[0].numerator}:ℝ)/{t[0].denominator} else ({t[1].numerator}:ℝ)/{t[1].denominator}')
        lines += [f'theorem minimum{s} : (∀ P : SpectralFamily.grass (Fin {N}) 2, ∑ j, lo{s} j≤(H{s}*P.val).trace) ∧',
                  f'    (∃ P : SpectralFamily.grass (Fin {N}) 2, (H{s}*P.val).trace≤∑ j, hi{s} j) := by',
                  f'  apply Inertia.minimum_bracket (by decide) sym{s}',
                  '  · intro j; fin_cases j',
                  f'    · exact GridSite{s}Lo0.strict_count.le',
                  f'    · exact GridSite{s}Lo1.strict_count.le',
                  '  · intro j; fin_cases j',
                  f'    · exact (by decide : (0:Nat)<1).trans_eq GridSite{s}Hi0.strict_count.symm',
                  f'    · exact (by decide : (1:Nat)<2).trans_eq GridSite{s}Hi1.strict_count.symm','']
    return '\n'.join([*lines,'end SpectralMenus.GridValue',''])


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    base,p,mats=inputs()
    def files():
        yield 'GridData',data_file(base,p,mats)
        for s in range(2):
            for j in range(2):
                for upper in [False,True]:
                    yield count_file(base,p,mats,s,j,upper)
        yield 'GridValue',enclosures()
    for name,source in files():
        out=ROOT/(name+'.lean')
        if args.check:
            if out.read_text(encoding='utf8')!=source:
                raise SystemExit(f'{name} differs from the grid export')
        else:
            out.write_text(source,encoding='utf8')

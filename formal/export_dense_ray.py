"""Exact-input certificate data for the eight one-site dense rank-one menus.

Decimal inverse iteration supplies witness rays and Decimal Cholesky supplies
candidate factors. The integer residual checks and Rayleigh quotients in Lean
determine acceptance independently of the proposal arithmetic.
"""
import argparse
from decimal import Decimal, localcontext
from fractions import Fraction as Q
import hashlib
import json
from math import ceil
import zipfile
from export_grid import table
from export_mirror import DATA, ROOT, array

SIZE = 8
SCALE = 2**112


def real(q):
    q=Q(q)
    return f'(({q.numerator}:ℝ)/{q.denominator})'


def dec(x):
    return Decimal(x.numerator)/Decimal(x.denominator)


def cholesky(h):
    n=len(h)
    l=[[Decimal(0)]*n for _ in h]
    for i in range(n):
        for j in range(i+1):
            v=h[i][j]-sum(l[i][k]*l[j][k] for k in range(j))
            if i==j:
                if v<=0:
                    raise ValueError(f'Proposed shift fails Cholesky at index {i}')
                l[i][j]=v.sqrt()
            else:
                l[i][j]=v/l[j][j]
    return l


def witness(h):
    # Jacobi rotations diagonalize the tiny proposal matrix. Only the chosen
    # integer vector and its exact Rayleigh quotient enter the proof.
    n=len(h)
    a=[[dec(x) for x in row] for row in h]
    v=[[Decimal(int(i==j)) for j in range(n)] for i in range(n)]
    for _ in range(32*n*n):
        p,q=max(((i,j) for i in range(n) for j in range(i)),key=lambda ij:abs(a[ij[0]][ij[1]]))
        if abs(a[p][q])<Decimal('1e-48'):
            break
        tau=(a[q][q]-a[p][p])/(2*a[p][q])
        t=(1 if tau>=0 else -1)/(abs(tau)+(1+tau*tau).sqrt())
        cosine=1/(1+t*t).sqrt()
        sine=t*cosine
        off=a[p][q]
        a[p][p]-=t*off
        a[q][q]+=t*off
        a[p][q]=a[q][p]=Decimal(0)
        for i in range(n):
            v[i][p],v[i][q]=cosine*v[i][p]-sine*v[i][q],sine*v[i][p]+cosine*v[i][q]
            if i not in (p,q):
                x,y=a[i][p],a[i][q]
                a[i][p]=a[p][i]=cosine*x-sine*y
                a[i][q]=a[q][i]=sine*x+cosine*y
    j=min(range(n),key=lambda i:a[i][i])
    return [round(row[j]*2**60) for row in v]


def matrix(vals):
    n=SIZE
    out=[vals[i*n:(i+1)*n] for i in range(n)]
    if any(out[i][j]!=out[j][i] for i in range(n) for j in range(i)):
        raise ValueError('Nonsymmetric archive')
    return out


def records():
    for folder, group,seeds in [('confirmation_v1','certificates_v2',(5100,5101)),
                                ('warm_confirmation_v1','warm_certificates_v1',(5400,5401))]:
        rows=json.loads((DATA/group/'summary.json').read_text())['rows']
        for seed in seeds:
            for k in (2,4):
                fname=f'n8_r1_s1_seed{seed}_K{k}_reused.npz'
                row,=(r for r in rows if r['artifact']==fname)
                yield f'DenseRay{seed}K{k}',DATA/folder/fname,row,k


def generate(name, archive, record, k):
    n=SIZE
    if hashlib.sha256(archive.read_bytes()).hexdigest()!=record['artifact_sha256']:
        raise ValueError('Dense archive digest mismatch')
    with zipfile.ZipFile(archive) as z:
        if array(z,'rank',())!=[1]:
            raise ValueError('Expected rank one')
        task=matrix(array(z,'A',(n,n)))
        cost=matrix(array(z,'C',(1,n,n)))
        d,=array(z,'d',(1,))
        duration,=array(z,'upper',())
        basis=array(z,'bases',(k,n,1))
        seg=array(z,'segments',(k,2))
    parts=record['upper_segments']
    if seg!=[Q(s[t]) for s in parts for t in ('left','right')] or any(s['site']!=0 for s in parts):
        raise ValueError('Saved partition differs from summary')
    cuts=[seg[0],*seg[1::2]]
    if cuts[0]!=0 or cuts[-1]!=duration or seg[1:-1:2]!=seg[2::2]:
        raise ValueError('Invalid partition')
    pts=list(map(Q,record['witness_points']))
    upper,lower=map(Q,(record['upper'],record['lower']))
    if len(pts)!=k+1 or len(record['pairs'])!=k:
        raise ValueError('Invalid witness count')
    base=max(x.denominator for mat in (task,cost) for row in mat for x in row)
    lines=['import SingleSiteRay','',f'namespace SpectralMenus.{name}',
           'open PackedBand PackedTrace PivotBox ArchiveModel',
           'open scoped Matrix','set_option maxHeartbeats 0','set_option maxRecDepth 12000',
           f'-- NPZ SHA-256 {record["artifact_sha256"]}',f'def base : Int := {base}']
    for key,mat in [('task',task),('cost',cost)]:
        packed=[int(mat[i][i-gap]*base) if gap<=i else 0 for i in range(n) for gap in range(n)]
        table(lines,key+'Data','Int',[f'({x})' for x in packed])
        lines.append(f'def {key} (i gap : Nat) : Int := {key}Data (i*{n}+gap)')
    lines += [f'noncomputable def overhead : ℝ := {real(d)}',
              f'noncomputable def M := SingleSiteRay.data {n} {n-1} task cost base overhead',
              f'abbrev Preset := ArchiveModel.Preset {n} 1',
              'noncomputable abbrev L := @effective 8 1 Unit M']
    for key,val in [('upper',upper),('lower',lower),('duration',duration),
                    *[(f'cut{i}',p) for i,p in enumerate(cuts)],*[(f'w{i}',p) for i,p in enumerate(pts)]]:
        lines.append(f'noncomputable def {key} : ℝ := {real(val)}')

    def pencil(p):
        return [[p*cost[i][j]-task[i][j] for j in range(n)] for i in range(n)]

    def add_ray(key,v):
        g=sum(x*x for x in v)
        energies=[sum(int(mat[i][j]*base)*v[i]*v[j] for i in range(n) for j in range(n))
                  for mat in (task,cost)]
        ta,tc=energies
        a,c=-Q(ta,g*base),Q(tc,g*base)+d
        table(lines,key+'Data','Int',[f'({x})' for x in v])
        lines.extend([f'def {key} (i _ : Nat) : Int := {key}Data i',
                      f'noncomputable def {key}Line : Line := ⟨{real(a)},{real(c)}⟩',
                      f'theorem {key}_ray : ∃ P : Preset, P.val*basis {n} 1 {key} 1=basis {n} 1 {key} 1 ∧ L P={key}Line := by',
                      f'  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:={n}) (w:={n-1}) task cost base overhead {key}',
                      f'    (g:=({g})) (ta:=({ta})) (tc:=({tc})) (by decide) (by decide) (by decide) (by decide)',
                      f'  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [{key}Line,base,overhead]',
                      f'noncomputable def {key}Preset := Classical.choose {key}_ray',
                      f'theorem {key}_line : L {key}Preset={key}Line := (Classical.choose_spec {key}_ray).2',
                      f'theorem {key}_span : {key}Preset.val*basis {n} 1 {key} 1=basis {n} 1 {key} 1 := (Classical.choose_spec {key}_ray).1',''])
        return a,c

    saved=[]
    for i in range(k):
        vals=basis[n*i:n*(i+1)]
        scale=max(x.denominator for x in vals)
        saved.append(add_ray(f'u{i}',[int(x*scale) for x in vals]))
        lines.append(f'def basisScale{i} : Int := {scale}')
        lines.append(f'theorem archived_span{i} : u{i}Preset.val*basis {n} 1 u{i} basisScale{i}=basis {n} 1 u{i} basisScale{i} := RayTrace.fix_scaled u{i}_span _')
    competitors=[]
    for i,p in enumerate(pts):
        a,c=add_ray(f'v{i}',witness(pencil(p)))
        cap=a+p*c
        competitors.append(cap)
        lines += [f'noncomputable def cap{i} : ℝ := {real(cap)}',
                  f'theorem cap{i}_value : (L v{i}Preset).eval w{i}=cap{i} := by',
                  f'  rw [v{i}_line]; norm_num [v{i}Line,w{i},cap{i},Line.eval]']

    def add_floor(tag,pkey,p,target):
        # A positive slack is necessary to dominate the fixed-point factor residual.
        t=ceil((target-p*d+Q(1,2**75))*SCALE**2)
        h=pencil(p)
        shifted=[[dec(h[i][j]-(Q(t,SCALE**2) if i==j else 0)) for j in range(n)] for i in range(n)]
        chol=[[round(v*SCALE) for v in row] for row in cholesky(shifted)]
        z,rem=divmod(SCALE**2,base*p.denominator)
        if rem:
            raise ValueError('Nonintegral pencil scale')
        eta=max(sum(abs(int(h[i][j]*SCALE**2)-(t if i==j else 0)
                        -sum(x*y for x,y in zip(chol[i],chol[j]))) for j in range(n)) for i in range(n))
        value=Q(t-eta,SCALE**2)+p*d
        if value<=target:
            raise ValueError(f'Insufficient verified margin at {tag}')
        table(lines,tag+'Data','Int',[f'({x})' for row in chol for x in row])
        lines.extend([f'def {tag}Factor (i j : Nat) : Int := {tag}Data (i*{n}+j)',
                      f'noncomputable def {tag}Value : ℝ := {real(value)}',
                      f'theorem {tag}_floor (P : Preset) : {tag}Value≤(L P).eval {pkey} := by',
                      f'  have estimate := SingleSiteRay.floor_at (n:={n}) (w:={n-1}) task cost base {p.denominator} {p.numerator}',
                      f'    {z} {SCALE} ({t}) {eta} overhead {tag}Factor (by decide) (by decide) (by decide) (by decide)',
                      f'    (by intro i hi; interval_cases i <;> decide) P',
                      f'  change _≤(L P).eval _ at estimate',
                      f'  have price : (({p.numerator}:Int):ℝ)/(({p.denominator}:Int):ℝ)={pkey} := by norm_num [{pkey}]',
                      f'  rw [price] at estimate',
                      f'  exact (by norm_num [{tag}Value,{pkey},overhead] : {tag}Value≤_).trans estimate',''])
        return value

    for i,p in enumerate(cuts):
        targets=[a+c*p-upper for idx,(a,c) in enumerate(saved) if idx==i or idx+1==i]
        add_floor(f'endpoint{i}',f'cut{i}',p,max(targets))
    for i in range(k):
        lines += [f'theorem segment{i} (p : ℝ) (a : cut{i}≤p) (b : p≤cut{i+1}) : Covers L u{i}Preset p upper := by',
                  '  apply covers_between a b']
        for j in (i,i+1):
            lines += [f'  · intro Q; rw [u{i}_line]',
                      f'    exact (by norm_num [u{i}Line,cut{j},endpoint{j}Value,upper,Line.eval] :',
                      f'      u{i}Line.eval cut{j}≤endpoint{j}Value+upper).trans (add_le_add_right (endpoint{j}_floor Q) _)']
    lines += [f'noncomputable def saved : Fin {k} → Preset := !['+','.join(f'u{i}Preset' for i in range(k))+']',
              'theorem saved_upper (p : ℝ) (hp : p∈Set.Icc 0 duration) : ∃ i, Covers L (saved i) p upper := by',
              '  have left0 : cut0≤p := by simpa [cut0] using hp.1']
    for i in range(k):
        if i+1==k:
            lines.append(f'  exact ⟨{i},segment{i} p left{i} (by simpa [cut{k},duration] using hp.2)⟩')
        else:
            lines += [f'  by_cases right{i} : p≤cut{i+1}',
                      f'  · exact ⟨{i},segment{i} p left{i} right{i}⟩',
                      f'  have left{i+1} := le_of_not_ge right{i}']
    for i,pair in enumerate(record['pairs']):
        a,b=pts[i:i+2]
        if [a,b]!=[Q(pair[s]) for s in ('left','right')] or len(pair['dual_prices'])!=1:
            raise ValueError('Unexpected dual query')
        p=Q(pair['dual_prices'][0])
        w=(p-a)/(b-a)
        lines.append(f'noncomputable def dual{i}Price : ℝ := {real(p)}')
        add_floor(f'dual{i}',f'dual{i}Price',p,(1-w)*competitors[i]+w*competitors[i+1]+lower)
        lines += [f'theorem exclude{i} (P : Preset) : ¬ (Covers L P w{i} lower ∧ Covers L P w{i+1} lower) := by',
                  f'  have price : (1-{real(w)})*w{i}+{real(w)}*w{i+1}=dual{i}Price := by norm_num [w{i},w{i+1},dual{i}Price]',
                  f'  have gap : (1-{real(w)})*cap{i}+{real(w)}*cap{i+1}+lower<dual{i}Value := by norm_num [cap{i},cap{i+1},lower,dual{i}Value]',
                  f'  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice {real(w)})',
                  f'    (by rw [price]; exact dual{i}_floor P) gap',
                  f'  rintro ⟨l,r⟩; apply exc',
                  f'  exact ⟨by simpa only [cap{i}_value] using l v{i}Preset,by simpa only [cap{i+1}_value] using r v{i+1}Preset⟩']
    lines += [f'noncomputable def pts : Fin {k+1} → ℝ := !['+','.join(f'w{i}' for i in range(k+1))+']',
              f'theorem every_menu_lower (Q : Fin {k} → Preset) :',
              '    ∃ p ∈ Set.Icc 0 duration, ∀ i, ¬ Covers L (Q i) p lower := by',
              '  have ord : Monotone pts := by','    apply Fin.monotone_iff_le_succ.mpr; intro i; fin_cases i',
              *[f'    · change w{i}≤w{i+1}; norm_num [w{i},w{i+1}]' for i in range(k)],
              f'  have adj (i : Fin {k}) (P : Preset) : ¬ (Covers L P (pts i.castSucc) lower ∧ Covers L P (pts i.succ) lower) := by',
              '    fin_cases i',*[f'    · exact exclude{i} P' for i in range(k)],
              '  obtain ⟨i,fail⟩ := lower_certificate _ Q pts ord lower adj',
              '  exact ⟨pts i,⟨(by change 0≤w0; norm_num [w0] : 0≤pts 0).trans (ord (Fin.zero_le i)),',
              f'    (ord (Fin.le_last i)).trans (by change w{k}≤duration; norm_num [w{k},duration])⟩,fail⟩',
              'noncomputable def model : Family Preset := by',
              '  letI : Nonempty Preset := ⟨u0Preset⟩','  exact family M',
              f'theorem minimax : lower < Greedy.optimum model duration {k} ∧ Greedy.optimum model duration {k} ≤ upper := by',
              '  apply MinimaxCertificate.optimum_bounds model (by norm_num [duration]) (by norm_num [lower]) (by norm_num [upper]) (by decide)',
              '  · exact every_menu_lower','  · exact ⟨saved,saved_upper⟩',
              '',f'end SpectralMenus.{name}','']
    return '\n'.join(lines)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    with localcontext() as ctx:
        ctx.prec=105
        for name,archive,row,k in records():
            path=ROOT/(name+'.lean')
            src=generate(name,archive,row,k)
            if args.check:
                if path.read_text(encoding='utf8')!=src:
                    raise SystemExit(f'{name} differs from its dense archive')
            else:
                path.write_text(src,encoding='utf8')

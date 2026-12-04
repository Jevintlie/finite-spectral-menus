"""Export exact matrix and frame evidence for multisite dense menu certificates."""
import argparse
from decimal import localcontext
from fractions import Fraction as Q
import hashlib
import json
import zipfile
from dense_inputs import blocks, eigensystem, frame, gram_factors, proposal
from export_dense_ray import SCALE, dec, real
from export_grid import table
from export_mirror import DATA, ROOT, array
from dense_packed import packed_rows, matrix_product, gram_rows
from dense_inputs import transpose


def emit_matrix(lines,key,vals,packed=False):
    width=len(vals[0])
    if not width or any(len(row)!=width for row in vals):
        raise ValueError('Ragged or empty matrix')
    if packed:
        packed_rows(lines,key,vals)
    else:
        table(lines,key+'Data','Int',[f'({x})' for row in vals for x in row])
        lines.append(f'def {key} (i j : Nat) : Int := {key}Data (i*{width}+j)')


def vec(items):
    return '!['+','.join(items)+']'


def data_source(name,n,r,s,base,mats,overhead):
    lines=['import MultiCertificate','',f'namespace SpectralMenus.{name}Data',
           'open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame',
           'open scoped Matrix',f'def base : Int := {base}']
    for key,h in zip(['task',*[f'cost{i}' for i in range(s)]],mats):
        emit_matrix(lines,key,[[h[i][i-gap] if gap<=i else 0 for gap in range(n)] for i in range(n)],n>=32)
    if n>=32:
        lines.insert(1,'import PackedProducts')
    lines += [f'def cost : Fin {s} → Entries := '+vec([f'cost{i}' for i in range(s)]),
              f'noncomputable def overhead : Fin {s} → ℝ := '+vec([real(x) for x in overhead]),
              *[f'theorem overhead{j}_eq : overhead ({j}:Fin {s})={real(x)} := rfl' for j,x in enumerate(overhead)],
              f'noncomputable def M := MultiCertificate.data {n} {n-1} task cost base overhead',
              f'abbrev Preset := ArchiveModel.Preset {n} {r}',
              f'noncomputable abbrev L := @effective {n} {r} (Fin {s}) M',
              '',f'end SpectralMenus.{name}Data','']
    return '\n'.join(lines)


def test_mul(n):
    checker='checked_mul_padded' if n & (n-1) else 'checked_mul'
    return f'{checker} (depth:={(n-1).bit_length()}) (by decide) (by decide)'


def frame_source(name,key,u,mats,base,overhead,scale,*,band_width=None):
    n,r=len(u),len(u[0])
    s=len(overhead)
    w=n-1 if band_width is None else band_width
    if band_width is None:
        g,d,inv,traces=frame(u,mats,base)
    else:
        from sparse_factor_inputs import band_frame
        g,d,inv,traces=band_frame(u,mats,base,band_width)
    mod=name+key
    lines=['import '+name+'Data','',f'namespace SpectralMenus.{mod}',
           f'open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame {name}Data',
           'open scoped Matrix','set_option maxHeartbeats 0','set_option maxRecDepth 12000']
    for var,matrix in [('u',u),('g',g),('inv',inv)]:
        emit_matrix(lines,var,matrix,n>=32)
    lines.extend([f'def denom : Int := {d}',
        f'theorem gram_ok : (ints {n} {r} u)ᵀ*ints {n} {r} u=ints {r} {r} g :=',
        f'  {test_mul(r)} (a:=trans u) (b:=u) (out:=g)',
        f'theorem inv_sym : (ints {r} {r} inv)ᵀ=ints {r} {r} inv := by',
        '  ext i j; fin_cases i <;> fin_cases j <;> decide',
        f'theorem inverse_ok : ints {r} {r} inv*ints {r} {r} g=ints {r} {r} (diagonalScaled denom) :=',
        f'  {test_mul(r)}',
        f'noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)',
        f'theorem span : P.val*realMat (ints {n} {r} u)=realMat (ints {n} {r} u) :=',
        '  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1',
        f'def originalScale : Int := {scale}',
        f'theorem archived_span : P.val*basis {n} {r} u originalScale=basis {n} {r} u originalScale := by',
        f'  have eq : basis {n} {r} u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints {n} {r} u) := by',
        '    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]',
        '  rw [eq,Matrix.mul_smul,span]'])
    for j,(hu,small,amount,trace) in enumerate(traces):
        mat='task' if j==0 else f'cost{j-1}'
        emit_matrix(lines,mat+'U',hu,n>=32)
        emit_matrix(lines,mat+'Small',small,n>=32)
        products=f'({test_mul(n)}) ({test_mul(r)} (a:=trans u) (b:={mat}U) (out:={mat}Small))'
        if band_width is not None:
            from export_grid_factor import checked_blocks
            test=mat+'Row'
            lines.append(f'def {test} := SparseFrame.applyRow {n} {w} {r} {mat} u {mat}U')
            replay=checked_blocks(lines,test,n,leaf=3)
            lines+= [f'theorem {mat}Apply : ints {n} {n} (coeff {mat} {w})*ints {n} {r} u=ints {n} {r} {mat}U :=',
                     f'  SparseFrame.checked_apply {mat} u {mat}U (by decide) {replay}']
            products=mat+'Apply '+f'({test_mul(r)} (a:=trans u) (b:={mat}U) (out:={mat}Small))'
        elif n>=32:
            matrix_product(lines,mat+'Apply',mats[j],u,hu,f'coeff {mat} {n-1}','u',mat+'U')
            matrix_product(lines,mat+'Compress',transpose(u),hu,small,'trans u',mat+'U',mat+'Small')
            products=mat+'Apply '+mat+'Compress'
        lines.extend([f'noncomputable def {mat}Value : ℝ := {real(trace)}',
            f'theorem {mat}_value : (matrix {n} {w} {mat} base*P.val).trace={mat}Value := by',
            f'  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix {n} {w} {mat} base)',
            f'  have v := trace_value (w:={w}) (r:={r}) (n:={n}) {mat} base denom u inv {mat}U {mat}Small',
            f'    {products}',
            f'  have num : sumDiagProduct {r} inv {mat}Small=({amount}) := by decide',
            '  dsimp only at v; rw [num] at v',
            f'  exact raw.trans (v.trans (by norm_num [{mat}Value,denom,base]))'])
    coeff=[]
    for j in range(s):
        a,c=-traces[0][3],traces[j+1][3]+overhead[j]
        coeff.append((a,c))
        lines.extend([f'noncomputable def line{j} : Line := ⟨{real(a)},{real(c)}⟩',
            f'theorem branch{j} : branch M ({j}:Fin {s}) P=line{j} := by',
            f'  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead {j})=_',
            f'  change Line.mk (-(matrix {n} {w} task base*P.val).trace) ((matrix {n} {w} cost{j} base*P.val).trace+overhead {j})=_',
            f'  rw [task_value,cost{j}_value,overhead{j}_eq]; congr 1 <;> norm_num [line{j},taskValue,cost{j}Value]'])
    return '\n'.join([*lines,'',f'end SpectralMenus.{mod}','']),coeff


def floor_source(name,tag,n,r,s,site,p,h,eig,base,overhead):
    mod=name+tag
    t,b,c,amount,eta,raw=gram_factors(h,eig,r)
    pos=len(c[0])
    z,rem=divmod(SCALE**2,base*p.denominator)
    if rem:
        raise ValueError('Nonintegral dense pencil scale')
    result=raw+p*overhead[site]
    lines=['import '+name+'Data','',f'namespace SpectralMenus.{mod}',
           f'open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual {name}Data',
           'set_option maxHeartbeats 0','set_option maxRecDepth 12000']
    emit_matrix(lines,'negFactor',b,n>=32)
    emit_matrix(lines,'posFactor',c,n>=32)
    lines+= [f'noncomputable def price : ℝ := {real(p)}',f'noncomputable def value : ℝ := {real(result)}',
             f'def test (i : Nat) := decide (rowError {n} {n-1} {r} {pos} (priced task cost{site} {p.denominator} {p.numerator} {z})',
             f'  negFactor posFactor ({t}) i≤({eta}))']
    # Check each row separately so that elaboration can discard its evaluation state.
    padded=n<32 and n&(n-1)!=0
    predicate='inBoundsTest' if padded else 'test'
    if padded:
        lines.append(f'def inBoundsTest (i : Nat) := if i<{n} then test i else true')
    def block(i,depth):
        ref=f'row{i}d{depth}'
        if depth:
            l=block(i,depth-1)
            rr=block(i+2**(depth-1),depth-1)
            term=f'Bool.and_eq_true_iff.mpr ⟨{l},{rr}⟩'
        else:
            term='by decide'
        lines.append(f'theorem {ref} : testBlock {predicate} {i} {depth}=true := {term}')
        return ref
    depth=(n-1).bit_length()
    if n>=32:
        gram_rows(lines,b,c,n,r,site,p,z,t,eta)
        checked='certifiedRows'
    else:
        proof=block(0,depth)
        if padded:
            checked=(f'(fun i hi => of_decide_eq_true (by simpa only [inBoundsTest,if_pos hi] using '
                     f'(block_sound inBoundsTest 0 {depth} {proof} i (Nat.zero_le _) (by omega))))')
        else:
            checked=f'(fun i hi => of_decide_eq_true (block_sound test 0 {depth} {proof} i (Nat.zero_le _) hi))'
    lines+=[f'theorem floor (P : Preset) : value≤(branch M ({site}:Fin {s}) P).eval price := by',
            f'  have e := MultiCertificate.site_floor (n:={n}) (w:={n-1}) (k:={r}) (l:={pos})',
            f'    task cost overhead ({site}:Fin {s}) base {p.denominator} {p.numerator} {z} {SCALE} ({t}) {eta} negFactor posFactor {amount}',
            f'    (by decide) (by decide) (by decide) (by decide) {checked}',
            '    (by decide) P',
            f'  have eqp : (({p.numerator}:Int):ℝ)/(({p.denominator}:Int):ℝ)=price := by norm_num [price]',
            '  rw [eqp] at e',
            f'  exact (by norm_num [price,overhead{site}_eq,value] : value≤_).trans e',
            '',f'end SpectralMenus.{mod}','']
    return '\n'.join(lines),result


def cases():
    # The checked modules identify the archived seed, budget and verifier inputs.
    yield (16,4,3,5100,2,'confirmation_v1','certificates_v2')


def generate(case):
    n,r,s,seed,k,folder,group=case
    name=f'Dense{n}R{r}S{s}Seed{seed}K{k}'
    fname=f'n{n}_r{r}_s{s}_seed{seed}_K{k}_reused.npz'
    row,=(x for x in json.loads((DATA/group/'summary.json').read_text())['rows'] if x['artifact']==fname)
    archive=DATA/folder/fname
    if hashlib.sha256(archive.read_bytes()).hexdigest()!=row['artifact_sha256']:
        raise ValueError(f'Archive mismatch for {name}')
    with zipfile.ZipFile(archive) as z:
        if array(z,'rank',())!=[r]: raise ValueError('Rank mismatch')
        mats=[blocks(array(z,'A',(n,n)),n),*[blocks(h,n) for h in blocks(array(z,'C',(s,n,n)),n*n)]]
        overhead=array(z,'d',(s,))
        duration,=array(z,'upper',())
        seg=array(z,'segments',(k,2))
        bases=[blocks(v,r) for v in blocks(array(z,'bases',(k,n,r)),n*r)]
    if any(h[i][j]!=h[j][i] for h in mats for i in range(n) for j in range(i)):
        raise ValueError('Input symmetry failed')
    if seg!=[Q(e[t]) for e in row['upper_segments'] for t in ('left','right')]:
        raise ValueError('Segment mismatch')
    cuts=[seg[0],*seg[1::2]]
    if seg[1:-1:2]!=seg[2::2] or cuts[0]!=0 or cuts[-1]!=duration: raise ValueError('Invalid partition')
    lo,hi=map(Q,(row['lower'],row['upper']))
    pts=list(map(Q,row['witness_points']))
    base=max(x.denominator for m in mats for line in m for x in line)
    ints=[[[int(x*base) for x in line] for line in m] for m in mats]
    yield name+'Data',data_source(name,n,r,s,base,ints,overhead)
    saved=[]
    for i,v in enumerate(bases):
        scale=max(x.denominator for line in v for x in line)
        source,co=frame_source(name,f'U{i}',[[int(x*scale) for x in line] for line in v],ints,base,overhead,scale)
        yield name+f'U{i}',source
        saved.append(co)
    cache={}
    def at(p,site):
        if (p,site) not in cache:
            h=[[p*mats[site+1][i][j]-mats[0][i][j] for j in range(n)] for i in range(n)]
            cache[p,site]=h,eigensystem(h)
        return cache[p,site]
    witnesses=[]
    for i,p in enumerate(pts):
        site=min(range(s),key=lambda j:sum(at(p,j)[1][0][:r])+dec(p*overhead[j]))
        v=proposal(at(p,site)[1],r)
        src,co=frame_source(name,f'V{i}',v,ints,base,overhead,1)
        yield name+f'V{i}',src
        a,c=co[site]
        witnesses.append((site,a+p*c))
    ends=[]
    for i,p in enumerate(cuts):
        vals=[]
        for j in range(s):
            tag=f'E{i}S{j}'
            src,score=floor_source(name,tag,n,r,s,j,p,*at(p,j),base,overhead)
            yield name+tag,src
            vals.append(score)
        ends.append(min(vals))
    du=[]
    for i,pair in enumerate(row['pairs']):
        if [Q(pair[t]) for t in ('left','right')]!=pts[i:i+2] or len(pair['dual_prices'])!=s:
            raise ValueError('Unexpected dual pair')
        vals=[]
        for j,price in enumerate(pair['dual_prices']):
            p=Q(price)
            tag=f'D{i}S{j}'
            src,score=floor_source(name,tag,n,r,s,j,p,*at(p,j),base,overhead)
            yield name+tag,src
            vals.append((p,score))
        du.append(vals)
    for i,co in enumerate(saved):
        site=row['upper_segments'][i]['site']
        a,c=co[site]
        for j in (i,i+1):
            if a+cuts[j]*c>ends[j]+hi:
                raise ValueError('Insufficient saved-menu margin')
    for i,ds in enumerate(du):
        for p,score in ds:
            w=(p-pts[i])/(pts[i+1]-pts[i])
            if not 0<=w<=1 or (1-w)*witnesses[i][1]+w*witnesses[i+1][1]+lo>=score:
                raise ValueError('Insufficient witness margin')
    yield name+'Menu',menu_source(name,cuts,pts,ends,du,witnesses,row)


def menu_source(name,cuts,pts,ends,dual,witnesses,row,spectral_model=None):
    k=len(cuts)-1
    s=len(dual[0])
    common=spectral_model or name
    witness_names=[f'V{i}' for i in range(k+1)]
    end_names=[f'E{i}S{j}' for i in range(k+1) for j in range(s)]
    dual_names=[f'D{i}S{j}' for i in range(k) for j in range(s)]
    lines=[f'import {name}U{i}' for i in range(k)]
    lines+=['import '+common+x for x in [*witness_names,*end_names,*dual_names]]
    lines+=['',f'namespace SpectralMenus.{name}Menu',f'open {common}Data ArchiveModel','open scoped Matrix',
            'set_option maxHeartbeats 0',f'noncomputable def upper : ℝ := {real(row["upper"])}',
            f'noncomputable def lower : ℝ := {real(row["lower"])}',
            f'noncomputable def duration : ℝ := {real(cuts[-1])}']
    for i,p in enumerate(cuts):
        lines+=[f'noncomputable def cut{i} : ℝ := {real(p)}',f'noncomputable def bottom{i} : ℝ := {real(ends[i])}',
                f'theorem bottom{i}_bound (s : Fin {s}) (P : Preset) : bottom{i}≤(branch M s P).eval cut{i} := by',
                '  fin_cases s']
        for j in range(s):
            mod=common+f'E{i}S{j}'
            lines.append(f'  · exact (by norm_num [bottom{i},{mod}.value] : bottom{i}≤{mod}.value).trans ({mod}.floor P)')
    lines.append(f'noncomputable def saved : Fin {k} → Preset := '+vec([name+f'U{i}.P' for i in range(k)]))
    for i in range(k):
        site=row['upper_segments'][i]['site']
        mod=name+f'U{i}'
        lines += [f'theorem seg{i} (p : ℝ) (a : cut{i}≤p) (b : p≤cut{i+1}) : Covers L {mod}.P p upper := by',
                  '  apply covers_between a b']
        for j in (i,i+1):
            lines += [f'  · apply MultiCertificate.endpoint M ({site}:Fin {s}) _ (by norm_num [cut{j}]) _ bottom{j}_bound',
                      f'    rw [{mod}.branch{site}]; norm_num [{mod}.line{site},cut{j},bottom{j},upper,Line.eval]']
    lines+=['theorem saved_upper (p : ℝ) (hp : p∈Set.Icc 0 duration) : ∃ i, Covers L (saved i) p upper := by',
            '  have left0 : cut0≤p := by simpa [cut0] using hp.1']
    for i in range(k):
        if i+1==k:
            lines.append(f'  exact ⟨{i},seg{i} p left{i} (by simpa [cut{k},duration] using hp.2)⟩')
        else:
            lines += [f'  by_cases right{i} : p≤cut{i+1}',
                      f'  · exact ⟨{i},seg{i} p left{i} right{i}⟩',
                      f'  have left{i+1} := le_of_not_ge right{i}']
    for i,(j,cap) in enumerate(witnesses):
        mod=common+f'V{i}'
        lines+= [f'noncomputable def w{i} : ℝ := {real(pts[i])}',f'noncomputable def cap{i} : ℝ := {real(cap)}',
                 f'theorem witness{i} : (branch M ({j}:Fin {s}) {mod}.P).eval w{i}≤cap{i} := by',
                 (f'  exact {mod}.witness' if spectral_model else
                  f'  rw [{mod}.branch{j}]; norm_num [cap{i},w{i},{mod}.line{j},Line.eval]')]
    for i in range(k):
        mods=[common+f'D{i}S{j}' for j in range(s)]
        lines+=[f'noncomputable def dual{i} : Fin {s} → ℝ := '+vec([m+'.price' for m in mods]),
                f'noncomputable def floors{i} : Fin {s} → ℝ := '+vec([m+'.value' for m in mods]),
                f'theorem pair{i} (P : Preset) : ¬ (Covers L P w{i} lower ∧ Covers L P w{i+1} lower) := by',
                f'  apply MultiCertificate.pair M (by norm_num [w{i},w{i+1}]) _ _ _ _',
                f'    (by norm_num [w{i}]) (by norm_num [w{i+1}]) witness{i} witness{i+1} dual{i} floors{i} _ _ _ P',
                '  · intro s; fin_cases s']
        for j,m in enumerate(mods):
            lines.append(f'    · change {m}.price∈Set.Icc w{i} w{i+1}; norm_num [Set.mem_Icc,w{i},w{i+1},{m}.price]')
        lines+=['  · intro s Q; fin_cases s',*[f'    · exact {m}.floor Q' for m in mods],
                '  · intro s; fin_cases s']
        for j,m in enumerate(mods):
            lines+=[f'    · change (1-({m}.price-w{i})/(w{i+1}-w{i}))*cap{i}+({m}.price-w{i})/(w{i+1}-w{i})*cap{i+1}+lower<{m}.value',
                    f'      norm_num [dual{i},floors{i},w{i},w{i+1},cap{i},cap{i+1},lower,{m}.price,{m}.value]']
    lines += [f'noncomputable def pts : Fin {k+1} → ℝ := '+vec([f'w{i}' for i in range(k+1)]),
              f'theorem every_menu_lower (Q : Fin {k} → Preset) :',
              '    ∃ p ∈ Set.Icc 0 duration, ∀ i, ¬ Covers L (Q i) p lower := by',
              '  have ord : Monotone pts := by','    apply Fin.monotone_iff_le_succ.mpr; intro i; fin_cases i',
              *[f'    · change w{i}≤w{i+1}; norm_num [w{i},w{i+1}]' for i in range(k)],
              f'  have adj (i : Fin {k}) (P : Preset) : ¬ (Covers L P (pts i.castSucc) lower ∧ Covers L P (pts i.succ) lower) := by',
              '    fin_cases i',*[f'    · exact pair{i} P' for i in range(k)],
              '  obtain ⟨i,h⟩ := lower_certificate _ Q pts ord lower adj',
              '  exact ⟨pts i,⟨(by change 0≤w0; norm_num [w0] : 0≤pts 0).trans (ord (Fin.zero_le i)),',
              f'    (ord (Fin.le_last i)).trans (by change w{k}≤duration; norm_num [w{k},duration])⟩,h⟩',
              'noncomputable def model : Family Preset := by',
              f'  letI : Nonempty Preset := ⟨{name}U0.P⟩','  exact family M',
              f'theorem minimax : lower < Greedy.optimum model duration {k} ∧ Greedy.optimum model duration {k} ≤ upper := by',
              '  apply MinimaxCertificate.optimum_bounds model (by norm_num [duration]) (by norm_num [lower]) (by norm_num [upper]) (by decide)',
              '  · exact every_menu_lower','  · exact ⟨saved,saved_upper⟩','',f'end SpectralMenus.{name}Menu','']
    return '\n'.join(lines)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    with localcontext() as ctx:
        ctx.prec=80
        for case in cases():
            for module,source in generate(case):
                target=ROOT/(module+'.lean')
                if args.check:
                    if target.read_text(encoding='utf8')!=source:
                        raise SystemExit(f'{module} differs from the archived certificate')
                else:
                    target.write_text(source,encoding='utf8')

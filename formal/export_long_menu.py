"""Connect the large-path spectral counts and the two independently saved menus."""
import argparse
from fractions import Fraction as Q
from pathlib import Path
import zipfile

from dense_inputs import product, transpose, inverse_int
from export_dense_multi import menu_source, real
from export_long_path import cuts, inputs, prices
from export_mirror import array, DATA, ROOT
from export_path_bases import generate as basis_proof

COMMON='LongPathModel'


def model_data():
    n,_,_,_,d,_=inputs()
    header=['import LongPathData','import MultiCertificate','',f'namespace SpectralMenus.{COMMON}Data',
            'open LongPathData SturmCheck ArchiveModel','open scoped Matrix',
            f'noncomputable def A := matrix (fun i : Fin {n} => task i.val) base',
            f'noncomputable def C (s : Fin 2) := if s=0 then matrix (fun i : Fin {n} => cost0 i.val) base',
            f'  else matrix (fun i : Fin {n} => cost1 i.val) base',
            'noncomputable def d : Fin 2 → ℝ := !['+','.join(map(real,d))+']',
            f'noncomputable def M : Data {n} (Fin 2) := ⟨A,C,d⟩',
            f'abbrev Preset := ArchiveModel.Preset {n} 2',
            f'noncomputable abbrev L := @effective {n} 2 (Fin 2) M','',f'end SpectralMenus.{COMMON}Data','']
    return COMMON+'Data','\n'.join(header)


def bound_module(tag,site,p,side,alias):
    n,base,_,_,d,_=inputs()
    mod=COMMON+alias
    low=side=='Lo'
    terms=[Q(pair[0 if low else 1],base*p.denominator) for pair in cuts(site,p)]
    total=sum(terms)
    value=total+p*d[site]
    refs=[f'LongPath{tag}Site{site}{side}{j}' for j in range(2)]
    a,b=refs
    lines=['import OneSided','import '+COMMON+'Data',*['import '+r for r in refs],'',f'namespace SpectralMenus.{mod}',
           f'open ArchiveModel {COMMON}Data', 'open scoped Matrix','set_option maxHeartbeats 0',
           f'noncomputable def price : ℝ := {real(p)}',f'noncomputable def value : ℝ := {real(value)}',
           f'noncomputable def vals : Fin 2 → ℝ := ![{a}.threshold,{b}.threshold]',
           f'theorem total : ∑ j,vals j={real(total)} := by',
           f'  norm_num [Fin.sum_univ_two,vals,{a}.threshold,{b}.threshold,LongPathData.base]',
           f'theorem raw : '+(f'∀ P : Preset, {real(total)}≤({a}.H*P.val).trace' if low else
                               f'∃ P : Preset, ({a}.H*P.val).trace≤{real(total)}')+' := by',
           f'  have h := OneSided.minimum_{"lower" if low else "upper"} (by decide : 2≤{n}) {a}.sym vals (by',
           '    intro j; fin_cases j']
    for j,r in enumerate(refs):
        lines.append(f'    · exact {r}.strict_count.le' if low else
                     f'    · exact (by decide : ({j}:Nat)<{j+1}).trans_eq {r}.strict_count.symm')
    lines[-1]+=')'
    lines += ['  rwa [total] at h',
              f'theorem priced (P : Preset) : (branch M ({site}:Fin 2) P).eval price=({a}.H*P.val).trace+price*{real(d[site])} := by',
              '  rw [eval_branch]',
              f'  have eqp : price={a}.price := by norm_num [price,{a}.price]',
              '  rw [eqp]; rfl']
    if low:
        lines += [f'theorem floor (P : Preset) : value≤(branch M ({site}:Fin 2) P).eval price := by',
                  f'  rw [priced]; exact (by norm_num [value,price] : value≤{real(total)}+price*{real(d[site])}).trans (add_le_add_right (raw P) _)']
    else:
        lines+=['noncomputable def P : Preset := Classical.choose raw',
                f'theorem witness : (branch M ({site}:Fin 2) P).eval price≤value := by',
                f'  rw [priced]; exact (add_le_add_right (Classical.choose_spec raw) _).trans (by norm_num [price,value])']
    return mod,'\n'.join([*lines,'',f'end SpectralMenus.{mod}','']),value


def saved_frame(name,i,archive,d):
    n,base,mats,*_=inputs()
    with zipfile.ZipFile(archive) as z:
        vals=array(z,'bases',(2,n,2))[2*n*i:2*n*(i+1)]
    s=max(x.denominator for x in vals)
    u=[[int(x*s) for x in vals[k:k+2]] for k in range(0,2*n,2)]
    den,inv=inverse_int(product(transpose(u),u))
    traces=[]
    for h in mats:
        v=[[h[k][0]*u[k][j]+(h[k][1]*u[k-1][j] if k else 0)+
            (h[k+1][1]*u[k+1][j] if k+1<n else 0) for j in range(2)] for k in range(n)]
        sm=product(transpose(u),v)
        traces.append(Q(sum(inv[j][k]*sm[k][j] for j in range(2) for k in range(2)),den*base))
    mod=name+f'U{i}'
    lines=['import '+name+'Bases','import '+COMMON+'Data','',f'namespace SpectralMenus.{mod}',
           f'open {name}Bases {COMMON}Data ArchiveModel','open scoped Matrix','set_option maxHeartbeats 0',
           f'noncomputable def P : Preset := Classical.choose u{i}_projector',
           f'theorem archived_span : P.val*DyadicTrace.basis 12 u{i} u{i}Scale=DyadicTrace.basis 12 u{i} u{i}Scale :=',
           f'  (Classical.choose_spec u{i}_projector).1']
    for j in range(2):
        lines += [f'noncomputable def line{j} : Line := ⟨{real(-traces[0])},{real(traces[j+1]+d[j])}⟩',
                  f'theorem branch{j} : branch M ({j}:Fin 2) P=line{j} := by',
                  f'  obtain ⟨_,tr,c0,c1⟩ := Classical.choose_spec u{i}_projector',
                  f'  have a : (A*P.val).trace=u{i}taskValue := tr',
                  f'  have c : (C ({j}:Fin 2)*P.val).trace=u{i}cost{j}Value := c{j}',
                  f'  have ra : -u{i}taskValue={real(-traces[0])} := by norm_num [u{i}taskValue]',
                  f'  have rc : u{i}cost{j}Value+{real(d[j])}={real(traces[j+1]+d[j])} := by norm_num [u{i}cost{j}Value]',
                  f'  exact congrArg₂ Line.mk ((congrArg Neg.neg a).trans ra) ((congrArg (·+{real(d[j])}) c).trans rc)']
    return mod,'\n'.join([*lines,'',f'end SpectralMenus.{mod}',''])


def modules():
    _,_,_,split,d,records=inputs()
    yield model_data()
    endpoints=[[],[],[]]
    witnesses={}
    dual=[[],[]]
    for tag,p,sites,side in prices():
        for site in sites:
            if side=='Hi':
                i={'Zero':0,'Witness1':1,'Witness2':2}[tag]
                alias=f'V{i}'
            elif tag.startswith('Dual'):
                alias='D'+tag[4:]
            else:
                i={'Zero':0,'Split':1,'End':2}[tag]
                alias=f'E{i}S{site}'
            mod,src,v=bound_module(tag,site,p,side,alias)
            yield mod,src
            if side=='Hi':
                witnesses[i]=(site,v)
            elif tag.startswith('Dual'):
                dual[int(tag[4])].append((p,v))
            else:
                endpoints[i].append(v)
                if tag=='Zero':
                    alias2=COMMON+'E0S1'
                    yield alias2,'\n'.join(['import '+mod,'',f'namespace SpectralMenus.{alias2}',
                        f'open {COMMON}Data ArchiveModel',f'noncomputable def value : ℝ := {real(v)}',
                        f'theorem floor (P : Preset) : value≤(branch M (1:Fin 2) P).eval {real(p)} := by',
                        f'  simpa [value,{mod}.value,Line.eval,branch,{mod}.price] using {mod}.floor P','',f'end SpectralMenus.{alias2}',''])
    pts=list(map(Q,records[0]['witness_points']))
    ends=[min(vals) for vals in endpoints]
    for label,row in zip(['LongPathCSR','LongPathTri'],records):
        archive=DATA/'sparse_scaling_v1'/row['artifact']
        yield label+'Bases',basis_proof(archive,row['artifact_sha256'],label+'Bases',12,'LongPathData')
        for i in range(2):
            yield saved_frame(label,i,archive,d)
        yield label+'Menu',menu_source(label,[0,split,2],pts,ends,dual,[witnesses[i] for i in range(3)],row,COMMON)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',type=Path,default=ROOT)
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    for module,source in modules():
        path=args.output/(module+'.lean')
        if args.check:
            if path.read_text(encoding='utf8')!=source:
                raise SystemExit(f'{module} differs from the original path run')
        else:
            path.write_text(source,encoding='utf8')

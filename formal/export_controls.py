"""Exact two-dimensional Rayleigh certificates for all distinct dense controls."""
import argparse
from decimal import Decimal, localcontext
from fractions import Fraction as Q
import hashlib
import json
import zipfile
from export_mirror import DATA, DIGEST, ROOT, array, lit

STUDIES = [('confirmation_v1','certificates_v2'),('warm_confirmation_v1','warm_certificates_v1'),
           ('dictionary_comparison_v2','dictionary_certificates_v1')]
CONTROLS = [
    ('MirrorOne','mirror_K1_reused.npz',1,2,'66c5031dff49d03f55fa456a00e62dfd9078abd1082bf4786044091485324f6e'),
    ('MirrorFour','mirror_K4_reused.npz',4,2,'7fa6f198d4757d2bcded26ac5dfb5cfe1bfb451b7f83056d1764fde6ca8421a1'),
    ('CollisionOne','commuting_collision_K1_reused.npz',1,1,'f3b9a08fd3ccc5f723dc68065a26c70cb8e457744f7e1f0628811ef99bedfd76')]


def record(name, digest, expected):
    copies=[]
    for folder,summary in STUDIES:
        rows=json.loads((DATA/summary/'summary.json').read_text())['rows']
        for r in (r for r in rows if r['artifact']==name):
            path=DATA/folder/name
            if r['artifact_sha256']!=digest or hashlib.sha256(path.read_bytes()).hexdigest()!=digest:
                raise ValueError(f'Archive mismatch for {path}')
            if copies and any(copies[0][1][key]!=r[key] for key in
                              ('upper','lower','upper_segments','witness_points','pairs')):
                raise ValueError(f'Different certificate for {path}')
            copies.append((path,r))
    if len(copies)!=expected:
        raise ValueError(f'Unexpected number of controls for {name}')
    return copies[0]


def trial(task,cost,d,p):
    aa,b,_,cc=[-a+p*c for a,c in zip(task,cost)]
    if b==0:
        x,y=(Q(1),Q(0)) if aa<=cc else (Q(0),Q(1))
    else:
        as_decimal=lambda q: Decimal(q.numerator)/q.denominator
        with localcontext() as ctx:
            ctx.prec=70
            a,off,c=map(as_decimal,(aa,b,cc))
            y=Q((c-a-((a-c)**2+4*off**2).sqrt())/2).limit_denominator(10**14)
            x=b
    return (aa*x*x+2*b*x*y+cc*y*y)/(x*x+y*y)+p*d,x,y


def generate(module,name,k,nsite,digest):
    path,r=record(name,digest,3 if k==4 else 1)
    with zipfile.ZipFile(path) as z:
        if array(z,'rank',())!=[1]:
            raise ValueError('Expected rank one')
        task=array(z,'A',(2,2))
        c=array(z,'C',(nsite,2,2))
        sites=[c[4*s:4*s+4] for s in range(nsite)]
        d=array(z,'d',(nsite,))
        raw=array(z,'bases',(k,2,1))
        bases=list(zip(raw[::2],raw[1::2]))
        segments=array(z,'segments',(k,2))
        domain,=array(z,'upper',())
    if segments!=[Q(s[t]) for s in r['upper_segments'] for t in ('left','right')]:
        raise ValueError('Mismatched segments')
    cuts=[segments[0],*segments[1::2]]
    pts=list(map(Q,r['witness_points']))
    if segments[1:-1:2]!=segments[2::2] or cuts[0]!=0 or cuts[-1]!=domain or len(pts)!=k+1:
        raise ValueError('Invalid partition or witnesses')
    lines=['import RaySites','import Mathlib.Data.Matrix.Notation','','namespace SpectralMenus.'+module,'open Matrix2',
           'open scoped Matrix','noncomputable section','']
    # For a single-site archive both Bool indices refer to the same function.
    for key,mat in [('A',task),('C0',sites[0]),('C1',sites[-1])]:
        if mat[1]!=mat[2]:
            raise ValueError('Expected exact symmetry')
        lines.append(f'def {key} : Sym := ⟨'+','.join(lit(mat[i]) for i in (0,1,3))+'⟩')
    for key,v in [('d0',d[0]),('d1',d[-1]),('duration',domain),
                  ('upper',r['upper']),('lower',r['lower']),*[(f'x{i}',p) for i,p in enumerate(pts)],
                  *[(f'cut{i}',p) for i,p in enumerate(cuts)]]:
        lines.append(f'def {key} : ℝ := {lit(v)}')
    lines += ['def model : RaySites.Data := ⟨A,fun s => if s then C1 else C0,fun s => if s then d1 else d0⟩']
    for i,(x,y) in enumerate(bases):
        lines.append(f'def u{i} : Ray := ⟨{lit(x)},{lit(y)},by norm_num⟩')
    lines += [f'def saved : Fin {k} → Ray := !['+','.join(f'u{i}' for i in range(k))+']']
    simp='model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1'
    for i,s in enumerate(r['upper_segments']):
        flag=str(bool(s['site'])).lower()
        lines += ['',f'theorem segment{i} (p : ℝ) (a : cut{i}≤p) (b : p≤cut{i+1}) :',
                  f'    Covers (RaySites.effective model) u{i} p upper := by',
                  f'  have pos : 0≤cut{i} := by norm_num [cut{i}]',
                  f'  apply RaySites.cover model (s:={flag}) (pos.trans a)',
                  '  apply covers_between a b','  all_goals',
                  '    rintro ⟨v,s⟩; cases s',
                  '    all_goals apply endpointUpper',
                  f'    all_goals norm_num [upper,cut{i},cut{i+1},u{i},{simp}]']
    lines += ['',f'theorem saved_upper (p : ℝ) (l : 0≤p) (r : p≤duration) :',
              '    ∃ i, Covers (RaySites.effective model) (saved i) p upper := by',
              '  have left0 : cut0≤p := by simpa [cut0] using l']
    for i in range(k):
        if i+1==k:
            lines += [f'  exact ⟨{i},segment{i} p left{i} (by simpa [cut{k},duration] using r)⟩']
        else:
            lines += [f'  by_cases h{i} : p≤cut{i+1}',
                      f'  · exact ⟨{i},segment{i} p left{i} h{i}⟩',
                      f'  have left{i+1} := le_of_not_ge h{i}']
    for i,p in enumerate(pts):
        val,j,x,y=min((v,j,x,y) for j,(c,cost) in enumerate(zip(sites,d)) for v,x,y in [trial(task,c,cost,p)])
        lines += [f'def v{i} : Ray := ⟨{lit(x)},{lit(y)},by norm_num⟩',
                  f'def alt{i} : Ray × Bool := (v{i},{str(bool(j)).lower()})',
                  f'def cap{i} : ℝ := {lit(val)}',
                  f'theorem cap{i}_value : (RaySites.L model alt{i}).eval x{i}=cap{i} := by',
                  f'  norm_num [alt{i},v{i},x{i},cap{i},{simp}]']
    for i,pair in enumerate(r['pairs']):
        a,b=pts[i:i+2]
        if [a,b]!=[Q(pair[t]) for t in ('left','right')] or len(pair['dual_prices'])!=nsite:
            raise ValueError('Unexpected pair')
        lines += ['',f'theorem pair{i} (z : Ray × Bool) : ¬ (Covers (RaySites.L model) z x{i} lower ∧',
                  f'    Covers (RaySites.L model) z x{i+1} lower) := by',
                  '  rintro ⟨ha,hb⟩',f'  have l := ha alt{i}',f'  have r := hb alt{i+1}',
                  f'  rw [cap{i}_value] at l',f'  rw [cap{i+1}_value] at r','  obtain ⟨u,s⟩ := z; cases s']
        for s in (0,1):
            q=Q(pair['dual_prices'][min(s,nsite-1)])
            weight=lit((q-a)/(b-a))
            lines += [f'  · apply pair_block A C{s} d{s} x{i} x{i+1} {weight} cap{i} cap{i+1} lower u',
                      '    · constructor <;> norm_num',
                      *[f'    · norm_num [cap{i},cap{i+1},x{i},x{i+1},lower,{simp}]']*2,'    · exact ⟨l,r⟩']
    lines += ['',f'def w : Fin {k+1} → ℝ := !['+','.join(f'x{i}' for i in range(k+1))+']',
              f'theorem every_menu_lower (Q : Fin {k} → Ray) :',
              '    ∃ p ∈ Set.Icc 0 duration, ∀ i, ¬ Covers (RaySites.effective model) (Q i) p lower := by',
              '  apply RaySites.pack model _ Q','  intro T',
              '  have ord : Monotone w := by','    apply Fin.monotone_iff_le_succ.mpr; intro i; fin_cases i',
              *[f'    · change x{i}≤x{i+1}; norm_num [x{i},x{i+1}]' for i in range(k)],
              f'  have adj (i : Fin {k}) (z : Ray × Bool) : ¬ (Covers (RaySites.L model) z (w i.castSucc) lower ∧',
              '      Covers (RaySites.L model) z (w i.succ) lower) := by',
              '    fin_cases i',*[f'    · exact pair{i} z' for i in range(k)],
              '  obtain ⟨i,fail⟩ := lower_certificate _ T w ord lower adj',
              '  exact ⟨w i,⟨(by change 0≤x0; norm_num [x0] : 0≤w 0).trans (ord (Fin.zero_le i)),',
              f'    (ord (Fin.le_last i)).trans (by change x{k}≤duration; norm_num [x{k},duration])⟩,fail⟩',
              '', 'end', 'end SpectralMenus.'+module,'']
    return '\n'.join(lines)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    record('mirror_K2_reused.npz',DIGEST,3)
    for entry in CONTROLS:
        path=ROOT/(entry[0]+'.lean')
        source=generate(*entry)
        if args.check:
            if path.read_text(encoding='utf8')!=source:
                raise SystemExit(f'{path.name} differs from the dense control')
        else:
            path.write_text(source,encoding='utf8')

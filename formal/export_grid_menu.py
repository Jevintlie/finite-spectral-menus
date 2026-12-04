"""Assemble the grid minimax proof from raw eigenvalue counts and basis spans."""
import argparse
from fractions import Fraction
import json
from export_grid import DATA, LOWER_GRID, ROOT, SHA
from export_grid_prices import REQUESTS, certificate, real


def generate():
    record, prices, overhead = certificate()
    dense, = (r for r in json.loads((DATA/'sparse_grid_certificates_v1/summary.json').read_text())['rows']
              if r['artifact_sha256']==SHA)
    if dense['lower']!=record['lower'] or dense['upper']>record['upper']:
        raise ValueError('Expected compatible dense and banded bounds for the identical grid archive')
    evidence = {}
    adjusted = {}
    lines = ['import GridValue', 'import GridBases', 'import GridRates', 'import ArchiveFamily',
             '', 'namespace SpectralMenus.GridMenuLogic',
             'open ArchiveModel GridRates GridBases', 'open scoped Matrix',
             'set_option maxHeartbeats 0', 'set_option maxRecDepth 12000',
             'abbrev Preset := ArchiveModel.Preset 128 2',
             'noncomputable abbrev L := @effective 128 2 Bool M',
             f'noncomputable def lower : ℝ := {real(Fraction(record["lower"]))}',
             f'noncomputable def upper : ℝ := {real(Fraction(dense["upper"]))}',
             f'noncomputable def bandUpper : ℝ := {real(Fraction(record["upper"]))}',
             '', 'structure Raw : Prop where']
    for tag,site,side,ticks in REQUESTS:
        flag = str(bool(site)).lower()
        key = f'{tag}{site}{side}'
        total = Fraction(sum(ticks) + (2 if side == 'Hi' else 0), 2**40)
        evidence[key] = total
        adjusted[key] = total + prices[tag]*overhead[site]
        obj = f'((Pencils.pencil M.task (M.cost {flag}) p{tag})*P.val).trace'
        lines.append(f'  h{key} : '+(f'∀ P : Preset, {real(total)}≤{obj}' if side=='Lo' else
                                      f'∃ P : Preset, {obj}≤{real(total)}'))
    for tag,sites in [('Zero',[0]),('Split',[0,1]),('End',[0,1])]:
        totals = []
        for site in sites:
            key = f'{tag}{site}Lo'
            total = Fraction(sum(LOWER_GRID[site]),2**40) if tag=='Split' else evidence[key]
            totals.append(total + prices[tag]*overhead[site])
        name = f'bottom{tag}'
        lines += ['', f'noncomputable def {name} : ℝ := {real(min(totals))}',
                  f'theorem {name}_bound '+('' if tag=='Split' else '(h : Raw) ')+
                  f'(s : Bool) (P : Preset) : {name} ≤',
                  f'    ((Pencils.pencil M.task (M.cost s) p{tag})*P.val).trace+p{tag}*M.overhead s := by',
                  '  cases s']
        for site in (0,1):
            flag = str(bool(site)).lower()
            term = f'((Pencils.pencil M.task (M.cost {flag}) p{tag})*P.val).trace'
            if tag=='Split':
                v = real(Fraction(sum(LOWER_GRID[site]),2**40))
                lines += [f'  · have h := GridValue.minimum{site}.1 P',
                          f'    have num : (∑ j, GridValue.lo{site} j)={v} := by norm_num [Fin.sum_univ_two,GridValue.lo{site}]',
                          '    rw [num] at h',
                          f'    have eqp : pSplit=GridData.price := by norm_num [pSplit,GridData.price]',
                          f'    have raw : {v}≤{term} := by rw [eqp]; exact h']
            else:
                idx=0 if tag=='Zero' else site
                key=f'{tag}{idx}Lo'
                v=real(evidence[key])
                lines += [f'  · have raw : {v}≤{term} := by']
                if tag=='Zero' and site==1:
                    lines += ['      have hz : pZero=0 := by norm_num [pZero]',
                              f'      simpa only [hz,Pencils.pencil,zero_smul,add_zero] using h.h{key} P']
                else:
                    lines.append(f'      exact h.h{key} P')
            lines += [f'    exact (by norm_num [{name},p{tag},M] : {name}≤{v}+p{tag}*M.overhead {flag}).trans',
                      '      (add_le_add_right raw _)']
    basis = lambda j: f'PackedTrace.basis 128 2 u{j} u{j}Scale'
    lines += ['', 'theorem saved_menu_upper (h : Raw) : ∃ P Q : Preset,',
              f'    P.val*{basis(0)}={basis(0)} ∧ Q.val*{basis(1)}={basis(1)} ∧',
              '    ∀ x : ℝ, 0≤x → x≤2 → Covers L P x upper ∨ Covers L Q x upper := by']
    for j,who,tags in [(0,'P',['Zero','Split']),(1,'Q',['Split','End'])]:
        u=f'u{j}'
        flag=str(bool(j)).lower()
        lines.append(f'  obtain ⟨{who},fix{j},ta{j},tc0{j},tc1{j}⟩ := {u}_projector')
        for tag in tags:
            bottom=f'bottom{tag}_bound'+('' if tag=='Split' else ' h')
            simp=','.join([f'p{tag}',f'bottom{tag}','upper','M',f'{u}taskValue',f'{u}taskError',
                           f'{u}cost{j}Value',f'{u}cost{j}Error',f'{u}Scale',f'{u}Err',
                           'GridData.base','taskBound',f'cost{j}Bound'])
            lines += [f'  have {who}{tag} : Covers L {who} p{tag} upper := by',
                      f'    have hp : 0≤p{tag} := by norm_num [p{tag}]',
                      f'    apply endpoint_cover M {who} {flag} hp (upper_from_traces M {who} {flag} hp ta{j} tc{j}{j}) ({bottom})',
                      f'    norm_num [{simp}]']
    lines += ['  refine ⟨P,Q,fix0,fix1,?_⟩','  intro x hx hb; by_cases cut : x≤pSplit',
              '  · exact Or.inl (covers_between (by simpa [pZero] using hx) cut PZero PSplit)',
              '  · exact Or.inr (covers_between (le_of_not_ge cut) (by simpa [pEnd] using hb) QSplit QEnd)']
    for tag,s in [('Zero',0),('W',1),('V',0)]:
        flag=str(bool(s)).lower()
        key=f'{tag}{s}Hi'
        lines += ['', f'noncomputable def high{tag} : ℝ := {real(adjusted[key])}',
                  f'theorem competitor{tag} (h : Raw) : ∃ P, (L P).eval p{tag}≤high{tag} := by',
                  f'  apply witness_upper M (by norm_num [p{tag}]) {flag}',
                  f'  obtain ⟨P,hit⟩ := h.h{key}',
                  f'  exact ⟨P,(add_le_add_right hit _).trans (by norm_num [high{tag},p{tag},M])⟩']
    for j,(a,b) in enumerate([('Zero','W'),('W','V')]):
        ds=[f'D{j}{s}' for s in (0,1)]
        floors=[real(adjusted[f'{d}{s}Lo']) for s,d in enumerate(ds)]
        lines += ['',f'theorem pair{j} (h : Raw) (P : Preset) : ¬ (Covers L P p{a} lower ∧ Covers L P p{b} lower) := by',
                  f'  apply pair_exclusion M (by norm_num [p{a},p{b}]) (competitor{a} h) (competitor{b} h)',
                  f'    (fun s => if s then p{ds[1]} else p{ds[0]})',
                  f'    (fun s => if s then {floors[1]} else {floors[0]}) _ _ _ P',
                  f'  · intro s; cases s <;> norm_num [Set.mem_Icc,p{a},p{b},p{ds[0]},p{ds[1]}]',
                  '  · intro s U; cases s']
        for s,d in enumerate(ds):
            flag=str(bool(s)).lower()
            raw=real(evidence[f'{d}{s}Lo'])
            lines += [f'    · exact (by norm_num [M,p{d}] : {floors[s]}≤{raw}+p{d}*M.overhead {flag}).trans',
                      f'        (add_le_add_right (h.h{d}{s}Lo U) _)']
        lines += [f'  · intro s; cases s <;> norm_num [p{a},p{b},p{ds[0]},p{ds[1]},high{a},high{b},lower]']
    lines += ['', 'theorem every_menu_lower (h : Raw) (Q : Fin 2 → Preset) :',
              '    ∃ x ∈ Set.Icc (0:ℝ) 2, ∀ i, ¬ Covers L (Q i) x lower := by',
              '  let w : Fin 3 → ℝ := ![pZero,pW,pV]',
              '  have order : Monotone w := by',
              '    apply Fin.monotone_iff_le_succ.mpr; intro i; fin_cases i',
              '    · change pZero≤pW; norm_num [pZero,pW]',
              '    · change pW≤pV; norm_num [pW,pV]',
              '  have adj (i : Fin 2) (P : Preset) : ¬ (Covers L P (w i.castSucc) lower ∧ Covers L P (w i.succ) lower) := by',
              '    fin_cases i','    · exact pair0 h P','    · exact pair1 h P',
              '  obtain ⟨i,hi⟩ := lower_certificate L Q w order lower adj',
              '  exact ⟨w i,⟨(by norm_num [w,pZero] : 0≤w 0).trans (order (Fin.zero_le i)),',
              '    (order (Fin.le_last i)).trans (by change pV≤2; norm_num [pV])⟩,hi⟩',
              '', 'noncomputable def model : Family Preset := by',
              '  letI : Nonempty Preset := ⟨Classical.choose u0_projector⟩',
              '  exact family M',
              '', 'theorem minimax (h : Raw) : lower < Greedy.optimum model 2 2 ∧ Greedy.optimum model 2 2 ≤ upper := by',
              '  apply MinimaxCertificate.optimum_bounds model (by norm_num) (by norm_num [lower]) (by norm_num [upper]) (by decide)',
              '  · exact every_menu_lower h',
              '  · obtain ⟨P,Q,_,_,hits⟩ := saved_menu_upper h',
              '    refine ⟨![P,Q],?_⟩; intro x hx',
              '    rcases hits x hx.1 hx.2 with a|b',
              '    · exact ⟨0,a⟩','    · exact ⟨1,b⟩',
              '', 'end SpectralMenus.GridMenuLogic','']
    yield 'GridMenuLogic','\n'.join(lines)
    yield 'GridMenu','\n'.join(['import GridMenuLogic','import GridBounds','',
        'namespace SpectralMenus.GridMenu','open GridMenuLogic','',
        'theorem raw : Raw where',
        *[f'  h{tag}{s}{side} := GridBounds.bound{tag}{s}{side}' for tag,s,side,_ in REQUESTS],
        '', 'theorem minimax : lower < Greedy.optimum model 2 2 ∧ Greedy.optimum model 2 2 ≤ upper :=',
        '  GridMenuLogic.minimax raw',
        '', 'theorem banded_minimax : lower < Greedy.optimum model 2 2 ∧ Greedy.optimum model 2 2 ≤ bandUpper :=',
        '  ⟨minimax.1,minimax.2.trans (by norm_num [upper,bandUpper])⟩',
        '', 'theorem every_menu_lower (Q : Fin 2 → Preset) :',
        '    ∃ x ∈ Set.Icc (0:ℝ) 2, ∀ i, ¬ Covers L (Q i) x lower := GridMenuLogic.every_menu_lower raw Q',
        '', 'theorem saved_menu_upper : ∃ P Q : Preset,',
        '    P.val*PackedTrace.basis 128 2 GridBases.u0 GridBases.u0Scale=PackedTrace.basis 128 2 GridBases.u0 GridBases.u0Scale ∧',
        '    Q.val*PackedTrace.basis 128 2 GridBases.u1 GridBases.u1Scale=PackedTrace.basis 128 2 GridBases.u1 GridBases.u1Scale ∧',
        '    ∀ x : ℝ, 0≤x → x≤2 → Covers L P x upper ∨ Covers L Q x upper := GridMenuLogic.saved_menu_upper raw',
        '', 'end SpectralMenus.GridMenu',''])


if __name__ == '__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    for name,source in generate():
        path=ROOT/(name+'.lean')
        if args.check:
            if path.read_text(encoding='utf8')!=source:
                raise SystemExit(f'{name} differs from the saved grid menu')
        else:
            path.write_text(source,encoding='utf8')

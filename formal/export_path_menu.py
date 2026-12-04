"""Assemble the two-preset path certificate from proved price and trace bounds."""
import argparse
from fractions import Fraction
from export_path import ROOT, brackets, inputs


def real(x):
    return f'(({x.numerator}:ℝ)/{x.denominator})'


def generate():
    n, rank, split, base, mats, overhead, rec = inputs()
    if overhead != [Fraction(6990413257181621,144115188075855872),
                    Fraction(90183558537879,4503599627370496)]:
        raise ValueError('Unexpected archived site overheads')
    points = list(map(Fraction, rec['witness_points']))
    prices = [('Z','PathZero',points[0],[0]),('S','PathRecord',split,[0,1]),
              ('E','PathEnd',Fraction(2),[0,1]),
              ('W','PathWitnessOne',points[1],[0]),('V','PathWitnessTwo',points[2],[0])]
    for j,pair in enumerate(rec['pairs']):
        for site,p in enumerate(pair['dual_prices']):
            prices.append((f'D{j}{site}',f'PathDual{j}Site{site}',Fraction(p),[site]))
    lines = ['import PathModel','import PathBases',
             *[f'import {mod}' for _,mod,_,_ in prices if mod!='PathRecord'],
             '', 'namespace SpectralMenus.PathMenu',
             'open PathModel PathBases', 'open scoped Matrix',
             'set_option maxHeartbeats 0','set_option maxRecDepth 12000','',
             f'noncomputable def upper : ℝ := {real(Fraction(rec["upper"]))}',
             f'noncomputable def lower : ℝ := {real(Fraction(rec["lower"]))}']
    endpoints = {}
    for tag,mod,p,sites in prices:
        lines.append(f'noncomputable def p{tag} : ℝ := {real(p)}')
        for site in sites:
            flag = str(bool(site)).lower()
            vals = brackets(mats[0],mats[site+1],base,p,rank)
            terms = []
            for side,k in [('lo',0),('hi',2)]:
                v = Fraction(sum(x[k] for x in vals), base*p.denominator)+p*overhead[site]
                terms.append(v)
                lines.append(f'noncomputable def {side}{tag}{site} : ℝ := {real(v)}')
                if side=='hi' and tag not in ('Z','W','V'):
                    continue
                simp = (f'Fin.sum_univ_two,{mod}.{side}{site},PathRecord.base,{mod}.aMul,'
                        f'{mod}.price,{mod}.cMul,overhead,p{tag},{side}{tag}{site}')
                obj = f'((Pencils.pencil A (C {flag}) p{tag})*P.val).trace+p{tag}*overhead {flag}'
                lines += [f'theorem {side}{tag}{site}_bound : ' + (
                    f'∀ P : Preset, {side}{tag}{site}≤{obj} := by' if side=='lo' else
                    f'∃ P : Preset, {obj}≤{side}{tag}{site} := by'),
                    f'  have hp : p{tag}={mod}.price := by norm_num [p{tag},{mod}.price,{mod}.cMul,{mod}.aMul]',
                    f'  have v : (∑ j, {mod}.{side}{site} j)+{mod}.price*overhead {flag}={side}{tag}{site} := by norm_num [{simp}]']
                if side=='lo':
                    lines += [f'  intro P; rw [hp,←v]',
                              f'  exact add_le_add_right ({mod}.enclosure{site}.1 P) _']
                else:
                    lines += [f'  obtain ⟨P,h⟩ := {mod}.enclosure{site}.2',
                              f'  refine ⟨P,?_⟩; rw [hp,←v]; exact add_le_add_right h _']
            endpoints[tag,site] = terms
    lines.extend(['theorem zero_other (P : Preset) : loZ0 ≤ ((Pencils.pencil A (C true) pZ)*P.val).trace+pZ*overhead true := by',
                  '  have hz : pZ=0 := by norm_num [pZ]',
                  '  simpa only [hz,Pencils.pencil,zero_smul,zero_mul,add_zero] using loZ0_bound P',''])
    for tag in ['Z','S','E']:
        lo = min(endpoints[tag,s][0] for s in ([0] if tag=='Z' else [0,1]))
        lines += [f'noncomputable def bottom{tag} : ℝ := {real(lo)}',
                  f'theorem bottom{tag}_bound (t : Bool) (P : Preset) : bottom{tag} ≤ ((Pencils.pencil A (C t) p{tag})*P.val).trace+p{tag}*overhead t := by',
                  '  cases t']
        for site in [0,1]:
            ref = 'zero_other' if tag=='Z' and site else f'lo{tag}{site}_bound'
            val = f'lo{tag}{0 if tag=="Z" else site}'
            lines.append(f'  · exact (by norm_num [bottom{tag},{val}] : bottom{tag}≤{val}).trans ({ref} P)')
    return '\n'.join([*lines,*menu_proofs(),'', 'end SpectralMenus.PathMenu',''])


def menu_proofs():
    lines = ['theorem saved_menu_upper : ∃ P Q : Preset,',
              '    P.val*DyadicTrace.basis 10 u0 u0Scale=DyadicTrace.basis 10 u0 u0Scale ∧',
              '    Q.val*DyadicTrace.basis 10 u1 u1Scale=DyadicTrace.basis 10 u1 u1Scale ∧',
              '    ∀ x : ℝ, 0≤x → x≤2 → Covers effective P x upper ∨ Covers effective Q x upper := by']
    for index,who,tags in [(0,'P',['Z','S']),(1,'Q',['S','E'])]:
        u = f'u{index}'
        lines.append(f'  obtain ⟨{who},fix{index},ta{index},tc{index},_⟩ := {u}_projector')
        for tag in tags:
            lines += [f'  have {who}{tag} : Covers effective {who} p{tag} upper := by',
                      f'    apply endpoint_cover {who} false (b:=bottom{tag}) (v:=bottom{tag}+upper) (by norm_num [p{tag}]) _ bottom{tag}_bound le_rfl',
                      f'    change -(_*{who}.val).trace+p{tag}*((_*{who}.val).trace+overhead false) ≤ _',
                      f'    simp only [A,C,ta{index},tc{index}]',
                      f'    norm_num [{u}taskValue,{u}cost0Value,p{tag},overhead,bottom{tag},upper]']
    lines += ['  refine ⟨P,Q,fix0,fix1,?_⟩','  intro x hx hb; by_cases h : x≤pS',
              '  · exact Or.inl (covers_between (by simpa [pZ] using hx) h PZ PS)',
              '  · exact Or.inr (covers_between (le_of_not_ge h) (by simpa [pE] using hb) QS QE)','']
    for tag in ['Z','W','V']:
        lines.append(f'theorem competitor{tag} : ∃ P, (effective P).eval p{tag}≤hi{tag}0 := witness_upper (by norm_num [p{tag}]) false hi{tag}0_bound')
    for j,(a,b) in enumerate([('Z','W'),('W','V')]):
        lines += [f'theorem pair{j} (P : Preset) : ¬ (Covers effective P p{a} lower ∧ Covers effective P p{b} lower) := by',
                  f'  apply both_exclude competitor{a} competitor{b} _ P','  intro s U; cases s']
        for site in [0,1]:
            d = f'D{j}{site}'
            lines += [f'  · apply site_excludes _ _ (p:=p{d}) (low:=lo{d}{site})',
                      f'      (by norm_num [p{a},p{b}]) (by norm_num [p{a},p{d}]) (by norm_num [p{d},p{b}]) (lo{d}{site}_bound U)',
                      f'    norm_num [p{a},p{b},p{d},hi{a}0,hi{b}0,lower,lo{d}{site}]']
    lines += ['theorem every_menu_lower (Q : Fin 2 → Preset) :',
              '    ∃ x : ℝ, 0≤x ∧ x≤2 ∧ ∀ i, ¬ Covers effective (Q i) x lower := by',
              '  let w : Fin 3 → ℝ := ![pZ,pW,pV]',
              '  have order : Monotone w := by',
              '    apply Fin.monotone_iff_le_succ.mpr; intro i; fin_cases i',
              '    · change pZ≤pW; norm_num [pZ,pW]',
              '    · change pW≤pV; norm_num [pW,pV]',
              '  have adj (i : Fin 2) (P : Preset) : ¬ (Covers effective P (w i.castSucc) lower ∧ Covers effective P (w i.succ) lower) := by',
              '    fin_cases i','    · exact pair0 P','    · exact pair1 P',
              '  obtain ⟨j,h⟩ := lower_certificate effective Q w order lower adj',
              '  refine ⟨w j,?_,?_,h⟩',
              '  · exact (by norm_num [w,pZ] : 0≤w 0).trans (order (Fin.zero_le j))',
              '  · exact (order (Fin.le_last j)).trans (by change pV≤2; norm_num [pV])',
              ]
    return lines


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    path = ROOT / 'PathMenu.lean'
    source = generate()
    if args.check:
        if path.read_text(encoding='utf8') != source:
            raise SystemExit('PathMenu.lean differs from the saved menu data')
    else:
        path.write_text(source, encoding='utf8')

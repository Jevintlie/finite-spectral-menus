"""Replay the other prices in the saved 1,024-row path menu certificate."""
import argparse
from fractions import Fraction
from export_path import ROOT, SHA, inputs, emit_site


def generate():
    n, r, split, base, mats, _, record = inputs()
    ws = list(map(Fraction, record['witness_points']))
    prices = [('PathZero', ws[0], [0]), ('PathEnd', Fraction(2), [0, 1]),
              ('PathWitnessOne', ws[1], [0]), ('PathWitnessTwo', ws[2], [0])]
    if ws[0] != 0 or not ws[0] < ws[1] < split < ws[2] < 2:
        raise ValueError('Unexpected witness or segment order')
    for j, pair in enumerate(record['pairs']):
        if list(map(Fraction, [pair['left'], pair['right']])) != ws[j:j+2]:
            raise ValueError('Unexpected witness pair')
        for site, price in enumerate(pair['dual_prices']):
            prices.append((f'PathDual{j}Site{site}', Fraction(price), [site]))
    for name, p, sites in prices:
        lines = ['import PathRecord', '', f'namespace SpectralMenus.{name}',
                 'open SturmCheck PivotBox', 'open PathRecord (task cost0 cost1 base)',
                 'open scoped Matrix', '', '-- Archive SHA-256 '+SHA,
                 'set_option maxRecDepth 12000', 'set_option maxHeartbeats 0',
                 f'def aMul : Int := {p.denominator}', f'def cMul : Int := {p.numerator}',
                 'noncomputable def price : ℝ := (cMul:ℝ)/aMul','']
        for site in sites:
            vals = emit_site(lines, site, mats[0], mats[site+1], base, p, n, r)
            for kind,k in [('lo',0),('hi',2)]:
                num = sum(row[k] for row in vals)
                total = Fraction(num,base*p.denominator)
                lines += [f'noncomputable def {kind}Sum{site} : ℝ := ({total.numerator}:ℝ)/{total.denominator}',
                          f'theorem {kind}_sum{site} : ∑ j, {kind}{site} j={kind}Sum{site} := by',
                          f'  norm_num [Fin.sum_univ_two,{kind}{site},{kind}Sum{site},PathRecord.base,aMul]']
        yield name, '\n'.join([*lines,'',f'end SpectralMenus.{name}',''])


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    for name, source in generate():
        path = ROOT / (name + '.lean')
        if args.check:
            if path.read_text(encoding='utf8') != source:
                raise SystemExit(f'{name} differs from the archived input')
        else:
            path.write_text(source, encoding='utf8')

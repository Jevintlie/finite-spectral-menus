"""Bind the two dictionary screens and the paired analytic timings to the TeX tables."""
import argparse
from collections import defaultdict
from fractions import Fraction
import json
import re

from export_mirror import DATA, ROOT


SCALE = 2**100
TABLES = DATA.parent / 'manuscript/tables'


def units(x):
    amount = Fraction(x) * SCALE
    if amount.denominator != 1 or amount < 0:
        raise ValueError(f'Unrepresentable measurement {x}')
    return str(amount.numerator)


def printed(s, places):
    if not re.fullmatch(rf'\d+\.\d{{{places}}}', s):
        raise ValueError(f'Invalid table entry {s}')
    return s.replace('.', '').lstrip('0') or '0'


def table(name):
    rows = []
    for line in (TABLES / name).read_text().splitlines():
        if '&' in line and line.rstrip().endswith(r'\\') and '$K$' not in line:
            rows.append([x.strip() for x in line.rstrip()[:-2].split('&')])
    return rows


def flag(b):
    if type(b) is not bool:
        raise ValueError('Invalid Boolean flag')
    return str(b).lower()


def generate():
    text = ['import Std', '', 'namespace SpectralMenus.DictionaryStats',
            f'def scale : Nat := {SCALE}', '',
            'def distance (a b : Nat) := max a b-min a b',
            'abbrev rounds (units digits display : Nat) :=',
            '  2*units*digits+scale > 2*display*scale ∧ 2*units*digits < (2*display+1)*scale',
            'structure Stage where', '  loss : Nat', '  seconds : Nat', '  met : Bool',
            'structure Run where', '  stages : List Stage', '  upper : Nat',
            '  met : Bool', '  displayed : Nat',
            'structure Screen where', '  loss : Nat', '  target : Nat', '  lower : Nat',
            '  upper : Nat', '  seconds : Nat', '  displayed : Nat', '  uniform : Run', '  adaptive : Run',
            'def stagesOK (target last : Nat) : List Stage → Bool',
            '  | [] => true',
            '  | s::rest => decide (last≤s.seconds) && (s.met == decide (s.loss≤target)) &&',
            '      (!s.met || rest.isEmpty) && stagesOK target s.seconds rest',
            'def runOK (target lower : Nat) (r : Run) :=',
            '  match r.stages.getLast? with',
            '  | none => false',
            '  | some last => stagesOK target 0 r.stages && (r.met == decide (r.upper≤target)) &&',
            '      decide (rounds last.seconds 1000 r.displayed) &&',
            '      (!r.met || decide (lower≤r.upper ∧ 10000000*r.upper < 10000000*lower+194*scale))',
            'def screenOK (s : Screen) :=',
            '  decide (s.lower≤s.upper ∧ s.upper≤s.target ∧ rounds s.seconds 1000 s.displayed ∧',
            '    distance (100000*s.target) (100000*s.loss+scale)*2^52 < 100000*scale) &&',
            '  runOK s.target s.lower s.uniform && runOK s.target s.lower s.adaptive', '']
    rows = defaultdict(list)
    for line in (DATA / 'dictionary_comparison_v2/runs.jsonl').read_text().splitlines():
        row = json.loads(line)
        rows[row['case'], row['K']].append(row)
    refs = {r['artifact']: r for r in json.loads((DATA / 'dictionary_certificates_v1/summary.json')
                                                  .read_text())['rows']}
    screens = []
    for label, k, reuse, uniform, uf, adaptive, af in table('dictionary.tex'):
        case = {'Mirror': 'mirror', 'Collision': 'commuting_collision'}.get(
            label, label.replace(r'\,', '_') + '_seed5200')
        group = rows.pop((case, int(k)))
        ref = refs.pop(f'{case}_K{k}_reused.npz')
        origin, = (r for r in group if r['method'] == 'reused')
        target = origin['target']
        if any(r['target'] != target for r in group):
            raise ValueError('Inconsistent target')
        runs = []
        for method, seconds, reached in [('uniform', uniform, uf), ('adaptive', adaptive, af)]:
            items = [r for r in group if r['method'] == method]
            final = items.pop()
            if final['stage'] != 'final_verification' or reached != ('Yes' if final['target_met'] else 'No'):
                raise ValueError('Table flag differs from the verified stopping result')
            stages = ', '.join('⟨' + ','.join([units(r['loss']),units(r['cumulative_seconds']),
                                               flag(r['target_met'])]) + '⟩' for r in items)
            runs.append('⟨[' + stages + '],' + ','.join([units(final['verified_upper']),
                       flag(final['target_met']),printed(seconds, 3)]) + '⟩')
        name = case.replace('_','') + 'K' + k
        vals = [units(origin['loss']), units(target), units(ref['lower']), units(origin['verified_upper']),
                units(origin['seconds']), printed(reuse, 3), *runs]
        text.append('def ' + name + ' : Screen := ⟨' + ','.join(vals) + '⟩')
        screens.append(name)
    if refs or rows or len(screens) != 10:
        raise ValueError('Table and archived case sets differ')
    text += ['def screens : List Screen := [' + ','.join(screens) + ']',
             'theorem dictionary_checks : screens.all screenOK=true := by decide',
             'theorem counts : screens.length=10 ∧ (screens.filter (·.uniform.met)).length=1 ∧',
             '    (screens.filter (·.adaptive.met)).length=6 := by decide',
             'def median (a b c : Nat) := a+b+c-min a (min b c)-max a (max b c)', '']
    rows = {(r['K'], r['repeat'], r['method']):r for r in
            json.loads((DATA / 'special_case_comparison.json').read_text())['rows']}
    for k, a, b in table('special.tex'):
        runs = [[rows.pop((int(k), i, m)) for i in range(3)] for m in ('analytic','reused')]
        for m, run, display in zip(('analytic','reuse'), runs, (a,b)):
            values = ' '.join(units(r['seconds']) for r in run)
            text.append(f'theorem {m}_median_K{k} : rounds (median {values}) 10000 {printed(display,4)} := by decide')
        for i, (x,y) in enumerate(zip(*runs)):
            text.append(f'theorem loss_K{k}_repeat{i} : 200000*distance {units(x["loss"])} {units(y["loss"])} < scale := by decide')
    if rows:
        raise ValueError('Unmatched analytic comparison measurements')
    return '\n'.join([*text, '', 'end SpectralMenus.DictionaryStats',''])


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    source = generate()
    out = ROOT / 'DictionaryStats.lean'
    if args.check:
        if out.read_text(encoding='utf8') != source:
            raise SystemExit('Archived dictionary or analytic timings differ')
    else:
        out.write_text(source, encoding='utf8')

"""Translate the six current v9 certificate summaries to exact dyadic integers.
Run with --check to detect drift between the tracked Lean input and v9 data.
"""
import argparse
import hashlib
import json
from pathlib import Path
from fractions import Fraction

ROOT = Path(__file__).resolve().parent
GROUPS = ('certificates_v2', 'dictionary_certificates_v1', 'warm_certificates_v1',
          'sparse_path_certificates_v1', 'sparse_grid_certificates_v1', 'banded_certificates_v2')


def generate():
    lines = ['import Std', '', 'namespace SpectralMenus.Recorded', '',
             '-- Integers in each row use one common positive dyadic denominator.',
             'structure Row where', '  scale : Int', '  lower : Int', '  upper : Int',
             '  segments : List (Int × Int × Int)', '  points : List Int',
             '  pairs : List (Int × Int × List Int × List Int)', '',
             'def valid (r : Row) : Bool :=', '  let k := r.segments.length',
             '  let domainEnd := r.segments.getLast?.map (fun s => s.2.1)',
             '  0 < r.scale && 0 < k && r.lower ≤ r.upper &&',
             '  (r.upper-r.lower)*100000000 < 1010*r.scale &&',
             '  r.segments.head?.any (fun s => s.1 == 0) &&',
             '  r.segments.all (fun (a,b,u) => a ≤ b && u ≤ r.upper) &&',
             '  (r.segments.zip r.segments.tail).all (fun (s,t) => s.2.1 == t.1) &&',
             '  r.points.length == k+1 && r.pairs.length == k &&',
             '  r.points.all (fun p => 0 ≤ p && domainEnd.any (fun b => p ≤ b)) &&',
             '  (r.pairs.zip (r.points.zip r.points.tail)).all (fun ((a,b,prices,bounds),(x,y)) =>',
             '    a == x && b == y && a < b && !prices.isEmpty && prices.length == bounds.length &&',
             '    prices.all (fun p => a ≤ p && p ≤ b) && bounds.all (fun l => r.lower < l))', '']
    dense = []
    for group in GROUPS:
        path = ROOT.parent / 'algorithmic_extension/results' / group / 'summary.json'
        raw = path.read_bytes()
        lines.append('-- ' + group + '/summary.json SHA-256 ' + hashlib.sha256(raw).hexdigest())
        for i, r in enumerate(json.loads(raw)['rows']):
            assert r['status'] == 'PASS_OUTWARD_BOUNDS'
            segments = [(s['left'], s['right'], s['upper']) for s in r['upper_segments']]
            pairs = [(p['left'], p['right'], p['dual_prices'], p['site_lower_bounds']) for p in r['pairs']]
            fields = [r['lower'], r['upper'], segments, r['witness_points'], pairs]
            def numbers(obj):
                if isinstance(obj, (list, tuple)):
                    for elt in obj:
                        yield from numbers(elt)
                else:
                    yield Fraction(obj)
            scale = max(x.denominator for x in numbers(fields))
            def literal(obj):
                if isinstance(obj, (list, tuple)):
                    left, right = ('[', ']') if isinstance(obj, list) else ('(', ')')
                    return left + ', '.join(map(literal, obj)) + right
                n = Fraction(obj)*scale
                assert n.denominator == 1
                return str(n.numerator)
            name = f'{group}_{i}'
            if group in ('certificates_v2', 'dictionary_certificates_v1', 'warm_certificates_v1'):
                dense.append(name)
            lines.extend(['-- ' + r['artifact'] + ' SHA-256 ' + r['artifact_sha256'],
                          f'def {name} : Row := ⟨{scale}, ' + ', '.join(map(literal, fields)) + '⟩',
                          f'theorem {name}_valid : valid {name} = true := by decide', ''])
    lines.extend(['def dense : List Row := [' + ', '.join(dense) + ']',
                  'theorem dense_count : dense.length = 54 := by decide',
                  'theorem dense_above_target : (dense.filter (fun r =>',
                  '    (r.upper-r.lower)*100000 > r.scale)).length = 32 := by decide',
                  'theorem dense_width_upper : dense.all (fun r =>',
                  '    (r.upper-r.lower)*100000000000 ≤ 1000001*r.scale) = true := by decide',
                  '-- Exact maximum of upper minus lower, with a witness attaining it.',
                  'theorem dense_max_width :',
                  '    dense.all (fun r => (r.upper-r.lower)*18014398509481984 ≤ 180143985095*r.scale) = true ∧',
                  '    dense.any (fun r => (r.upper-r.lower)*18014398509481984 = 180143985095*r.scale) = true := by decide', ''])
    return '\n'.join(lines) + 'end SpectralMenus.Recorded\n'


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    target = ROOT / 'Recorded.lean'
    output = generate()
    if args.check:
        if target.read_text(encoding='utf8') != output:
            raise SystemExit('Recorded.lean differs from the certificate summaries')
    else:
        target.write_text(output, encoding='utf8')

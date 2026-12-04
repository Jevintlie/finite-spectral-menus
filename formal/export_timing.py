"""Bind the dense timing comparisons to the original binary64 run records."""
import argparse
from fractions import Fraction
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent
RESULTS = ROOT.parent / 'algorithmic_extension' / 'results'
SHAPES = [(8, 1, 1), (16, 4, 3), (32, 8, 6), (64, 4, 3), (64, 16, 3)]
STUDIES = [
    ('confirmation_v1', 'b9c7b1bb0d4feb41c5f9ac2be8c351bd6400107aa25c808c1a36648f1876095f',
     [5100, 5101], [('brent', (2112, 2810, 5934))]),
    ('warm_confirmation_v1', '9c40a948055dbe1cf2ca96a97fdbd2111c76779b3d0a32fd8f388d6e6e450873',
     [5400, 5401], [('warm_brent', (1375, 1630, 2033)), ('hybrid_brent', (1255, 1367, 1866))]),
    ('reuse_ablation_v1', '772e3000e2c70d37c5fec58c255c16db9e98c2c80b398e617c35131d59abde71',
     [5500], [('plain', (2756, 4220, 7378))])]


def generate():
    lines = ['import TimeRatio', '', 'namespace SpectralMenus.Timing',
             'set_option maxRecDepth 16000', 'set_option maxHeartbeats 0', '']
    for study, digest, seeds, refs in STUDIES:
        path = RESULTS / study / 'runs.jsonl'
        if hashlib.sha256(path.read_bytes()).hexdigest() != digest:
            raise ValueError(f'Unexpected digest for {study}')
        runs = [json.loads(s) for s in path.read_text().splitlines()]
        cases = [f'n{n}_r{r}_s{s}_seed{z}' for n, r, s in SHAPES for z in seeds]
        keys = {(case, k, method, rep) for case in ['mirror', *cases] for k in (2, 4)
                for method in ['reused', *(ref for ref, _ in refs)] for rep in range(3)}
        index = {(x['case'], x['K'], x['method'], x['repeat']): x for x in runs}
        if len(runs) != len(keys) or index.keys() != keys:
            raise ValueError(f'Incomplete or repeated cell in {study}')
        if any(x['status'] != 'PASS_EXECUTION' or not x['seconds'] > 0 for x in runs):
            raise ValueError(f'Unexpected execution status in {study}')
        scale = max(Fraction(x['seconds']).denominator for x in runs)
        lines += [f'-- {study}/runs.jsonl SHA-256 {digest}',
                  f'-- One tick is 1/{scale} seconds. Order within a triple follows repeat 0,1,2.']
        for ref, (minimum, med, maximum) in refs:
            cells = []
            for case in cases:
                for k in (2, 4):
                    triple = [Fraction(index[case,k,method,i]['seconds'])*scale
                              for method in (ref, 'reused') for i in range(3)]
                    if any(t.denominator != 1 for t in triple):
                        raise ValueError('Inexact time conversion')
                    name = f'{ref}_{case}_K{k}'
                    cells.append(name)
                    lines.append(f'def {name} := ratio ' + ' '.join(map(str, triple)))
            lines.append(f'def {ref}Cells : List SampleRatio := [' + ', '.join(cells) + ']')
            xs = f'{ref}Cells'
            lines += [f'theorem {ref}_count : {xs}.length={len(cells)} := by decide',
                      f'theorem {ref}_minimum : rounds ((ordered {xs}).getD 0 (0,1)) {minimum}=true := by decide',
                      f'theorem {ref}_median : rounds (median {xs}) {med}=true := by decide',
                      f'theorem {ref}_maximum : rounds ((ordered {xs}).getD ({xs}.length-1) (0,1)) {maximum}=true := by decide',
                      f'theorem {ref}_all_faster : {xs}.all (fun x => decide (0<x.2 ∧ x.2<x.1))=true := by decide', '']
    return '\n'.join([*lines, 'end SpectralMenus.Timing', ''])


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    path = ROOT / 'Timing.lean'
    source = generate()
    if args.check:
        if path.read_text(encoding='utf8') != source:
            raise SystemExit('Timing.lean differs from the archived run export')
    else:
        path.write_text(source, encoding='utf8')

"""Replay a live banded branch through binary64 and directed Decimal pivot histories."""
from fractions import Fraction
from math import gcd
from pathlib import Path
import subprocess
import tempfile
from unittest.mock import patch

import numpy as np
from scipy.sparse import csr_matrix

from check_dense_broadcast import ROOT, scalar_box, scalar_word
from replay_control_history import observe
import banded_verifier as band


def program():
    a = csr_matrix([[2., .25, -.125], [.25, 1., -.5], [-.125, -.5, 3.]])
    c = csr_matrix([[1., -.25, .125], [-.25, 2., .125], [.125, .125, 1.]])
    p, d, r = .5, .25, 2
    verifier = band.BandedVerifier(a, [c], [d], r, 2.)
    n, w = verifier.n, verifier.width
    shifts, intervals = {}, []
    binary_count, tree_sum = verifier.count, band.tree_sum

    def capture_count(price, site, cut):
        cut = Fraction(cut)
        hist = observe(binary_count, cut, w, n, price=price, site=site)
        shifts[cut] = hist
        return hist[1]

    def capture_sum(boxes):
        intervals.extend(zip(*boxes, strict=True))
        return tree_sum(boxes)

    with patch.object(verifier, 'count', capture_count), patch.object(band, 'tree_sum', capture_sum):
        out = verifier.branch(p, 0)
    if len(intervals) != r or out != band.BandedVerifier(a, [c], [d], r, 2.).branch(p, 0):
        raise ValueError('Instrumented branch differs from its ordinary return')
    lines = ['import BandBranchAudit', 'open SpectralMenus Binary64 SoftwareInterval BandBranchAudit',
             'namespace WorkingBandBranch', 'set_option maxRecDepth 65536', 'set_option maxHeartbeats 0',
             'set_option exponentiation.threshold 8192']
    for label, matrix in [('a', verifier.ab), ('c', verifier.cb[0])]:
        words = ','.join(str(scalar_word(x)) for x in np.ravel(matrix))
        lines.extend([f'def {label}Data : Array Nat := #[{words}]',
                      f'def {label} (gap j : Nat) := {label}Data[gap*{n}+j]!'])
    lines.append(f'def brackets : Fin {r} → Box := !['+','.join(map(scalar_box,intervals))+']')
    denominator = 1 << 2148
    for method in ('binary', 'decimal'):
        ends = [[], []]
        for j, bracket in enumerate(intervals):
            for side, cut in enumerate(map(Fraction, bracket)):
                hist = shifts[cut] if method == 'binary' else observe(verifier.count_decimal, cut, w, n, price=p)
                scale, count, cells = hist
                if count != shifts[cut][1]:
                    raise ValueError('Binary and decimal pivot counts disagree')
                factor = scale // gcd(scale, denominator)
                multiplier = denominator*factor // scale
                name = f'{method}R{j}S{side}'
                # Store only observed states, using the indexing of PackedBand.cell.
                lines.append(f'def {name} : Nat → Nat → Nat → BandCheck.Bounds')
                lines.extend(f'  | {i},{g},{k} => ⟨({lo*multiplier}),({hi*multiplier})⟩'
                             for i,g,k,lo,hi in cells)
                lines.append('  | _,_,_ => ⟨0,0⟩')
                ends[side].append(f'⟨{factor},{name}⟩')
        low, high = (','.join(end) for end in ends)
        lines += [f'def {method}Trace : Trace {r} := ⟨brackets,![{low}],![{high}],{scalar_box(out)}⟩',
                  f'theorem {method}OK : accepts {n} {w} {scalar_word(p)} {scalar_word(d)} a c {method}Trace=true := by decide']
    lines += [f'def bad : Trace {r} := {{binaryTrace with low := binaryTrace.high}}',
              f'#guard !(accepts {n} {w} {scalar_word(p)} {scalar_word(d)} a c bad)',
              f'noncomputable def H := Pencils.pencil (PackedBand.matrix {n} {w} (entries a) RoundedOps.scale)',
              f'  (PackedBand.matrix {n} {w} (entries c) RoundedOps.scale) (value {scalar_word(p)})',
              f'noncomputable def offset := value {scalar_word(p)} * value {scalar_word(d)}']
    for method in ('binary','decimal'):
        lines += [f'theorem {method}Bound : (∀ P : ArchiveModel.Preset {n} {r},value {method}Trace.result.lo≤(H*P.val).trace+offset) ∧',
                  f'    (∃ P : ArchiveModel.Preset {n} {r},(H*P.val).trace+offset≤value {method}Trace.result.hi) :=',
                  f'  BandBranchAudit.sound (by decide : {r}≤{n}) _ _ _ _ _ {method}OK',
                  f'#print axioms {method}Bound']
    return '\n'.join([*lines,'end WorkingBandBranch',''])


if __name__ == '__main__':
    subprocess.run(['lake','build','BandBranchAudit'],cwd=ROOT,check=True)
    with tempfile.TemporaryDirectory() as folder:
        path = Path(folder)/'Execution.lean'
        path.write_text(program(),encoding='utf8')
        subprocess.run(['lake','env','lean','-s','65536','-j','1',str(path)],cwd=ROOT,check=True)
    print('Kernel-checked a banded branch at nonzero price with four binary and four decimal shift histories.')

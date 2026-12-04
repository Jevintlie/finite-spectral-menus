"""Replay both ends of each selected eigenvalue bracket from a live sparse branch."""
from pathlib import Path
import subprocess
import sys
import tempfile
from unittest.mock import patch

from scipy.sparse import diags

from check_dense_broadcast import ROOT, scalar_box, scalar_word
import tridiagonal_verifier as tri


def capture(verifier, price, site):
    histories = {}
    intervals = []
    count = verifier.count
    subtract = tri.scalar_sub
    summation = tri.sum_interval

    def record_count(p, s, shift):
        pivots = {}

        def record_sub(a, b):
            result = subtract(a, b)
            frame = sys._getframe(1)
            if frame.f_code is count.__func__.__code__:
                # Row zero subtracts the shift once. On later rows the
                # subtraction of the quotient overwrites that temporary.
                pivots[frame.f_locals['i']] = result
            return result

        with patch.object(tri, 'scalar_sub', record_sub):
            negative = count(p, s, shift)
        values = [pivots[i] for i in range(verifier.n)]
        if negative != sum(hi < 0 for _, hi in values):
            raise ValueError('Count differs from final pivot signs')
        histories[scalar_word(shift)] = values
        return negative

    def record_sum(boxes):
        intervals.extend(zip(*boxes, strict=True))
        return summation(boxes)

    with patch.object(verifier, 'count', record_count), patch.object(tri, 'sum_interval', record_sum):
        result = verifier.branch(price, site)
    if len(intervals) != verifier.rank:
        raise ValueError('Incomplete eigenvalue brackets')
    return intervals, histories, result


def array(values):
    return '#[' + ','.join(values) + ']'


def program():
    task = diags(([0.25, -0.5], [2., 1., 3.], [0.25, -0.5]), [-1, 0, 1])
    cost = diags(([-0.25, 0.125], [1., 2., 1.], [-0.25, 0.125]), [-1, 0, 1])
    price, overhead, rank = 0.5, 0.25, 2
    verifier = tri.TridiagonalVerifier(task, [cost], [overhead], rank, 2.)
    bands = verifier.diagonals(price, 0)
    brackets, histories, result = capture(verifier, price, 0)
    fresh = tri.TridiagonalVerifier(task, [cost], [overhead], rank, 2.)
    if result != fresh.branch(price, 0):
        raise ValueError('Instrumentation changed the branch return')

    def words(rows):
        return array(array(str(scalar_word(x)) for x in row) for row in rows)

    def boxes(rows):
        return array(array(map(scalar_box, row)) for row in rows)

    n = verifier.n
    lines = ['import SturmExecution', 'open SpectralMenus Binary64 SoftwareInterval TriBranchAudit',
             'namespace WorkingTriBranch', 'set_option maxRecDepth 65536', 'set_option maxHeartbeats 0',
             'set_option exponentiation.threshold 4096', 'local instance : Inhabited Box := ⟨point 0⟩']
    for name, rows in [('task', (verifier.ad, verifier.ae)), ('cost', (verifier.cd[0], verifier.ce[0]))]:
        lines.append(f'def {name}Rows : Array (Array Nat) := {words(rows)}')
        lines.append(f'def {name} (k j : Nat) := ({name}Rows[k]!)[j]!')
    for name, rows in [('bands', [list(zip(*row, strict=True)) for row in bands]),
                       ('low', [histories[scalar_word(lo)] for lo, _ in brackets]),
                       ('high', [histories[scalar_word(hi)] for _, hi in brackets])]:
        lines.append(f'def {name}Rows : Array (Array Box) := {boxes(rows)}')
    lines += [f'def intervals : Array Box := {array(map(scalar_box, brackets))}',
              f'def t : Trace {rank} := ⟨fun k j => (bandsRows[k]!)[j]!, fun j => intervals[j.val]!,',
              f'  fun j i => (lowRows[j.val]!)[i]!,fun j i => (highRows[j.val]!)[i]!,{scalar_box(result)}⟩',
              f'def check (trace : Trace {rank}) := accepts {n} {scalar_word(price)} {scalar_word(overhead)} task cost trace',
              'theorem checked : check t=true := by decide',
              f'noncomputable def H := Pencils.pencil (BandObjective.matrix (n:={n}) 1 (fun k j => value (task k j)))',
              f'  (BandObjective.matrix 1 (fun k j => value (cost k j))) (value {scalar_word(price)})',
              f'noncomputable def offset := value {scalar_word(price)} * value {scalar_word(overhead)}',
              f'theorem physical : (∀ P : ArchiveModel.Preset {n} {rank}, value t.result.lo ≤ (H*P.val).trace+offset) ∧',
              f'    (∃ P : ArchiveModel.Preset {n} {rank}, (H*P.val).trace+offset ≤ value t.result.hi) :=',
              f'  TriBranchAudit.sound (by decide : {rank}≤{n}) _ _ _ _ t checked',
              'def badPivot : Trace 2 := { t with lowPivot := fun _ _ => point 0 }',
              'def badSum : Trace 2 := { t with result := point 0 }',
              'def badOrder : Trace 2 := { t with',
              '  bracket := fun j => t.bracket (1-j)',
              '  lowPivot := fun j => t.lowPivot (1-j)',
              '  highPivot := fun j => t.highPivot (1-j) }',
              '#guard !(check badPivot) && !(check badSum) && !(check badOrder)',
              '#print axioms physical']
    for j, bracket in enumerate(brackets):
        for side, cut in zip(('low','high'),bracket,strict=True):
            history = histories[scalar_word(cut)]
            count = sum(hi < 0 for _,hi in history)
            evidence = '.1' if side == 'low' else '.2'
            lines += [f'theorem {side}Run{j} : VerifierSturm.run (t.bands 0) (t.bands 1) {scalar_word(cut)} {n}',
                      f'    = some ({scalar_box(history[-1])},{count}) := by',
                      f'  have h := (SturmExecution.branch_runs {n} {scalar_word(price)} {scalar_word(overhead)}',
                      f'    task cost t checked {j}){evidence}',
                      '  exact h.trans (by decide)']
    lines.append('end WorkingTriBranch')
    return '\n'.join(lines)+'\n'


if __name__ == '__main__':
    subprocess.run(['lake', 'build', 'SturmExecution'], cwd=ROOT, check=True)
    with tempfile.TemporaryDirectory() as folder:
        path = Path(folder)/'Execution.lean'
        path.write_text(program(), encoding='utf8')
        subprocess.run(['lake', 'env', 'lean', '-s', '65536', '-j', '1', str(path)], cwd=ROOT, check=True)
    print('Checked a rank-two tridiagonal branch, four shift histories, and three corruptions.')

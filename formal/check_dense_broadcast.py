"""Check the dense verifier's live matrix outputs against the extracted Lean code."""
from contextlib import ExitStack
from pathlib import Path
import subprocess
import sys
import tempfile
from unittest.mock import patch

import numpy as np

from export_mirror import DATA, ROOT

sys.path.insert(0, str(ROOT.parent / 'algorithmic_extension'))
import interval_verifier as iv


def lean_words(array):
    words = np.asarray(array, dtype='<f8').ravel(order='C').view('<u8')
    return '#[' + ','.join(str(int(w)) for w in words) + ']'


def capture_frame(verifier, basis, price, method, site):
    captured = {name: [] for name in ('matmul', 'sub', 'matrix', 'eigh')}
    scalar = {name: [] for name in ('mul', 'norm_symmetric_upper', 'divide_positive', 'sum_interval')}
    method_code = (iv.IntervalVerifier.branch if method == 'site' else iv.IntervalVerifier.objective).__code__

    def observe(name, original):
        def wrapper(*args):
            result = original(*args)
            if name in scalar:
                if sys._getframe(1).f_code is method_code:
                    scalar[name].append(result)
            elif name != 'sub' or np.ndim(result[0]) == 2:
                captured[name].append(result)
            return result
        return wrapper

    with ExitStack() as patches:
        calls = [(iv, name) for name in ('matmul', 'sub', *scalar)] + [(verifier, 'matrix'), (np.linalg, 'eigh')]
        for owner, name in calls:
            patches.enter_context(patch.object(owner, name, observe(name, getattr(owner, name))))
        if method == 'site':
            result = iv.IntervalVerifier.branch(verifier, price, site)
        else:
            result = iv.IntervalVerifier.objective(verifier, basis, price, site)
    return captured, scalar, result


def scalar_word(value):
    return int(np.float64(value).view(np.uint64))


def scalar_box(pair):
    return f'⟨{scalar_word(pair[0])}, {scalar_word(pair[1])}⟩'


def frame_trace(lines, checks, verifier, basis, price, method, site=0, *, prove_call=True):
    captured, scalar, result = capture_frame(verifier, basis, price, method, site)
    gram, applied, compressed = captured['matmul']
    pencil, = captured['matrix']
    if method == 'site':
        (eigen, basis), = captured['eigh']
        defect, residual = captured['sub']
    else:
        defect, = captured['sub']
        eigen = np.zeros(basis.shape[1])
    ambient, rank = basis.shape
    lines += [f'def {method}BasisWords : Array Nat := {lean_words(basis)}',
              f'def {method}Basis (i j : Nat) := {method}BasisWords[i*{rank}+j]!',
              f'def {method}EigenWords : Array Nat := {lean_words(eigen)}',
              f'def {method}Eigen (i : Nat) := {method}EigenWords[i]!']
    arrays = dict(Gram=gram, Applied=applied, Compressed=compressed, Defect=defect, Pencil=pencil)
    if method == 'site':
        arrays['Residual'] = residual
    for suffix, (lo, hi) in arrays.items():
        lines.append(f'def {method}{suffix}Out := boxes {lo.shape[1]} {lean_words(lo)} {lean_words(hi)}')
    check = f'MatrixExpr.check {ambient} {rank} {method}Basis {method}PencilOut {method}Eigen'
    gram_trace = f'⟨(), (), {method}GramOut⟩'
    compressed_trace = f'⟨(), ⟨(), (), {method}AppliedOut⟩, {method}CompressedOut⟩'
    expressions = [('Defect', f'⟨{gram_trace}, (), {method}DefectOut⟩'),
                   ('Compressed', compressed_trace)]
    if method == 'site':
        expressions.append(('Residual', f'⟨{compressed_trace}, (), siteResidualOut⟩'))
    for suffix, trace in expressions:
        checks += [f'  unless {check} {method}{suffix} {trace} do',
                   f'    throw (IO.userError "{method}{suffix} rejected the live trace")']
    bad_gram = '⟨(), (), fun _ _ => point 0⟩'
    checks += [f'  if {check} {method}Defect ⟨{bad_gram}, (), {method}DefectOut⟩ then',
               f'    throw (IO.userError "{method}Defect accepted a corrupted Gram product")']
    if method == 'site':
        eta, rho = scalar['norm_symmetric_upper']
        delta, = scalar['divide_positive']
        _, error, _ = scalar['mul']
        center, = scalar['sum_interval']
        fields = dict(price=price, overhead=verifier.d[site], rank=verifier.rank,
                      eta=eta, rho=rho, weight=np.abs(eigen).max(), delta=delta[1])
        lines.append('def siteFields : VerifierExpressions.WordField → Nat')
        lines.extend(f'  | .{field} => {scalar_word(value)}' for field,value in fields.items())
        lines += ['  | _ => 0','def siteReturn : DenseSiteAudit.Trace := {',
                  '  words := siteFields, pencil := sitePencilOut,',
                  f'  gram := {expressions[0][1]}, residual := {expressions[2][1]},',
                  f'  delta := {scalar_box(delta)}, error := {scalar_box(error)},',
                  f'  center := {scalar_box(center)}, radius := {scalar_box((-error[1],error[1]))},',
                  f'  result := {scalar_box(result)} }}']
        if not prove_call:
            return result
        for label, mat in [('Task', verifier.a), ('Cost', verifier.c[site])]:
            lines += [f'def site{label}Data : Array Nat := {lean_words(mat)}',
                      f'def site{label} (i j : Nat) := site{label}Data[i*{ambient}+j]!']
        audit = f'DenseSiteAudit.accepts {ambient-1} {verifier.rank} siteTask siteCost siteBasis siteEigen'
        lines.append(f'example : {audit} siteReturn=true := by decide')
        checks += [f'  unless {audit} siteReturn do',
                   '    throw (IO.userError "full branch return rejected")',
                   f'  if {audit} {{siteReturn with result := point 0}} then',
                   '    throw (IO.userError "corrupt final branch return accepted")']
    else:
        eta, norm = scalar['norm_symmetric_upper']
        _, error, _ = scalar['mul']
        center, = scalar['sum_interval']
        fields = dict(price=price, overhead=verifier.d[site], rank=rank, eta=eta, norm=norm)
        lines.append('def presetFields : VerifierExpressions.WordField → Nat')
        lines.extend(f'  | .{field} => {scalar_word(value)}' for field,value in fields.items())
        lines += ['  | _ => 0', 'def savedFrame : DensePresetAudit.Frame := {',
                  f'  eta := {scalar_word(eta)}, defect := {expressions[0][1]} }}',
                  'def savedReturn : DensePresetAudit.Trace := {',
                  f'  words := presetFields, pencil := presetPencilOut, compressed := {compressed_trace},',
                  f'  center := {scalar_box(center)}, error := {scalar_box(error)},',
                  f'  radius := {scalar_box((-error[1],error[1]))}, result := {scalar_box(result)} }}']
        if not prove_call:
            return result
        audit = f'DensePresetAudit.accepts {ambient} {rank} siteTask siteCost presetBasis savedFrame'
        lines += [f'example : DensePresetAudit.acceptsFrame {ambient} {rank} presetBasis savedFrame=true := by decide',
                  f'example : {audit} savedReturn=true := by decide']
        checks += [f'  unless DensePresetAudit.acceptsFrame {ambient} {rank} presetBasis savedFrame do',
                   '    throw (IO.userError "saved frame rejected")', f'  unless {audit} savedReturn do',
                   '    throw (IO.userError "full preset return rejected")',
                   f'  if {audit} {{savedReturn with result := point 0}} then',
                   '    throw (IO.userError "corrupt final preset return accepted")']


def main():
    data = np.arange(24, dtype=float).reshape(4, 6) / 7 - 1
    a = data[::2, 4::-2]
    b = data[:3, 1:5].T.copy().T
    tiny = np.nextafter(0., 1.)
    cases = [
        ((a, a + 0.25), (b - 0.125, b)),
        ((np.empty((2, 0)), np.empty((2, 0))), (np.empty((0, 3)), np.empty((0, 3)))),
        ((np.array([[-tiny, -0.]]), np.array([[tiny, 0.]])),
         (np.array([[-0.5], [1.]]), np.array([[0.5], [2.]]))),
    ]
    lines = ['import DenseSiteAudit', 'import DensePresetAudit', 'open SpectralMenus Binary64 SoftwareInterval',
             'open VerifierMatrices VerifierMatrixExpressions', 'set_option maxRecDepth 65536',
             'set_option maxHeartbeats 0', 'set_option exponentiation.threshold 4096',
             'def boxes (n : Nat) (lo hi : Array Nat) : Array2 := fun i j =>',
             '  ⟨lo[i*n+j]!,hi[i*n+j]!⟩']
    checks = []
    for case, (left, right) in enumerate(cases):
        out = iv.matmul(left, right)
        m, k = left[0].shape
        n = right[0].shape[1]
        if any(x.shape != (m, n) for x in out):
            raise ValueError('Wrong shape for returned matrix product')
        for label, width, pair in [('a', k, left), ('b', n, right), ('c', n, out)]:
            lines.append(f'def {label}{case} := boxes {width} {lean_words(pair[0])} {lean_words(pair[1])}')
        checks.extend([f'  for i in [:{m}] do', f'    for j in [:{n}] do',
                       f'      let some v := broadcastEntry {k} i j a{case} b{case} |',
                       f'        throw (IO.userError "unsupported product in case {case}")',
                       f'      let expected := c{case} i j',
                       '      unless index v.lo == index expected.lo && index v.hi == index expected.hi do',
                       f'        throw (IO.userError s!"case {case}, entry ({{i}},{{j}}) disagrees")'])
    with np.load(DATA/'confirmation_v1'/'mirror_K2_reused.npz') as archive:
        verifier = iv.IntervalVerifier(archive['A'], archive['C'], archive['d'],
                                       int(archive['rank']), float(archive['upper']))
        for method in ('site', 'preset'):
            frame_trace(lines, checks, verifier, archive['bases'][0], float(archive['segments'][0, 1]), method)
    with tempfile.TemporaryDirectory() as folder:
        path = Path(folder) / 'BroadcastCheck.lean'
        path.write_text('\n'.join([*lines, 'def main : IO Unit := do', *checks, '']), encoding='utf8')
        subprocess.run(['lake', 'build', 'DenseSiteAudit', 'DensePresetAudit'], cwd=ROOT, check=True)
        subprocess.run(['lake', 'env', 'lean', '-s', '65536', '-j', '1', '--run', str(path)], cwd=ROOT, check=True)
    print('Matched 15 interval entries, five matrix traces, and both complete branch and preset returns. Rejected four corruptions.')


if __name__ == '__main__':
    main()

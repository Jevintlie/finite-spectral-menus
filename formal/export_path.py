"""Export a path certificate's raw CSR bands and exact eigenvalue brackets.

Integer determinant bisection locates candidate thresholds. Lean checks
short integer enclosures for the scaled LDL pivots against the matrix rows.
"""
import argparse
import hashlib
import json
import zipfile
from fractions import Fraction
from pathlib import Path

from export_mirror import array

ROOT = Path(__file__).resolve().parent
DATA = ROOT.parent / 'algorithmic_extension' / 'results'
ARCHIVE = DATA / 'sparse_scaling_v1' / 'path_n1024_r2_s2_seed6300_sparse.npz'
SHA = '13447e11aaca59f60bfc814637643d9640652095613ffbf95c0d615109b65a45'


def bands(z, n, index):
    prefix = f'x{index}_'
    ptr = array(z, prefix + 'indptr', (n + 1,))
    size = int(ptr[-1])
    col = array(z, prefix + 'indices', (size,))
    val = array(z, prefix + 'data', (size,))
    if ptr[0] != 0 or any(a > b for a, b in zip(ptr, ptr[1:])):
        raise ValueError('Invalid CSR row pointers')
    rows = []
    for i in range(n):
        start, end = map(int, ptr[i:i+2])
        row = {int(j): x for j, x in zip(col[start:end], val[start:end])}
        if len(row) != end-start or any(not 0 <= j < n or abs(i-j) > 1 for j in row):
            raise ValueError('Expected canonical tridiagonal CSR input')
        if i and row.get(i-1, 0) != rows[-1].get(i, 0):
            raise ValueError('Asymmetric off-diagonal')
        rows.append(row)
    return [(row.get(i, 0), row.get(i-1, 0)) for i, row in enumerate(rows)]


def sturm(diagonal, edge, shift):
    older, previous = 0, 1
    negative = 0
    for a, e in zip(diagonal, edge):
        d = (a-shift)*previous - e*e*older
        if not d:
            raise ValueError('Zero pivot at proposed threshold')
        negative += (previous < 0) != (d < 0)
        older, previous = previous, d
    return negative


def brackets(task, cost, base, price, rank):
    an, cn = price.denominator, price.numerator
    diag, edge = zip(*[(cn*y-an*x, cn*f-an*e)
                       for (x, e), (y, f) in zip(task, cost)])
    scale = base*an
    grid = 2**40
    step, remainder = divmod(scale, grid)
    if not step or remainder:
        raise ValueError('The selected dyadic grid must divide the matrix scale')
    radius = (max(map(abs, diag))+2*max(map(abs, edge)))//step + 2
    counts = {}

    def count(k):
        if k not in counts:
            counts[k] = sturm(diag, edge, k*step)
        return counts[k]

    out = []
    for j in range(rank):
        left, right = -radius, radius
        while right-left > 1:
            mid = (left+right)//2
            if count(mid) <= j:
                left = mid
            else:
                right = mid
        out.append((left*step, count(left), right*step, count(right)))
    return out


def pivot_boxes(task, cost, an, cn, shift):
    out = []
    count = 0
    for (x, e), (y, f) in zip(task, cost, strict=True):
        a, b = cn*y-an*x-shift, (cn*f-an*e)**2
        if out:
            lo, hi, _ = out[-1]
            lo, hi = a+((-b)//lo), a-(b//hi)
        else:
            lo = hi = a
        if not lo <= hi or lo <= 0 <= hi:
            raise ValueError('Indeterminate pivot enclosure')
        count += hi < 0
        out.append((lo, hi, count))
    return out


def emit_table(lines, name, typ, values):
    def node(items, idx):
        if len(items) == 1:
            return f'(.leaf {items[0]})'
        even = node(items[::2], idx*2)
        odd = node(items[1::2], idx*2+1)
        expr = f'(.fork {even} {odd})'
        if len(items) == 16:
            ident = f'{name}Part{idx}'
            lines.append(f'def {ident} : Table {typ} := {expr}')
            return ident
        return expr

    tree = node(values, 1)
    lines += [f'def {name}Tree : Table {typ} := {tree}', f'def {name} := {name}Tree.get', '']


def emit_check(lines, name, n):
    def block(start, depth):
        if depth == 4:
            ident = f'{name}Block{start}'
            lines.append(f'theorem {ident} : testBlock {name}Test {start} {depth}=true := by decide')
            return ident
        left = block(start, depth-1)
        right = block(start+2**(depth-1), depth-1)
        return f'(Bool.and_eq_true_iff.mpr ⟨{left}, {right}⟩)'

    depth = n.bit_length()-1
    if 2**depth != n:
        raise ValueError('Expected a power-of-two number of rows')
    proof = block(0, depth)
    lines.append(f'theorem {name}Verified : testBlock {name}Test 0 {depth}=true := {proof}')


def emit_site(lines, site, task, cost, base, price, n, rank):
    an, cn = price.denominator, price.numerator
    name = f'cost{site}'
    task_fn, cost_fn = f'(fun i : Fin {n} => task i.val)', f'(fun i : Fin {n} => {name} i.val)'
    lines.extend([f'noncomputable def H{site} := Pencils.pencil (matrix {task_fn} base) (matrix {cost_fn} base) price',
                  f'theorem symmetric{site} : H{site}.IsHermitian := Pencils.symmetric_pencil (matrix_symmetric {task_fn} base) (matrix_symmetric {cost_fn} base) price'])
    vals = brackets(task, cost, base, price, rank)
    for side, shiftidx in (('lo',0), ('hi',2)):
        shifts = [v[shiftidx] for v in vals]
        lines.append(f'noncomputable def {side}{site} (i : Fin {rank}) : ℝ := ((if i=0 then ({shifts[0]}:Int) else ({shifts[1]}:Int)):ℝ)/((base:ℝ)*aMul)')
        for j,v in enumerate(vals):
            shift, cnt = v[shiftidx:shiftidx+2]
            label = f'{side}{site}r{j}'
            boxes = pivot_boxes(task, cost, an, cn, shift)
            if boxes[-1][-1] != cnt:
                raise ValueError('Interval and determinant counts disagree')
            emit_table(lines, label, 'Box', [f'⟨{l},{h},{k}⟩' for l,h,k in boxes])
            lines.append(f'def {label}Test := checkAt (rowAt task {name} aMul cMul ({shift})) {label}')
            emit_check(lines, label, n)
            lines += [f'theorem {side}{site}_count{j} : (Finset.univ.filter fun k => symmetric{site}.eigenvalues k < {side}{site} {j}).card={cnt} := by',
                      f'  exact PivotBox.pencil_count (n:={n}) task {name} {label} base aMul cMul ({shift}) (by decide) (by decide) (by decide)',
                      f'    (fun i hi => block_sound {label}Test 0 10 {label}Verified i (Nat.zero_le _) hi)']
    lines += [f'theorem enclosure{site} : (∀ P : SpectralFamily.grass (Fin {n}) {rank}, ∑ j, lo{site} j ≤ (H{site}*P.val).trace) ∧',
              f'    (∃ P : SpectralFamily.grass (Fin {n}) {rank}, (H{site}*P.val).trace ≤ ∑ j, hi{site} j) := by',
              f'  apply Inertia.minimum_bracket (by decide) symmetric{site}',
              f'  · intro j; fin_cases j',
              f'    · exact lo{site}_count0.le',
              f'    · exact lo{site}_count1.le',
              f'  · intro j; fin_cases j',
              f'    · exact (by decide : (0:Nat)<1).trans_eq hi{site}_count0.symm',
              f'    · exact (by decide : (1:Nat)<2).trans_eq hi{site}_count1.symm','']
    return vals


def inputs():
    if hashlib.sha256(ARCHIVE.read_bytes()).hexdigest() != SHA:
        raise ValueError('Unexpected path archive digest')
    summary = json.loads((DATA/'sparse_path_certificates_v1'/'summary.json').read_text())
    cert, = (r for r in summary['rows'] if r['artifact_sha256'] == SHA)
    with zipfile.ZipFile(ARCHIVE) as z:
        n, = map(int, array(z, 'n', ()))
        rank, = map(int, array(z, 'rank', ()))
        if (n, rank) != (1024, 2):
            raise ValueError('Unexpected dimensions')
        mats = [bands(z, n, i) for i in range(3)]
        sites = array(z, 'd', (2,))
        segments = array(z, 'segments', (2,2))
    price = segments[1]
    if price != segments[2] or price != Fraction(cert['upper_segments'][0]['right']):
        raise ValueError('Segment boundary mismatch')
    base = max(x.denominator for mat in mats for row in mat for x in row)
    integer_mats = []
    for mat in mats:
        def scaled(x):
            a = x*base
            if a.denominator != 1:
                raise ValueError('Inexact coefficient conversion')
            return int(a)
        integer_mats.append([(scaled(x), scaled(y)) for x, y in mat])
    return n, rank, price, base, integer_mats, sites, cert


def generate():
    n, rank, price, base, integer_mats, _, _ = inputs()
    an, cn = price.denominator, price.numerator
    lines = ['import PivotBox', '', 'namespace SpectralMenus.PathRecord',
             'open SturmCheck PivotBox', 'open scoped Matrix', '',
             '-- Exact CSR conversion, NPZ SHA-256 ' + SHA,
             'set_option maxRecDepth 12000', 'set_option maxHeartbeats 0',
             f'def base : Int := {base}', f'def aMul : Int := {an}', f'def cMul : Int := {cn}',
             'noncomputable def price : ℝ := (cMul:ℝ)/aMul', '']
    for name, mat in zip(('task', 'cost0', 'cost1'), integer_mats):
        emit_table(lines, name, 'Row', [f'({a}, {b})' for a, b in mat])
    for site, cost in enumerate(integer_mats[1:]):
        emit_site(lines, site, integer_mats[0], cost, base, price, n, rank)
    lines += ['end SpectralMenus.PathRecord','']
    return '\n'.join(lines)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    source = generate()
    out = ROOT/'PathRecord.lean'
    if args.check:
        if out.read_text(encoding='utf-8') != source:
            raise SystemExit('PathRecord.lean differs from the archived matrix export')
    else:
        out.write_text(source, encoding='utf-8')

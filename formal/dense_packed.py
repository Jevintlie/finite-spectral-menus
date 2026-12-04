"""Encode integer matrices as biased row digits and generate exact packed product checks."""
from dense_inputs import product, transpose
from export_grid import table


def magnitude(matrix):
    return max(abs(x) for row in matrix for x in row)


def packed_rows(lines, key, matrix):
    bits = magnitude(matrix).bit_length() + 1
    offset = 1 << (bits-1)
    words = [hex(sum((x+offset) << (bits*j) for j,x in enumerate(row))) for row in matrix]
    table(lines, key+'Words', 'Nat', words)
    lines.append(f'def {key} := PackedProducts.unpack {key}Words {bits} {offset}')


def matrix_product(lines, label, a, b, c, left, right, result):
    n,k,m=len(a),len(b),len(b[0])
    if len(a[0]) != k or (len(c),len(c[0])) != (n,m):
        raise ValueError('Matrix product shape mismatch')
    A,B,C=map(magnitude,(a,b,c))
    bits=(k*A*B+C).bit_length()
    base=1<<bits
    words=[sum(x << (bits*j) for j,x in enumerate(row)) for row in b]
    table(lines,label+'Weights','Int',[f'({hex(v)})' for v in words])
    lines += [f'theorem {label} : ExactFrame.ints {n} {k} ({left})*ExactFrame.ints {k} {m} ({right})='
              f'ExactFrame.ints {n} {m} ({result}) :=',
              f'  PackedProducts.check_mul ({left}) ({right}) ({result}) {A} {B} {C} {base} {label}Weights',
              '    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)']


def gram_rows(lines, b, c, n, rank, site, p, z, t, eta):
    for v,key in [(b,'negFactor'),(c,'posFactor')]:
        other=transpose(v)
        gram=product(v,other)
        packed_rows(lines,key+'Gram',gram)
        matrix_product(lines,key+'Product',v,other,gram,key,'ExactFrame.trans '+key,key+'Gram')
    h=f'priced task cost{site} {p.denominator} {p.numerator} {z}'
    lines += [f'theorem certifiedRows : ∀ i<{n}, rowError {n} {n-1} {rank} {len(c[0])} ({h}) '
              f'negFactor posFactor ({t}) i≤{eta} :=',
              f'  PackedProducts.from_grams ({h}) negFactor posFactor negFactorGram posFactorGram ({t}) {eta}',
              '    negFactorProduct posFactorProduct (by decide)']

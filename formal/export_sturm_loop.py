"""Translate the finite scalar kernels and count loop of the working tridiagonal verifier."""
import argparse
import ast

from export_mirror import ROOT
from extract_scalar_kernels import pair, returned, rounded, same


def widened(node):
    if (not isinstance(node, ast.Call) or not same(node.func, 'math.nextafter')
            or node.keywords or len(node.args) != 2):
        raise ValueError('Expected math.nextafter on a scalar')
    for expr, step in [('math.inf', '+1'), ('-math.inf', '-1')]:
        if same(node.args[1], expr):
            return node.args[0], step
    raise ValueError('Unsupported widening direction')


def kernels(funcs):
    left, right = (widened(x) for x in pair(returned(funcs['scalar_sub'])))
    lines = ['def subtract (a b : Box) : Option Box := do',
             f'  let l ← {rounded(left[0])}', f'  let h ← {rounded(right[0])}',
             f'  box (index l{left[1]}) (index h{right[1]})','']
    for name, label in [('scalar_mul','multiply'),('scalar_div','divide')]:
        statements = funcs[name]
        lines.append(f'def {label} (a b : Box) : Option Box := do')
        indent = '  '
        if name == 'scalar_div':
            guard, *statements = statements
            expected = ast.parse("if b[0]<=0<=b[1]: raise ArithmeticError('Unresolved Sturm pivot')").body[0]
            if ast.dump(guard) != ast.dump(expected):
                raise ValueError('Unexpected divisor guard')
            lines.append('  if index b.lo≤0 ∧ 0 ≤ index b.hi then none else')
            indent += '  '
        assign, ret = statements
        if not isinstance(assign, ast.Assign) or [ast.unparse(t) for t in assign.targets]!=['vals']:
            raise ValueError('Expected assignment of the four corners')
        op = next((op for symbol, op in [('*','mul'),('/','div')]
                   if same(assign.value,f'[x{symbol}y for x in a for y in b]')), None)
        if op is None:
            raise ValueError('Unsupported corner expression or traversal')
        for i, (a, b) in enumerate((a,b) for a in ('lo','hi') for b in ('lo','hi')):
            lines.append(f'{indent}let w{i} ← raw .{op} a.{a} b.{b}')
        bounds = []
        for item in pair(returned([ret])):
            reduction, step = widened(item)
            f = next((f for f in ('min','max') if same(reduction,f'{f}(vals)')), None)
            if f is None:
                raise ValueError('Unrecognized scalar bound reduction')
            bounds.append(f'({f} ({f} (index w0) (index w1)) ({f} (index w2) (index w3)){step})')
        lines += [indent+'box '+' '.join(bounds), '']
    return lines


def generate(source):
    tree = ast.parse(source)
    funcs = {f.name:f.body for f in tree.body if isinstance(f,ast.FunctionDef)}
    cls, = (c for c in tree.body if isinstance(c,ast.ClassDef) and c.name=='TridiagonalVerifier')
    count, = (f for f in cls.body if isinstance(f,ast.FunctionDef) and f.name=='count')
    selected = [count, *(f for f in tree.body if isinstance(f,ast.FunctionDef) and
                          f.name in ('scalar_sub','scalar_mul','scalar_div'))]
    for function in selected:
        params = 'self,p,site,x' if function is count else 'a,b'
        signature = ast.parse(f'def f({params}): pass').body[0].args
        if function.decorator_list or ast.dump(function.args)!=ast.dump(signature):
            raise ValueError('Unsupported call signature: '+function.name)
    skeleton = """diagonal,off=self.diagonals(p,site)
pivot=None;count=0
for i in range(self.n):
    current=scalar_sub((float(diagonal[0][i]),float(diagonal[1][i])),(x,x))
    if i:
        e=(float(off[0][i-1]),float(off[1][i-1]))
        current=scalar_sub(current,scalar_div(scalar_mul(e,e),pivot))
    if not all(math.isfinite(v) for v in current) or current[0]<=0<=current[1]:
        raise ArithmeticError('Unresolved Sturm pivot')
    count+=current[1]<0
    pivot=current
self.sturm_counts+=1
return int(count)
"""
    if list(map(ast.dump,count.body))!=list(map(ast.dump,ast.parse(skeleton).body)):
        raise ValueError('Unsupported pivot loop, sign test, or returned count')
    return '\n'.join(['import WordSturm', '', 'namespace SpectralMenus.VerifierSturm',
        'open Binary64 SoftwareInterval', '', '-- Generated from tridiagonal_verifier.py by export_sturm_loop.py.',
        *kernels(funcs), 'def row (i : Nat) (diagonal edge previous : Box) (cut : Nat) : Option Box := do',
        '  let current ← subtract diagonal (point cut)', '  if i=0 then return current',
        '  let square ← multiply edge edge', '  let quotient ← divide square previous',
        '  subtract current quotient', '',
        'def resolved (pivot : Box) := finiteWord pivot.lo && finiteWord pivot.hi &&',
        '  decide (index pivot.hi < 0 ∨ 0 < index pivot.lo)', '',
        'def run (diag edge : Nat → Box) (cut : Nat) : Nat → Option (Box × Nat)',
        '  | 0 => some (point 0,0)', '  | i+1 => do',
        '    let (previous,total) ← run diag edge cut i',
        '    let current ← row i (diag i) (edge (i-1)) previous cut',
        '    if resolved current then return (current,total + (if index current.hi < 0 then 1 else 0))',
        '    else none', '', 'end SpectralMenus.VerifierSturm',''])


if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    output=ROOT/'VerifierSturm.lean'
    source=(ROOT.parent/'algorithmic_extension'/'tridiagonal_verifier.py').read_text(encoding='utf8')
    text=generate(source)
    if args.check:
        if text!=output.read_text(encoding='utf8'):
            raise SystemExit('Tridiagonal scalar kernels or pivot loop changed')
    else:
        output.write_text(text,encoding='utf8')

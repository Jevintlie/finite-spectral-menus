"""Translate the finite binary64 element operations used by the NumPy interval code."""
import ast


def same(node, expression):
    return ast.dump(node) == ast.dump(ast.parse(expression, mode='eval').body)


def returned(body):
    if len(body) != 1 or not isinstance(body[0], ast.Return):
        raise ValueError('Expected one interval kernel return')
    return body[0].value


def word(node):
    if same(node, '1.'):
        return 'SoftwareInterval.oneWord'
    for array in ('a', 'b'):
        for side, field in enumerate(('lo', 'hi')):
            if same(node, f'{array}[{side}]'):
                return f'{array}.{field}'
    raise ValueError('Unsupported interval endpoint: ' + ast.unparse(node))


def rounded(node):
    ops = {ast.Add: 'add', ast.Sub: 'sub', ast.Mult: 'mul', ast.Div: 'div'}
    if not isinstance(node, ast.BinOp) or type(node.op) not in ops:
        raise ValueError('Expected a rounded binary operation')
    return f'SoftwareInterval.raw .{ops[type(node.op)]} {word(node.left)} {word(node.right)}'


def neighbour(node, steps):
    if (not isinstance(node, ast.Call) or len(node.args) != 1 or node.keywords
            or not isinstance(node.func, ast.Name) or node.func.id not in steps):
        raise ValueError('Expected directed widening of a rounded result')
    return steps[node.func.id], node.args[0]


def pair(node):
    if not isinstance(node, ast.Tuple) or len(node.elts) != 2:
        raise ValueError('Expected a pair of endpoints')
    return node.elts


def scalar_kernels(tree):
    funcs = {fn.name: fn.body for fn in tree.body if isinstance(fn, ast.FunctionDef)}
    steps = {}
    for key in ('down', 'up'):
        expr = returned(funcs[key])
        for target, step in [('np.inf', '+1'), ('-np.inf', '-1')]:
            if same(expr, f'np.nextafter(x,{target})'):
                steps[key] = step
                break
        else:
            raise ValueError('Unrecognized nextafter direction')

    def box_pair(expr):
        (lo, left), (hi, right) = (neighbour(item, steps) for item in pair(expr))
        return [f'  let l ← {rounded(left)}', f'  let h ← {rounded(right)}',
                f'  SoftwareInterval.box (Binary64.index l{lo}) (Binary64.index h{hi})']

    defs = ['open SoftwareInterval Binary64', '',
            'def kernelAdd (a b : Box) : Option Box := do', *box_pair(returned(funcs['add'])), '']
    ends = []
    for x in pair(returned(funcs['neg'])):
        if not isinstance(x, ast.UnaryOp) or not isinstance(x.op, ast.USub):
            raise ValueError('Expected signed interval negation')
        ends.append(f'(-index {word(x.operand)})')
    defs += ['def kernelNeg (a : Box) := box ' + ' '.join(ends), '']
    if not same(returned(funcs['sub']), 'add(a,neg(b))'):
        raise ValueError('Unexpected subtraction expression')
    defs += ['def kernelSub (a b : Box) := (kernelNeg b).bind (kernelAdd a)', '']

    assign, ret = funcs['mul']
    if (not isinstance(assign, ast.Assign) or [ast.unparse(t) for t in assign.targets] != ['products']
            or not isinstance(assign.value, ast.Call) or ast.unparse(assign.value.func) != 'np.array'
            or assign.value.keywords or len(assign.value.args) != 1
            or not isinstance(assign.value.args[0], ast.List) or len(assign.value.args[0].elts) != 4):
        raise ValueError('Expected four stacked interval products')
    defs += ['def kernelMul (a b : Box) : Option Box := do']
    for i, expr in enumerate(assign.value.args[0].elts):
        defs.append(f'  let w{i} ← {rounded(expr)}')
    ends = []
    for x in pair(returned([ret])):
        step, reduction = neighbour(x, steps)
        for op in ('min', 'max'):
            if same(reduction, f'products.{op}(axis=0)'):
                ends.append(f'({op} ({op} (index w0) (index w1)) ({op} (index w2) (index w3)){step})')
                break
        else:
            raise ValueError('Expected reduction over the four corner products')
    defs += ['  box ' + ' '.join(ends), '']

    guard, ret = funcs['divide_positive']
    guard_ref = ast.parse("""if not np.all(b[0]>0):
    raise ArithmeticError('The denominator interval must be strictly positive.')
""").body[0]
    x = returned([ret])
    if (ast.dump(guard) != ast.dump(guard_ref) or not isinstance(x, ast.Call)
            or ast.unparse(x.func) != 'mul' or len(x.args) != 2 or x.keywords or not same(x.args[0], 'a')):
        raise ValueError('Unexpected positive division kernel')
    defs += ['def kernelReciprocal (b : Box) : Option Box := do',
             '  if index b.lo ≤ 0 then none else',
             *['  ' + line for line in box_pair(x.args[1])], '',
             'def kernelDiv (a b : Box) := (kernelReciprocal b).bind (kernelMul a)']
    return defs

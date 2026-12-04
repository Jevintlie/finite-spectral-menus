"""Extract typed matrix expressions from the dense spectral and objective routines."""
import argparse
import ast

from export_interval_expr import ROOT, SOURCE
from extract_scalar_kernels import scalar_kernels


def call(node,name):
    return isinstance(node,ast.Call) and ast.unparse(node.func)==name and not node.keywords


def translate(node,env,basis,eye_size):
    if isinstance(node,ast.Name) and node.id in env:
        return env[node.id]
    if ast.unparse(node)=='self.matrix(p, site)':
        return '.pencil'
    if call(node,'point') and len(node.args)==1:
        x=ast.unparse(node.args[0])
        if x==basis:
            return '.basis'
        if x==basis+'.T':
            return '(.transpose .basis)'
        if x=='np.eye('+eye_size+')':
            return '.identity'
        if x=='np.diag(w)' and basis=='v':
            return '.eigenDiag'
    for fn,op in [('matmul','mul'),('sub','sub')]:
        if call(node,fn) and len(node.args)==2:
            a,b=(translate(x,env,basis,eye_size) for x in node.args)
            return f'(.{op} {a} {b})'
    raise ValueError('Unrecognized matrix expression: '+ast.unparse(node))


def broadcast_word(node):
    """Evaluate one sliced operand at broadcast output coordinate (i,j)."""
    if not isinstance(node,ast.Subscript) or not isinstance(node.value,ast.Subscript):
        raise ValueError('Expected a sliced interval endpoint')
    array=node.value
    if not isinstance(array.value,ast.Name) or array.value.id not in ('a','b'):
        raise ValueError('Expected one of the two matrix operands')
    endpoint=ast.literal_eval(array.slice)
    if type(endpoint) is not int or endpoint not in (0,1) or not isinstance(node.slice,ast.Tuple):
        raise ValueError('Invalid endpoint or matrix index')
    # A full slice consumes an input axis and an output axis. A scalar index
    # consumes only an input axis. None inserts a singleton output axis.
    coords=[]
    axis=0
    for selector in node.slice.elts:
        if isinstance(selector,ast.Slice) and not any((selector.lower,selector.upper,selector.step)) and axis<2:
            coords.append(('i','j')[axis])
            axis+=1
        elif isinstance(selector,ast.Name) and selector.id=='k':
            coords.append('t')
        elif isinstance(selector,ast.Constant) and selector.value is None:
            axis+=1
        else:
            raise ValueError('Unsupported broadcast slice')
    if axis!=2 or len(coords)!=2:
        raise ValueError('Broadcast operation requires two input and two output axes')
    return f"({array.value.id} {' '.join(coords)}).{('lo','hi')[endpoint]}"


def product_loop(fn):
    # Validate control flow and extract the four array reads from the actual
    # loop. Unrecognized statements cannot silently disappear in translation.
    template=ast.parse("""def matmul(a,b):
    if (a[0].ndim!=2 or b[0].ndim!=2 or a[0].shape[1]!=b[0].shape[0]
            or a[0].shape!=a[1].shape or b[0].shape!=b[1].shape):
        raise ValueError('Incompatible interval matrix dimensions.')
    out=point(np.zeros((a[0].shape[0],b[0].shape[1])))
    for k in range(a[0].shape[1]):
        out=add(out,mul((left_lo,left_hi),(right_lo,right_hi)))
    if not (np.isfinite(out[0]).all() and np.isfinite(out[1]).all()):
        raise ArithmeticError('Nonfinite matrix product enclosure.')
    return out
""").body[0]
    words={}
    def bind(pattern,actual):
        if isinstance(pattern,ast.Name) and pattern.id in ('left_lo','left_hi','right_lo','right_hi'):
            words[pattern.id]=broadcast_word(actual)
        elif isinstance(pattern,ast.AST) and type(pattern) is type(actual):
            for field in pattern._fields:
                bind(getattr(pattern,field),getattr(actual,field))
        elif isinstance(pattern,list) and isinstance(actual,list) and len(pattern)==len(actual):
            for item,value in zip(pattern,actual,strict=True):
                bind(item,value)
        elif pattern!=actual:
            raise ValueError('Unrecognized control flow or arithmetic in matmul')
    bind(template,fn)
    return ('def broadcastEntry (k i j : Nat) (a b : VerifierMatrices.Array2) :=\n'
            '  SoftwareMatmul.accumulate (fun t => kernelMul\n'
            f"    ⟨{words['left_lo']},{words['left_hi']}⟩ ⟨{words['right_lo']},{words['right_hi']}⟩) k")


def source():
    tree=ast.parse(SOURCE.read_text(encoding='utf8'))
    product,=(x for x in tree.body if isinstance(x,ast.FunctionDef) and x.name=='matmul')
    cls,=(x for x in tree.body
          if isinstance(x,ast.ClassDef) and x.name=='IntervalVerifier')
    methods={m.name:m for m in cls.body if isinstance(m,ast.FunctionDef)}
    defs=[]
    for name,tag,basis,eye_size in [('branch','site','v','self.n'),('objective','preset','u','self.rank')]:
        env={}
        extracted={}
        for stmt in methods[name].body:
            if not isinstance(stmt,ast.Assign) or len(stmt.targets)!=1 or not isinstance(stmt.targets[0],ast.Name):
                continue
            target=stmt.targets[0].id
            if target in ('h','gram','b'):
                env[target]=translate(stmt.value,env,basis,eye_size)
                if target=='b':
                    extracted['Compressed']=env[target]
            if target in ('eta','rho'):
                if not call(stmt.value,'norm_symmetric_upper') or len(stmt.value.args)!=1:
                    raise ValueError('Expected a checked matrix row norm')
                extracted['Defect' if target=='eta' else 'Residual']=translate(stmt.value.args[0],env,basis,eye_size)
        expected={'Defect','Compressed','Residual'} if name=='branch' else {'Defect','Compressed'}
        if set(extracted)!=expected:
            raise ValueError('Incomplete set of matrix expressions')
        for part,expr in extracted.items():
            defs.append(f'def {tag}{part} : Term .frame .frame := {expr}')
    return '\n'.join(['import MatrixExpr','','namespace SpectralMenus.VerifierMatrixExpressions',
                      'open MatrixExpr','',*defs,'',*scalar_kernels(tree),'',product_loop(product),'',
                      'end SpectralMenus.VerifierMatrixExpressions',''])


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    path=ROOT/'VerifierMatrixExpressions.lean'
    content=source()
    if args.check:
        if path.read_text(encoding='utf8')!=content:
            raise SystemExit('Matrix expressions differ from the verifier source')
    else:
        path.write_text(content,encoding='utf8')

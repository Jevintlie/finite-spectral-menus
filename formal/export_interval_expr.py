"""Translate selected expressions of the archived NumPy verifier into the Lean interval language."""
import argparse
import ast
from pathlib import Path
import struct

from export_mirror import ROOT

SOURCE=ROOT.parent/'algorithmic_extension'/'interval_verifier.py'
WORD={'self.a':'task','self.c[site]':'cost','p':'price','a':'left','b':'right',
      'rho':'rho','eta':'eta','abs(w).max()':'weight','self.rank':'rank',
      'delta':'delta','norm_symmetric_upper(h)':'norm','self.d[site]':'overhead'}
BOX={'self.optimum(a)':'start','self.optimum(b)':'finish','self.branch(p, site)':'site',
     'center':'center','(-error, error)':'correction'}
OPS={'add':('add',2),'sub':('sub',2),'mul':('mul',2),'neg':('neg',1),'divide_positive':('divPos',2)}


def expression(node,locals_):
    text=ast.unparse(node)
    if text in locals_:
        return locals_[text]
    if text in BOX:
        return '(.interval .'+BOX[text]+')'
    if isinstance(node,ast.Call) and isinstance(node.func,ast.Name) and not node.keywords:
        name=node.func.id
        if name=='point' and len(node.args)==1:
            arg=node.args[0]
            if isinstance(arg,ast.Constant) and isinstance(arg.value,float):
                bits=struct.unpack('>Q',struct.pack('>d',arg.value))[0]
                return f'(.literal {hex(bits)})'
            return '(.scalar .'+WORD[ast.unparse(arg)]+')'
        if name in OPS:
            op,arity=OPS[name]
            if len(node.args)==arity:
                return '(.'+op+' '+' '.join(expression(x,locals_) for x in node.args)+')'
    raise ValueError('Unrecognized verifier expression: '+text)


def upper(node):
    if not isinstance(node,ast.Subscript) or ast.literal_eval(node.slice)!=1:
        raise ValueError('Expected the upper endpoint of the computed interval')
    return node.value


def exported():
    module=ast.parse(SOURCE.read_text(encoding='utf8'))
    cls,=(c for c in module.body if isinstance(c,ast.ClassDef) and c.name=='IntervalVerifier')
    methods={m.name:m for m in cls.body if isinstance(m,ast.FunctionDef)}
    def assigned(stmts,name):
        node,=(x.value for x in stmts if isinstance(x,ast.Assign) and
               len(x.targets)==1 and isinstance(x.targets[0],ast.Name) and x.targets[0].id==name)
        return node
    def returned(method):
        node,=(x.value for x in methods[method].body if isinstance(x,ast.Return))
        return node
    yield 'matrix',expression(returned('matrix'),{})
    branch=methods['branch'].body
    obj=methods['objective'].body
    yield 'siteDelta',expression(upper(assigned(branch,'delta')),{})
    yield 'siteError',expression(upper(assigned(branch,'error')),{})
    yield 'siteResult',expression(assigned(branch,'result'),{})
    yield 'presetError',expression(upper(assigned(obj,'error')),{})
    if ast.unparse(returned('objective'))!='result':
        raise ValueError('The computed objective enclosure must be returned')
    yield 'presetResult',expression(assigned(obj,'result'),{})
    loop,=(s for s in methods['pair_lower'].body if isinstance(s,ast.For))
    bindings={}
    for variable in ('t','chord','value'):
        bindings[variable]=expression(assigned(loop.body,variable),bindings)
    # Check that the published scalar for this site reads the lower endpoint.
    append,=(s.value for s in loop.body if isinstance(s,ast.Expr) and isinstance(s.value,ast.Call))
    if ast.unparse(append)!='vals.append(float(value[0]))':
        raise ValueError('Unexpected lower certificate endpoint')
    yield 'pairValue',bindings['value']


def source():
    lines=['import IntervalExpr','','namespace SpectralMenus.VerifierExpressions','open IntervalExpr',
           'inductive WordField where',*['  | '+w for w in WORD.values()],
           'inductive BoxField where',*['  | '+b for b in BOX.values()],'']
    lines.extend('def '+name+' : Expr WordField BoxField := '+expr for name,expr in exported())
    return '\n'.join([*lines,'','end SpectralMenus.VerifierExpressions',''])


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    path=ROOT/'VerifierExpressions.lean'
    content=source()
    if args.check:
        if content!=path.read_text(encoding='utf8'):
            raise SystemExit('Verifier expressions differ from the archived Python source')
    else:
        path.write_text(content,encoding='utf8')

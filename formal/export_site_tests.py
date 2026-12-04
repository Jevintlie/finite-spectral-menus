"""Build exact spectral and polar-objective proofs from the 18 recorded site/price pairs."""
import argparse
from decimal import localcontext
from fractions import Fraction
import json
import struct
from dense_inputs import eigensystem, proposal
from export_dense_multi import data_source, floor_source, frame_source
from export_dense_ray import real
from export_primitive_tests import TRACE, ROOT


def number(w):
    return Fraction(struct.unpack('<d',struct.pack('<Q',w))[0])


def matrix(words):
    return [[number(x) for x in row] for row in words]


def scaled(m):
    base=max(x.denominator for row in m for x in row)
    return base,[[int(x*base) for x in row] for row in m]


def generate(trace=None, prefix='PrimitiveSite'):
    if trace is None:
        trace=json.loads(TRACE.read_text())
        if len(trace['branches'])!=18 or len(trace['objectives'])!=18:
            raise ValueError('Missing site or objective')
    for i,(branch,objective) in enumerate(zip(trace['branches'],trace['objectives'],strict=True)):
        if branch[:5]!=objective[:5]:
            raise ValueError('Mismatch between captured site and polar basis')
        r,aw,cw,dw,pw,lower,upper=branch
        _,_,_,_,_,uw,olo,ohi=objective
        a,c,u=map(matrix,(aw,cw,uw))
        n=len(a)
        if any(len(row)!=n for row in a+c) or len(c)!=n or len(u)!=n or any(len(row)!=r for row in u):
            raise ValueError('Archived diagnostic shape mismatch')
        if any(m[j][k]!=m[k][j] for m in (a,c) for j in range(n) for k in range(n)):
            raise ValueError('Nonsymmetric test pencil')
        d,p,lo,hi,ol,oh=map(number,(dw,pw,lower,upper,olo,ohi))
        base=max(scaled(a)[0],scaled(c)[0])
        ints=[[[int(x*base) for x in row] for row in m] for m in (a,c)]
        h=[[p*c[j][k]-a[j][k] for k in range(n)] for j in range(n)]
        eig=eigensystem(h)
        name=prefix+str(i)
        dataset=data_source(name,n,r,1,base,ints,[d])
        fs,lb=floor_source(name,'Floor',n,r,1,0,p,h,eig,base,[d])
        ws,wval=frame_source(name,'Trial',proposal(eig,r),ints,base,[d],1)
        uscale,uint=scaled(u)
        us,uval=frame_source(name,'Saved',uint,ints,base,[d],uscale)
        val=lambda co:co[0][0]+p*co[0][1]
        if not(lo<=lb<=val(wval)<=hi and ol<=val(uval)<=oh):
            raise ValueError(f'Insufficient exact margin in diagnostic {i}')
        lines=['import SiteDiagnostic', '']
        for source in (dataset,fs,ws,us):
            lines.extend(x for x in source.splitlines() if not x.startswith('import '))
        l,w,U=name+'Floor',name+'Trial',name+'Saved'
        lines += ['',f'namespace SpectralMenus.{name}', f'open {name}Data ArchiveModel Matrix',
                  'set_option maxHeartbeats 0',f'noncomputable def price : ℝ := {real(p)}',
                  'noncomputable def H := Pencils.pencil M.task (M.cost 0) price',
                  'theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil',
                  f'  (PackedBand.symmetric {n} {n-1} task base) (PackedBand.symmetric {n} {n-1} cost0 base) price',
                  f'theorem branch_enclosure : ∃ J : Finset (Fin {n}), J.card={r} ∧',
                  f'    (∀ T : Finset (Fin {n}), T.card={r} → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧',
                  f'    {real(lo)}≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧',
                  f'    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤{real(hi)} := by',
                  '  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric',
                  f'    (fun P => (by norm_num [{l}.value] : {real(lo)}≤{l}.value).trans ({l}.floor P)) {w}.P',
                  f'  rw [{w}.branch0]; norm_num [{w}.line0,price,Line.eval]',
                  f'theorem saved_enclosure : {real(ol)}≤(branch M 0 {U}.P).eval price ∧',
                  f'    (branch M 0 {U}.P).eval price≤{real(oh)} := by',
                  f'  rw [{U}.branch0]; norm_num [{U}.line0,price,Line.eval]',
                  f'theorem polar_enclosure (Q : Matrix (Fin {n}) (Fin {r}) ℝ) (orth : Qᵀ*Q=1)',
                  f'    (span : ∃ T, Q=PackedTrace.basis {n} {r} {U}.u {U}.originalScale*T) :',
                  f'    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0',
                  f'    {real(ol)}≤x ∧ x≤{real(oh)} :=',
                  f'  SiteDiagnostic.frame_objective M 0 price _ _ {U}.P _ {U}.archived_span saved_enclosure Q orth span',
                  '',f'end SpectralMenus.{name}','']
        yield name,'\n'.join(lines)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    with localcontext() as ctx:
        ctx.prec=80
        for name,source in generate():
            path=ROOT/(name+'.lean')
            if args.check:
                if path.read_text(encoding='utf8')!=source:
                    raise SystemExit(f'{name} differs from the archived diagnostic')
            else:
                path.write_text(source,encoding='utf8')

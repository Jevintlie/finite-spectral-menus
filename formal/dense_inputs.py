"""Deterministic integer and Decimal proposals for the multisite dense replay."""
from decimal import Decimal, localcontext
from fractions import Fraction as Q
from math import lcm
from export_dense_ray import SCALE, dec


def blocks(values,width):
    if width<=0 or len(values)%width:
        raise ValueError('Invalid row width')
    return [values[i:i+width] for i in range(0,len(values),width)]


def transpose(a):
    return list(map(list,zip(*a,strict=True)))


def product(a,b):
    cols=transpose(b)
    return [[sum(x*y for x,y in zip(row,col,strict=True)) for col in cols] for row in a]


def inverse_int(g):
    n=len(g)
    aug=[[Q(x) for x in row]+[Q(i==j) for j in range(n)] for i,row in enumerate(g)]
    for i in range(n):
        diag=aug[i][i]
        if diag<=0:
            raise ValueError('Nonpositive Gram pivot')
        aug[i]=[x/diag for x in aug[i]]
        for j in range(n):
            if j!=i:
                v=aug[j][i]
                aug[j]=[a-v*b for a,b in zip(aug[j],aug[i])]
    values=[row[n:] for row in aug]
    d=lcm(*(x.denominator for row in values for x in row))
    return d,[[int(x*d) for x in row] for row in values]


def eigensystem(a):
    """Cyclic Jacobi rotations. Kernel acceptance uses integer residuals."""
    n=len(a)
    h=[[dec(x) for x in row] for row in a]
    v=[[Decimal(int(i==j)) for j in range(n)] for i in range(n)]
    tol=Decimal('1e-50')
    for sweep in range(40):
        active=False
        for p in range(n):
            for q in range(p):
                off=h[p][q]
                if abs(off)<=tol:
                    continue
                active=True
                u=(h[q][q]-h[p][p])/(2*off)
                t=(1 if u>=0 else -1)/(abs(u)+(1+u*u).sqrt())
                c=1/(1+t*t).sqrt()
                s=t*c
                h[p][p]-=t*off
                h[q][q]+=t*off
                h[p][q]=h[q][p]=Decimal(0)
                for i in range(n):
                    x,y=v[i][p],v[i][q]
                    v[i][p],v[i][q]=c*x-s*y,s*x+c*y
                    if i!=p and i!=q:
                        x,y=h[i][p],h[i][q]
                        h[i][p]=h[p][i]=c*x-s*y
                        h[i][q]=h[q][i]=s*x+c*y
        if not active:
            break
    else:
        raise ArithmeticError('Jacobi sweep budget exhausted')
    order=sorted(range(n),key=lambda j:h[j][j])
    return [h[j][j] for j in order],[[row[j] for j in order] for row in v]


def proposal(eigen,rank):
    _,v=eigen
    return [[round(x*2**65) for x in row[:rank]] for row in v]


def gram_factors(h,eigen,rank):
    n=len(h)
    w,v=eigen
    cutoff=(w[rank-1]+w[rank])/2 if rank<n else w[-1]
    t=round(cutoff*SCALE**2)
    tau=Decimal(t)/SCALE**2
    def weights(below):
        values=w[:rank] if below else w[rank:]
        return [(max(Decimal(0),tau-x if below else x-tau)).sqrt() for x in values]
    negative,positive=weights(True),weights(False)
    b=[[round(row[j]*negative[j]*SCALE) for j in range(rank)] for row in v]
    c=[[round(row[j+rank]*positive[j]*SCALE) for j in range(n-rank)] for row in v]
    bn=sum(x*x for row in b for x in row)
    eta=0
    for i in range(n):
        err=0
        for j in range(n):
            z=h[i][j]*SCALE**2
            if z.denominator!=1:
                raise ValueError('Inexact matrix scaling')
            value=z.numerator-(t if i==j else 0)
            value+=sum(x*y for x,y in zip(b[i],b[j]))-sum(x*y for x,y in zip(c[i],c[j]))
            err+=abs(value)
        eta=max(eta,err)
    return t,b,c,bn,eta,Q(rank*(t-eta)-bn,SCALE**2)


def frame(u,mats,base):
    ut=transpose(u)
    g=product(ut,u)
    d,inv=inverse_int(g)
    traces=[]
    for h in mats:
        hu=product(h,u)
        small=product(ut,hu)
        a=sum(inv[i][j]*small[j][i] for i in range(len(g)) for j in range(len(g)))
        traces.append((hu,small,a,Q(a,d*base)))
    return g,d,inv,traces

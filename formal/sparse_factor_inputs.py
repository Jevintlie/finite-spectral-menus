"""Construct exact integer band-factor certificates for saved sparse grid menus."""
from dataclasses import dataclass
from fractions import Fraction
from functools import cached_property
import hashlib
import json
from math import isqrt
import zipfile

from export_mirror import DATA, array
from dense_inputs import blocks, inverse_int, product, transpose


SCALE=2**112
TICKS=2**44


@dataclass
class Grid:
    name: str
    n: int
    rank: int
    width: int
    base: int
    mats: list
    overhead: list
    cuts: list
    planes: list
    row: dict
    banded: dict

    def integer_pencil(self,site,p):
        z,rem=divmod(SCALE**2,self.base*p.denominator)
        if rem:
            raise ArithmeticError('Nonintegral pencil representation')
        task,cost=self.mats[0],self.mats[site+1]
        return [[z*(p.numerator*y-p.denominator*x) for x,y in zip(a,b,strict=True)]
                for a,b in zip(task,cost,strict=True)]

    @cached_property
    def points(self):
        return list(map(Fraction,self.row['witness_points']))

    def saved_frame(self,index):
        values=blocks(self.planes,self.n*self.rank)[index]
        scale=max(q.denominator for q in values)
        return blocks([int(q*scale) for q in values],self.rank),scale


def read_grid(name):
    def find(group):
        rows=json.loads((DATA/group/'summary.json').read_text())['rows']
        return next((r for r in rows if r['artifact'].split('/')[-1]==name),None)
    banded=find('banded_certificates_v2')
    row=find('sparse_grid_certificates_v1') or banded
    if not banded or not row:
        raise ValueError(f'No reference grid record for {name}')
    archive=DATA.parent/banded['artifact']
    digest=hashlib.sha256(archive.read_bytes()).hexdigest()
    if not digest==row['artifact_sha256']==banded['artifact_sha256']:
        raise ValueError('Grid archive digest mismatch')
    with zipfile.ZipFile(archive) as z:
        n,=map(int,array(z,'n',()))
        rank,=map(int,array(z,'rank',()))
        overhead=array(z,'d',(2,))
        seg=array(z,'segments',(2,2))
        end,=array(z,'upper',())
        planes=array(z,'bases',(2,n,rank))
        if seg != [Fraction(v[k]) for v in row['upper_segments'] for k in ('left','right')] or seg!=[0,seg[1],seg[1],end]:
            raise ValueError('Unexpected segment partition')
        sparse=[]
        for m in range(3):
            prefix=f'x{m}_'
            ptr=list(map(int,array(z,prefix+'indptr',(n+1,))))
            if ptr[0]!=0 or any(a>b for a,b in zip(ptr,ptr[1:])):
                raise ValueError('Invalid CSR pointers')
            cols=array(z,prefix+'indices',(ptr[-1],))
            vals=array(z,prefix+'data',(ptr[-1],))
            entries={}
            for i in range(n):
                for k in range(ptr[i],ptr[i+1]):
                    j=int(cols[k])
                    if cols[k]!=j or not 0<=j<n or (i,j) in entries:
                        raise ValueError('Invalid CSR column')
                    entries[i,j]=vals[k]
            if any(v!=entries.get((j,i),0) for (i,j),v in entries.items()):
                raise ValueError('Nonsymmetric CSR input')
            sparse.append(entries)
    base=max(v.denominator for e in sparse for v in e.values())
    width=max(abs(i-j) for e in sparse for i,j in e)
    if any((v*base).denominator!=1 for e in sparse for v in e.values()):
        raise ValueError('Inexact band representation')
    mats=[[[int(e.get((i,i-d),0)*base) for d in range(width+1)] for i in range(n)] for e in sparse]
    return Grid(name,n,rank,width,base,mats,overhead,[seg[0],seg[1],seg[-1]],planes,row,banded)


def nearest_integer(a,b):
    """Round a/b to nearest with a deterministic choice at half-integers; b is positive."""
    return (2*a+b)//(2*b)


def factor(h,shift):
    """Eliminate each column by an integer signed outer product, retaining its exact residual."""
    n,w=len(h),len(h[0])-1
    a=[r.copy() for r in h]
    b=[[0]*(w+1) for _ in range(n)]
    d=[]
    error=[0]*n
    for i in range(n):
        a[i][0]-=shift
    for k in range(n):
        pivot=a[k][0]
        sign=1 if pivot>=0 else -1
        root=isqrt(abs(pivot))
        root+=abs(pivot)-root**2>root
        if not root:
            raise ArithmeticError('Zero pivot while proposing the signed factor')
        b[k][0]=root
        d.append(sign)
        error[k]+=abs(pivot-sign*root**2)
        last=min(n,k+w+1)
        for i in range(k+1,last):
            v=nearest_integer(sign*a[i][i-k],root)
            b[i][i-k]=v
            e=abs(a[i][i-k]-sign*v*root)
            error[i]+=e
            error[k]+=e
            # Column k of b is now known through row i.  The rest of this
            # row receives its exact rank-one update before column k+1.
            for j in range(k+1,i+1):
                a[i][i-j]-=sign*v*b[j][j-k]
    return b,d,max(error)


def band_frame(u,mats,base,w):
    n,r=len(u),len(u[0])
    ut=transpose(u)
    g=product(ut,u)
    d,inv=inverse_int(g)
    traces=[]
    for h in mats:
        hu=[[0]*r for _ in range(n)]
        for i,line in enumerate(h):
            for gap in range(min(w,i)+1):
                v=line[gap]
                if v:
                    j=i-gap
                    for k in range(r):
                        hu[i][k]+=v*u[j][k]
                        if gap:
                            hu[j][k]+=v*u[i][k]
        small=product(ut,hu)
        a=sum(inv[i][j]*small[j][i] for i in range(r) for j in range(r))
        traces.append((hu,small,a,Fraction(a,d*base)))
    return g,d,inv,traces


def eig_proposal(grid,h,vectors=False):
    import numpy as np
    from scipy.linalg import eig_banded
    n,w=grid.n,grid.width
    band=np.zeros((w+1,n))
    for i,row in enumerate(h):
        for gap in range(min(i,w)+1):
            band[gap,i-gap]=row[gap]/SCALE**2
    return eig_banded(band,lower=True,eigvals_only=not vectors,select='i',select_range=(0,grid.rank-1))


def propose_witness(grid,p):
    candidates=[]
    for site in range(len(grid.overhead)):
        vals,vecs=eig_proposal(grid,grid.integer_pencil(site,p),True)
        # The exact Gram-projector proof cancels arbitrary column normalizations.
        frame=[[round(float(v)*2**52) for v in line] for line in vecs]
        candidates.append((float(p*grid.overhead[site])+float(sum(vals)),site,frame))
    _,site,frame=min(candidates,key=lambda item:item[0])
    return [site,frame]


def propose_ticks(grid,site,p):
    """Numerical proposals only. The subsequently generated Lean proof checks every bound."""
    from math import floor
    h=grid.integer_pencil(site,p)
    vals=eig_proposal(grid,h)
    ticks=[]
    for j,x in enumerate(vals):
        candidate=floor(x*TICKS)-1
        for retreat in (0,2,8,32,128,512,2048,8192):
            t=candidate-retreat
            _,d,_=factor(h,t*(SCALE**2//TICKS))
            if d.count(-1)<=j:
                ticks.append(t)
                break
        else:
            raise ArithmeticError('No valid lower-count proposal')
    return ticks

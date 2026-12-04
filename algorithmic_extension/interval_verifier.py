"""Independent outward-rounded verification for saved spectral-menu witnesses.

Inputs are interpreted as exact binary64 numbers. Elementary numpy operations
are widened with nextafter; matrix products use explicit interval sums, not
BLAS. Assumes IEEE-754 correctly rounded binary64 elementary +,-,*,/ operations
with gradual underflow. Eigensolvers only propose a basis/diagonal: the bounds
are checked independently by interval congruence and norm estimates.

This module is experimental until its proof and arithmetic tests are reviewed.
"""
import numpy as np


def point(x):
    x=np.asarray(x,dtype=np.float64)
    if not np.isfinite(x).all():
        raise ArithmeticError('Nonfinite interval input.')
    return x,x


def down(x):
    return np.nextafter(x,-np.inf)


def up(x):
    return np.nextafter(x,np.inf)


def add(a,b):
    return down(a[0]+b[0]),up(a[1]+b[1])


def neg(a):
    return -a[1],-a[0]


def sub(a,b):
    return add(a,neg(b))


def mul(a,b):
    products=np.array([a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]])
    return down(products.min(axis=0)),up(products.max(axis=0))


def divide_positive(a,b):
    if not np.all(b[0]>0):
        raise ArithmeticError('The denominator interval must be strictly positive.')
    return mul(a,(down(1./b[1]),up(1./b[0])))


def transpose(a):
    return a[0].T,a[1].T


def matmul(a,b):
    if (a[0].ndim!=2 or b[0].ndim!=2 or a[0].shape[1]!=b[0].shape[0]
            or a[0].shape!=a[1].shape or b[0].shape!=b[1].shape):
        raise ValueError('Incompatible interval matrix dimensions.')
    out=point(np.zeros((a[0].shape[0],b[0].shape[1])))
    for k in range(a[0].shape[1]):
        out=add(out,mul((a[0][:,k,None],a[1][:,k,None]),
                        (b[0][None,k,:],b[1][None,k,:])))
    if not (np.isfinite(out[0]).all() and np.isfinite(out[1]).all()):
        raise ArithmeticError('Nonfinite matrix product enclosure.')
    return out


def sum_interval(a):
    if a[0].shape!=a[1].shape:
        raise ValueError('The sum requires matching lower and upper arrays.')
    out=point(0.)
    for lo,hi in zip(a[0].flat,a[1].flat):
        out=add(out,(lo,hi))
    return out


def norm_symmetric_upper(a):
    # The exact enclosed matrix must be symmetric. A row-sum bound then bounds
    # its spectral norm, even if the enclosing interval box is not symmetric.
    absolute=np.maximum(abs(a[0]),abs(a[1]))
    total=np.zeros(absolute.shape[0])
    for j in range(absolute.shape[1]):
        total=up(total+absolute[:,j])
    return float(total.max())


class IntervalVerifier:
    def __init__(self,a,c,d,rank,upper):
        self.a=np.array(a,dtype=float,copy=True)
        self.c=np.array(c,dtype=float,copy=True)
        self.d=np.array(d,dtype=float,copy=True)
        self.rank=int(rank)
        self.upper=float(upper)
        if self.a.ndim!=2 or self.a.shape[0]!=self.a.shape[1]:
            raise ValueError('The task matrix must be square.')
        self.n=self.a.shape[0]
        if (self.d.ndim!=1 or not self.d.size or self.c.shape!=(self.d.size,self.n,self.n)
                or rank!=self.rank or not 1<=self.rank<=self.n
                or not np.isfinite(self.upper) or self.upper<0):
            raise ValueError('Invalid rank, site dimensions or price domain.')
        if not all(np.isfinite(x).all() for x in (self.a,self.c,self.d)):
            raise ValueError('Nonfinite model inputs.')
        if not np.array_equal(self.a,self.a.T) or not np.array_equal(self.c,self.c.transpose(0,2,1)):
            raise ValueError('Inputs must be exactly symmetric.')
        self.eigen_cache={}
        self.f_cache={}

    def matrix(self,p,site):
        return add(neg(point(self.a)),mul(point(p),point(self.c[site])))

    def branch(self,p,site):
        key=(float(p),int(site))
        if key in self.eigen_cache:
            return self.eigen_cache[key]
        h=self.matrix(p,site)
        w,v=np.linalg.eigh(-self.a+p*self.c[site])
        if w.shape!=(self.n,) or v.shape!=(self.n,self.n):
            raise ValueError('Expected a complete square eigensystem proposal.')
        if not np.isfinite(w).all() or not np.all(w[:-1]<=w[1:]):
            raise ValueError('Expected finite eigenvalue proposals in nondecreasing order.')
        gram=matmul(point(v.T),point(v))
        eta=norm_symmetric_upper(sub(gram,point(np.eye(self.n))))
        if not eta<1.:
            raise ArithmeticError('Congruence basis not certified invertible.')
        b=matmul(point(v.T),matmul(h,point(v)))
        rho=norm_symmetric_upper(sub(b,point(np.diag(w))))
        delta=divide_positive(add(point(rho),mul(point(abs(w).max()),point(eta))),
                              sub(point(1.),point(eta)))[1]
        center=sum_interval(point(w[:self.rank]))
        error=mul(point(self.rank),point(delta))[1]
        result=add(add(center,(-error,error)),mul(point(p),point(self.d[site])))
        out=(float(result[0]),float(result[1]))
        if not np.isfinite(out).all():
            raise ArithmeticError('Nonfinite branch enclosure.')
        self.eigen_cache[key]=out
        return out

    def optimum(self,p):
        if p not in self.f_cache:
            values=[self.branch(p,s) for s in range(len(self.d))]
            self.f_cache[p]=min(x[0] for x in values),min(x[1] for x in values)
        return self.f_cache[p]

    def objective(self,u,p,site):
        # Interpret the stored basis as its exact polar orthonormalization Q.
        # ||UU^T-QQ^T||_* <= rank * ||U^T U-I||_2.
        if u.shape!=(self.n,self.rank):
            raise ValueError('Invalid preset basis shape.')
        gram=matmul(point(u.T),point(u))
        eta=norm_symmetric_upper(sub(gram,point(np.eye(self.rank))))
        if not eta<1.:
            raise ArithmeticError('Preset basis not certified full rank.')
        h=self.matrix(p,site)
        b=matmul(point(u.T),matmul(h,point(u)))
        center=sum_interval((np.diag(b[0]),np.diag(b[1])))
        error=mul(mul(point(self.rank),point(norm_symmetric_upper(h))),point(eta))[1]
        result=add(add(center,(-error,error)),mul(point(p),point(self.d[site])))
        if not np.isfinite(result).all():
            raise ArithmeticError('Nonfinite objective enclosure.')
        return result

    def menu_upper(self,bases,segments):
        segments=np.asarray(segments)
        if len(bases)==0 or segments.shape!=(len(bases),2):
            raise ValueError('Expected one price segment per preset.')
        if (segments[0,0]!=0. or segments[-1,1]!=self.upper
                or not np.array_equal(segments[:-1,1],segments[1:,0])
                or not np.all(segments[:,0]<=segments[:,1])):
            raise ValueError('Expected a contiguous ordered partition of the price domain.')
        rows=[]
        for u,(a,b) in zip(bases,segments):
            bounds=[]
            for site in range(len(self.d)):
                values=[float(sub(self.objective(u,p,site),self.optimum(p))[1]) for p in (a,b)]
                if not np.isfinite(values).all():
                    raise ArithmeticError('Nonfinite endpoint regret bound.')
                bounds.append(max(values))
            # Choose one fixed site for this whole segment. Convex regret then
            # extends both endpoint bounds to the complete closed segment.
            rows.append({'left':float(a),'right':float(b),'upper':min(bounds),
                         'site':int(np.argmin(bounds))})
        return {'upper':max(x['upper'] for x in rows),'segments':rows}

    def pair_lower(self,a,b,prices):
        if not 0<=a<b<=self.upper or len(prices)!=len(self.d):
            raise ValueError('Invalid witness interval or number of site prices.')
        vals=[]
        for site,p in enumerate(prices):
            if not a<=p<=b:
                raise ValueError('Site price outside the witness interval.')
            t=divide_positive(sub(point(p),point(a)),sub(point(b),point(a)))
            chord=add(mul(sub(point(1.),t),self.optimum(a)),mul(t,self.optimum(b)))
            value=sub(self.branch(p,site),chord)
            if not np.isfinite(value).all():
                raise ArithmeticError('Nonfinite witness-pair enclosure.')
            vals.append(float(value[0]))
        return {'lower':min(vals),'site_lower_bounds':vals}

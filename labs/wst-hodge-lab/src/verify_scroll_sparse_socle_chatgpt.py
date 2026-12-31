#!/usr/bin/env python3
"""Sparse, certificate-gated modular left kernel for quartic socle.
No dense Macaulay LU. A returned witness is checked against every column.
An unlucky finite-field CG breakdown is a retry, never a success.
"""
import argparse, json, time
from fractions import Fraction
from pathlib import Path
import numpy as np
try:
    from scipy.sparse import coo_matrix
except ImportError:
    coo_matrix = None

class IntCSR:
    """Integer-only CSR fallback; no scipy or floating-point operations."""
    def __init__(self, rows, cols, vals, shape):
        self.shape=shape
        self.nnz=len(vals)
        self.rows=np.asarray(rows,dtype=np.int64)
        self.cols=np.asarray(cols,dtype=np.int64)
        self.vals=np.asarray(vals,dtype=np.int64)
        order=np.argsort(self.rows,kind="stable")
        self.ind=self.cols[order]
        self.data=self.vals[order]
        self.nonempty,self.starts=np.unique(self.rows[order],return_index=True)
    def __matmul__(self,v):
        r=np.zeros(self.shape[0],dtype=np.int64)
        if self.nnz:
            r[self.nonempty]=np.add.reduceat(self.data*v[self.ind],self.starts)
        return r
    @property
    def T(self):
        return IntCSR(self.cols,self.rows,self.vals,self.shape[::-1])
    def tocsr(self):
        return self


def mons(d,n=6):
    if n==1:
        yield (d,)
    else:
        for a in range(d+1):
            for e in mons(d-a,n-1):
                yield (a,)+e

def modq(c,p):
    c=Fraction(c)
    return c.numerator*pow(c.denominator,-1,p)%p

def parse(rows,p):
    return {tuple(e):modq(c,p) for e,c in rows if modq(c,p)}

def diff(f,i,p):
    out={}
    for e,c in f.items():
        if e[i]:
            v=list(e);v[i]-=1;out[tuple(v)]=(c*e[i])%p
    return {e:c for e,c in out.items() if c}

def addexp(a,b): return tuple(x+y for x,y in zip(a,b))

def mul(f,g,p):
    out={}
    for e,c in f.items():
        for a,b in g.items():
            t=addexp(e,a);out[t]=(out.get(t,0)+c*b)%p
    return {e:c for e,c in out.items() if c}

def add(f,g,sgn,p):
    for e,c in g.items():
        f[e]=(f.get(e,0)+sgn*c)%p

def hessian(f,p):
    hs=[[diff(diff(f,i,p),j,p) for j in range(6)] for i in range(6)]
    dp={0:{(0,)*6:1}}
    for i in range(6):
        nxt={}
        for mask,poly in dp.items():
            for j in range(6):
                if mask>>j&1: continue
                new=mask|1<<j
                sgn=(-1)**((mask>>(j+1)).bit_count())
                add(nxt.setdefault(new,{}),mul(poly,hs[i][j],p),sgn,p)
        dp=nxt
    return dp[63]

def macaulay(f,p):
    rows=list(mons(12));ri={e:i for i,e in enumerate(rows)}
    I=[];J=[];V=[];j=0
    for i in range(6):
        g=diff(f,i,p)
        for e in mons(9):
            for a,c in g.items():
                I.append(ri[addexp(e,a)]);J.append(j);V.append(c)
            j+=1
    A=(coo_matrix((np.array(V,dtype=np.int64),(I,J)),shape=(len(rows),j)).tocsr() if coo_matrix is not None else IntCSR(I,J,V,(len(rows),j)))
    return A,rows

def left_kernel(A,p,anchor,tries=16):
    m,n=A.shape;AT=A.T.tocsr()
    if max(m,n)*p*p>=2**62: raise ValueError('unsafe arithmetic bound')
    rng=np.random.default_rng(555)
    e=np.zeros(m,dtype=np.int64);e[anchor]=1
    for attempt in range(tries):
        weight=rng.integers(1,p,size=n,dtype=np.int64)
        def B(v):
            w=(AT@v)%p
            w=(w*weight)%p
            r=(A@w)%p;r[anchor]=(r[anchor]+v[anchor])%p
            return r
        y=np.zeros(m,dtype=np.int64);r=e.copy();d=r.copy();rr=int(r@r)%p
        for step in range(m+1):
            v=B(d);den=int(d@v)%p
            if not rr or not den: break
            a=rr*pow(den,-1,p)%p
            y=(y+a*d)%p;r=(r-a*v)%p
            if not r.any():
                if not ((AT@y)%p).any() and y[anchor]==1:
                    return y,attempt,step+1
                break
            rr1=int(r@r)%p
            if not rr1: break
            d=(r+(rr1*pow(rr,-1,p)%p)*d)%p;rr=rr1
    raise RuntimeError('no verified kernel: bad anchor/finite field breakdown')

def solve(witness,p,tries):
    t=time.monotonic();doc=json.loads(Path(witness).read_text())
    f=parse(doc['F'],p);P=parse(doc['supertrace_P'],p)
    A,rows=macaulay(f,p);ri={e:i for i,e in enumerate(rows)}
    # use a nonzero Hessian coefficient as candidate anchor, try others if needed
    H=hessian(f,p);anchors=[ri[e] for e,v in H.items() if v]
    errors=[]
    for anchor in anchors[:8]:
        try:
            y,attempt,k=left_kernel(A,p,anchor,tries)
            yd=lambda q:sum(int(y[ri[e]])*c for e,c in q.items())%p
            yh=yd(H)
            if not yh: raise RuntimeError('zero Hessian pairing')
            phi=yd(mul(P,{(2,2,2,0,0,0):1},p))*pow(yh,-1,p)%p
            s=yd(mul(P,P,p))*pow(yh,-1,p)%p
            Q=-729*pow(4,-1,p)*s%p
            return {'p':p,'shape':A.shape,'nnz':A.nnz,'anchor':rows[anchor],
                    'attempt':attempt,'iterations':k,'full_left_kernel_check':True,
                    'phi':phi,'s':s,'Q':Q,'lambda2':16*phi*phi*pow(Q,-1,p)%p if Q else None,
                    'elapsed_s':round(time.monotonic()-t,3)}
        except RuntimeError as exc:
            errors.append(str(exc))
    raise RuntimeError(errors)

def test():
    # Fermat ring: unique degree 12 monomial all exponents 2 survives.
    p=10007;F={tuple(4 if i==j else 0 for i in range(6)):1 for j in range(6)}
    A,rows=macaulay(F,p);anchor=rows.index((2,)*6)
    y,a,k=left_kernel(A,p,anchor,3)
    assert int(y.sum())==1 and y[anchor]==1
    H=hessian(F,p);assert H=={(2,)*6:pow(12,6,p)}
    print({'test':'Fermat exact sparse kernel and Hessian','shape':A.shape,'nnz':A.nnz,'iterations':k})

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('witness',nargs='?')
    ap.add_argument('--prime',type=int,default=10007);ap.add_argument('--tries',type=int,default=4)
    ap.add_argument('--selftest',action='store_true');a=ap.parse_args()
    if a.selftest: test()
    else: print(json.dumps(solve(a.witness,a.prime,a.tries),sort_keys=True))

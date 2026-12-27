"""Bounded separable multivariate NTT for exact Gaussian-rational polynomials.

Ordered exponent tuples are decoded mathematical coordinates, not WST wire
identities. The certificate carries only the possible Minkowski support.
"""
from dataclasses import dataclass
from fractions import Fraction
from itertools import islice
from math import prod
import numpy as np
from .modular_polynomial import _coeff,clear,select_primes,reconstruct,PRIMES
from .modular_ntt import _plan
MAX_AXES=4
MAX_TERMS=129
MAX_EXPONENT=32
MAX_CELLS=16384
MAX_SUPPORT=4096

def polynomial(d,rows):
    if type(d) is not int or not 1<=d<=MAX_AXES:raise ValueError("parameter count")
    rows=tuple(islice(iter(rows),MAX_TERMS+1))
    if len(rows)>MAX_TERMS:raise ValueError("input support cap")
    out={}
    for k,c in rows:
        if type(k) is not tuple or len(k)!=d or any(type(v) is not int or not 0<=v<=MAX_EXPONENT for v in k) or k in out:raise ValueError("exponent tuple")
        out[k]=_coeff(c)
    return tuple((k,c) for k,c in sorted(out.items()) if c!=(0,0))

def geometry(d,a,b):
    shape=tuple(1<<(max((k[i] for k,c in a),default=0)+max((k[i] for k,c in b),default=0)).bit_length() for i in range(d))
    if prod(shape)>MAX_CELLS:raise ValueError("padded cell budget")
    support=set()
    for k,c in a:
        for l,f in b:
            support.add(tuple(x+y for x,y in zip(k,l)))
            if len(support)>MAX_SUPPORT:raise ValueError("output support cap")
    return shape,tuple(sorted(support))

def _clear(rows):
    if not rows:return (),1
    values,d=clear(tuple(c for _,c in rows))
    return tuple((k,c) for (k,_),c in zip(rows,values)),d

def _bound(a,b):
    return 2*min(len(a),len(b))*max((abs(x) for k,c in a for x in c),default=0)*max((abs(x) for k,c in b for x in c),default=0)

def axis_transform(a,p,axis,inverse=False):
    n=a.shape[axis];perm,stages=_plan(p,n,inverse)
    moved=np.moveaxis(a,axis,-1)
    work=np.ascontiguousarray(moved[...,perm])
    width=2
    for tw in stages:
        rows=work.reshape(-1,width);half=width//2
        left=rows[:,:half].copy();right=(rows[:,half:]*tw)%p
        rows[:,:half]=(left+right)%p
        rows[:,half:]=(left-right)%p
        width*=2
    if inverse:work=(work*pow(n,-1,p))%p
    return np.moveaxis(work,-1,axis)

def transform(a,p,inverse=False):
    a=np.asarray(a)
    if type(p) is not int or p not in PRIMES or type(inverse) is not bool or not 1<=a.ndim<=MAX_AXES+1 or a.size>2*MAX_CELLS or a.dtype.kind not in "iu" or np.any(a<0) or np.any(a>=p):raise ValueError("canonical residue grid")
    if a.ndim<2 or a.shape[0]!=2:raise ValueError("Gaussian channels")
    a=a.astype(np.int64,copy=True)
    for axis in range(1,a.ndim):a=axis_transform(a,p,axis,inverse)
    return a

def image(a,b,shape,support,p):
    if not support:return ()
    x=np.zeros((2,)+shape,dtype=np.int64);y=np.zeros_like(x)
    for k,c in a:x[(slice(None),)+k]=[v%p for v in c]
    for k,c in b:y[(slice(None),)+k]=[v%p for v in c]
    ar,ai=transform(x,p);br,bi=transform(y,p)
    z=transform(np.stack(((ar*br-ai*bi)%p,(ar*bi+ai*br)%p)),p,True)
    return tuple((int(z[(0,)+k]),int(z[(1,)+k])) for k in support)

def _reconstruct(images,ps,B,count):
    if any(len(rows)!=count for rows in images):raise ValueError("image dimensions")
    return tuple(c for start in range(0,count,257) for c in reconstruct(tuple(rows[start:start+257] for rows in images),ps,B))

@dataclass(frozen=True)
class Product:
    dimensions:int
    left:tuple
    right:tuple
    shape:tuple
    support:tuple
    denominator:int
    bound:int
    primes:tuple
    images:tuple
    coefficients:tuple

def multiply(d,a,b):
    a=polynomial(d,a);b=polynomial(d,b);shape,support=geometry(d,a,b)
    x,f=_clear(a);y,g=_clear(b);B=_bound(x,y);ps=select_primes(B)
    images=tuple(image(x,y,shape,support,p) for p in ps)
    z=_reconstruct(images,ps,B,len(support))
    coeff=tuple((k,tuple(Fraction(v,f*g) for v in c)) for k,c in zip(support,z) if c!=(0,0))
    return Product(d,a,b,shape,support,f*g,B,ps,images,coeff)

def reference(d,a,b):
    a=polynomial(d,a);b=polynomial(d,b);out={}
    for k,(r,s) in a:
        for l,(u,v) in b:
            j=tuple(x+y for x,y in zip(k,l))
            re,im=out.get(j,(Fraction(0),Fraction(0)))
            out[j]=(re+r*u-s*v,im+r*v+s*u)
    return tuple((k,c) for k,c in sorted(out.items()) if c!=(0,0))

def verify(c):
    if type(c) is not Product:raise ValueError("certificate type")
    d=c.dimensions;a=polynomial(d,c.left);b=polynomial(d,c.right)
    shape,support=geometry(d,a,b);x,f=_clear(a);y,g=_clear(b);B=_bound(x,y);ps=select_primes(B)
    if (a,b,shape,support,f*g,B,ps)!=(c.left,c.right,c.shape,c.support,c.denominator,c.bound,c.primes) or len(c.images)!=len(ps):raise ValueError("certificate parameters")
    z=_reconstruct(c.images,ps,B,len(support))
    coeff=tuple((k,tuple(Fraction(v,f*g) for v in row)) for k,row in zip(support,z) if row!=(0,0))
    if coeff!=c.coefficients or coeff!=reference(d,a,b):raise ValueError("exact convolution mismatch")
    return True

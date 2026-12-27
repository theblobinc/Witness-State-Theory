"""Exact radix-two number-theoretic convolution for Gaussian integers.

Two independent residue channels are transformed over each prime field.
Complex multiplication is implemented in the pair algebra, not by assuming
that a square root of minus one exists in the prime field.
"""
from fractions import Fraction
from functools import lru_cache
import numpy as np
from .modular_polynomial import PRIMES,MAX_TERMS,Product,polynomial,clear,bound,select_primes,reconstruct
ROOTS={998244353:3,1004535809:3,469762049:3,167772161:3,754974721:11,1224736769:3}
MAX_N=512
@lru_cache(maxsize=64)
def _plan(p,n,inverse):
    if type(p) is not int or p not in ROOTS or type(n) is not int or not 1<=n<=MAX_N or n&(n-1) or (p-1)%n:raise ValueError("NTT profile")
    root=pow(ROOTS[p],(p-1)//n,p)
    if pow(root,n,p)!=1 or (n>1 and pow(root,n//2,p)==1):raise ValueError("root order")
    if inverse:root=pow(root,-1,p)
    bits=n.bit_length()-1
    permutation=np.array([int(format(i,"0%db"%bits)[::-1],2) if bits else 0 for i in range(n)],dtype=np.int64)
    # Immutable arrays backed by bytes; a cached plan cannot be mutated.
    perm=np.frombuffer(permutation.tobytes(),dtype=np.int64)
    stages=[];width=2
    while width<=n:
        w=pow(root,n//width,p)
        stages.append(np.frombuffer(np.array([pow(w,j,p) for j in range(width//2)],dtype=np.int64).tobytes(),dtype=np.int64))
        width*=2
    return perm,tuple(stages)

def transform(values,p,inverse=False):
    if type(inverse) is not bool:raise ValueError("direction")
    a=np.asarray(values)
    if a.ndim!=1 or a.dtype.kind not in "iu" or not 1<=len(a)<=MAX_N or np.any(a<0) or np.any(a>=p):raise ValueError("canonical residue vector")
    n=len(a);perm,stages=_plan(p,n,inverse)
    a=a[perm].astype(np.int64,copy=True)
    width=2
    for tw in stages:
        rows=a.reshape(-1,width);half=width//2
        left=rows[:,:half].copy()
        right=(rows[:,half:]*tw)%p
        rows[:,:half]=(left+right)%p
        rows[:,half:]=(left-right)%p
        width*=2
    if inverse:a=(a*pow(n,-1,p))%p
    return a

def image(a,b,p):
    if type(p) is not int or p not in ROOTS:raise ValueError("prime profile")
    a=tuple(a);b=tuple(b)
    if any(not 1<=len(v)<=MAX_TERMS for v in (a,b)) or any(type(c) not in (tuple,list) or len(c)!=2 or any(type(v) is not int for v in c) for rows in (a,b) for c in rows):raise ValueError("integer polynomial")
    count=len(a)+len(b)-1;n=1<<(count-1).bit_length()
    x=np.zeros((2,n),dtype=np.int64);y=np.zeros((2,n),dtype=np.int64)
    x[:,:len(a)]=np.array([[v%p for v in c] for c in a],dtype=np.int64).T
    y[:,:len(b)]=np.array([[v%p for v in c] for c in b],dtype=np.int64).T
    ar,ai=(transform(v,p) for v in x)
    br,bi=(transform(v,p) for v in y)
    real=transform((ar*br-ai*bi)%p,p,True)
    imag=transform((ar*bi+ai*br)%p,p,True)
    return tuple((int(r),int(i)) for r,i in zip(real[:count],imag[:count]))

def multiply(a,b):
    a=polynomial(a);b=polynomial(b)
    x,d=clear(a);y,e=clear(b);B=bound(x,y);ps=select_primes(B)
    images=tuple(image(x,y,p) for p in ps)
    z=reconstruct(images,ps,B)
    return Product(a,b,d*e,B,ps,images,tuple(tuple(Fraction(v,d*e) for v in row) for row in z))

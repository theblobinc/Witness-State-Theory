"""Orthogonal Hermitian operator basis for arbitrary finite local dimensions.
No spherical constraint. Basis entries are Gaussian integers; norms are integers.
Dense reference only: storage and runtime grow exponentially in subsystem count.
"""
from itertools import product
from math import prod
import numpy as np
from .core import density,dims_checked,tensor

def local_basis(d):
    if type(d) is not int or d<2: raise ValueError("dimension")
    out=[("I",np.eye(d,dtype=complex),d)]
    for i in range(d):
        for j in range(i+1,d):
            s=np.zeros((d,d),complex); s[i,j]=s[j,i]=1
            a=np.zeros((d,d),complex); a[i,j]=-1j; a[j,i]=1j
            out.extend([(f"S{i}:{j}",s,2),(f"A{i}:{j}",a,2)])
    for k in range(1,d):
        z=np.zeros((d,d),complex)
        z[range(k),range(k)]=1; z[k,k]=-k
        out.append((f"D{k}",z,k*(k+1)))
    return out

def operator_basis(dims):
    dims=dims_checked(dims)
    for factors in product(*(local_basis(d) for d in dims)):
        yield tuple(x[0] for x in factors),tensor(*(x[1] for x in factors)),prod(x[2] for x in factors)

def coordinates(rho,dims):
    dims=dims_checked(dims); rho=density(rho)
    if rho.shape!=(prod(dims),)*2: raise ValueError("dimension mismatch")
    return {key:float(np.trace(rho@b).real) for key,b,_ in operator_basis(dims)}

def reconstruct(c,dims):
    dims=dims_checked(dims); n=prod(dims)
    r=np.zeros((n,n),complex); seen=set()
    for key,b,norm in operator_basis(dims):
        if key not in c: raise ValueError("missing coordinate")
        v=c[key]
        if not np.isscalar(v) or not np.isrealobj(v) or not np.isfinite(v): raise ValueError("invalid coordinate")
        r+=float(v)*b/norm; seen.add(key)
    if set(c)!=seen: raise ValueError("unexpected coordinate")
    return density(r)

def support(key): return tuple(i for i,x in enumerate(key) if x!="I")

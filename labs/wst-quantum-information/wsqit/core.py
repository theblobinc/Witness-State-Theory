"""Dense finite-dimensional quantum reference kernels. Basis: big endian, C order.
Numerical acceptance is not a proof of exact positivity or equality."""
import numpy as np
from itertools import product
I=np.eye(2,dtype=complex)
X=np.array([[0,1],[1,0]],complex)
Y=np.array([[0,-1j],[1j,0]],complex)
Z=np.diag([1,-1]).astype(complex)
PAULI=(I,X,Y,Z)
H=(X+Z)/np.sqrt(2)
CNOT=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]],complex)
def dims_checked(dims):
    dims=tuple(dims)
    if not dims or any(type(d) is not int or d<2 for d in dims): raise ValueError("invalid subsystem dimensions")
    return dims
def density(a,tol=1e-10):
    a=np.asarray(a,dtype=complex)
    if a.ndim!=2 or a.shape[0]!=a.shape[1] or not a.size or not np.isfinite(a).all(): raise ValueError("invalid matrix")
    if not np.allclose(a,a.conj().T,atol=tol,rtol=0) or abs(np.trace(a)-1)>tol: raise ValueError("not Hermitian trace one")
    if np.linalg.eigvalsh((a+a.conj().T)/2).min() < -tol: raise ValueError("not positive")
    return a
def pure(v):
    v=np.asarray(v,complex)
    if v.ndim!=1 or not np.isfinite(v).all() or abs(np.vdot(v,v)-1)>1e-10: raise ValueError("invalid normalized ket")
    return density(np.outer(v,v.conj()))
def tensor(*xs):
    if not xs: raise ValueError("empty tensor")
    out=xs[0]
    for x in xs[1:]: out=np.kron(out,x)
    return out
def partial_trace(rho,dims,keep):
    dims=dims_checked(dims); keep=tuple(keep); rho=density(rho)
    if rho.shape!=(np.prod(dims),)*2 or tuple(sorted(set(keep)))!=keep or any(type(i) is not int or not 0<=i<len(dims) for i in keep): raise ValueError("invalid subsystem selection")
    a=rho.reshape(dims+dims); ds=list(dims)
    for i in reversed(range(len(dims))):
        if i not in keep: a=np.trace(a,axis1=i,axis2=i+len(ds)); ds.pop(i)
    d=int(np.prod(ds)); return density(a.reshape(d,d))
def expectation(rho,op):
    rho=density(rho); op=np.asarray(op,complex)
    if op.shape!=rho.shape or not np.isfinite(op).all() or not np.allclose(op,op.conj().T,atol=1e-10,rtol=0): raise ValueError("invalid observable")
    return float(np.trace(rho@op).real)
def bloch(rho): return np.array([expectation(rho,p) for p in PAULI[1:]])
def from_bloch(r):
    r=np.asarray(r,float)
    if r.shape!=(3,) or not np.isfinite(r).all() or np.linalg.norm(r)>1+1e-10: raise ValueError("outside Bloch ball")
    return density((I+sum(t*p for t,p in zip(r,PAULI[1:])))/2)
def pauli_coordinates(rho,n):
    rho=density(rho)
    if type(n) is not int or n<1 or rho.shape!=(2**n,)*2: raise ValueError("invalid qubit count")
    return {''.join('IXYZ'[i] for i in k):expectation(rho,tensor(*(PAULI[i] for i in k))) for k in product(range(4),repeat=n)}
def from_pauli(c,n):
    keys={''.join(k) for k in product('IXYZ',repeat=n)}
    if set(c)!=keys: raise ValueError("incomplete coordinates")
    return density(sum(v*tensor(*(PAULI['IXYZ'.index(i)] for i in k)) for k,v in c.items())/2**n)
def channel(rho,kraus):
    rho=density(rho); ks=[np.asarray(k,complex) for k in kraus]
    if not ks or any(k.ndim!=2 or k.shape!=ks[0].shape or k.shape[1]!=len(rho) or not np.isfinite(k).all() for k in ks): raise ValueError("invalid Kraus operators")
    if not np.allclose(sum(k.conj().T@k for k in ks),np.eye(len(rho)),atol=1e-10,rtol=0): raise ValueError("not trace preserving")
    return density(sum(k@rho@k.conj().T for k in ks))
def measurement(rho,effects):
    rho=density(rho); es=[np.asarray(e,complex) for e in effects]
    if not es or any(e.shape!=rho.shape or not np.isfinite(e).all() or not np.allclose(e,e.conj().T,atol=1e-10,rtol=0) or np.linalg.eigvalsh(e).min() < -1e-10 for e in es): raise ValueError("invalid POVM")
    if not np.allclose(sum(es),np.eye(len(rho)),atol=1e-10,rtol=0): raise ValueError("incomplete POVM")
    return np.array([expectation(rho,e) for e in es])
def entropy(rho):
    p=np.linalg.eigvalsh(density(rho)); p=p[p>0]; return float(-np.sum(p*np.log2(p)))
def partial_transpose(rho,da,db):
    rho=density(rho)
    if rho.shape!=(da*db,)*2: raise ValueError("dimension mismatch")
    return rho.reshape(da,db,da,db).transpose(0,3,2,1).reshape(da*db,da*db)
def negativity(rho,da,db): return float(np.maximum(-np.linalg.eigvalsh(partial_transpose(rho,da,db)),0).sum())

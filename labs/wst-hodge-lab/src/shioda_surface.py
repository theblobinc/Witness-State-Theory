"""Exact integral Hodge Fourier lattice for the Fermat sextic surface."""
from itertools import product
import numpy as np
from collections import Counter
from orbit_saturation import sha
from independent_rank import rank_mod2,rank_mod3

M=6
G3=np.array(list(product(range(M),repeat=3)),dtype=np.int64)
G5=np.array(list(product(range(M),repeat=5)),dtype=np.int64)
AFF5=(slice(0,5),)*5
# Tr(Q(zeta6)/Q), twice the real part of zeta6^k.
TRACE=np.array([2,1,-1,-2,-1,1],dtype=np.int64)

def hodge(n):
    return tuple(a for a in product(range(1,M),repeat=n+2) if sum(a)==M*(n+2)//2)

def relation_rows(m,p):
    """Exact mod-p dependencies, each pivot at a distinct dependent row."""
    piv={};out=[]
    for i,row in enumerate(m):
        a=row.copy()%p;c=np.zeros(len(m),dtype=np.int64);c[i]=1
        for j,(v,w) in piv.items():
            if a[j]:
                f=a[j];a=(a-f*v)%p;c=(c-f*w)%p
        ix=np.flatnonzero(a)
        if len(ix):
            j=int(ix[0]);f=pow(int(a[j]),-1,p);piv[j]=(a*f%p,c*f%p)
        else:
            c[c>p//2]-=p
            out.append((i,c))
    return out

def saturation(m,p):
    rounds=[]
    for step in range(10):
        rel=relation_rows(m,p)
        if not rel:return m,rounds
        new=m.copy()
        for i,c in rel:
            v=c@m
            if c[i]!=1 or np.any(v%p):raise ValueError("bad saturation relation")
            new[i]=v//p
        m=new;rounds.append(len(rel))
    raise RuntimeError("saturation cap")

def lattice():
    H=hodge(2)
    if len(H)!=85:raise ValueError("surface Hodge dimension")
    rows=[]
    for a in H:
        b=tuple(6-x for x in a)
        if a>b:continue
        k=G3@np.array(a[:3])%6
        if a==b:rows.append(np.where(k==0,1,-1))
        else:rows.extend([TRACE[k],TRACE[(k+1)%6]])
    m=np.array(rows,dtype=np.int64)
    if m.shape!=(85,216):raise ValueError("trace basis shape")
    initial=sha(m)
    steps={}
    for p in (2,3):
        m,r=saturation(m,p);steps[str(p)]=r
    if rank_mod2(m)!=85 or rank_mod3(m)!=85:raise ValueError("not saturated")
    return m,{"hodge_characters":len(H),"initial_sha256":initial,"basis_sha256":sha(m),"saturation_rounds":steps,"rank_mod2":85,"rank_mod3":85,"max_entry":int(np.max(np.abs(m)))}

def line():
    # Both pairs use x_i = mu x_j. Convention sign is immaterial for
    # testing the image lattice. Product of two first differences.
    d=np.array([1,-1,0,0,0,0])
    return d[(G3[:,0]-G3[:,1])%6]*d[G3[:,2]]

def push(v,w):
    """Candidate transfer: push along block-action map, solve glue difference."""
    v=v.reshape((6,)*3);w=w.reshape((6,)*3)
    a=np.zeros((6,)*5,dtype=np.int64)
    for k in range(6):
        # g=(u0-k,u1-k,u2-k,v0-k,v1-k); k is v2.
        x=np.roll(v,(-k,)*3,axis=(0,1,2));y=np.roll(w[:,:,k],(-k,)*2,axis=(0,1))
        a+=x[:,:,:,None,None]*y[None,None,None,:,:]
    # h=(1,1,1,0,0); solve b(g)-b(g-h)=a(g), with zero h-average.
    b=np.zeros_like(a)
    a_sum=sum(np.roll(a,(k,)*3,axis=(0,1,2)) for k in range(6))
    if np.any(a_sum):raise ValueError("nonzero glue-zero component")
    # Zero-mean inverse of 1-shift on the glue orbit.
    for k in range(6):
        b+=(5-k)*np.roll(a,(k,)*3,axis=(0,1,2))
    if np.any(b%6):raise ValueError("nonintegral transfer")
    b//=6
    if not np.array_equal(b-np.roll(b,(1,)*3,axis=(0,1,2)),a):raise ValueError("glue difference mismatch")
    if np.any(sum(np.roll(b,(k,)*3,axis=(0,1,2)) for k in range(6))):raise ValueError("glue average")
    return b

if __name__=="__main__":
    m,meta=lattice(); print(meta,flush=True);print("line push",np.unique(push(line(),line()),return_counts=True))

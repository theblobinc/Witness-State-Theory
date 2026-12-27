"""Fermat fourfold degree census and linear-plane rank certificates."""
from itertools import product
from math import gcd
from pathlib import Path
import json
import numpy as np
from orbit_saturation import sha

def matchings(items):
    if not items:
        yield ()
        return
    a=items[0]
    for b in items[1:]:
        for tail in matchings(tuple(x for x in items[1:] if x!=b)):
            yield ((a,b),)+tail

def hodge(m):
    units=[k for k in range(1,m) if gcd(k,m)==1]
    return tuple(a for a in product(range(1,m),repeat=6) if all(sum(k*x%m for x in a)==3*m for k in units))

def linear_support(m):
    # Every matching with nonzero complementary character pairs.
    H=set()
    for p in matchings(tuple(range(6))):
        for a in product(range(1,m),repeat=3):
            v=[0]*6
            for (i,j),k in zip(p,a):v[i]=k;v[j]=m-k
            H.add(tuple(v))
    return H

def plane_rows(m):
    g=np.array(list(product(range(m-1),repeat=5)),dtype=np.int16)
    g=np.column_stack([g,np.zeros(len(g),dtype=np.int16)])
    d=np.zeros(m,dtype=np.int8);d[0]=1;d[1]=-1
    rows=[];desc=[]
    for pairs in matchings(tuple(range(6))):
        dif=[(g[:,i]-g[:,j])%m for i,j in pairs]
        for t in product(range(m),repeat=3):
            rows.append(d[(dif[0]+t[0])%m]*d[(dif[1]+t[1])%m]*d[(dif[2]+t[2])%m])
            desc.append((pairs,t))
    return np.array(rows,dtype=np.int8),desc

def modular_elimination(m,p):
    a=np.array(m%p,dtype=np.int16);ids=np.arange(len(a));cols=[];rows=[];det=1;k=0
    for j in range(a.shape[1]):
        nz=np.flatnonzero(a[k:,j])
        if not len(nz):continue
        i=k+int(nz[0]);a[[k,i]]=a[[i,k]];ids[[k,i]]=ids[[i,k]]
        v=int(a[k,j]);det=det*v%p
        a[k,j:]=a[k,j:]*pow(v,-1,p)%p
        ix=np.flatnonzero(a[k+1:,j])+k+1
        # Work on the nonzero rows only.
        a[ix,j:]=(a[ix,j:]-a[ix,j,None]*a[k,j:])%p
        cols.append(j);rows.append(int(ids[k]));k+=1
        if k==len(a):break
    return k,rows,cols,det

def minor_det(a,p):
    # independent minor-only elimination, different pivot strategy: columns.
    a=np.array(a%p,dtype=np.int64);n=len(a);d=1
    for i in range(n):
        nz=np.flatnonzero(a[i,i:])
        if not len(nz):return 0
        j=i+int(nz[-1])
        if j!=i:a[:,[i,j]]=a[:,[j,i]];d=-d
        v=int(a[i,i]);d=d*v%p
        a[i+1:,i:]=(a[i+1:,i:]-a[i+1:,i,None]*pow(v,-1,p)*a[i,i:])%p
    return d%p

def run():
    out=[]
    for m in (3,4,5,6,7,8,9,10):
        H=set(hodge(m));L=linear_support(m)
        if not L<=H:raise ValueError("bad linear support")
        rec={"degree":m,"primitive_rational_hodge_rank":len(H),"linear_character_rank":len(L),"character_deficit":len(H-L)}
        if m in (3,4,5):
            a,desc=plane_rows(m);p=2 if m==4 else m
            rank,rows,cols,det=modular_elimination(a,p)
            md=minor_det(a[np.ix_(rows,cols)],p)
            if md!=det or not md or rank!=len(H):raise ValueError("rank verification")
            rec.update(matrix_shape=list(a.shape),matrix_sha256=sha(a),prime=p,rank_mod_p=rank,minor_det=md,pivot_rows=rows,pivot_columns=cols,verified_full_rank=True)
        print({k:v for k,v in rec.items() if not k.startswith("pivot")},flush=True);out.append(rec)
    return {"schema":"wst-hodge-fermat-degree-scan/v1","degrees":out,"scope":"rational Galois character census; arithmetic plane-row rank controls at degree primes, conditional on general Pham/linear-period comparison"}

if __name__=="__main__":
    import sys
    r=run();Path(sys.argv[1]).write_text(json.dumps(r,sort_keys=True,indent=2)+"\n")

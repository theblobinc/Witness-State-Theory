"""Explicit rational curve decomposition and exact integral lattice membership."""
from itertools import permutations,product
from fractions import Fraction
import json
from pathlib import Path
import numpy as np
from shioda_surface import lattice,G3
from shioda_controls import permute_period
from surface_curves import periods
from cone_completion import pairing
from orbit_saturation import sha

def curve_rows(kinds):
    rows=[];desc=[];seen=set()
    for k in kinds:
        v=periods(k)
        for p in permutations(range(4)):
            w=permute_period(v,p).reshape((6,)*3)
            for t in product(range(6),repeat=3):
                a=np.roll(w,t,axis=(0,1,2)).ravel()
                s=1 if a[np.flatnonzero(a)[0]]>0 else -1
                a=a*s;key=a.tobytes()
                if key in seen:continue
                seen.add(key);rows.append(a);desc.append({"kind":k,"permutation":list(p),"shift":list(t),"sign":s,"degree":s*(1 if k=="line" else 6)})
    return np.array(rows),desc

def hnf_rows(rows):
    """Row Hermite reduction with an integer transformation witness."""
    A=np.array(rows,dtype=object);T=np.eye(len(A),dtype=object);pivots=[];k=0
    for j in range(A.shape[1]):
        ix=next((i for i in range(k,len(A)) if A[i,j]),None)
        if ix is None:continue
        A[[k,ix]]=A[[ix,k]];T[[k,ix]]=T[[ix,k]]
        for i in range(k+1,len(A)):
            while A[i,j]:
                q=A[k,j]//A[i,j]
                A[k]-=q*A[i];T[k]-=q*T[i]
                A[[k,i]]=A[[i,k]];T[[k,i]]=T[[i,k]]
        if A[k,j]<0:A[k]*=-1;T[k]*=-1
        # Canonical reduction of earlier rows, preserving their leading pivots.
        for i in range(k):
            q=A[i,j]//A[k,j]
            if q:A[i]-=q*A[k];T[i]-=q*T[k]
        pivots.append(j);k+=1
        if k==len(A):break
    if np.any(A[k:]):raise ValueError("incomplete reduction")
    if not np.array_equal(T[:k]@rows.astype(object),A[:k]):raise ValueError("basis witness")
    return A[:k],T[:k],pivots

def decompose(target,A,T,pivots):
    r=np.array([Fraction(int(x)) for x in target],dtype=object);coef=np.zeros(T.shape[1],dtype=object)
    for i,j in enumerate(pivots):
        q=r[j]/A[i,j];r-=q*A[i];coef+=q*T[i]
    if np.any(r):raise ValueError("outside rational span")
    from math import lcm
    den=lcm(*(Fraction(x).denominator for x in coef))
    c=np.array([int(x*den) for x in coef],dtype=object)
    return den,c

def compact_search(target,time_limit=30):
    """Optional MILP search; the exact replay, not the optimizer, is the certificate."""
    from scipy.optimize import milp,Bounds,LinearConstraint
    from scipy.sparse import csc_matrix
    rows,desc=curve_rows(("line","aoki","diagonal","weighted"));n=len(rows)
    b=3*target
    sol=milp(np.ones(2*n),integrality=np.ones(2*n),bounds=Bounds(0,20),
             constraints=LinearConstraint(csc_matrix(np.hstack((rows.T,-rows.T))),b,b),
             options={"time_limit":time_limit})
    if sol.x is None:raise ValueError("no feasible candidate")
    c=np.rint(sol.x[:n]-sol.x[n:]).astype(np.int64)
    if not np.array_equal(c@rows,b):raise ValueError("candidate does not replay exactly")
    degree=sum(int(x)*d["degree"] for x,d in zip(c,desc))
    if degree%6:raise ValueError("degree correction")
    return {"multiplier":3,"term_count":int(np.count_nonzero(c)),"l1":int(np.sum(abs(c))),
      "max_abs_coefficient":int(np.max(abs(c))),"numerator_degree":degree,
      "hyperplane_coefficient":-degree//6,
      "terms":[dict(d,coefficient=int(x)) for x,d in zip(c,desc) if x]}

if __name__=="__main__":
    import sys
    r=compact_search(lattice()[0][53])
    Path(sys.argv[1]).write_text(json.dumps(r,indent=2,sort_keys=True)+"\n")
    print({k:v for k,v in r.items() if k!="terms"},flush=True)

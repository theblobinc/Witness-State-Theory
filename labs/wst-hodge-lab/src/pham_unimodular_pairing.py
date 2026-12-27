"""Independent full Betti Gram determinant from the integral Pham basis.

Integral Poincare duality predicts unimodularity after adjoining a
degree-one plane. Check it using group-ring coefficients, a direct
linear period control, and exact determinant arithmetic.
"""
from itertools import product
from pathlib import Path
import json
import numpy as np
from pham_integral_basis import primitive_basis,sha
from fourfold_cold_replay import A,P6,transform,seed,shift

def gram(w):
    free,piv,expression,cert=primitive_basis()
    # (1-u0)...(1-u5), with u0=(u1...u5)^(-1).
    kernel=np.zeros(7776,dtype=np.int64)
    for bits in product(range(2),repeat=6):
        e=(np.array(bits[1:])-bits[0])%6
        kernel[e@P6]+=(-1)**sum(bits)
    # n(n+1)/2=10, so the sign is positive. Both Pham
    # generators are negated in our period convention.
    labels=A[free]
    g=kernel[((labels[:,None,:]-labels[None,:,:])%6)@P6]
    if not np.array_equal(g,g.T) or np.any(g.diagonal()!=2):
        raise ValueError("primitive pairing")
    pg=json.loads((w/"translate-basis-certificate.json").read_bytes())["groups"][0]
    if pg["family"]!="linear":raise ValueError("plane descriptor")
    pair=transform(seed("linear"),A,tuple(pg["permutation"]),shift(pg["translate_indices"][0]))
    if not np.array_equal(pair[free]@expression.T,pair[piv]):
        raise ValueError("plane relation")
    b=np.empty((len(free)+1,len(free)+1),dtype=np.int64)
    b[:-1,:-1]=g;b[-1,:-1]=b[:-1,-1]=pair[free];b[-1,-1]=21
    return b,cert

def bareiss(a):
    """Unbounded Python integer fraction-free determinant."""
    n=len(a);old=1;sign=1;divisions=0
    for k in range(n-1):
        j=next((i for i in range(k,n) if a[i][k]),None)
        if j is None:return 0,divisions
        if j!=k:a[k],a[j]=a[j],a[k];sign=-sign
        row=a[k];p=row[k]
        for r in a[k+1:]:
            c=r[k]
            for j in range(k+1,n):
                q,s=divmod(p*r[j]-c*row[j],old)
                if s:raise ValueError("nonexact Bareiss division")
                r[j]=q;divisions+=1
            r[k]=0
        old=p
    return sign*a[-1][-1],divisions

def determinant(b):
    """Unimodular row operations, then fraction-free exact residual."""
    a=b.copy();n=len(a);sign=1;maxentry=int(np.max(np.abs(a)))
    for j in range(n):
        candidates=np.flatnonzero(np.abs(a[j:,j])==1)+j
        if not len(candidates):break
        i=int(candidates[np.argmin(np.count_nonzero(a[candidates,j:],axis=1))])
        if i!=j:a[[i,j]]=a[[j,i]];sign=-sign
        s=int(a[j,j]);sign*=s
        idx=np.flatnonzero(a[j+1:,j])+j+1
        if len(idx):
            z=int(np.max(np.abs(a[idx,j:])))
            v=int(np.max(np.abs(a[j,j:])))
            if z*(v+1)>=2**63:raise OverflowError("unit elimination")
            a[idx,j:]-=(s*a[idx,j,None])*a[j,j:]
            maxentry=max(maxentry,int(np.max(np.abs(a[idx,j:]))))
    else:
        return sign,{"unit_pivots":n,"max_unit_intermediate":maxentry,
                     "residual_size":0,"exact_divisions":0}
    tail=a[j:,j:];det,divisions=bareiss(tail.tolist())
    return sign*det,{"unit_pivots":j,"max_unit_intermediate":maxentry,
        "residual_size":len(tail),"residual_sha256":sha(tail),
        "max_residual_entry":int(np.max(np.abs(tail))),
        "unit_determinant_sign":sign,"residual_determinant":det,"exact_divisions":divisions}

def run(w):
    b,cert=gram(w)
    d,receipt=determinant(b)
    if d!=1:raise ValueError("unimodularity")
    return {"schema":"wst-hodge-pham-unimodular-pairing/v1",
        "basis_relation_sha256":cert["reduced_relation_sha256"],
        "shape":list(b.shape),"gram_sha256":sha(b),
        "nonzero_entries":int(np.count_nonzero(b)),
        "max_abs_entry":int(np.max(np.abs(b))),"determinant":d,
        "unit_determinant_replay":receipt,
        "scope":"Exact pairing under classical Pham/Looijenga and plane period comparison; not a geometric Lean proof."}
if __name__=="__main__":
    import sys
    result=run(Path(sys.argv[1]))
    Path(sys.argv[2]).write_text(json.dumps(result,sort_keys=True,indent=2)+"\n")
    print(result)

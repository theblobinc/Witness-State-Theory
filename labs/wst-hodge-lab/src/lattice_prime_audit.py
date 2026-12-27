"""Modular discriminant audit for the *fixed* integral seed-translate lattice."""
import hashlib
import json
from pathlib import Path
from math import isqrt
import cycle_certificates as cc
import translate_basis as tb

def detmod(a,p):
    # Independent row-swapping square determinant calculation.
    d=1
    for j in range(len(a)):
        pivot=next((i for i in range(j,len(a)) if a[i][j]%p),None)
        if pivot is None:
            return 0
        if pivot!=j:
            a[pivot],a[j]=a[j],a[pivot];d=-d
        v=a[j][j]%p;d=d*v%p;inv=pow(v,-1,p)
        for i in range(j+1,len(a)):
            if a[i][j]:
                k=a[i][j]*inv%p
                a[i][j:]=[(x-k*y)%p for x,y in zip(a[i][j:],a[j][j:])]
    return d%p

def determinant_at(cert,polys,p,m,r):
    if (m**4-m*m+1)%p or pow(r,3,p)!=2:
        raise ValueError("invalid specialization")
    z=m*m%p
    if len({pow(z,i,p) for i in range(6)})!=6:
        raise ValueError("invalid root order")
    coeff=[pow(m,i%4,p)*pow(r,i//4,p)%p for i in range(12)]
    roots=[pow(z,i,p) for i in range(6)]
    det=1
    for group in cert["groups"]:
        perm=group["permutation"]
        sg=(-1)**sum(perm[i]>perm[j] for i in range(6) for j in range(i+1,6))
        s={tuple(e[j]+1 for j in perm):sg*sum(x*y for x,y in zip(v,coeff))%p
           for e,v in polys[group["family"]].items()}
        cols=[tuple(a) for a in group["new_columns"]]
        rows=[]
        for t in group["translate_indices"]:
            g=tb.translate(t)
            rows.append([s[a]*roots[sum(x*y for x,y in zip(a,g))%6]%p for a in cols])
        det=det*detmod(rows,p)%p
        if not det:
            break
    n=cert["rank"]
    # det J=(-1)^875, scalar (-1/6^7)^1751; multiply by 6^(2*n+1)
    # for scaled cycles and h^2. Combined sign is positive.
    disc=det*det*pow(6,1-5*n,p)%p
    return det,disc

def audit(path,limit=1000):
    raw=Path(path).read_bytes();cert=json.loads(raw)
    tb.verify(cert)
    polys={kind:cc.residue(kind) for kind in tb.KINDS}
    rows=[]
    for p in range(5,limit+1):
        if p%12!=1 or any(p%d==0 for d in range(2,isqrt(p)+1)):
            continue
        ms=[m for m in range(1,p) if (m**4-m*m+1)%p==0]
        rs=[r for r in range(1,p) if pow(r,3,p)==2]
        if len(ms)!=4 or len(rs)!=3:
            continue
        # Two distinct embeddings must yield the same rational integral
        # Gram determinant, even if coordinate determinants differ.
        pairs=[(ms[0],rs[0]),(ms[-1],rs[-1])]
        entries=[]
        for m,r in pairs:
            det,disc=determinant_at(cert,polys,p,m,r)
            entries.append({"mu":m,"cube_root_two":r,"coordinate_det_mod_p":det,
                            "integral_discriminant_mod_p":disc})
        if entries[0]["integral_discriminant_mod_p"]!=entries[1]["integral_discriminant_mod_p"]:
            raise ValueError("rational discriminant specialization mismatch")
        residue=entries[0]["integral_discriminant_mod_p"]
        rows.append({"prime":p,"embeddings":entries,"discriminant_mod_p":residue,
                     "index_prime_excluded":residue!=0})
    return {"schema":"wst-hodge-translate-lattice-prime-audit/v1",
            "basis_certificate_sha256":hashlib.sha256(raw).hexdigest(),
            "bound":limit,"results":rows,
            "nondividing_primes":[x["prime"] for x in rows if x["index_prime_excluded"]],
            "dividing_primes":[x["prime"] for x in rows if not x["index_prime_excluded"]],
            "meaning":"nonzero integral Gram determinant mod p excludes p from the saturation index; zero only means p divides Gram discriminant, not necessarily index"}

if __name__=="__main__":
    import sys
    print(json.dumps(audit(sys.argv[1]),sort_keys=True,indent=2))

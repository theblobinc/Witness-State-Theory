"""Exact raw-cycle Gram matrix and local Smith profiles; no ambient saturation claim."""
import hashlib
import json
from collections import Counter
from pathlib import Path
import numpy as np
import cycle_certificates as cc
import translate_basis as tb
import cycle_purity as cp

DEGREES={"linear":1,"aoki-shioda":6,"type3":12}
DEN=6**7

def gram(cert):
    # Sparse Gram construction alone needs SciPy; importing the exact
    # scalar Smith/profile or degree helpers must not require it.
    from scipy.sparse import csr_matrix
    tb.verify(cert)
    columns={a:i for i,a in enumerate(tb.TARGET)}
    complement=[columns[tuple(6-x for x in a)] for a in tb.TARGET]
    n=len(columns)
    roots=[cc.fp(cc.MU,2*i) for i in range(6)]
    polys={k:cc.residue(k) for k in tb.KINDS}
    for k,d in DEGREES.items():
        if cp.triangular_certificate(k)["free_rank_and_projective_degree"]!=d:
            raise ValueError("degree mismatch")
    rows=[[] for _ in range(12)]; cols=[[] for _ in range(12)]; vals=[[] for _ in range(12)]
    degrees=[]; expected=[]
    for g in cert["groups"]:
        p=g["permutation"]; k=g["family"]
        s=(-1)**sum(p[i]>p[j] for i in range(6) for j in range(i+1,6))
        co={tuple(e[i]+1 for i in p):cc.scale(v,s) for e,v in polys[k].items()}
        for t in g["translate_indices"]:
            r=len(degrees); a=tb.translate(t)
            for key,v in co.items():
                w=cc.fm(v,roots[sum(x*y for x,y in zip(key,a))%6])
                for j,c in enumerate(w):
                    if c: rows[j].append(r);cols[j].append(columns[key]);vals[j].append(c)
            degrees.append(DEGREES[k]);expected.append({"linear":21,"aoki-shioda":66,"type3":120}[k])
    if len(degrees)!=n:raise ValueError("row count")
    # Integer accumulator safety: bound every output coefficient by n*M²
    # times the sum of absolute multiplication-structure constants.
    units=[tuple(int(i==j) for i in range(12)) for j in range(12)]
    structure={(i,j):cc.fm(u,v) for i,u in enumerate(units) for j,v in enumerate(units)}
    m=max(abs(v) for a in vals for v in a)
    bound=n*m*m*max(sum(abs(a[k]) for a in structure.values()) for k in range(12))
    if bound+DEN*max(degrees)**2>=2**63:raise OverflowError("int64 Gram bound")
    sparse={i:csr_matrix((np.array(vals[i],dtype=np.int64),(rows[i],cols[i])),shape=(n,n))
            for i in range(12) if vals[i]}
    complement_t={i:a[:,complement].T.tocsr() for i,a in sparse.items()}
    numerators=[np.zeros((n,n),dtype=np.int64) for _ in range(12)]
    for i,a in sparse.items():
        for j,b in complement_t.items():
            z=structure[i,j]
            if not any(z):continue
            prod=(a@b).toarray()
            for k,c in enumerate(z):
                if c:numerators[k]+=c*prod
    if any(np.any(x) for x in numerators[1:]):raise ValueError("nonrational Gram")
    d=np.array(degrees,dtype=np.int64)
    raw=-numerators[0]+(DEN//6)*np.outer(d,d)
    if np.any(raw % DEN):raise ValueError("nonintegral Gram")
    raw//=DEN
    if not np.array_equal(raw,raw.T) or not np.array_equal(np.diag(raw),expected):
        raise ValueError("symmetry or self-intersection mismatch")
    full=np.empty((n+1,n+1),dtype=np.int64)
    full[:n,:n]=raw; full[n,:n]=d;full[:n,n]=d;full[n,n]=6
    return full,{"int64_bound":bound+DEN*max(degrees)**2,"max_abs_entry":int(np.max(np.abs(full))),
                 "coefficient_components":list(sparse),"n":n+1,"diagonal_counts":dict(Counter(expected)),
                 "gram_sha256":hashlib.sha256(full.astype("<i8").tobytes()).hexdigest()}

def local_profile(matrix,p,precision):
    """Valuations via unit pivots, exact modulo p^precision; rectangular allowed.
    Independent row/column operations (not congruence), preserving Smith invariants.
    If no unit remains, divide the remaining matrix and modulus by p.
    """
    modulus=p**precision
    if p not in (2,3,5,7,109) or modulus**2+modulus>=2**63:
        raise ValueError("unsupported prime or unsafe modulus")
    a=np.array(matrix,dtype=np.int64)%modulus
    out=[]; v=0
    while min(a.shape):
        if modulus==1:
            return {"valuations":out,"unresolved":min(a.shape),"precision":precision}
        nz=np.argwhere(a%p!=0)
        if not len(nz):
            if np.any(a%p):raise AssertionError("bad division")
            a//=p;modulus//=p;v+=1;continue
        i,j=map(int,nz[0])
        if i:a[[0,i],:]=a[[i,0],:]
        if j:a[:,[0,j]]=a[:,[j,0]]
        inv=pow(int(a[0,0]),-1,modulus)
        row=(a[0,1:]*inv)%modulus
        col=a[1:,0].copy()
        # Schur complement via elementary row and column operations.
        a=(a[1:,1:]-np.outer(col,row))%modulus
        out.append(v)
    return {"valuations":out,"unresolved":0,"precision":precision}

def profile_summary(matrix,p,precision):
    r=local_profile(matrix,p,precision)
    if r["unresolved"]:raise ValueError("precision insufficient")
    return {"prime":p,"precision":precision,"valuation_counts":dict(sorted(Counter(r["valuations"]).items())),
            "rank_mod_p":r["valuations"].count(0),"disc_valuation":sum(r["valuations"]),
            "max_valuation":max(r["valuations"]),"nonunit_invariants":sum(x>0 for x in r["valuations"])}

def run(basis,exact,output=None):
    b=Path(basis).read_bytes(); c=json.loads(b)
    e=json.loads(Path(exact).read_bytes())
    if hashlib.sha256(b).hexdigest()!=e["basis_sha256"]:raise ValueError("basis hash mismatch")
    g,meta=gram(c)
    if output:np.save(output,g,allow_pickle=False)
    print("GRAM",meta,flush=True)
    profiles=[]
    for p,precision in [(2,30),(3,19)]:
        r=profile_summary(g,p,precision)
        if r["disc_valuation"]!=e["raw_cycle_lattice_known_prime_factors"][str(p)]:
            raise ValueError("valuation sum differs from exact determinant")
        print("PROFILE",r,flush=True)
        profiles.append(r)
    return {"schema":"wst-hodge-local-smith/v1","basis_sha256":e["basis_sha256"],
            "exact_witness_sha256":hashlib.sha256(Path(exact).read_bytes()).hexdigest(),
            "gram":meta,"local_profiles":profiles,
            "scope":"intrinsic Gram Smith invariants, not ambient integral inclusion invariants"}

if __name__=="__main__":
    import sys
    result=run(sys.argv[1],sys.argv[2],sys.argv[3])
    Path(sys.argv[4]).write_text(json.dumps(result,indent=2,sort_keys=True)+"\n")

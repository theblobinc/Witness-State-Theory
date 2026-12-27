"""Integral pairing with affine vanishing cycles and one degree-one plane.
Conditional on published residue/period comparison and integral generation.
"""
import hashlib, json
from collections import Counter
from itertools import product
from pathlib import Path
import numpy as np
import cycle_certificates as cc
import translate_basis as tb
from local_smith import local_profile, DEGREES

# Gamma product divided by pi^3 lies in Q(mu,c), with c^3=2.
# Multiply by 27 to avoid sqrt(3)^(-1) denominators.
DEN=27*48*6**5
ROOTS=[cc.fp(cc.MU,2*i) for i in range(6)]
SQRT3=cc.add(cc.scale(cc.MU,2),cc.scale(cc.I,-1))

def gamma27(a):
    n=Counter(a)
    if len(a)!=6 or sum(a)!=18 or any(not 1<=x<=5 for x in a):
        raise ValueError("not a (2,2) character")
    e=-n[1]+4*n[5]+3*n[4] # power of c
    f=n[1]-n[4]-n[5] # power of sqrt3
    if e<0 or not -3<=f<=3 or 2*n[1]+n[2]-n[4]-2*n[5]!=0:
        raise ValueError("unexpected Gamma exponents")
    return cc.scale(cc.fm(cc.fp(cc.C,e),cc.fp(SQRT3,abs(f))),3**(3+min(f,0)))

def weight(a):
    # Up to an overall sign, alpha = det(Jac)/(3 (2pi i)^2).
    # The linear period normalization chooses the negative sign; we use
    # negatives of the vanishing generators throughout, which preserves Smith.
    # Period eq. (2.27) gives
    # overall i/(48*6^5) times Gamma product/pi^3 and root differences.
    v=cc.fm(cc.I,gamma27(a))
    for x in a:
        v=cc.fm(v,cc.add(ROOTS[x%6],cc.scale(cc.ONE,-1)))
    return v

def matrix(cert,g):
    tb.verify(cert)
    if cc.fm(SQRT3,SQRT3)!=cc.integer(3):raise ValueError("sqrt3 relation")
    # Complete diagonal group; affine labels are first five integers 0..4,
    # sixth zero in the chart x_5=1. 5^5 integral generators.
    all_g=np.array(list(product(range(6),repeat=5)),dtype=np.int64)
    affine=np.array(list(product(range(5),repeat=5)),dtype=np.int64)
    powers=np.array([6**i for i in range(4,-1,-1)],dtype=np.int64)
    char=np.array(tb.TARGET,dtype=np.int64)
    phases=(all_g@char[:,:5].T)%6
    idx={a:i for i,a in enumerate(tb.TARGET)}
    weights={a:weight(a) for a in tb.TARGET}
    polys={k:cc.residue(k) for k in tb.KINDS}
    out=np.empty((len(tb.TARGET)+1,len(affine)+1),dtype=np.int64)
    row=0; maxbound=0
    for group in cert["groups"]:
        perm=group["permutation"];kind=group["family"]
        sign=(-1)**sum(perm[i]>perm[j] for i in range(6) for j in range(i+1,6))
        acc=np.zeros((len(all_g),12),dtype=np.int64)
        bound=0
        for e,v in polys[kind].items():
            a=tuple(e[j]+1 for j in perm)
            w=cc.fm(cc.scale(v,sign),weights[a])
            vs=[cc.fm(w,z) for z in ROOTS]
            bound+=max(abs(x) for z in vs for x in z)
            if bound>=2**63:raise OverflowError("period sum bound")
            acc+=np.array(vs,dtype=np.int64)[phases[:,idx[a]]]
        if np.any(acc[:,1:]) or np.any(acc[:,0]%DEN):
            raise ValueError("nonintegral period for "+kind)
        base=acc[:,0]//DEN
        maxbound=max(maxbound,bound)
        for t in group["translate_indices"]:
            tr=np.array(tb.translate(t),dtype=np.int64)
            out[row,:-1]=base[((affine+tr)%6)@powers]
            row+=1
    out[-1,:-1]=0
    # Add a degree-one plane as the final ambient homology generator.
    out[:,-1]=g[:,0]
    if row!=len(tb.TARGET) or g[-1,0]!=1:raise ValueError("plane control")
    return out,maxbound

def profile(m,p,k):
    r=local_profile(m,p,k)
    counts=dict(sorted(Counter(r["valuations"]).items()))
    return {"prime":p,"precision":k,"valuation_counts":counts,"unresolved":r["unresolved"],
            "index_valuation":sum(r["valuations"]),"rank_mod_p":counts.get(0,0)}

def main(basis, gram_path, mat_path, result_path, exact_path):
    raw=Path(basis).read_bytes();cert=json.loads(raw)
    g=np.load(gram_path,allow_pickle=False)
    m,bound=matrix(cert,g)
    np.save(mat_path,m,allow_pickle=False)
    print("PERIOD MATRIX",m.shape,int(np.max(np.abs(m))),bound,flush=True)
    profiles=[]
    for p,k in [(2,20),(3,12)]:
        r=profile(m,p,k);print("INCLUSION",r,flush=True)
        if r["unresolved"]:raise ValueError("insufficient precision")
        profiles.append(r)
    from ambient_checks import verify_ambient
    exact=json.loads(Path(exact_path).read_bytes())
    if exact["basis_sha256"]!=hashlib.sha256(raw).hexdigest() or not exact["complete_factorization"]:
        raise ValueError("exact certificate mismatch")
    factors=exact["raw_cycle_lattice_known_prime_factors"]
    if set(factors)!={"2","3"}:raise ValueError("unexpected discriminant primes")
    index={str(r["prime"]):r["index_valuation"] for r in profiles}
    disc={p:factors[p]-2*index[p] for p in index}
    if min(disc.values())<0:raise ValueError("negative saturated discriminant valuation")
    checks=verify_ambient(g,m)
    if any(r["inclusion_rank"]!=c["inclusion_rank"] for r,c in zip(
            [{"inclusion_rank":r["rank_mod_p"]} for r in profiles],checks)):
        raise ValueError("independent rank mismatch")
    result={"saturation_index_factorization":index,
            "saturated_full_discriminant_factorization":disc,
            "saturated_primitive_discriminant_factorization":{p:v+1 for p,v in disc.items()},
            "independent_rank_checks":checks,
            "schema":"wst-hodge-ambient-period-inclusion/v1",
            "basis_sha256":hashlib.sha256(raw).hexdigest(),
            "gram_sha256":hashlib.sha256(g.astype("<i8").tobytes()).hexdigest(),
            "matrix_sha256":hashlib.sha256(m.astype("<i8").tobytes()).hexdigest(),
            "shape":list(m.shape),"max_abs_entry":int(np.max(np.abs(m))),"int64_sum_bound":bound,
            "period_denominator":DEN,"local_profiles":profiles,
            "scope":"Integral inclusion conditional on exact period normalization and generation of primitive homology by affine vanishing cycles plus plane; not integral Hodge conjecture"}
    Path(result_path).write_text(json.dumps(result,sort_keys=True,indent=2)+"\n")

if __name__=="__main__":
    import sys
    main(*sys.argv[1:])

"""Exact Fourier and projected Gram certificates; no numerical complex arithmetic."""
from fractions import Fraction
from itertools import product
from hashlib import sha256
from pathlib import Path
import json
import cycle_certificates as cc

N=6**5
ZETA=cc.fp(cc.MU,2)
POWERS=tuple(cc.fp(ZETA,j) for j in range(6))

def root(k):
    return POWERS[k%6]

def neg(a):
    return tuple(6-x for x in a)

def trace_coefficient(a,g):
    """Numerator of rational projector coefficient for group element g."""
    if len(a)!=6 or len(g)!=5 or any(not 1<=x<=5 for x in a) or sum(a)%6 or any(not 0<=x<6 for x in g):
        raise ValueError("invalid character/diagonal representative")
    k=sum(x*y for x,y in zip(a[:5],g))%6
    value=root(-k) if a==neg(a) else cc.add(root(-k),root(k))
    if any(value[1:]):
        raise ValueError("nonrational coefficient")
    return Fraction(value[0],N)

def orthogonality():
    """Six-term orthogonality implies five-fold tensor orthogonality."""
    if len(set(POWERS))!=6 or cc.fp(ZETA,6)!=cc.ONE:
        raise ValueError("invalid primitive sixth root")
    rows=[]
    for a,b in product(range(6),repeat=2):
        value=cc.Z
        for g in range(6):
            value=cc.add(value,root((b-a)*g))
        if value!=cc.integer(6 if a==b else 0):
            raise ValueError("orthogonality failed")
        rows.append(value[0])
    trace=[cc.add(root(k),root(-k)) for k in range(6)]
    if any(any(v[1:]) for v in trace):
        raise ValueError("trace not rational")
    return {"one_coordinate_checks":len(rows),"group_order":N,
            "character_count":N,"trace_numerators":[v[0] for v in trace]}

def residue_coefficient(poly,a,perm):
    if sorted(perm)!=list(range(6)):
        raise ValueError("invalid permutation")
    exps=[0]*6
    for j,k in enumerate(perm):
        exps[k]=a[j]-1
    v=poly.get(tuple(exps),cc.Z)
    sign=(-1)**sum(perm[i]>perm[j] for i in range(6) for j in range(i+1,6))
    if v==cc.Z:
        raise ValueError("missing seed coefficient")
    return cc.scale(v,sign)

def gram_from_vectors(block,polys):
    """Evaluate the projected vectors using roots rather than the trace identity."""
    orbit=tuple(tuple(a) for a in block["orbit"])
    a=orbit[0]
    expected=(a,) if a==neg(a) else (a,neg(a))
    if orbit!=expected:
        raise ValueError("orbit mismatch")
    coeff={u:residue_coefficient(polys[block["family"]],u,block["permutation"]) for u in orbit}
    vectors=[coeff]
    g=block["coordinate_translate"]
    if len(orbit)==2:
        if not isinstance(g,int) or not 0<=g<5 or a[g]==3:
            raise ValueError("invalid separating translate")
        vectors.append({u:cc.fm(v,root(u[g])) for u,v in coeff.items()})
    elif g is not None:
        raise ValueError("singleton has no translate")
    matrix=[]
    for v in vectors:
        row=[]
        for w in vectors:
            s=cc.Z
            for u in orbit:
                s=cc.add(s,cc.fm(v[u],w[neg(u)]))
            if any(s[1:]):
                raise ValueError("nonrational projected pairing")
            row.append(Fraction(-s[0],6**7))
        matrix.append(row)
    det=matrix[0][0] if len(matrix)==1 else matrix[0][0]*matrix[1][1]-matrix[0][1]*matrix[1][0]
    if not det or matrix!=[[Fraction(x) for x in row] for row in block["gram"]] or det!=Fraction(block["determinant"]):
        raise ValueError("projected Gram mismatch")
    return matrix,det

def verify_blocks(blocks):
    polys={kind:cc.residue(kind) for kind in ("linear","aoki-shioda","type3")}
    # For d=6, the only nontrivial Galois automorphism is negation.
    target={a for a in product(range(1,6),repeat=6) if sum(a)==18}
    seen=set()
    counts={}
    rank=0
    for b in blocks:
        orbit=tuple(tuple(a) for a in b["orbit"])
        if not orbit or set(orbit)&seen or not set(orbit)<=target:
            raise ValueError("overlap or invalid Hodge character")
        gram,det=gram_from_vectors(b,polys)
        rank+=len(gram)
        seen.update(orbit)
        k=b["family"]
        counts[k]=counts.get(k,0)+len(gram)
    if seen!=target:
        raise ValueError("incomplete Hodge character coverage")
    return {"blocks":len(blocks),"rank":rank,"family_ranks":counts,
            "off_block_pairings":"zero by complementary character support",
            "ambient_hyperplane_square":6,"full_rational_hodge_rank":rank+1}

def certificate():
    data=cc.project_support()
    result=verify_blocks(data["rational_blocks"]["blocks"])
    return {"schema":"wst-hodge-rational-descent/v1",
            "source_sha256":sha256(Path(cc.__file__).read_bytes()).hexdigest(),
            "fourier":orthogonality(),"spanning":result,
            "dependencies":["standard rational cycle class map and automorphism naturality",
                "Griffiths residue decomposition and complete-intersection comparison",
                "primitive pairing normalization"],
            "scope":"exact Fourier and Gram replay; ordinary mathematical conditional geometric reduction, no Lean or general theorem claim"}

if __name__=="__main__":
    print(json.dumps(certificate(),sort_keys=True,indent=2))

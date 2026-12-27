"""Construct an unprojected sextic cycle basis via sparse modular elimination.

No numerical rank test; no Fourier projection of the selected cycles.
Geometric interpretation uses the published residue comparison.
"""
from itertools import permutations, product
from collections import Counter
from pathlib import Path
from hashlib import sha256
import json
import cycle_certificates as cc

P=109
MU=8
C=57
ZETA=MU*MU%P
N=6**5
KINDS=("linear","aoki-shioda","type3")
TARGET=tuple(a for a in product(range(1,6),repeat=6) if sum(a)==18)
COEFF=tuple(pow(MU,i%4,P)*pow(C,i//4,P)%P for i in range(12))
POW=tuple(pow(ZETA,i,P) for i in range(6))

def specialize(v):
    return sum(a*b for a,b in zip(v,COEFF))%P

def check_field():
    assert all(P%d for d in range(2,11))
    assert (MU**4-MU**2+1)%P==0 and C**3%P==2
    assert len(set(POW))==6 and pow(ZETA,6,P)==1
    assert pow(MU,6,P)==P-1

def support(poly,perm):
    sign=(-1)**sum(perm[i]>perm[j] for i in range(6) for j in range(i+1,6))
    out={tuple(e[j]+1 for j in perm):sign*specialize(v)%P for e,v in poly.items()}
    if not all(out.values()):
        raise ValueError("bad prime: vanished seed coefficient")
    return out

def translate(t):
    # Affine permutation of the 7776 group elements, coprime step 137.
    if not 0<=t<N:
        raise ValueError("translate index out of range")
    x=(137*t+19)%N
    g=[]
    for _ in range(5):
        g.append(x%6)
        x//=6
    return tuple(g)

def row_for(s,cols,t):
    g=translate(t)
    return [s[a]*POW[sum(x*y for x,y in zip(a,g))%6]%P for a in cols]

def add_row(row, basis):
    """In-place elimination; return pivot and unnormalized diagonal or None."""
    for j,v in basis:
        k=row[j]
        if k:
            row[:]=[(a-k*b)%P for a,b in zip(row,v)]
    j=next((j for j,a in enumerate(row) if a),None)
    if j is None:
        return None
    d=row[j]
    inv=pow(d,-1,P)
    basis.append((j,[a*inv%P for a in row]))
    return j,d

def signed_det(pivots,diag):
    d=1
    for x in diag:
        d=d*x%P
    inv=sum(a>b for i,a in enumerate(pivots) for b in pivots[i+1:])
    return ((-1)**inv*d)%P

def construct():
    check_field()
    seen=set()
    groups=[]
    fam=Counter()
    total=1
    for kind in KINDS:
        poly=cc.residue(kind)
        for perm in permutations(range(6)):
            s=support(poly,perm)
            fresh=sorted(set(s)-seen)
            if not fresh:
                continue
            base=[]; piv=[]; diag=[]; ids=[]
            for t in range(N):
                result=add_row(row_for(s,fresh,t),base)
                if result is None:
                    continue
                j,d=result
                ids.append(t);piv.append(j);diag.append(d)
                if len(base)==len(fresh):
                    break
            if len(base)!=len(fresh):
                raise ValueError("translate span deficient")
            det=signed_det(piv,diag)
            if not det:
                raise ValueError("zero modular determinant")
            groups.append({"family":kind,"permutation":list(perm),
                           "translate_indices":ids,"new_columns":[list(a) for a in fresh],
                           "pivot_columns":piv,"pivot_values":diag,"det_mod_p":det})
            seen.update(fresh)
            fam[kind]+=len(fresh)
            total=total*det%P
    if seen!=set(TARGET):
        raise ValueError("incomplete primitive character coverage")
    gram_det=pow(total,2,P)*(-1)*pow(-pow(6,-7,P),len(TARGET),P)%P
    return {"schema":"wst-hodge-unprojected-translate-basis/v1","prime":P,
            "mu":MU,"cube_root_two":C,"zeta":ZETA,"group_order":N,
            "source_sha256":sha256(Path(cc.__file__).read_bytes()).hexdigest(),
            "rank":len(seen),"family_ranks":dict(fam),"groups":groups,
            "coordinate_det_mod_p":total,"gram_det_mod_p":gram_det,
            "scaled_primitive_gram_det_mod_p":gram_det*pow(6,2*len(TARGET),P)%P,
            "scaled_full_gram_det_mod_p":gram_det*pow(6,2*len(TARGET)+1,P)%P,
            "scope":"actual permuted/translated seed cycles; nonzero characteristic-zero primitive residue determinant conditional on geometric comparison; not an integral lattice basis"}

def verify(cert):
    """Replay selected cycles only; no search. Reject incomplete or forged groups."""
    check_field()
    if cert.get("schema")!="wst-hodge-unprojected-translate-basis/v1" or (cert["prime"],cert["mu"],cert["cube_root_two"],cert["zeta"],cert["group_order"])!=(P,MU,C,ZETA,N):
        raise ValueError("wrong field or schema")
    if cert["source_sha256"]!=sha256(Path(cc.__file__).read_bytes()).hexdigest():
        raise ValueError("source hash mismatch")
    polys={kind:cc.residue(kind) for kind in KINDS}
    seen=set(); fam=Counter(); determinant=1
    for group in cert["groups"]:
        kind=group["family"]; perm=group["permutation"]
        if kind not in KINDS or sorted(perm)!=list(range(6)):
            raise ValueError("invalid seed")
        s=support(polys[kind],perm)
        fresh=sorted(set(s)-seen)
        ids=group["translate_indices"]
        if not fresh or fresh!=[tuple(a) for a in group["new_columns"]] or len(ids)!=len(fresh) or len(set(ids))!=len(ids):
            raise ValueError("invalid block coverage")
        base=[]; piv=[]; diag=[]
        for t in ids:
            result=add_row(row_for(s,fresh,t),base)
            if result is None:
                raise ValueError("dependent selected translate")
            j,d=result;piv.append(j);diag.append(d)
        det=signed_det(piv,diag)
        if not det or (piv,diag,det)!=(group["pivot_columns"],group["pivot_values"],group["det_mod_p"]):
            raise ValueError("wrong elimination receipt")
        determinant=determinant*det%P
        fam[kind]+=len(fresh);seen.update(fresh)
    gram_det=pow(determinant,2,P)*(-1)*pow(-pow(6,-7,P),len(TARGET),P)%P
    if seen!=set(TARGET) or cert["rank"]!=len(seen) or cert["family_ranks"]!=dict(fam) or cert["coordinate_det_mod_p"]!=determinant or cert["gram_det_mod_p"]!=gram_det or not gram_det:
        raise ValueError("rank or determinant mismatch")
    scaled=gram_det*pow(6,2*len(TARGET),P)%P
    if cert["scaled_primitive_gram_det_mod_p"]!=scaled or cert["scaled_full_gram_det_mod_p"]!=scaled*6%P:
        raise ValueError("scaled lattice determinant mismatch")
    return {"rank":len(seen),"coordinate_det_mod_p":determinant,"gram_det_mod_p":gram_det,
            "scaled_primitive_gram_det_mod_p":scaled,"scaled_full_gram_det_mod_p":scaled*6%P,
            "groups":len(cert["groups"])}

if __name__=="__main__":
    import sys
    if len(sys.argv)==2:
        print(json.dumps(verify(json.loads(Path(sys.argv[1]).read_text())),sort_keys=True))
    else:
        cert=construct()
        verify(cert)
        print(json.dumps(cert,sort_keys=True,separators=(",",":")))

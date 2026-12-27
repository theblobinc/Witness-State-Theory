"""Exact discriminant of the fixed sextic translate lattice, without dense Gram.

The Fourier minors are computed by fraction-free elimination in Z[zeta_6].
Column factors are retained in the twelve-dimensional seed coefficient ring.
"""
import hashlib
import json
import sys
from pathlib import Path
from collections import Counter
from math import isqrt
import cycle_certificates as cc
import translate_basis as tb

ZERO=(0,0)
ONE=(1,0)
ROOTS=((1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1))

def mul(a,b):
    x,y=a;u,v=b
    return x*u-y*v,x*v+y*u+y*v

def sub(a,b):
    return a[0]-b[0],a[1]-b[1]

def norm(a):
    x,y=a
    return x*x+x*y+y*y

def divexact(a,b):
    n=norm(b)
    if not n:
        raise ZeroDivisionError("zero Bareiss divisor")
    u,v=mul(a,(b[0]+b[1],-b[1]))
    if u%n or v%n:
        raise ArithmeticError("nonexact Bareiss division")
    return u//n,v//n

def bareiss(a):
    """Fraction-free exact determinant over the Eisenstein integer ring."""
    if not a:
        return ONE
    prev=ONE; sign=1
    for k in range(len(a)-1):
        j=next((j for j in range(k,len(a)) if a[j][k]!=ZERO),None)
        if j is None:
            return ZERO
        if j!=k:
            a[k],a[j]=a[j],a[k];sign=-sign
        pivot=a[k][k]
        for i in range(k+1,len(a)):
            aik=a[i][k]
            for j in range(k+1,len(a)):
                a[i][j]=divexact(sub(mul(a[i][j],pivot),mul(aik,a[k][j])),prev)
            a[i][k]=ZERO
        prev=pivot
    x,y=a[-1][-1]
    return sign*x,sign*y

def exact_block(group,poly):
    perm=group["permutation"]
    sg=(-1)**sum(perm[i]>perm[j] for i in range(6) for j in range(i+1,6))
    coeff={tuple(e[j]+1 for j in perm):cc.scale(v,sg) for e,v in poly.items()}
    cols=[tuple(a) for a in group["new_columns"]]
    rows=[]
    for t in group["translate_indices"]:
        g=tb.translate(t)
        rows.append([ROOTS[sum(x*y for x,y in zip(a,g))%6] for a in cols])
    delta=bareiss(rows)
    if delta==ZERO:
        raise ValueError("zero exact Fourier minor")
    v=cc.add(cc.integer(delta[0]),cc.scale(cc.fp(cc.MU,2),delta[1]))
    for a in cols:
        v=cc.fm(v,coeff[a])
    return delta,v

def trial_factor(n,bound=100000):
    """Certified small-prime factors and unresolved cofactor, no probable-prime claim."""
    n=abs(n); factors=Counter()
    for p in range(2,min(bound,isqrt(n))+1):
        if n==1:break
        if n%p:continue
        # All smaller factors exhausted: the current divisor is prime.
        while n%p==0:
            n//=p;factors[p]+=1
        if n==1:break
        if p*p>n:
            factors[n]+=1;n=1;break
    if n!=1 and isqrt(n)<=bound:
        # Previous loop exhausts all possible divisors through sqrt(n).
        factors[n]+=1;n=1
    return factors,n

def decimal(n):
    """Decimal representation of a known positive integer without changing interpreter limits."""
    if n<0:return "-"+decimal(-n)
    base=10**1000
    parts=[]
    while n>=base:
        n,r=divmod(n,base);parts.append(f"{r:01000d}")
    return str(n)+"".join(reversed(parts))

def audit(path):
    raw=Path(path).read_bytes();cert=json.loads(raw)
    tb.verify(cert)
    polys={k:cc.residue(k) for k in tb.KINDS}
    full=cc.ONE; minors=[]
    fullnorm=1
    for group in cert["groups"]:
        delta,v=exact_block(group,polys[group["family"]])
        # Per-block reduction ties exact elimination to the previous receipt.
        if tb.specialize(v)!=group["det_mod_p"]:
            raise ValueError("exact vs modular block determinant mismatch")
        full=cc.fm(full,v)
        fullnorm*=norm(delta)
        minors.append({"fourier_det":list(delta),"norm":norm(delta)})
    if tb.specialize(full)!=cert["coordinate_det_mod_p"]:
        raise ValueError("exact vs modular total determinant mismatch")
    square=cc.fm(full,full)
    if any(square[1:]) or square[0]<=0:
        raise ValueError("coordinate determinant square not positive rational")
    n=cert["rank"]
    # Gram = V(-J/6^7)V^T, det J=-1 and n odd. Scaling each
    # primitive class by 6 and adjoining h^2 yields exponent 1-5*n.
    if n%4!=3:raise ValueError("unexpected complement sign")
    den=6**(5*n-1)
    disc,rem=divmod(square[0],den)
    if rem or disc<=0:
        raise ValueError("nonintegral full Gram discriminant")
    if disc%tb.P!=cert["scaled_full_gram_det_mod_p"]:
        raise ValueError("discriminant vs modular receipt mismatch")
    # Small-prime factorization is efficient by separately factoring each
    # exact Fourier norm. Seed factors were 2/3-only; verify this rather
    # than assume it, using the quotient of the rational square by norm.
    seed_square,rem=divmod(square[0],fullnorm)
    if rem:raise ValueError("nonintegral seed-square factor")
    seed_f,seed_rem=trial_factor(seed_square,3)
    if seed_rem!=1:raise ValueError("seed-square has unexpected factor")
    factors=seed_f.copy(); unresolved=[]
    for m in minors:
        f,r=trial_factor(m["norm"])
        factors.update(f)
        if r!=1:unresolved.append(r)
    factors[2]-=5*n-1
    factors[3]-=5*n-1
    if any(e<0 for e in factors.values()):
        raise ValueError("negative integral valuation")
    factors=+factors
    product=1
    for p,e in factors.items():product*=p**e
    for r in unresolved:product*=r
    if product!=disc:raise ValueError("factorization reconstruction mismatch")
    # Replacing each primitive multiple 6[Z]-d*h² by [Z]
    # and retaining h² changes the basis by triangular determinant 6^n.
    raw_disc,rem=divmod(disc,6**(2*n))
    if rem:raise ValueError("nonintegral unscaled lattice discriminant")
    raw_f=factors.copy()
    raw_f[2]-=2*n;raw_f[3]-=2*n
    if any(e<0 for e in raw_f.values()):
        raise ValueError("negative raw lattice valuation")
    raw_f=+raw_f
    raw_check=1
    for p,e in raw_f.items():raw_check*=p**e
    for r in unresolved:raw_check*=r
    if raw_check!=raw_disc:
        raise ValueError("raw factorization reconstruction mismatch")
    # A degree-one plane P in the selected raw basis splits the degree
    # map L -> Z. Basis of its kernel: Zi-deg(Zi)P (i!=plane), h²-6P.
    # L_prim + Z*h² has index 6 in L, so disc(L_prim)=6*disc(L).
    plane=next(({"group_index":i,"translate_index":g["translate_indices"][0]}
                for i,g in enumerate(cert["groups"]) if g["family"]=="linear"),None)
    if plane is None:raise ValueError("degree-one plane missing")
    prim_f=raw_f.copy()
    prim_f[2]+=1;prim_f[3]+=1
    return {"schema":"wst-hodge-exact-translate-discriminant/v1",
            "basis_sha256":hashlib.sha256(raw).hexdigest(),
            "primitive_rank":n,"full_rank":n+1,
            "fourier_minors":minors,
            "coordinate_det_square_sha256":hashlib.sha256(decimal(square[0]).encode()).hexdigest(),
            "discriminant_decimal":decimal(disc),"known_prime_factors":{str(p):e for p,e in sorted(factors.items())},
            "unresolved_cofactors":[decimal(r) for r in unresolved],
            "complete_factorization":not unresolved,
            "discriminant_digits":len(decimal(disc)),
            "raw_cycle_lattice_discriminant_decimal":decimal(raw_disc),
            "raw_cycle_lattice_known_prime_factors":{str(p):e for p,e in sorted(raw_f.items())},
            "raw_cycle_lattice_discriminant_digits":len(decimal(raw_disc)),
            "scaled_to_raw_index_factorization":{"2":n,"3":n},
            "primitive_integral_basis":{"plane":plane,"rank":n,
                "construction":"Zi-deg(Zi)*P for all selected Zi except P; h^2-6*P",
                "raw_degree_map_image":"Z","orthogonal_sum_index":6,
                "discriminant_decimal":decimal(raw_disc*6),
                "known_prime_factors":{str(p):e for p,e in sorted(prim_f.items())}},
            "scope":"exact discriminant of fixed scaled primitive seed-translate lattice plus hyperplane square; does not assert saturation"}

if __name__=="__main__":
    if hasattr(sys,"set_int_max_str_digits"):sys.set_int_max_str_digits(0)
    print(json.dumps(audit(sys.argv[1]),sort_keys=True,indent=2))

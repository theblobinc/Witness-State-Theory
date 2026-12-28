"""Galois sign-separation witnesses for leading Kummer vanishing periods."""
import argparse,json
from pathlib import Path
import sympy as s
from sympy.polys.galoistools import gf_pow_mod,gf_gcd,gf_sub,gf_rem,gf_factor
from sympy.polys.domains import ZZ
from kalmar_signed_kummer_boundary import PAIRS,signed_factor,x

PARAMS=sorted({p for pair in PAIRS for p in pair})
def polys(k):
    A=s.Poly(signed_factor(k,x),x,domain=s.ZZ)
    sq=A*A
    B=s.Poly(sum(sq.nth(i)*x**i for i in range(5)),x,domain=s.ZZ)
    return A,B
def coeff(f,l):
    return [int(c)%l for c in f.all_coeffs()]
def signature(A,B,l):
    if int(A.LC())%l==0 or int(s.discriminant(A))%l==0:return None
    a=coeff(A,l)
    if gf_pow_mod([1,0],l,a,l,ZZ)!=[1,0]:return None
    b=gf_rem(coeff(B,l),a,l,ZZ)
    if len(gf_gcd(a,b,l,ZZ))!=1:return None
    c=gf_pow_mod(b,(l-1)//2,a,l,ZZ)
    plus=len(gf_gcd(a,gf_sub(c,[1],l,ZZ),l,ZZ))-1
    assert 0<=plus<=4
    return plus
def mod_value(f,a,l):
    r=0
    for c in f.all_coeffs():r=(r*a+int(c))%l
    return r

def direct_signs(A,B,l):
    # Independent integer evaluation, not using finite-field polynomial gcd.
    assert s.isprime(l) and int(A.LC())%l and int(s.discriminant(A))%l
    roots=[a for a in range(l) if mod_value(A,a,l)==0]
    assert len(roots)==4
    signs=[]
    for a in roots:
        b=mod_value(B,a,l)
        assert b
        sign=pow(b,(l-1)//2,l)
        assert sign in (1,l-1)
        signs.append([a,1 if sign==1 else -1])
    return signs

def transitivity_certificate(A):
    # Q-irreducibility and a good (1,3) Frobenius imply a
    # transitive subgroup of S4 containing a 3-cycle, hence A4 or S4.
    assert A.is_irreducible
    # Exhibit a finite prime where the entire quartic is irreducible.
    irreducible_prime=None
    for l in s.primerange(3,10000):
        if int(A.LC())%l==0:continue
        _,fac=gf_factor(coeff(A,l),l,ZZ)
        if [(len(f)-1,e) for f,e in fac]==[(4,1)]:
            irreducible_prime=int(l);break
    assert irreducible_prime is not None
    for l in s.primerange(3,10000):
        if int(A.LC())%l==0 or int(s.discriminant(A))%l==0:continue
        _,fac=gf_factor(coeff(A,l),l,ZZ)
        if sorted((len(f)-1,e) for f,e in fac)==[(1,1),(3,1)]:
            return {"irreducible_mod_prime":irreducible_prime,"prime":int(l),"factors": [[list(map(int,f)),int(e)] for f,e in fac]}
    raise RuntimeError("no 3-cycle witness")

def run(maxprime):
    ab={k:polys(k) for k in PARAMS}
    trans={k:transitivity_certificate(A) for k,(A,B) in ab.items()}
    for k,(A,B) in ab.items():
        l=trans[k]["irreducible_mod_prime"]
        a=coeff(A,l)
        assert not any(mod_value(A,r,l)==0 for r in range(l))
        assert all(gf_rem(a,[1,b,c],l,ZZ) for b in range(l) for c in range(l))
        l=trans[k]["prime"]
        roots=[r for r in range(l) if mod_value(A,r,l)==0]
        assert len(roots)==1 and int(s.discriminant(A))%l
        # Squarefree degree four with exactly one root leaves an irreducible cubic.
        trans[k]["direct_3cycle_root"]=roots[0]
    cert={pair:[None,None] for pair in PAIRS}
    # Cache discriminants, and first test only primes completely split
    # in a quartic. Then compute quadratic signs by polynomial gcd.
    discs={k:int(s.discriminant(A)) for k,(A,B) in ab.items()}
    for l in s.primerange(3,maxprime+1):
        l=int(l)
        sig={}
        for k,(A,B) in ab.items():
            if int(A.LC())%l==0 or discs[k]%l==0:continue
            a=coeff(A,l)
            if gf_pow_mod([1,0],l,a,l,ZZ)!=[1,0]:continue
            b=gf_rem(coeff(B,l),a,l,ZZ)
            if len(gf_gcd(a,b,l,ZZ))!=1:continue
            c=gf_pow_mod(b,(l-1)//2,a,l,ZZ)
            plus=len(gf_gcd(a,gf_sub(c,[1],l,ZZ),l,ZZ))-1
            sig[k]=plus
        for pair,result in cert.items():
            p,q=pair
            if p not in sig or q not in sig:continue
            for i,(a,b) in enumerate([(p,q),(q,p)]):
                if result[i] is None and 0<sig[a]<4 and sig[b] in (0,4):
                    result[i]={"prime":l,"mixed_parameter":a,"constant_parameter":b,
                               "plus_counts":[sig[p],sig[q]]}
                    print(pair,i,result[i],flush=True)
        if all(all(r) for r in cert.values()):break
    for pair,result in cert.items():
        for r in result:
            if r is None:continue
            root_signs=[direct_signs(*ab[k],r["prime"]) for k in pair]
            assert [sum(sign==1 for _,sign in row) for row in root_signs]==r["plus_counts"]
            r["root_signs"]=root_signs
    return {"schema":"wst-kalmar-leading-period-sign-separation-v1","prime_bound":maxprime,
            "quartic_transitivity":trans,
            "rows":[{"primes":list(k),"separating_witnesses":v,"complete":all(v)}
                    for k,v in cert.items()]}
if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--prime-bound",type=int,default=300000)
    p.add_argument("--json-out",type=Path,required=True)
    a=p.parse_args()
    a.json_out.write_text(json.dumps(run(a.prime_bound),indent=2)+"\n")

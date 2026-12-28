#!/usr/bin/env python3
"""Independent audit and literal four-curve-to-carrier/seed certificates."""
from collections import Counter
from math import gcd,prod
from functools import reduce
import json,random
import sympy as S
from fermat_114_four_curve import run as replay

M=114
BETA=(39,80,109,5,108,1,43,103,82,25,32,57)
CARRIER=(39,57,63,80,103,1,25,43,57,102)
UNITS=tuple(u for u in range(1,M) if gcd(u,M)==1)
P=1000003

def hodge(w):
    assert len(w)%2==0 and all(0<a<M for a in w)
    assert all(sum(a*u%M for a in w)==M*len(w)//2 for u in UNITS)

def bridge(target,unit,factors):
    assert gcd(unit,M)==1
    words=[tuple(a*unit%M for a in BETA)]+list(factors)
    for w in words:hodge(w)
    hodge(target)
    full=Counter(a for w in words for a in w)
    goal=Counter(target)
    assert full>=goal
    rem=full-goal
    assert all(rem[a]==rem[M-a] for a in rem) and rem[M//2]%2==0
    pairs=[(a,M-a) for a in range(1,M//2+1)
           for _ in range(rem[a]//(2 if a==M//2 else 1))]
    assert full==goal+Counter(a for p in pairs for a in p)
    return dict(unit=unit,words=words,target=target,pairs=pairs,
                total_join_length=sum(map(len,words)),cancelled_pairs=len(pairs))

def dominance_modular():
    # Independent calculation over the good-reduction field of the
    # evaluations at a nonspecial s. Characteristic-zero nonvanishing follows.
    s=S.Symbol('s');rng=random.Random(114)
    def poly(n):
        return S.Poly(s**n+sum(rng.randrange(-3,4)*s**i for i in range(n)),s,modulus=P)
    def roots(n,k):
        return S.Poly(S.prod(s-i for i in range(k,k+n)),s,modulus=P)
    f=roots(16,1);g=roots(20,21);h=roots(19,51)
    j=(-g**2*S.invert(h,f)).rem(f)+f*poly(5)
    k=(g**2+j*h).exquo(f)
    r=poly(19)
    z0=f*k;p0=g**2
    z1=2*h;p1=r;q1=z1-p1
    z2=3*f*g*j;p2=q1**3;q2=z2-p2
    z3=5*k**3*g;p3=f*q1*q2
    ps=((z0,p0),(z1,p1),(z2,p2),(z3,p3))
    for x in range(P):
        if all(int(a.eval(x))%P and int(b.eval(x))%P and int((a-b).eval(x))%P for a,b in ps):break
    vals=[int(a.eval(x))*pow(int(b.eval(x))%P,-1,P)%P for a,b in ps]
    scalars=[1,2,3,5]
    diag=[v*pow(c,-1,P)%P for v,c in zip(vals,scalars)]
    det=prod(diag)%P
    assert det!=0
    return dict(prime=P,point=x,evaluations=vals,scalars=scalars,
                triangular_jacobian_diagonal=diag,determinant_mod_prime=det)

def run():
    data=replay()
    # Cyclic cover RH: N sheets, gcd(N,W) points over a special point.
    rows=data['patterns'];n=sum(r['count'] for r in rows)
    reward=sum(r['count']*gcd(M,r['weight']) for r in rows)
    assert n==287 and reward==23826
    ramification=n*M-reward
    two_g_minus_two=-2*M+ramification
    assert two_g_minus_two%2==0
    # Test primitive individual characters and all unit ages.
    T=data['triples_0_inf_1']
    assert tuple(a for t in T for a in t)==BETA
    assert all(gcd(M,*t)==1 and sum(t)%M==0 for t in T)
    age=[[sum(u*a%M for a in t)//M for t in T] for u in UNITS]
    assert all(set(r)<={1,2} and sum(r)==6 for r in age)
    # Composite diagonal kernel on the four Fermat curve torus actions.
    g=reduce(gcd,(M,*(a for t in T for a in (t[0],t[2]))))
    assert g==1
    # Each direct bridge uses only four-entry surface characters; no
    # standard-module relation, saturation, or linear solver is assumed.
    S0=(6,63,102,57);S1=(13,51,89,75)
    bridges=[
      bridge(CARRIER,1,[S0]),
      bridge((1,7,78,79,86,91),31,[(21,78,72,57),(7,45,83,93)]),
      bridge((1,13,43,72,103,110),1,[S0,(110,72,34,12),S1]),
      bridge((1,13,43,80,102,103),1,[S0,S1]),
      bridge((23,41,64,66,71,77),35,[(9,66,96,57),(3,41,79,105)])]
    assert bridges[0]['pairs']==[(5,109),(6,108),(32,82)]
    return dict(schema='wst-fermat-114-four-curve-carrier/v1',degree=M,
       beta=BETA,unit_count=len(UNITS),age_rows=age,composite_quotient_degree=M**7,
       special_points=n,ramification_degree=ramification,cover_curve_genus=1+two_g_minus_two//2,
       canonical_upper_bound=data['canonical_upper_bound'],dominance=dominance_modular(),bridges=bridges,
       scope='Exact arithmetic, modular nonvanishing, literal join and cancellation. Geometric transfer is documented, not Lean-verified; no explicit final cycle equations.')
if __name__=='__main__':print(json.dumps(run(),sort_keys=True,indent=2))

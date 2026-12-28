#!/usr/bin/env python3
"""Exact independent replay of rStation report 184, section 3."""
from math import gcd
from functools import reduce
from collections import Counter
import json, random
import sympy as S
N=114
T=((39,80,109),(5,108,1),(43,103,82),(25,32,57)) # zero,pole,one
s=S.Symbol('s')
def run():
    rng=random.Random(114)
    def p(n):
        return S.Poly(s**n+sum(rng.randrange(-3,4)*s**i for i in range(n)),s,domain=S.QQ)
    def roots(n,k):
        return S.Poly(S.prod(s-i for i in range(k,k+n)),s,domain=S.QQ)
    f=roots(16,1);g=roots(20,21);h=roots(19,51)
    j=(-g**2*S.invert(h,f)).rem(f)+f*p(5)
    k=(g**2+j*h).exquo(f)
    r=p(19)
    z0=f*k; p0=g**2
    z1=2*h; p1=r; q1=z1-p1
    z2=3*f*g*j; p2=q1**3; q2=z2-p2
    z3=5*k**3*g; p3=f*q1*q2; q3=z3-p3
    blocks=(f,k,g,h,j,r,q1,q2,q3)
    prime=1000003
    def mod(p):
        return S.Poly.from_list([int(c.p)*pow(int(c.q),-1,prime)%prime for c in p.all_coeffs()],s,modulus=prime)
    mods=tuple(map(mod,blocks))
    for i,a in enumerate(mods):
        assert a.degree()==blocks[i].degree() and S.gcd(a,a.diff()).degree()==0
        for b in mods[:i]: assert S.gcd(a,b).degree()==0
    patterns=(
        (16,((1,1),(0,0),(1,1),(2,1))),
        (24,((1,1),(0,0),(0,0),(1,3))),
        (20,((2,2),(0,0),(1,1),(1,1))),
        (19,((3,1),(1,1),(0,0),(0,0))),
        (21,((3,1),(0,0),(1,1),(0,0))),
        (19,((0,0),(2,1),(0,0),(0,0))),
        (19,((0,0),(3,1),(2,3),(2,1))),
        (57,((0,0),(0,0),(3,1),(2,1))),
        (92,((0,0),(0,0),(0,0),(3,1))))
    assert [p.degree() for p in blocks]==[n for n,_ in patterns]
    pols=((z0,p0,z0-p0),(z1,p1,q1),(z2,p2,q2),(z3,p3,q3))
    for i,ps in enumerate(pols):
        for a,b in enumerate(ps,1):
            c=S.Poly(1,s,domain=S.QQ)
            for block,(_,pat) in zip(blocks,patterns):
                v,m=pat[i]
                if v==a:c*=block**m
            assert b.monic()==c.monic()
    bal=[[0]*3 for _ in T];weights=[];rows=[]
    for n,pat in patterns:
        ones=[i for i,(v,r) in enumerate(pat) if v==3]
        assert len(ones)<=1 and all(pat[i][1]==1 and all(not v for v,_ in pat[:i]) for i in ones)
        for i,(v,r) in enumerate(pat):
            if v:bal[i][v-1]+=n*r
        w=sum(T[i][v-1]*r for i,(v,r) in enumerate(pat) if v)
        weights.append(w);rows.append(dict(count=n,pattern=pat,weight=w,gcd=gcd(w,N)))
    assert bal==[[40]*3,[19]*3,[57]*3,[92]*3]
    D=sum(x[0] for x in bal);reward=sum(x['count']*x['gcd'] for x in rows)
    assert reward-N*D==114 and reduce(gcd,weights,N)==1
    assert all(sum((u*a)%N for t in T for a in t)==6*N for u in range(1,N) if gcd(u,N)==1)
    assert all(gcd(N,*t)==1 and sum(t)%N==0 for t in T)
    def red(t):
        c=Counter()
        for a,k in t:
            a%=N;assert a!=0
            if a!=N//2:c[min(a,N-a)]+=k*(1 if a<N//2 else -1)
        return tuple(c[i] for i in range(1,N//2))
    rho=(23,41,64,66,71,77)
    terms=((2,1,1),(2,25,1),(2,39,1),(2,43,2),(2,37,1),(2,11,-1),(2,23,-1),(2,41,-1),
           (3,4,1),(3,8,-1),(3,10,1),(3,14,1),(3,26,-1),(3,32,1),(19,2,1))
    rhs=[]
    for ell,a,k in terms:
        g0=gcd(a,N);e=N//g0;i=a//g0
        assert e%ell==0 and i%ell and e//ell>=3
        rhs += [(a+N*j//ell,k) for j in range(ell)]+[(-ell*a,k)]
    assert red([(a,1) for t in T for a in t]+[(a,-1) for a in rho])==red(rhs)
    return dict(schema='wst-fermat-114-four-curve/v1',degree=N,triples_0_inf_1=T,multidegrees=[x[0] for x in bal],
       polynomial_degrees=[p.degree() for p in blocks],good_reduction_prime=prime,patterns=rows,total_degree=D,reward=reward,
       canonical_upper_bound=N*D-reward,irreducible=True,rho=rho,standard_relation=terms,
       source='https://rstation.ai/problems/hodge_conjecture/papers/184',
       scope='Exact polynomial instance and formal residue identity. Covering family and cycle realization use geometric theorems; not Lean geometry.')
if __name__=='__main__':print(json.dumps(run(),indent=2,sort_keys=True))

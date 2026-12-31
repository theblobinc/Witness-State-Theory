#!/usr/bin/env python3
"""Exact rank-38/rank-37 and exceptional sextuple census at degree 114.
SPDX-License-Identifier: MIT
Requires Python 3 and SymPy; no floating point, network, or geometric assumptions.
The rank is the odd signed residue-profile rank, not the Betti/Hodge dimension.
"""
from itertools import combinations_with_replacement
from math import gcd, lcm
from collections import defaultdict
from pathlib import Path
import argparse, json
import sympy as sp

M=114
N=(M-1)//2
U=tuple(u for u in range(1,M) if gcd(u,M)==1)
H=tuple(u for u in U if 2*u<M)
S=[[2*(u*a%M)-M for a in range(1,N+1)] for u in H]
BITS=(3*(M-1)).bit_length()
C=[sum((u*a%M)<<(BITS*j) for j,u in enumerate(H)) for a in range(M)]

def profile(word):
    v=[0]*N
    for a in word:
        assert 0<a<M
        if 2*a<M: v[a-1]+=1
        elif 2*a>M: v[M-a-1]-=1
    return tuple(v)

def hodge(word):
    return all(0<a<M for a in word) and all(
        2*sum(u*a%M for a in word)==len(word)*M for u in U)

def dot(a,b): return sum(x*y for x,y in zip(a,b))

def groups(k):
    g=defaultdict(list)
    for h in combinations_with_replacement(range(1,M),k):
        g[sum(C[a] for a in h)].append(h)
    return g

def word(a,b): return tuple(sorted(a+tuple(M-x for x in b)))

def orbit(w):
    return {tuple(sorted(u*a%M for a in w)) for u in U}

def minor_cert(rows):
    A=sp.Matrix(rows)
    ri=list(A.T.rref()[1])
    B=A[ri,:]
    ci=list(B.rref()[1])
    d=int(B[:,ci].det(method="bareiss"))
    assert d
    return {"rank":len(ri),"row_indices":ri,"column_indices":ci,"determinant":str(d)}

def build():
    # The packed key has no carry: each field is <= 3(113) < 512.
    assert 3*(M-1)<(1<<BITS)
    sm=sp.Matrix(S); sc=minor_cert(S)
    assert sc["rank"]==18 and len(S)==18 and N==56
    K=sm.nullspace()
    # Exact all-quadruple span: same-key pairs; use first in each bucket
    # since each pairwise profile difference equals a difference of first-based rows.
    G2=groups(2); base={}
    quad_words=set()
    for pool in G2.values():
        for a in pool:
            w=word(a,pool[0]); v=profile(w)
            if any(v): base.setdefault(v,w)
        for a in pool:
            for b in pool:
                quad_words.add(word(a,b))
    A=list(base); ac=minor_cert(A)
    assert ac["rank"]==37
    am=sp.Matrix(A)
    for w in quad_words:
        assert hodge(w)
    assert all(dot(s,v)==0 for s in S for v in A)
    # Exact separator from the annihilator of the quad span, but not of K.
    for v in am.nullspace():
        if any((v.T*k)[0] for k in K):
            den=lcm(*[int(x.q) for x in v])
            lam=[int(x*den) for x in v]
            g=gcd(*lam);lam=[x//g for x in lam]
            if next(x for x in lam if x)<0:lam=[-x for x in lam]
            break
    else: raise AssertionError("no separating functional")
    assert all(dot(lam,profile(w))==0 for w in quad_words)
    G3=groups(3); exc=set(); base6={}
    for pool in G3.values():
        for a in pool:
            w=word(a,pool[0]); v=profile(w)
            if any(v):base6.setdefault(v,w)
        # Enumerate every exceptional sextuple, not just basis differences.
        # Equal values of lambda on both triples give zero on the sextuple.
        values=[dot(lam,profile(a)) for a in pool]
        if len(set(values))<=1:continue
        for i,a in enumerate(pool):
            for j,b in enumerate(pool):
                if values[i]!=values[j]:exc.add(word(a,b))
    reps={}
    while exc-set().union(*reps.values()):
        w=min(exc-set().union(*reps.values()))
        o=orbit(w)
        assert o<=exc and all(hodge(t) and dot(lam,profile(t))!=0 for t in o)
        reps[min(o)]=o
    assert len(reps)==3 and len(exc)==108
    beta=min(reps);bc=minor_cert(A+[profile(beta)])
    assert bc["rank"]==38
    # upper bound for all Hodge profiles is dim ker(S)=38.
    assert all(dot(s,v)==0 for s in S for v in base6)
    assert len(K)==38
    # Aoki standard sextuples d=4 or 5 require 4|M or 5|M.
    assert M%4 and M%5
    # Rank-37 upper bound: beta lies in ker(S) but lambda(beta)!=0,
    # and lambda kills every quad; hence the quad span is exactly
    # ker(S) intersect ker(lambda), of dimension 37.
    assert dot(lam,profile(beta))!=0
    return {
      "schema":"wst-fermat114-rank38-37/v1",
      "scope":"odd signed residue profiles over Q; not a geometric cycle-class or Betti rank",
      "degree":M,"coordinates":list(range(1,N+1)),"units":list(U),
      "half_units":list(H),"stickelberger_matrix":S,"stickelberger_minor":sc,
      "hodge_profile_kernel_dimension":N-sc["rank"],
      "quadruple_distinct_multisets":len(quad_words),
      "quadruple_first_difference_generators":[{"word":base[v],"profile":v} for v in A],
      "quadruple_minor":ac,"quadruple_rank":37,
      "standard_sextuples":{"aoki_d4":0,"aoki_d5":0,"reason":"4 and 5 do not divide 114"},
      "lambda":lam,"lambda_kills_every_quadruple":True,
      "sextuple_first_difference_profiles":len(base6),
      "quadruple_plus_beta_minor":bc,"sextuple_profile_rank":38,
      "rational_quotient_dimension":1,"exceptional_sextuple_multisets":len(exc),
      "exceptional_orbits":[{"representative":w,"lambda":dot(lam,profile(w)),
        "signed_profile":profile(w),"primitive":gcd(M,*w)==1,
        "orbit_size":len(o),"members":sorted(o)} for w,o in sorted(reps.items())],
      "geometric_algebraicity_claimed":False}
def main():
    p=argparse.ArgumentParser();p.add_argument("--json-out",type=Path)
    args=p.parse_args();r=build();s=json.dumps(r,sort_keys=True,separators=(",",":"))+"\n"
    if args.json_out:args.json_out.write_text(s)
    else:print(s,end="")
if __name__=="__main__":main()

#!/usr/bin/env python3
"""Independent replay of the degree-114 rank/orbit witness; Python stdlib only.
SPDX-License-Identifier: MIT
No packed keys or SymPy. Uses full tuple keys and exact Bareiss minors.
"""
from itertools import combinations_with_replacement
from collections import defaultdict
from math import gcd
from pathlib import Path
import json,sys

m=114;n=56
U=[u for u in range(1,m) if gcd(u,m)==1]
H=[u for u in U if 2*u<m]
S=[[2*(u*a%m)-m for a in range(1,n+1)] for u in H]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def prof(w):
    return [w.count(a)-w.count(m-a) for a in range(1,n+1)]
def valid(w):
    return all(0<a<m for a in w) and all(2*sum(u*a%m for a in w)==len(w)*m for u in U)
def det(rows):
    A=[list(r) for r in rows]; size=len(A); prev=1; sign=1
    for k in range(size-1):
        if not A[k][k]:
            j=next((i for i in range(k+1,size) if A[i][k]),None)
            if j is None:return 0
            A[k],A[j]=A[j],A[k];sign=-sign
        z=A[k][k]
        for i in range(k+1,size):
            for j in range(k+1,size):
                num=z*A[i][j]-A[i][k]*A[k][j]
                assert num%prev==0
                A[i][j]=num//prev
            A[i][k]=0
        prev=z
    return sign*A[-1][-1] if size else 1
def minor(rows,c):
    a,b=c["row_indices"],c["column_indices"]
    assert len(a)==len(b)==c["rank"] and len(set(a))==len(a) and len(set(b))==len(b)
    d=det([[rows[i][j] for j in b] for i in a])
    assert d and d==int(c["determinant"])
def cells(k):
    g=defaultdict(list)
    for t in combinations_with_replacement(range(1,m),k):
        g[tuple(sum(u*a%m for a in t) for u in H)].append(t)
    return g
def word(a,b):return tuple(sorted(a+tuple(m-x for x in b)))
def main(path):
    r=json.loads(Path(path).read_text());L=r["lambda"]
    assert r["degree"]==m and r["coordinates"]==list(range(1,57)) and r["units"]==U and r["half_units"]==H
    assert r["stickelberger_matrix"]==S and len(S)==18
    minor(S,r["stickelberger_minor"]);assert r["stickelberger_minor"]["rank"]==18
    assert len(L)==56
    A=[]
    for x in r["quadruple_first_difference_generators"]:
        w=tuple(x["word"]);v=x["profile"];assert len(w)==4 and valid(w) and v==prof(w)
        assert all(dot(s,v)==0 for s in S) and dot(L,v)==0
        A.append(v)
    minor(A,r["quadruple_minor"]);assert r["quadruple_minor"]["rank"]==37
    q=set()
    for pool in cells(2).values():
        for a in pool:
            for b in pool:q.add(word(a,b))
    assert len(q)==r["quadruple_distinct_multisets"] and all(valid(w) and dot(L,prof(w))==0 for w in q)
    assert m%4 and m%5 and r["standard_sextuples"]["aoki_d4"]==r["standard_sextuples"]["aoki_d5"]==0
    exc=set(); sextuple_profiles=set()
    for pool in cells(3).values():
        for a in pool:
            v=tuple(prof(word(a,pool[0])))
            if any(v):
                assert all(dot(s,v)==0 for s in S)
                sextuple_profiles.add(v)
        def score(t):return sum(L[a-1] if a<57 else -L[m-a-1] if a>57 else 0 for a in t)
        vals=[score(t) for t in pool]
        if len(set(vals))<=1:continue
        for i,a in enumerate(pool):
            for j,b in enumerate(pool):
                if vals[i]!=vals[j]:exc.add(word(a,b))
    seen=set();reps=[]
    for x in r["exceptional_orbits"]:
        w=tuple(x["representative"]);v=prof(w)
        orb={tuple(sorted(u*a%m for a in w)) for u in U}
        assert w==min(orb) and x["signed_profile"]==v and x["lambda"]==dot(L,v)!=0
        assert x["primitive"] and gcd(m,*w)==1 and x["orbit_size"]==len(orb)==36
        assert orb==set(map(tuple,x["members"])) and all(valid(t) and dot(L,prof(t))!=0 for t in orb)
        assert not seen&orb;seen|=orb;reps.append(w)
    assert seen==exc and len(seen)==108 and len(reps)==3
    assert len(sextuple_profiles)==r["sextuple_first_difference_profiles"]==2766
    beta=min(reps);v=prof(beta)
    assert all(dot(s,v)==0 for s in S) and dot(L,v)!=0
    minor(A+[v],r["quadruple_plus_beta_minor"])
    assert r["quadruple_plus_beta_minor"]["rank"]==38
    assert r["hodge_profile_kernel_dimension"]==38 and r["quadruple_rank"]==37 and r["sextuple_profile_rank"]==38 and r["rational_quotient_dimension"]==1
    # Kernel dim=56−18; lambda nonzero on kernel, so quad rank<=37.
    # Nonzero minors supply all lower bounds. All sextuples lie in kernel by definition.
    print(json.dumps({"status":"PASS","stickelberger_rank":18,"kernel_dimension":38,"quadruple_rank":37,"sextuple_rank":38,"quotient_dimension":1,"exceptional_orbits":reps,"exceptional_multisets":108,"qualifies_geometry":False}))
if __name__=="__main__":main(sys.argv[1])

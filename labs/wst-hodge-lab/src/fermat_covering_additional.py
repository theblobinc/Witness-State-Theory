#!/usr/bin/env python3
"""Explicit rational polynomial witnesses for two non-obstructed Fermat characters."""
import itertools,json,math
from fermat_chain_covering import triples,chart_certificate,verify_polynomials,roots,pol,mod
import sympy as S
CONFIGS=[{'m': 45, 'word': [1, 16, 18, 30, 31, 39], 'T': ((19, 39, 32), (13, 31, 1), (44, 16, 30), (1, 26, 18)), 'rows': [(3, ((0, 0), (0, 0), (0, 0), (3, 1))), (3, ((0, 0), (0, 0), (1, 1), (1, 1))), (10, ((0, 0), (0, 0), (3, 1), (0, 0))), (5, ((0, 0), (1, 1), (2, 2), (0, 0))), (6, ((0, 0), (2, 1), (0, 0), (0, 0))), (7, ((0, 0), (3, 1), (1, 1), (0, 0))), (2, ((1, 1), (0, 0), (0, 0), (2, 1))), (1, ((2, 2), (2, 1), (0, 0), (2, 1))), (2, ((3, 1), (1, 1), (0, 0), (0, 0)))]}, {'m': 50, 'word': [1, 4, 23, 26, 48, 48], 'T': ((1, 28, 21), (48, 48, 4), (22, 2, 26), (48, 29, 23)), 'rows': [(4, ((0, 0), (0, 0), (0, 0), (3, 1))), (3, ((0, 0), (0, 0), (2, 1), (1, 1))), (4, ((0, 0), (0, 0), (3, 1), (0, 0))), (1, ((0, 0), (2, 1), (2, 1), (0, 0))), (1, ((0, 0), (3, 1), (0, 0), (0, 0))), (1, ((1, 2), (0, 0), (0, 0), (1, 1))), (1, ((1, 2), (1, 1), (0, 0), (0, 0))), (4, ((2, 1), (0, 0), (1, 1), (0, 0))), (4, ((3, 1), (0, 0), (0, 0), (2, 1)))]}]
def build(c):
    m,w,T,rows=c['m'],tuple(c['word']),tuple(map(tuple,c['T'])),c['rows']
    rows=[(k,tuple(map(tuple,p))) for k,p in rows]
    n=len(T);blocks={};offset=1
    for j,(k,p) in enumerate(rows):
        if not any(v==3 for v,r in p):
            blocks[j]=roots(range(offset,offset+k));offset+=k
    funcs=[];scalars=[]
    for i in range(n):
        Z=pol(1); Q=pol(1); one=None
        for j,(k,p) in enumerate(rows):
            v,e=p[i]
            if v==1:Z*=blocks[j]**e
            if v==2:Q*=blocks[j]**e
            if v==3:
                assert one is None and e==1
                one=j
        assert one is not None and Z.degree()==Q.degree()==rows[one][0]
        for a in range(2,10000):
            H=a*Z-Q;h=mod(H)
            if h.degree()!=Z.degree() or S.gcd(h,h.diff()).degree()>0:continue
            if any(S.gcd(h,mod(b)).degree()>0 for b in blocks.values()):continue
            break
        else:raise RuntimeError('no good scalar')
        funcs.append((a*Z,Q));scalars.append(a);blocks[one]=H.monic()
    B=[(f'b{j}',blocks[j],p) for j,(k,p) in enumerate(rows)]
    for j,(k,p) in enumerate(rows):assert blocks[j].degree()==k
    cert=verify_polynomials(m,T,B,funcs,scalars)
    for word in sorted(set(itertools.permutations(w))):
        try:t=triples(m,word)
        except AssertionError:continue
        if sorted(map(sorted,t))==sorted(map(sorted,T)):break
    else:raise AssertionError('chain not found')
    assert all(sum(u*a%m for a in w)==3*m for u in range(1,m) if math.gcd(u,m)==1)
    assert not any(m-i in w for i in w)
    cert.update(word=word,chart=chart_certificate(m,word,T),scalars=scalars,
                functions=[[[str(c) for c in f.all_coeffs()] for f in pair] for pair in funcs])
    assert cert['canonical_bound']<0
    return cert
if __name__=='__main__':print(json.dumps({'schema':'wst-fermat-additional-coverings/v1','certificates':[build(c) for c in CONFIGS]},indent=2))

#!/usr/bin/env python3
"""Replay the alternate *center-first* convention in collaborator's 3-message.
Exact ordered affine chains, not a kernel check of the supplied Lean source.
"""
from collections import Counter
from fractions import Fraction as Q
from math import factorial
from itertools import combinations
import json
from oma_bargmann_orientation_replay import add, scale, bd, mean, mapchain, unit

def cone_first(p,c): return Counter({(p,)+q:v for q,v in c.items()})
def sd(v):
    c=Counter({v:1})
    if len(v)==1: return c
    return cone_first(mean(v),mapchain(bd(c),sd))
def h(v):
    c=Counter({v:1})
    if len(v)==1: return Counter()
    if len(v)==2: return scale(cone_first(mean(v),c),-1)
    if len(v)==3: return scale(cone_first(mean(v),add(c,mapchain(bd(c),h))),-1)
    raise ValueError('only dimensions 1 and 2 needed')
def subsets_for(q):
    """Recover the exact nested index subsets represented by averages of standard vertices."""
    result=[]
    for v in q:
        S=frozenset(i for i,x in enumerate(v) if x)
        assert S and all(v[i]==(Q(1,len(S)) if i in S else 0) for i in range(len(v)))
        result.append(S)
    assert all(b<a for a,b in zip(result,result[1:]))
    return result
def supdist(a,b):return max(abs(x-y) for x,y in zip(a,b))
def main():
    results={}
    for n in (1,2,3):
        v=tuple(unit(i,n+1) for i in range(n+1));c=Counter({v:1});sc=sd(v)
        assert len(sc)==factorial(n+1)
        assert bd(sc)==mapchain(bd(c),sd)
        assert all(abs(k)==1 for k in sc.values())
        for q in sc:subsets_for(q)
        maxmesh=max(supdist(x,y) for q in sc for x,y in combinations(q,2))
        assert maxmesh==Q(n,n+1)
        row={"ordered_terms":len(sc),"chain_map":True,"nested_descending":True,"reference_sup_mesh":str(maxmesh)}
        if n<3:
            hc=h(v)
            assert len(hc)=={1:1,2:4}[n]
            assert bd(hc)==add(sc,scale(c,-1),scale(mapchain(bd(c),h),-1))
            row.update(homotopy_terms=len(hc),chain_homotopy=True)
        results[str(n)]=row
    print(json.dumps({"scope":"exact finite affine identities in collaborator center-first convention; no Lean compilation or uniform-continuity claim","dimensions":results},indent=2))
if __name__=="__main__":main()

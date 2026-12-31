#!/usr/bin/env python3
"""Pure Python exact replay, no MILP, no float, no lab dependencies."""
from collections import Counter
from math import gcd
import json
M=114
BETA=(1,25,39,43,57,63,68,80,92,102)
CASES=[
 ((1,7,78,79,86,91),[(0,23),(0,28),(0,35),(0,36),(2,7),(2,44)],[(3,25),(3,26),(2,23),(2,35),(2,43)],58),
 ((1,13,43,72,103,110),[(0,11),(0,13),(3,34)],[(0,12),(0,34),(3,25),(2,11)],20),
 ((1,13,43,80,102,103),[(0,11),(0,13)],[(3,25),(2,11)],16)]
UNITS=[u for u in range(1,M) if gcd(u,M)==1]
def word(group):
    p,i=group
    if p==0: return (i,M-i)
    assert p in (2,3) and 0<i<M//p
    return tuple((i+j*(M//p))%M for j in range(p))+((-p*i)%M,)+((57,) if p==2 else ())
def verify_hodge(w):
    assert len(w)%2==0 and all(0<x<M for x in w)
    return all(sum((u*x)%M for x in w)==M*len(w)//2 for u in UNITS)
def join(root,factors):
    return tuple(root)+sum((word(g) for g in factors),())
def main():
    assert len(UNITS)==36 and verify_hodge(BETA)
    out=[]
    for a,rhs,lhs,baseline in CASES:
        assert verify_hodge(a)
        factors=[word(g) for g in rhs+lhs]
        assert all(verify_hodge(w) for w in factors)
        assert all(len(w) in (2,4) for w in factors)
        left=join(a,lhs);right=join(BETA,rhs)
        assert Counter(left)==Counter(right)
        assert verify_hodge(left) and verify_hodge(right)
        out.append(dict(target=a,rhs=rhs,lhs=lhs,lhs_word=left,rhs_word=right,
                        common_word=sorted(left),old_common_length=baseline,
                        new_common_length=len(left),common_fermat_dimension=len(left)-2,
                        auxiliary_standard_dimensions=sorted({len(w)-2 for w in factors}),
                        checks=dict(exact_multiset_equal=True,hodge_under_36_units=True,
                        auxiliaries_only_X0_X2=True)))
    print(json.dumps(dict(schema="fermat114-short-join-transfer-v1",degree=M,
        beta=BETA,scope="Geometric reduction. All auxiliary cycles are algebraic by classical facts; beta realization and WST Betti comparison remain open.",cases=out),sort_keys=True,indent=2))
if __name__=='__main__': main()

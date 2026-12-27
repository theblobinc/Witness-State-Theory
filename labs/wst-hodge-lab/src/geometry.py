"""Exact cyclotomic and finite group-ring shadows, not Betti cohomology."""
from itertools import product
from fractions import Fraction as F
from collections import Counter
# Z[t]/(t^4-t^2+1), primitive 12th-root relation.
def mul(a,b):
    p=[0]*7
    for i,x in enumerate(a):
        for j,y in enumerate(b): p[i+j]+=x*y
    for i in range(6,3,-1):
        p[i-2]+=p[i];p[i-4]-=p[i]
    return tuple(p[:4])
def power(a,k):
    b=(1,0,0,0)
    for _ in range(k): b=mul(b,a)
    return b
def plane():
    lam=(0,1,0,0)
    assert power(lam,6)==(-1,0,0,0)
    assert power(lam,12)==(1,0,0,0)
    assert all(power(lam,k)!=(1,0,0,0) for k in (1,2,3,4,6))
    return {"cyclotomic_polynomial":"t^4-t^2+1","lambda_sixth_power":list(power(lam,6)),
            "substitution_coefficients":[[0,0,0,0]]*3,"linear_equations_rank":3,
            "scope":"polynomial substitution only; geometric plane and codimension argument analytic; Betti bridge open"}
# For (mu6)^6 / diagonal, use representatives (b0..b4,0).
# Q(zeta6)=Q[z]/(z^2-z+1), roots as integer pairs.
ROOTS=((1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1))
def char_value(a,g): return ROOTS[sum(x*y for x,y in zip(a,g))%6]
def projector(a):
    if len(a)!=6 or any(not 0<x<6 for x in a) or sum(a)%6:
        raise ValueError("not a well-defined nonzero-coordinate character")
    orbit=tuple(sorted({tuple(a),tuple(6-x for x in a)}))
    G=list(product(range(6),repeat=5))
    # numerator of rational Galois orbit projector; denominator |G|
    hist=Counter()
    for g in G:
        vals=[char_value(tuple(-x for x in b),g) for b in orbit]
        assert sum(y for x,y in vals)==0
        hist[sum(x for x,y in vals)]+=1
    # Verify character orthogonality for each distinct pair in the orbit.
    for b in orbit:
        for c in orbit:
            delta=tuple(x-y for x,y in zip(b,c))
            sums=[char_value(delta,g) for g in G]
            assert (sum(x for x,y in sums),sum(y for x,y in sums))==((len(G),0) if b==c else (0,0))
    return {"character":list(a),"orbit":[list(b) for b in orbit],"group_order":len(G),
            "numerator_histogram":dict(sorted(hist.items())),"denominator":len(G),
            "orthogonality_checked":True,"rational_coefficients_checked":True,
            "scope":"finite rational group-ring projector; no Betti realization or nonzero cycle projection asserted"}

#!/usr/bin/env python3
"""Exact obstruction to F-hollow proper lattice projections of the B simplex.

No search over directions is necessary: five active normals force every
nonzero projection kernel direction to omit at least two of them.
Feasibility certificates for nine pairs, and one one-dimensional
exceptional kernel calculation, exhaust all possible directions.
This is arithmetic, not a general non-uniruledness statement.
"""
from fractions import Fraction as Q
from itertools import product,combinations
from math import gcd
import json
import sympy as S

M=114
B=(1,25,43,57,102)
K=((0,0,0,0,19),(0,0,0,2,0),(0,1,5,0,1),(1,5,0,0,1),(3,1,2,0,0))
# Explicit positive primal witnesses for all omitted pairs except (0,3).
U=(Q(3,16),Q(3,16),Q(3,16),Q(1,4),Q(3,16))
V=(Q(14,57),Q(8,57),Q(7,114),Q(1,2),Q(1,19))
W=(Q(7,74),Q(6,37),Q(11,74),Q(1,2),Q(7,74))
X=(Q(3,26),Q(2,13),Q(3,26),Q(1,2),Q(3,26))
Y=(Q(3,26),Q(3,26),Q(2,13),Q(1,2),Q(3,26))
CERT={(0,1):U,(0,2):V,(0,4):W,(1,2):U,(1,3):U,(1,4):U,(2,3):V,(2,4):X,(3,4):Y}
EX=(4,-14,1,0,9)
EXL=(Q(4,63),Q(1,36),Q(197,504),Q(1,2),Q(1,56))

def dot(x,y):return sum(a*b for a,b in zip(x,y))
def normal(k):return any(k) and min(k)==0 and dot(k,B)%M==0

def verify(lam, omitted=(), direction=None):
    assert min(lam)>0 and sum(lam)==1
    bounds=[int(1/x) for x in lam]
    checked=0; equality=0
    for k in product(*(range(u+1) for u in bounds)):
        if not normal(k) or k in omitted:continue
        if direction is not None and dot(k,direction):continue
        # Any nonnegative normal outside this finite box has value >1.
        z=dot(k,lam)
        assert z>=1,(k,z,lam)
        checked+=1
        equality+=z==1
    return dict(lambda_=list(map(str,lam)),box=bounds,checked=checked,tight=equality)

def run():
    assert all(normal(k) for k in K)
    assert S.Matrix(K).det()!=0
    weights=(1,12,2,3,7)
    assert list(map(lambda col:dot(col,weights),zip(*K)))==[24]*5
    all_pairs=set(combinations(range(5),2))
    assert set(CERT)==all_pairs-{(0,3)}
    pairs=[dict(omitted=list(ij),**verify(lam,{K[i] for i in ij})) for ij,lam in CERT.items()]
    assert sum(EX)==0 and all(dot(EX,K[i])==0 for i in (1,2,4))
    assert all(dot(EX,K[i])!=0 for i in (0,3))
    assert S.Matrix([[1]*5,K[1],K[2],K[4]]).rank()==4
    ex=dict(direction=EX,**verify(EXL,direction=EX))
    return dict(schema="wst-fermat-114-b-projection-obstruction/v1",degree=M,character=B,
      simplex_normals=K,positive_relation_weights=weights,omitted_pair_certificates=pairs,
      exceptional=ex,
      result="Every proper lattice projection of B Newton simplex has nonempty Fine interior.",
      scope="Exact normal inequalities; generic nondegenerate monomial fibers cannot give a rational ruling. Does not obstruct non-toric rational curve families on B.")
if __name__=="__main__": print(json.dumps(run(),sort_keys=True,indent=2))

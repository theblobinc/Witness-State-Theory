"""Exact finite-dimensional Hodge residual gate; geometric inputs are external."""
from fractions import Fraction as Q
import argparse
import json

def dot(a, b):
    return sum((x*y for x,y in zip(a,b)), Q(0))

def sub(a, b, scale):
    return [x-scale*y for x,y in zip(a,b)]

def audit(matrix, cycles, target):
    n = len(target)
    if any(len(x) != n for x in matrix) or len(matrix) != n:
        raise ValueError("pairing shape")
    if any(len(x) != n for x in cycles):
        raise ValueError("cycle shape")
    if any(isinstance(x, float) for row in [*matrix,*cycles,target] for x in row):
        raise ValueError("use exact integers or rational strings, not floats")
    G = [[Q(x) for x in row] for row in matrix]
    C = [[Q(x) for x in row] for row in cycles]
    c = [Q(x) for x in target]
    if any(G[i][j] != G[j][i] for i in range(n) for j in range(n)):
        raise ValueError("pairing not symmetric")
    def B(x,y):
        return dot(x, [dot(row,y) for row in G])
    def orthogonalize(v, basis):
        for u,_,q in basis:
            v = sub(v,u,B(v,u)/q)
        return v
    # Exact positive definiteness via Gram-Schmidt on the standard basis.
    standard=[]
    for i in range(n):
        v=orthogonalize([Q(j==i) for j in range(n)],standard)
        q=B(v,v)
        if q<=0:
            raise ValueError("pairing not positive definite")
        standard.append((v,None,q))
    # Track representations in the original candidate cycle list.
    U=[]
    pivots=[]
    for i,z in enumerate(C):
        v=z[:]
        a=[Q(j==i) for j in range(len(C))]
        for u,w,q in U:
            k=B(v,u)/q
            v=sub(v,u,k)
            a=sub(a,w,k)
        q=B(v,v)
        if q:
            assert q>0
            U.append((v,a,q))
            pivots.append(i)
        else:
            assert not any(v)
    r=c[:]
    coeff=[Q(0)]*len(C)
    for u,a,q in U:
        k=B(r,u)/q
        r=sub(r,u,k)
        coeff=[x+k*y for x,y in zip(coeff,a)]
    reconstructed=[sum((a*z[j] for a,z in zip(coeff,C)),Q(0)) for j in range(n)]
    functional=[dot(row,r) for row in G]
    residual_norm=B(r,r)
    assert c==[x+y for x,y in zip(reconstructed,r)]
    assert all(dot(functional,z)==0 for z in C)
    assert dot(functional,c)==residual_norm
    assert residual_norm>=0 and (residual_norm==0)==(not any(r))
    return dict(rank=len(U),dimension=n,pivots=pivots,
                coefficients=[str(x) for x in coeff],
                residual=[str(x) for x in r],
                separating_functional=[str(x) for x in functional],
                residual_norm=str(residual_norm),
                status="in_supplied_span" if not any(r) else "outside_supplied_span")

def selftest():
    G=[[2,1,0],[1,2,1],[0,1,2]]
    C=[[1,0,0],[2,0,0],[0,1,0]]
    target=[1,1,1]
    initial=audit(G,C,target)
    assert initial["residual"]==["1/3","-2/3","1"]
    assert initial["residual_norm"]=="4/3"
    assert initial["rank"]==2
    # New exact detector has nonzero pairing with former residual.
    final=audit(G,C+[[0,0,1]],target)
    assert final["rank"]==3 and final["residual_norm"]=="0"
    zero=audit(G,[],[0,0,0])
    assert zero["status"]=="in_supplied_span"
    absent=audit(G,[],target)
    assert absent["residual"]==["1","1","1"]
    rational=audit([["1/2"]],[["2/3"]],["1/7"])
    assert rational["coefficients"]==["3/14"]
    for bad in ([[1,2],[2,1]],[[1,0],[1,1]],[[1,0],[0,0]]):
        try:
            audit(bad,[],[1,1])
        except ValueError:
            pass
        else:
            raise AssertionError("invalid pairing accepted")
    return {"schema":"wst-hodge-positive-residual/v1",
            "scope":"Exact rational linear algebra controls only; no geometric cycle or Hodge basis is supplied.",
            "initial":initial,"after_detector":final,"zero":zero,
            "empty_candidates":absent,"rational":rational,
            "invalid_pairings_rejected":3}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--input",help="JSON with matrix, cycles, target; rational numbers as strings")
    p.add_argument("--json-out")
    a=p.parse_args()
    if a.input:
        with open(a.input) as f:
            x=json.load(f)
        result=audit(x["matrix"],x["cycles"],x["target"])
        result["scope"]="Only supplied vectors and pairing checked; Hodge type and geometric provenance external."
    else:
        result=selftest()
    s=json.dumps(result,indent=2,sort_keys=True)+"\n"
    if a.json_out:
        with open(a.json_out,"w") as f:
            f.write(s)
    else:
        print(s,end="")

if __name__=="__main__":
    main()

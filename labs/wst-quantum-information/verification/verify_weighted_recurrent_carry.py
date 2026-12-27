from fractions import Fraction as F
from dataclasses import replace
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.multivariate_wire import _uw
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_seam import WeightedSeam
from wsqit.weighted_network import WeightedNetwork,Link
from wsqit.weighted_carry_dag import Position,Route
from wsqit.weighted_recurrent_carry import recurrent
from wsqit.wst_scalar import unpack

I=((F(1),F(0)),(F(0),F(1)))
def poly(e):
    return WeightedFunctionalPolygon(tuple(FunctionalVertex("digit",F(1),MultivariateWitness(v,(0,0))) for v in (e,0,0)),"dihedral")
def fixture(a,b):
    fs={"a":poly(a),"b":poly(b)}
    links=tuple(Link(k,u,v,WeightedSeam(fs[u],fs[v],(1,2),(1,2),I)) for k,u,v in (("ab","a","b"),("ba","b","a")))
    return WeightedNetwork(tuple(fs.items()),links)
def values(r):
    return [tuple(_uw(v["value"],(0,0)).expr for v in h["cells"]) for h in r["history"]]
def main():
    x,y=parameters(2)
    pos=(Position("a",2,1),Position("b",2,1))
    routes=(Route("ab",2),Route("ba",2))
    r=recurrent(fixture(2*x,0),pos,routes)
    assert r["status"]=="periodic" and unpack(r["period"],"Z")==2
    assert values(r)==[(2*x,0),(0,2*x),(2*x,0)]
    r=recurrent(fixture(2*x,2*x),pos,routes)
    assert r["status"]=="active-fixed-point" and unpack(r["period"],"Z")==1
    r=recurrent(fixture(x,y),pos,routes)
    assert r["status"]=="quiescent" and len(r["history"])==1
    r=recurrent(fixture(-2*x,0),pos,routes)
    assert r["status"]=="periodic" and not r["nonnegative_initial_coefficients"]
    r=recurrent(fixture(2*x,0),pos,routes,max_rounds=1)
    assert r["status"]=="round-budget-exhausted" and r["period"] is None
    # Sink overflow accumulates in the exact state and is retained in the final ledger.
    n=fixture(9*x-y,0)
    r=recurrent(n,pos,(Route("ab",2),))
    assert r["status"]=="quiescent"
    assert _uw(r["history"][-1]["overflow"][0]["value"],(0,0)).expr==4*x-y
    assert values(r)[-1]==(x+y,0)
    assert recurrent(n,pos[::-1],(Route("ab",2),))==r
    try: recurrent(n,pos,(Route("ab"),))
    except ValueError: pass
    else: raise AssertionError("nonconservative carry accepted")
    # Exhaustive finite nonnegative scalar state checks for the closed two-node system.
    count=0
    for a in range(5):
        for b in range(5):
            r=recurrent(fixture(a,b),pos,routes,max_rounds=16)
            assert r["status"] in ("quiescent","active-fixed-point","periodic")
            assert all(sum(row)==a+b for row in values(r))
            count+=1
    print("PASS recurrent carry:",count,"finite scalar initial states; periodic and active-fixed states; signed flow; sink ledger; bounded unknown")
if __name__=="__main__":main()

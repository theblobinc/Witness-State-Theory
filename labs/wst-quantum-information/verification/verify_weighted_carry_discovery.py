from fractions import Fraction as F
from itertools import product
from dataclasses import replace
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_seam import WeightedSeam
from wsqit.weighted_network import Link,WeightedNetwork
from wsqit.weighted_carry_dag import Position,Route
from wsqit.weighted_carry_discovery import allocation,discover,discover_and_normalize,SearchExhausted,NoAllocation

I=((F(1),F(0)),(F(0),F(1)))
def poly(e):
    return WeightedFunctionalPolygon(tuple(FunctionalVertex("digit",F(1),MultivariateWitness(v,(0,0))) for v in (e,0,0)),"dihedral")
def link(k,a,b,faces):
    return Link(k,a,b,WeightedSeam(faces[a],faces[b],(1,2),(1,2),I))
def rejects(fn,kind):
    try: fn()
    except kind: return
    raise AssertionError("expected "+kind.__name__)

def main():
    x,y=parameters(2)
    faces={"a":poly(23+21*x-y),"b":poly(5+x),"c":poly(3+y),"d":poly(4)}
    links=tuple(link(k,a,b,faces) for k,a,b in (("ab","a","b"),("ac","a","c"),("bd","b","d"),("cd","c","d"),("da","d","a")))
    net=WeightedNetwork(tuple(faces.items()),links)
    pos=(Position("a",10,1),Position("b",3,4),Position("c",2,6),Position("d",5,12))
    expected=tuple(Route(k) for k in ("ab","ac","bd","cd"))
    routes,result=discover_and_normalize(net,pos,("d",))
    assert routes==expected
    assert result["residual"]["type"]["kind"]=="identically-vanishing"
    assert discover(net,pos[::-1],("d",))==expected
    assert discover(WeightedNetwork(tuple(faces.items())[::-1],links[::-1]),pos,("d",))==expected
    rejects(lambda:discover(net,pos,("d",),order=("b","a","c","d")),NoAllocation)
    rejects(lambda:discover(net,pos,("d",),max_search=1),SearchExhausted)
    changed=replace(links[0],seam=replace(links[0].seam,scale=F(2)))
    rejects(lambda:discover(WeightedNetwork(tuple(faces.items()),(changed,)+links[1:]),pos,("d",)),NoAllocation)
    # Compare complete search against independent small exhaustive enumerations.
    checked=0
    for weights in product(range(1,5),repeat=3):
        for target in range(1,13):
            brute=next((q for q in product(*(range(target//w+1) for w in weights)) if sum(w*a for w,a in zip(weights,q))==target),None)
            found=allocation(weights,target,[10000])
            assert (brute is None)==(found is None)
            if found is not None: assert sum(w*a for w,a in zip(weights,found))==target
            checked+=1
    assert allocation((2,4),3,[10]) is None
    assert allocation((1,),65537,[10]) is None
    assert allocation((1,),65536,[10])==(65536,)
    print("PASS weighted carry discovery:",checked,"exhaustive allocation comparisons; forced split; cycle filtering; deterministic order; infeasible versus exhausted")

if __name__=="__main__":
    main()

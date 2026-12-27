from fractions import Fraction as F
from dataclasses import replace
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_seam import WeightedSeam,marked_record

def poly(es,ws,point=(0,0),profile="dihedral"):
    return WeightedFunctionalPolygon(tuple(FunctionalVertex("channel",F(w),MultivariateWitness(e,point)) for w,e in zip(ws,es)),profile)

def actions(p,e):
    n=len(p.vertices)
    for rev in (False,True):
        if rev and p.profile!="dihedral": continue
        seq=tuple(range(1,n+1))
        if rev:seq=seq[::-1]
        for k in range(n if p.profile!="anchored" else 1):
            a=seq[k:]+seq[:k]
            yield replace(p,vertices=tuple(p.vertices[i-1] for i in a)),tuple(a.index(i)+1 for i in e)

def main():
    x,y=parameters(2)
    a=poly((x,y,x+y),(2,3,5))
    b=poly((2*y,4*x,3*x,0),(1,1,1,1))
    I=((F(1),F(0)),(F(0),F(1)))
    swap=((F(0),F(1)),(F(1),F(0)))
    e=WeightedSeam(a,b,(1,2),(1,2),swap)
    assert e.endpoint("A")["functional_match"]
    assert not e.endpoint("B")["functional_match"] and e.endpoint("B")["collapse_match"]
    assert e.endpoint("B")["residual"]["type"]["kind"]=="finite-vanishing"
    canonical=e.canonical_bytes()
    n=0
    for pa,ea in actions(a,e.source_edge):
        for pb,eb in actions(b,e.target_edge):
            assert replace(e,source=pa,target=pb,source_edge=ea,target_edge=eb).canonical_bytes()==canonical
            n+=1
    assert replace(e,target_edge=(2,1)).canonical_bytes()!=canonical
    # Symmetric polygon with indistinguishable vertices still has well-defined marked orbits.
    z=poly((x,x,x,x),(1,1,1,1))
    assert marked_record(z,(1,2))==marked_record(z,(4,3))
    for bad in ((1,3),(1,1),(0,1),(5,1)):
        try: marked_record(z,bad)
        except ValueError: pass
        else: raise AssertionError("invalid edge")
    try: replace(e,matrix=((1,0),(0,1)))
    except ValueError: pass
    else: raise AssertionError("non-declared exact carrier")
    # Across differently sized parameter domains, use a rectangular pullback.
    u,v,w=parameters(3)
    t=poly((2*u,3*v,w),(1,1,1),point=(0,0,0))
    f=WeightedSeam(a,t,(1,2),(1,2),((F(1),F(0),F(0)),(F(0),F(1),F(0))))
    assert all(f.endpoint(p)["functional_match"] for p in ("A","B"))
    print("PASS weighted marked seam:",n,"joint orbit checks; typed mismatch; adjacency; symmetric markings; rectangular pullback")

if __name__=="__main__":
    main()

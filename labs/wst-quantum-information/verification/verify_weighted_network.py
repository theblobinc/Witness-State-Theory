from dataclasses import replace
from fractions import Fraction as F
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_seam import WeightedSeam
from wsqit.weighted_network import Link,WeightedNetwork

I=((F(1),F(0)),(F(0),F(1)))
S=((F(0),F(1)),(F(1),F(0)))

def poly(es):
    return WeightedFunctionalPolygon(tuple(FunctionalVertex("channel",F(1),MultivariateWitness(e,(0,0))) for e in es),"dihedral")

def link(k,a,b,faces,scale=1,offset=0,A=I,edges=((1,2),(1,2))):
    return Link(k,a,b,WeightedSeam(faces[a],faces[b],*edges,A,F(scale),F(offset)))

def main():
    x,y=parameters(2)
    faces={"A":poly((x,y,x+y)),"B":poly((99*x,y,x+y)),"C":poly((77*x,y,x+y))}
    links=(link("ab","A","B",faces,2,1),link("bc","B","C",faces,3,4),link("ca","C","A",faces,F(1,6),F(-7,6)))
    n=WeightedNetwork(tuple(faces.items()),links)
    steps=(("ab","A"),("bc","A"),("ca","A"))
    r=n.path(steps)
    assert r["closed"] and r["identity_map"] and r["loop_relation"]["functional_match"]
    assert not links[0].seam.endpoint("A")["functional_match"]
    # Direct and two-step routes need not agree: exact cumulative transport.
    direct=link("ac","A","C",faces,6,7)
    n2=WeightedNetwork(tuple(faces.items()),links+(direct,))
    assert n2.path((("ab","A"),("bc","A")))["transported"]==n2.path((("ac","A"),))["transported"]
    # Nontrivial map can fix one germ without being the identity.
    fs={k:poly((x+y,x,y)) for k in ("A","B","C")}
    ls=(link("ab","A","B",fs,A=S),link("bc","B","C",fs),link("ca","C","A",fs))
    r=WeightedNetwork(tuple(fs.items()),ls).path(steps)
    assert r["closed"] and not r["identity_map"] and r["loop_relation"]["functional_match"]
    # Nontrivial map can also preserve collapse while changing the germ.
    bad=replace(links[2],seam=replace(links[2].seam,matrix=S))
    r=WeightedNetwork(tuple(faces.items()),links[:2]+(bad,)).path(steps)
    assert r["closed"] and not r["identity_map"] and not r["loop_relation"]["functional_match"] and r["loop_relation"]["collapse_match"]
    # Local canonicalization must be joint, not independent per edge.
    fs={k:poly((x,x,x,x)) for k in ("A","B","C")}
    ab=link("ab","A","B",fs)
    ac=link("ac","A","C",fs,edges=((2,3),(1,2)))
    other=replace(ac,seam=replace(ac.seam,source_edge=(3,4)))
    assert ac.seam.canonical_bytes()==other.seam.canonical_bytes()
    j=WeightedNetwork(tuple(fs.items()),(ab,ac))
    assert j.canonical_bytes()!=WeightedNetwork(tuple(fs.items()),(ab,other)).canonical_bytes()
    # Reindex all marks simultaneously; preserve named incidence and path.
    canonical=n.canonical_bytes()
    for reverse in (False,True):
        for k in range(3):
            order=tuple(range(1,4))
            if reverse: order=order[::-1]
            order=order[k:]+order[:k]
            p=replace(faces["A"],vertices=tuple(faces["A"].vertices[i-1] for i in order))
            ff=dict(faces,A=p)
            def remap(l):
                e=l.seam
                if l.source=="A": e=replace(e,source=p,source_edge=tuple(order.index(i)+1 for i in e.source_edge))
                if l.target=="A": e=replace(e,target=p,target_edge=tuple(order.index(i)+1 for i in e.target_edge))
                return replace(l,seam=e)
            v=WeightedNetwork(tuple(ff.items()),tuple(remap(l) for l in links))
            assert v.canonical_bytes()==canonical and v.path(steps)==n.path(steps)
    try: n.path((("ab","A"),("bc","B")))
    except ValueError: pass
    else: raise AssertionError("discontinuous path")
    print("PASS weighted network: 6 joint reindexings; shared-mark distinction; carried paths; identity and nonidentity loops; discontinuity")

if __name__=="__main__":
    main()

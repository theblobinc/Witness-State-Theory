from dataclasses import replace
from fractions import Fraction as F
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.multivariate_wire import _uw
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_seam import WeightedSeam
from wsqit.weighted_network import Link,WeightedNetwork
from wsqit.weighted_carry_dag import Position,Route,normalize_network
from wsqit.wst_scalar import unpack

I=((F(1),F(0)),(F(0),F(1)))
def poly(e):
    return WeightedFunctionalPolygon(tuple(FunctionalVertex("digit",F(1),MultivariateWitness(v,(0,0))) for v in (e,0,0)),"dihedral")
def link(k,a,b,faces):
    return Link(k,a,b,WeightedSeam(faces[a],faces[b],(1,2),(1,2),I))
def rejects(fn):
    try: fn()
    except ValueError: return
    raise AssertionError("invalid network accepted")

def main():
    x,y=parameters(2)
    faces={"a":poly(13+12*x-y),"b":poly(5+5*x+y),"c":poly(2+x+y),"d":poly(4+3*x)}
    links=tuple(link(k,a,b,faces) for k,a,b in (("ab","a","b"),("ac","a","c"),("bd","b","d"),("cd","c","d")))
    net=WeightedNetwork(tuple(faces.items()),links)
    pos=(Position("a",6,1),Position("b",6,2),Position("c",3,4),Position("d",5,12))
    routes=tuple(Route(l.id) for l in links)
    r=normalize_network(net,pos,routes)
    rows={v["face"]:v for v in r["cells"]}
    def expr(row,key):return _uw(row[key],(0,0)).expr
    assert expr(rows["a"],"digit")==1+5*y
    assert expr(rows["b"],"digit")==1+x
    assert expr(rows["c"],"digit")==1
    assert expr(rows["d"],"incoming")==2+2*x
    assert expr(rows["d"],"digit")==1
    assert expr(r["sink_overflow"][0],"carry")==1+x
    assert unpack(r["sink_overflow"][0]["place"],"Z")==60
    assert r["residual"]["type"]["kind"]=="identically-vanishing"
    assert normalize_network(net,pos[::-1],routes[::-1])==r
    # Local reindexing carries the declared seam endpoints with it.
    fs={k:replace(p,vertices=p.vertices[::-1]) for k,p in faces.items()}
    ls=tuple(replace(l,seam=replace(l.seam,source=fs[l.source],target=fs[l.target],source_edge=(3,2),target_edge=(3,2))) for l in links)
    assert normalize_network(WeightedNetwork(tuple(fs.items()),ls),pos,routes)==r
    rejects(lambda:normalize_network(net,pos,routes[:1]+routes[2:]))
    assert len(normalize_network(net,pos,routes[:-1])["sink_overflow"])==2
    rejects(lambda:normalize_network(net,pos,(Route("ab",2),)+routes[1:]))
    rejects(lambda:normalize_network(net,pos,(Route("unknown"),)))
    rejects(lambda:normalize_network(net,pos,(Route("ab"),Route("ab"))))
    modified=replace(links[0],seam=replace(links[0].seam,scale=F(2)))
    rejects(lambda:normalize_network(WeightedNetwork(tuple(faces.items()),(modified,)+links[1:]),pos,routes))
    # A conservative directed cycle can exist by parallel fan-out, but is not executable here.
    ff={"a":poly(7*x),"b":poly(y)}
    ll=tuple(link(k,a,b,ff) for k,a,b in (("ab1","a","b"),("ab2","a","b"),("ba1","b","a"),("ba2","b","a")))
    rejects(lambda:normalize_network(WeightedNetwork(tuple(ff.items()),ll),(Position("a",2,1),Position("b",2,1)),tuple(Route(l.id) for l in ll)))
    # Nonunit allocation preserves weighted value rather than raw carry count.
    m=normalize_network(WeightedNetwork(tuple(ff.items()),(ll[0],)),(Position("a",6,1),Position("b",2,3)),(Route("ab1",2),))
    assert m["residual"]["type"]["kind"]=="identically-vanishing"
    print("PASS weighted carry DAG: split/merge; signed flow; overflow; exact conservation; reindexing; invalid routes; cycles")
if __name__=="__main__":
    main()

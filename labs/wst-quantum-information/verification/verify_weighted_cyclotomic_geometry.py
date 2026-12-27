from fractions import Fraction as F
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_network import WeightedNetwork,Link
from wsqit.weighted_seam import WeightedSeam
from wsqit.weighted_cyclotomic_geometry import realize
from wsqit.wst_scalar import unpack
from wsqit.multivariate_wire import _uw
import sympy as s

I=((F(1),F(0)),(F(0),F(1)))
def poly(n):
    x,y=parameters(2)
    return WeightedFunctionalPolygon(tuple(FunctionalVertex("corner"+str(i),F(i),MultivariateWitness(x+i*y,(0,0))) for i in range(1,n+1)),"dihedral")
def link(k,a,b,fs,ea,eb,scale=1):
    return Link(k,a,b,WeightedSeam(fs[a],fs[b],ea,eb,I,F(scale),F(0)))
def dec(v):return unpack(v,"Z")
def coord(r,k,i):
    f=next(f for f in r["faces"] if f["id"]==k)
    return tuple(dec(v) for v in f["vertices"][i-1]["coordinate"])
def verify_lengths(r):
    t=s.Symbol("t");m=dec(r["order"]);phi=s.Poly(sum(dec(v)*t**j for j,v in enumerate(r["field_polynomial"])),t)
    for f in r["faces"]:
        points=[sum(dec(v)*t**j for j,v in enumerate(p["coordinate"])) for p in f["vertices"]]
        for i,a in enumerate(points):
            p=s.Poly(points[(i+1)%len(points)]-a,t).rem(phi)
            q=s.Poly(s.expand(p.as_expr().subs(t,t**(m-1))),t).rem(phi)
            assert (p*q-s.Poly(1,t)).rem(phi).is_zero
def rejects(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("expected rejection")
def main():
    fs={k:poly(4) for k in "ABCD"}
    links=(link("ab","A","B",fs,(2,3),(2,1)),link("bc","B","C",fs,(4,1),(2,1)),
           link("cd","C","D",fs,(4,1),(2,1)),link("da","D","A",fs,(4,1),(4,3)))
    net=WeightedNetwork(tuple(fs.items()),links)
    r=realize(net)
    assert r["all_seams_consistent"] and dec(r["order"])==4
    assert len(r["component_roots"])==1 and not r["coincident_faces"]
    assert coord(r,"A",3)==coord(r,"B",1)==coord(r,"C",1)==coord(r,"D",1)
    assert len({coord(r,k,i) for k in fs for i in range(1,5)})==9
    verify_lengths(r)
    assert realize(WeightedNetwork(tuple(reversed(tuple(fs.items()))),links[::-1]))==r
    bad=links[:-1]+(link("da","D","A",fs,(4,1),(1,2)),)
    r2=realize(WeightedNetwork(tuple(fs.items()),bad))
    assert not r2["all_seams_consistent"] and any(not e["consistent"] for e in r2["edges"])
    # Same topology can carry a different functional transformation without
    # changing geometric closure. The network signature still distinguishes it.
    altered=(link("ab","A","B",fs,(2,3),(2,1),2),)+links[1:]
    rr=realize(WeightedNetwork(tuple(fs.items()),altered))
    assert rr["all_seams_consistent"] and rr["faces"]==r["faces"] and rr["network_signature"]!=r["network_signature"]
    fs={"H":poly(3),"C":poly(6),"Q":poly(4),"isolated":poly(3)}
    ls=(link("hc","H","C",fs,(1,2),(1,2)),link("cq","C","Q",fs,(3,4),(4,3)))
    n=WeightedNetwork(tuple(fs.items()),ls)
    r=realize(n)
    assert r["all_seams_consistent"] and dec(r["order"])==12 and len(r["component_roots"])==2
    verify_lengths(r)
    assert coord(r,"H",1)==coord(r,"C",1) and coord(r,"H",2)==coord(r,"C",2)
    rejects(lambda:realize(WeightedNetwork(tuple(fs.items()),ls+(link("duplicate","H","Q",fs,(1,2),(1,2)),))))
    fs={"A":poly(11),"B":poly(13)}
    rejects(lambda:realize(WeightedNetwork(tuple(fs.items()),())))
    print("PASS cyclotomic witness geometry: exact unit lengths; four-square closure; inconsistent cycle; mixed polygon orders; disconnected frames; functional/geometric independence; edge ownership")
if __name__=="__main__":main()

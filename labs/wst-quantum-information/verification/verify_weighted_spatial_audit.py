from fractions import Fraction as F
import sympy as s
from wsqit.multivariate_witness import MultivariateWitness
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_network import WeightedNetwork,Link
from wsqit.weighted_seam import WeightedSeam
from wsqit.weighted_spatial_audit import spatial_audit,Field,classify

I=((F(1),F(0)),(F(0),F(1)))
def poly(n):
    return WeightedFunctionalPolygon(tuple(FunctionalVertex("channel",F(1),MultivariateWitness(1,(0,0))) for _ in range(n)),"dihedral")
def ring(n=4):
    fs={k:poly(4) for k in "ABCD"}
    fs["E"]=poly(n);ls=[]
    for k,a,b,ea in (("ab","A","B",(2,3)),("bc","B","C",(4,1)),("cd","C","D",(4,1)),("de","D","E",(4,1))):
        ls.append(Link(k,a,b,WeightedSeam(fs[a],fs[b],ea,(2,1),I)))
    return WeightedNetwork(tuple(fs.items()),tuple(ls))
def pairs(r):return {tuple(p["faces"]):p["kind"] for p in r["pairs"]}
def main():
    r=spatial_audit(ring())
    p=pairs(r)
    assert p["A","E"]=="coincident" and not r["all_interiors_disjoint"]
    assert p["A","C"]=="point-contact" and p["A","D"]=="shared-edge"
    assert p["A","B"]=="shared-edge"
    r=spatial_audit(ring(3))
    assert pairs(r)["A","E"]=="interior-overlap" and not r["all_interiors_disjoint"]
    n=ring()
    fs=tuple((k,v) for k,v in n.faces.items() if k!="E")
    links=tuple(v for k,v in n.links.items() if k!="de")
    r=spatial_audit(WeightedNetwork(fs,links))
    assert r["all_interiors_disjoint"]
    assert spatial_audit(WeightedNetwork(fs[::-1],links[::-1]))==r
    r=spatial_audit(WeightedNetwork(fs,()))
    assert r["independent_frame_pairs_not_compared"]==6 and not r["pairs"]
    # Independent SAT cases on exact rational square coordinates.
    f=Field(4)
    def sq(x,y):
        return [s.Poly(a+b*f.t,f.t,domain=s.QQ) for a,b in ((x,y),(x+1,y),(x+1,y+1),(x,y+1))]
    a=sq(0,0)
    assert classify(f,a,sq(2,0))=="disjoint"
    assert classify(f,a,sq(1,s.Rational(1,2)))=="partial-edge-contact"
    assert classify(f,a,sq(s.Rational(1,2),s.Rational(1,2)))=="interior-overlap"
    assert classify(f,a,sq(1,1))=="point-contact"
    # Nontrivial algebraic sign in order twelve, cos(pi/6)=sqrt(3)/2.
    f=Field(12)
    assert f.sign(s.Poly(f.u-s.Rational(1732,1000),f.u))==1
    assert f.sign(s.Poly(f.u-s.Rational(1733,1000),f.u))==-1
    assert f.sign(s.Poly(f.u**2-3,f.u))==0
    # Force every seam of a geometrically closed but overlapping chain.
    from wsqit.weighted_geometric_synthesis import synthesize
    n=ring()
    actions=[]
    for l in n.links.values():
        src=tuple(int(k==l.source) for k in sorted(n.faces) for i in range(1,5))
        dst=tuple(int(k==l.target and i in l.seam.target_edge) for k in sorted(n.faces) for i in range(1,5))
        actions.append((src,dst))
    r=synthesize(n,degree=0,actions=tuple(actions))
    assert r["status"]=="optimal" and r["result"]["geometry"]["all_seams_consistent"]
    r=synthesize(n,degree=0,actions=tuple(actions),require_disjoint_interiors=True)
    assert r["status"]=="infeasible"
    assert r["diagnostics"][-1]["result"]=="interior-overlap"
    # Removing the closing attachment leaves a collision-free component.
    n=WeightedNetwork(fs,links)
    r=synthesize(n,degree=0,require_disjoint_interiors=True)
    assert r["status"]=="optimal" and r["result"]["spatial_audit"]["all_interiors_disjoint"]
    print("PASS exact spatial audit: coincident and overlapping cycle layouts; shared and partial edges; point contacts; separation; algebraic signs; independent frames; spatial synthesis gate")
if __name__=="__main__":main()

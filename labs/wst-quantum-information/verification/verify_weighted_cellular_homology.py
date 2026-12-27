from fractions import Fraction as F
import sympy as s
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_polyhedron import Face,Polyhedron,FaceGlue
from wsqit.weighted_face_transport import FaceTransport
from wsqit.weighted_assembly import Assembly
from wsqit.weighted_network import WeightedNetwork,Link
from wsqit.weighted_seam import WeightedSeam
from wsqit.weighted_cellular_homology import polyhedral,polygonal,_homology
from wsqit.wst_scalar import unpack
I=((F(1),F(0)),(F(0),F(1)))
def poly(n):
    x,y=parameters(2)
    return WeightedFunctionalPolygon(tuple(FunctionalVertex("channel",F(1),MultivariateWitness(x,(0,0))) for _ in range(n)),"dihedral")
def tetra(k):
    return Polyhedron(k,tuple(Face("f"+str(i),tuple(c),poly(3)) for i,c in enumerate(("acb","abd","adc","bcd"),1)))
def betti(r):return tuple(unpack(v,"Z") for v in r["betti"])
def main():
    a,b=tetra("A"),tetra("B")
    g=FaceTransport(FaceGlue(a,b,"f1","f1",(("a","a"),("c","b"),("b","c"))),I)
    one=Assembly((a,),())
    assert betti(polyhedral(one))==(1,0,0,0)
    assert betti(polyhedral(one,filled=False))==(1,0,1)
    ab=Assembly((a,b),(g,))
    r=polyhedral(ab)
    assert betti(r)==(1,0,0,0)
    assert betti(polyhedral(ab,filled=False))==(1,0,2)
    assert polyhedral(Assembly((b,a),(g,)))==r
    assert betti(polyhedral(Assembly((a,b),())))==(2,0,0,0)
    fs={k:poly(4) for k in "ABCD"}
    def link(k,a,b,ea,eb):return Link(k,a,b,WeightedSeam(fs[a],fs[b],ea,eb,I))
    ls=(link("ab","A","B",(2,3),(2,1)),link("bc","B","C",(4,1),(2,1)),
        link("cd","C","D",(4,1),(2,1)),link("da","D","A",(4,1),(4,3)))
    net=WeightedNetwork(tuple(fs.items()),ls)
    assert betti(polygonal(net))==(1,0,0)
    assert betti(polygonal(WeightedNetwork(tuple(fs.items()),())))==(4,0,0)
    # Four square strips attached opposite edges form an abstract annulus.
    strip=tuple(link(k,a,b,(3,4),(2,1)) for k,a,b in (("ab","A","B"),("bc","B","C"),("cd","C","D"),("da","D","A")))
    r=polygonal(WeightedNetwork(tuple(fs.items()),strip))
    assert betti(r)==(1,1,0)
    assert unpack(r["euler"],"Z")==0
    # Abstract cellular test of integral torsion: one loop, one 2-cell
    # attached with degree two, the standard RP2 chain complex.
    r=_homology([("v",),("e",),("f",)],[s.zeros(1,1),s.Matrix([[2]])])
    assert betti(r)==(1,0,0)
    assert [[unpack(x,"Z") for x in d] for d in r["torsion"]]==[[],[2],[]]
    try:_homology([("v",),("e",),("f",)],[s.ones(1,1),s.ones(1,1)])
    except ArithmeticError:pass
    else:raise AssertionError("invalid chain condition accepted")
    print("PASS integral cellular homology: filled and shell tetrahedra; glued and disconnected cells; polygon disk and annulus; torsion; chain condition")
if __name__=="__main__":main()

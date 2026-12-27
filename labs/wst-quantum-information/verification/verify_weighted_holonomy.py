from fractions import Fraction as F
import sympy as s
from wsqit.weighted_holonomy import magnus,inverse,commutator,holonomy
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_polyhedron import Face,Polyhedron
from wsqit.weighted_assembly import Assembly
from wsqit.weighted_assembly_paths import Port,Internal,AssemblyPaths
from wsqit.multivariate_wire import _uq
from wsqit.wst_scalar import unpack

def terms(r):return {tuple(t["monomial"]):unpack(t["coefficient"],"Z") for t in r["terms"]}
def rejects(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("expected rejection")
def main():
    a,b,c=tuple(((v,1),) for v in "abc")
    ab=commutator(a,b)
    assert terms(magnus(ab,2))=={():1,("a","b"):1,("b","a"):-1}
    abc=commutator(ab,c)
    assert magnus(abc,2)["identity_through_order"]
    assert terms(magnus(abc,3))=={():1,("a","b","c"):1,("b","a","c"):-1,("c","a","b"):-1,("c","b","a"):1}
    assert magnus(abc+inverse(abc))["identity_through_order"]
    assert magnus(a+b,1)==magnus(b+a,1) and magnus(a+b,2)!=magnus(b+a,2)
    rejects(lambda:magnus((("a",0),)))
    x,y=parameters(2)
    fs=[]
    for i,cycle in enumerate(("acb","abd","adc","bcd"),1):
        vs=tuple(FunctionalVertex("channel",F(1),MultivariateWitness(x,(0,0))) for _ in cycle)
        fs.append(Face("f"+str(i),tuple(cycle),WeightedFunctionalPolygon(vs,"dihedral")))
    cell=Polyhedron("A",tuple(fs));assembly=Assembly((cell,),())
    p,q=Port("A","f1","a"),Port("A","f2","a")
    I=((F(1),F(0)),(F(0),F(1)))
    # Scale and translation do not commute as affine function maps.
    net=AssemblyPaths(assembly,(Internal("a",p,q,I,F(2)),Internal("b",p,q,I,offset=F(1)),Internal("back",q,p,I),Internal("zero",p,q,I,F(0))))
    loops=tuple((v,(("internal",v),("internal","back"))) for v in ("a","b","zero"))
    r=holonomy(net,loops,ab)
    assert not r["identity_operator"] and r["affine_fixed_set_empty"]
    H=s.Matrix([[_uq(v) for v in row] for row in r["operator"]])
    assert H==s.eye(4)+s.Matrix([[0,0,0,-s.Rational(1,2)],[0,0,0,0],[0,0,0,0],[0,0,0,0]])
    assert _uq(r["affine_trace"])==4
    assert holonomy(net,loops,a+inverse(a))["identity_operator"]
    assert unpack(holonomy(net,loops,(("zero",1),))["linear_rank"],"Z")==0
    rejects(lambda:holonomy(net,loops,(("zero",-1),)))
    rejects(lambda:holonomy(net,(("a",(("internal","a"),)),),a))
    # A change of affine basis conjugates the total augmented operator.
    G=s.diag(2,3,4,1);K=G*H*G.inv()
    assert K.trace()==H.trace() and K.charpoly().all_coeffs()==H.charpoly().all_coeffs()
    print("PASS ordered Magnus signatures; nested commutator degree three; affine holonomy; singular inverse rejection; trace conjugacy")
if __name__=="__main__":main()

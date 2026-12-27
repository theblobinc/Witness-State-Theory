from dataclasses import replace
from fractions import Fraction as F
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_polyhedron import Face,Polyhedron,FaceGlue
from wsqit.weighted_face_transport import FaceTransport
from wsqit.weighted_assembly import Assembly
from wsqit.wst_scalar import unpack

I=((F(1),F(0)),(F(0),F(1)))
def tetra(k,shift=0):
    x,y=parameters(2)
    fs=[]
    for i,cycle in enumerate(("acb","abd","adc","bcd"),1):
        vs=tuple(FunctionalVertex("channel",F(1),MultivariateWitness(x+shift*y,(0,0))) for v in cycle)
        fs.append(Face("f"+str(i),tuple(cycle),WeightedFunctionalPolygon(vs,"dihedral")))
    return Polyhedron(k,tuple(fs))
def attach(a,b,fa,fb,pairs):
    return FaceTransport(FaceGlue(a,b,fa,fb,tuple(pairs)),I)
def counts(r):
    return tuple(unpack(r["counts"][k],"Z") for k in ("vertices","edges","faces","cells","unattached_faces"))
def rejects(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid incidence accepted")
def main():
    a,b,c=tetra("A"),tetra("B"),tetra("C")
    ab=attach(a,b,"f1","f1",(("a","a"),("c","b"),("b","c")))
    bc=attach(b,c,"f2","f1",(("a","a"),("b","b"),("d","c")))
    r=Assembly((a,b,c),(ab,bc))
    o=r.record()
    assert counts(o)==(6,12,10,3,8)
    assert o["all_attached_corners_functional_match"]
    assert (("A","a"),("B","a"),("C","a")) in o["vertex_classes"]
    assert (("A","c"),("B","b"),("C","b")) in o["vertex_classes"]
    assert r.canonical_bytes()==Assembly((c,b,a),(bc,ab)).canonical_bytes()
    assert counts(Assembly((a,b),()).record())==(8,12,8,2,8)
    # Adding an individually valid glue can collapse distinct local vertices.
    ac=attach(a,c,"f2","f2",(("a","a"),("b","d"),("d","b")))
    rejects(lambda:Assembly((a,b,c),(ab,bc,ac)))
    rejects(lambda:Assembly((a,b,c),(ab,ab)))
    rejects(lambda:Assembly((a,b),(ab,bc)))
    bad=tetra("B",1)
    rejects(lambda:Assembly((a,bad),(ab,)))
    mismatch=attach(a,bad,"f1","f1",ab.glue.pairs)
    s=Assembly((a,bad),(mismatch,)).record()
    assert not s["all_attached_corners_functional_match"] and s["all_attached_corners_collapse_match"]
    # Rotate an existing boundary and its witness records together.
    f=b.faces[0]; p=f.polygon
    f2=replace(f,boundary=f.boundary[1:]+f.boundary[:1],polygon=replace(p,vertices=p.vertices[1:]+p.vertices[:1]))
    bb=replace(b,faces=(f2,)+b.faces[1:])
    ab2=replace(ab,glue=replace(ab.glue,target=bb))
    bc2=replace(bc,glue=replace(bc.glue,source=bb))
    assert Assembly((a,bb,c),(ab2,bc2)).canonical_bytes()==r.canonical_bytes()
    print("PASS named polyhedral assembly: transitive incidence; quotient counts; local injectivity; face ownership; independent functional consistency; canonical reindexing")
if __name__=="__main__":main()

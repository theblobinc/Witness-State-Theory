from dataclasses import replace
from fractions import Fraction as F
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_polyhedron import Face,Polyhedron,FaceGlue
from wsqit.wst_scalar import unpack

def face(k,cycle):
    x,y=parameters(2)
    v=tuple(FunctionalVertex(n,F(1),MultivariateWitness(x+len(n)*y,(0,0))) for n in cycle)
    return Face(k,tuple(cycle),WeightedFunctionalPolygon(v,"dihedral"))
def tetra(k):
    return Polyhedron(k,tuple(face("f"+str(i),a) for i,a in enumerate(("acb","abd","adc","bcd"),1)))
def cube(k):
    return Polyhedron(k,tuple(face("f"+str(i),a) for i,a in enumerate(("abcd","ehgf","aefb","bfgc","cghd","dhea"),1)))
def rejects(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid boundary accepted")
def main():
    a,b=tetra("A"),tetra("B")
    c=cube("C")
    def counts(p):return tuple(unpack(p.topology()[k],"Z") for k in ("vertices","edges","faces","euler"))
    assert counts(a)==(4,6,4,2)
    assert counts(c)==(8,12,6,2)
    g=FaceGlue(a,b,"f1","f1",(("a","a"),("c","b"),("b","c")))
    assert replace(g,pairs=g.pairs[::-1]).canonical_bytes()==g.canonical_bytes()
    # Orientation-reversing gluings remain distinct unless their fixed names agree.
    h=replace(g,pairs=(("a","c"),("c","a"),("b","b")))
    assert h.signature()!=g.signature()
    rejects(lambda:replace(g,pairs=(("a","a"),("b","b"),("c","c"))))
    rejects(lambda:replace(g,pairs=(("a","a"),("b","a"),("c","c"))))
    rejects(lambda:FaceGlue(a,c,"f1","f1",g.pairs))
    # Jointly rotate each boundary and corresponding functional records.
    n=0
    for i,f in enumerate(a.faces):
        for j in range(len(f.boundary)):
            p=replace(f.polygon,vertices=f.polygon.vertices[j:]+f.polygon.vertices[:j])
            q=replace(f,boundary=f.boundary[j:]+f.boundary[:j],polygon=p)
            aa=replace(a,faces=a.faces[:i]+(q,)+a.faces[i+1:])
            assert aa.canonical_bytes()==a.canonical_bytes()
            assert replace(g,source=aa).canonical_bytes()==g.canonical_bytes()
            n+=1
    assert replace(c,faces=c.faces[::-1]).canonical_bytes()==c.canonical_bytes()
    # Even identical vertex records cannot erase an explicitly anchored corner order.
    f=a.faces[0]
    p=replace(f.polygon,profile="anchored",vertices=(f.polygon.vertices[0],)*3)
    f=replace(f,polygon=p)
    q=replace(f,boundary=f.boundary[1:]+f.boundary[:1])
    assert f.record()!=q.record()
    f=a.faces[0]
    r=replace(f,boundary=f.boundary[::-1],polygon=replace(f.polygon,vertices=f.polygon.vertices[::-1]))
    rejects(lambda:replace(a,faces=(r,)+a.faces[1:]))
    rejects(lambda:replace(a,faces=a.faces[:-1]))
    # Two disjoint tetrahedral boundaries are not a single connected cell.
    other=tuple(face("g"+str(i),tuple("other-"+v for v in f.boundary)) for i,f in enumerate(a.faces))
    rejects(lambda:replace(a,faces=a.faces+other))
    # Repeated corner and duplicate face identifiers.
    rejects(lambda:replace(f,boundary=("a","a","b")))
    rejects(lambda:replace(a,faces=(f,f)+a.faces[2:]))
    print("PASS oriented polyhedra:",n,"co-rotation checks; tetrahedron and cube; opposite face gluing; malformed boundary rejection")
if __name__=="__main__":main()

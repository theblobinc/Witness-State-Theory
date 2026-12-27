from dataclasses import replace
from fractions import Fraction as F
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.multivariate_wire import _uw
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_polyhedron import Face,Polyhedron,FaceGlue
from wsqit.weighted_face_transport import FaceTransport

def tetra(k,point,values,weights):
    faces=[]
    for i,cycle in enumerate(("acb","abd","adc","bcd"),1):
        vs=tuple(FunctionalVertex(n,F(weights.get(n,1)),MultivariateWitness(values.get(n,0),point)) for n in cycle)
        faces.append(Face("f"+str(i),tuple(cycle),WeightedFunctionalPolygon(vs,"dihedral")))
    return Polyhedron(k,tuple(faces))

def main():
    x,y=parameters(2);u,v,w=parameters(3)
    a=tetra("A",(0,0),{"a":x,"c":y,"b":x+y},{"a":2})
    b=tetra("B",(0,0,0),{"a":3*u,"b":v-u,"c":u+v},{})
    pairs=(("a","a"),("c","b"),("b","c"))
    M=((F(1),F(0),F(0)),(F(0),F(1),F(0)))
    t=FaceTransport(FaceGlue(a,b,"f1","f1",pairs),M)
    r=t.record()
    assert not r["all_corners_functional_match"] and r["all_corners_collapse_match"]
    assert r["corner_sum_relation"]["functional_match"]
    assert r["aggregate_transport"]["functional_match"]
    residuals={z["source_corner"]:_uw(z["residual"],(0,0,0)).expr for z in r["corners"]}
    assert residuals=={"a":-u,"c":u,"b":0}
    assert replace(t,glue=replace(t.glue,pairs=pairs[::-1])).canonical_bytes()==t.canonical_bytes()
    f=a.faces[0]
    p=replace(f.polygon,vertices=f.polygon.vertices[1:]+f.polygon.vertices[:1])
    aa=replace(a,faces=(replace(f,boundary=f.boundary[1:]+f.boundary[:1],polygon=p),)+a.faces[1:])
    assert replace(t,glue=replace(t.glue,source=aa)).canonical_bytes()==t.canonical_bytes()
    b=tetra("B",(0,0,0),{"a":2*u+1,"b":v+1,"c":u+v+1},{})
    tt=FaceTransport(FaceGlue(a,b,"f1","f1",pairs),M,offset=F(1))
    r=tt.record()
    assert r["all_corners_functional_match"] and r["corner_sum_relation"]["functional_match"]
    assert not r["aggregate_transport"]["functional_match"]
    assert _uw(r["aggregate_transport"]["residual"],(0,0,0)).expr==-2
    # A parameter swap is not implied by the opposite orientation of corners.
    assert not replace(tt,matrix=((F(0),F(1),F(0)),(F(1),F(0),F(0)))).record()["all_corners_functional_match"]
    for invalid in (((F(1),F(0)),(F(0),F(1))),((1,0,0),(0,1,0))):
        try: replace(t,matrix=invalid)
        except ValueError:pass
        else:raise AssertionError("invalid transport map")
    print("PASS polyhedral face transport: rectangular pullback; corner cancellation; aggregate offset distinction; typed residuals; reindexing; exact map rejection")
if __name__=="__main__":main()

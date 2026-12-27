from fractions import Fraction as F
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.multivariate_wire import _uw
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_polyhedron import Face,Polyhedron,FaceGlue
from wsqit.weighted_face_transport import FaceTransport
from wsqit.weighted_assembly import Assembly
from wsqit.weighted_assembly_paths import Port,Internal,AssemblyPaths
from wsqit.weighted_assembly_dynamics import Channel,dynamics
from wsqit.wst_scalar import unpack

I=((F(1),F(0)),(F(0),F(1)))
def tetra(k,expr,point=(0,0)):
    fs=[]
    for i,cycle in enumerate(("acb","abd","adc","bcd"),1):
        vs=tuple(FunctionalVertex("channel",F(1),MultivariateWitness(expr,point)) for _ in cycle)
        fs.append(Face("f"+str(i),tuple(cycle),WeightedFunctionalPolygon(vs,"dihedral")))
    return Polyhedron(k,tuple(fs))
def rejects(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid dynamics accepted")
def read(r,k):return unpack(r[k],"Z")
def values(r,points):
    return [tuple(_uw(v["germ"],p).expr for v,p in zip(row,points)) for row in r["history"]]
def main():
    x,y=parameters(2)
    a,b=tetra("A",x),tetra("B",y)
    ab=FaceTransport(FaceGlue(a,b,"f1","f1",(("a","a"),("c","b"),("b","c"))),I)
    ba=FaceTransport(FaceGlue(b,a,"f2","f3",(("a","a"),("b","c"),("d","d"))),I)
    p,q,u,v=Port("A","f1","a"),Port("A","f3","a"),Port("B","f1","a"),Port("B","f2","a")
    j,k=Internal("j",u,v,I),Internal("k",q,p,I)
    net=AssemblyPaths(Assembly((a,b),(ab,ba)),(j,k))
    ports=(p,q,u,v);keep=tuple((z,F(0)) for z in ports)
    channels=tuple(Channel(h) for h in (("glue","A","f1","a"),("internal","j"),("glue","B","f2","a"),("internal","k")))
    r=dynamics(net,ports,channels,keep)
    assert read(r,"dimension")==12 and read(r,"rank")==12
    assert len(r["conserved_covectors"])==3 and len(r["fixed_basis"])==3
    assert r["status"]=="periodic" and read(r,"period")==4
    assert values(r,[(0,0)]*4)==[(x,x,y,y),(x,y,x,y),(y,y,x,x),(y,x,y,x),(x,x,y,y)]
    assert dynamics(net,ports[::-1],channels[::-1],keep[::-1])==r
    # Independent rectangular channel: two source and three target parameters.
    U,V,W=parameters(3)
    c=tetra("C",U+W,(0,0,0))
    t=FaceTransport(FaceGlue(a,c,"f1","f1",ab.glue.pairs),((F(1),F(0),F(0)),(F(0),F(1),F(0))),F(2),F(1))
    n=AssemblyPaths(Assembly((a,c),(t,)))
    z=Port("C","f1","a")
    route=(Channel(("glue","A","f1","a"),F(1,2)),)
    r=dynamics(n,(p,z),route,((p,F(0)),(z,F(0))))
    assert read(r,"dimension")==7 and read(r,"rank")==3 and len(r["information_kernel"])==4
    assert values(r,[(0,0),(0,0,0)])==[(x,U+W),(0,U+F(1,2)),(0,F(1,2)),(0,F(1,2))]
    assert r["status"]=="fixed-point" and read(r,"first")==2
    # A self-retaining source and affine forcing produce no fixed function at target.
    r=dynamics(n,(p,z),route,((p,F(0)),(z,F(1))),rounds=2)
    assert r["fixed_set_empty"]
    rejects(lambda:dynamics(net,ports,channels,keep[:-1]))
    rejects(lambda:dynamics(net,ports,channels+(channels[0],),keep))
    rejects(lambda:dynamics(net,(p,q),channels,keep[:2]))
    rejects(lambda:dynamics(net,ports,channels,keep,degree=3))
    print("PASS synchronous assembly dynamics: four-port periodic transport; exact conservation covectors; rectangular channels; affine transient and inconsistency; explicit declarations")
if __name__=="__main__":main()

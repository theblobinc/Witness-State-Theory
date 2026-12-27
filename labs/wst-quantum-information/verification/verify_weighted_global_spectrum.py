from fractions import Fraction as F
import sympy as s
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.multivariate_wire import _uw,_uq
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_polyhedron import Face,Polyhedron,FaceGlue
from wsqit.weighted_face_transport import FaceTransport
from wsqit.weighted_assembly import Assembly
from wsqit.weighted_assembly_paths import Port,Internal,AssemblyPaths
from wsqit.weighted_assembly_dynamics import Channel
from wsqit.weighted_global_spectrum import analyze_global
from wsqit.wst_scalar import unpack

I=((F(1),F(0)),(F(0),F(1)))
def tetra(k,expr,point=(0,0)):
    fs=[]
    for i,cycle in enumerate(("acb","abd","adc","bcd"),1):
        vs=tuple(FunctionalVertex("channel",F(1),MultivariateWitness(expr,point)) for _ in cycle)
        fs.append(Face("f"+str(i),tuple(cycle),WeightedFunctionalPolygon(vs,"dihedral")))
    return Polyhedron(k,tuple(fs))
def read(v):return unpack(v,"Z")
def factor(b):return tuple(F(str(_uq(v))) for v in b["factor"])
def exprs(rows,points):return [_uw(r["germ"],p).expr for r,p in zip(rows,points)]
def rejects(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid spectral input")
def main():
    x,y=parameters(2)
    a,b=tetra("A",x),tetra("B",y)
    ab=FaceTransport(FaceGlue(a,b,"f1","f1",(("a","a"),("c","b"),("b","c"))),I)
    ba=FaceTransport(FaceGlue(b,a,"f2","f3",(("a","a"),("b","c"),("d","d"))),I)
    p,q,u,v=Port("A","f1","a"),Port("A","f3","a"),Port("B","f1","a"),Port("B","f2","a")
    net=AssemblyPaths(Assembly((a,b),(ab,ba)),(Internal("j",u,v,I),Internal("k",q,p,I)))
    ports=(p,q,u,v);keep=tuple((z,F(0)) for z in ports)
    channels=tuple(Channel(h) for h in (("glue","A","f1","a"),("internal","j"),("glue","B","f2","a"),("internal","k")))
    r=analyze_global(net,ports,channels,keep)
    assert r["projectors_verified"] and [read(z) for z in r["rank_filtration"]]==[12,12]
    assert read(r["stable_index"])==0 and read(r["eventual_nullity"])==0
    bs={factor(z):z for z in r["blocks"]}
    assert {k:read(z["dimension"]) for k,z in bs.items()}=={(1,-1):3,(1,1):3,(1,0,1):6}
    assert {read(z["whole_difference_block_period_divides"]) for z in bs.values()}=={1,2,4}
    components=[exprs(z["initial_component"],[(0,0)]*4) for z in bs.values()]
    assert [s.expand(sum(z)) for z in zip(*components)]==[x,x,y,y]
    # Nonzero forcing, unequal parameter spaces, and eventual loss after two ticks.
    U,V,W=parameters(3)
    c=tetra("C",U+W,(0,0,0))
    t=FaceTransport(FaceGlue(a,c,"f1","f1",ab.glue.pairs),((F(1),F(0),F(0)),(F(0),F(1),F(0))),F(2),F(1))
    n=AssemblyPaths(Assembly((a,c),(t,)))
    z=Port("C","f1","a")
    route=(Channel(("glue","A","f1","a"),F(1,2)),)
    r=analyze_global(n,(p,z),route,((p,F(0)),(z,F(0))))
    assert [read(z) for z in r["rank_filtration"]]==[7,3,0,0]
    assert read(r["stable_index"])==2 and read(r["eventual_nullity"])==7
    assert len(r["stable_image_basis"])==0 and len(r["eventual_loss_basis"])==7
    b0=r["blocks"][0]
    assert factor(b0)==(1,0) and read(b0["primary_exponent"])==2
    assert exprs(b0["affine_forcing"],[(0,0),(0,0,0)])==[0,F(1,2)]
    # Retaining the target preserves four coefficient directions in the stable image.
    r=analyze_global(n,(z,p),route,((z,F(1)),(p,F(0))),rounds=1)
    assert [read(z) for z in r["rank_filtration"]]==[7,4,4]
    assert read(r["stable_rank"])==4 and read(r["eventual_nullity"])==3
    assert r["dynamics"]["fixed_set_empty"]
    rejects(lambda:analyze_global(net,ports,channels,keep,degree=3))
    print("PASS global primary projectors: periodic direct sum; heterogeneous nilpotent rank filtration; stable image; eventual loss; affine forcing")
if __name__=="__main__":main()

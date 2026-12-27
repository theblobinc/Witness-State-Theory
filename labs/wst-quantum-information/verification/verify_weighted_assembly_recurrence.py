from fractions import Fraction as F
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.multivariate_wire import _uw
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_polyhedron import Face,Polyhedron,FaceGlue
from wsqit.weighted_face_transport import FaceTransport
from wsqit.weighted_assembly import Assembly
from wsqit.weighted_assembly_paths import Port,Internal,AssemblyPaths
from wsqit.weighted_assembly_recurrence import recurrence
from wsqit.wst_scalar import unpack

I=((F(1),F(0)),(F(0),F(1)))
S=((F(0),F(1)),(F(1),F(0)))
P=((F(0),F(0)),(F(0),F(1)))
def tetra(k,expr):
    fs=[]
    for i,cycle in enumerate(("acb","abd","adc","bcd"),1):
        vs=tuple(FunctionalVertex("channel",F(1),MultivariateWitness(expr,(0,0))) for v in cycle)
        fs.append(Face("f"+str(i),tuple(cycle),WeightedFunctionalPolygon(vs,"dihedral")))
    return Polyhedron(k,tuple(fs))
def rejects(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid recurrence accepted")
def values(r):
    return [_uw(h["germ"],(0,0)).expr for h in r["history"]]
def main():
    x,y=parameters(2)
    a,b=tetra("A",x),tetra("B",x+y)
    ab=FaceTransport(FaceGlue(a,b,"f1","f1",(("a","a"),("c","b"),("b","c"))),I)
    ba=FaceTransport(FaceGlue(b,a,"f2","f3",(("a","a"),("b","c"),("d","d"))),I)
    u,v=Port("B","f1","a"),Port("B","f2","a")
    j=Internal("j",u,v,S)
    k=Internal("k",Port("A","f3","a"),Port("A","f1","a"),I)
    p=Internal("projection",u,v,P)
    d=Internal("double",u,v,I,F(2))
    t=Internal("translate",u,v,I,F(1),F(1))
    net=AssemblyPaths(Assembly((a,b),(ab,ba)),(j,k,p,d,t))
    g1=("glue","A","f1","a");g2=("glue","B","f2","a")
    def cycle(name):return (g1,("internal",name),g2,("internal","k"))
    r=recurrence(net,cycle("j"))
    assert values(r)==[x,y,x] and r["status"]=="periodic"
    assert unpack(r["first"],"Z")==0 and unpack(r["period"],"Z")==2
    assert r["all_observed_reference_collapses_fixed"]
    root_b=cycle("j")[1:]+cycle("j")[:1]
    r=recurrence(net,root_b)
    assert values(r)==[x+y,x+y] and r["status"]=="fixed-point"
    assert not r["one_round"]["identity_map"]
    r=recurrence(net,cycle("projection"))
    assert values(r)==[x,0,0] and r["status"]=="fixed-point"
    assert unpack(r["first"],"Z")==1 and unpack(r["period"],"Z")==1
    r=recurrence(net,cycle("double"),max_rounds=3)
    assert values(r)==[x,2*x,4*x,8*x] and r["status"]=="round-budget-exhausted"
    assert r["first"] is None and r["period"] is None
    r=recurrence(net,cycle("translate"),max_rounds=2)
    assert values(r)==[x,x+1,x+2] and not r["all_observed_reference_collapses_fixed"]
    rejects(lambda:recurrence(net,(g1,)))
    rejects(lambda:recurrence(net,cycle("j"),max_rounds=0))
    r=recurrence(net,cycle("j"),max_rounds=1)
    assert r["status"]=="round-budget-exhausted"
    print("PASS assembly functional recurrence: cross-cell period two; invariant root; transient projection; scaling and translation; bounded unknown")
if __name__=="__main__":main()

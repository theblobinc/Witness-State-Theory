from fractions import Fraction as F
import sympy as s
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.multivariate_wire import _uw
from wsqit.wst_scalar import unpack
from wsqit.weighted_assembly_invariants import analyze,analyze_path
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_polyhedron import Face,Polyhedron
from wsqit.weighted_assembly import Assembly
from wsqit.weighted_assembly_paths import Port,Internal,AssemblyPaths

I=((1,0),(0,1))
S=((0,1),(1,0))
P=((0,0),(0,1))
def read(r,key):return unpack(r[key],"Z")
def tetra():
    x,y=parameters(2)
    fs=[]
    for i,cycle in enumerate(("acb","abd","adc","bcd"),1):
        vs=tuple(FunctionalVertex("channel",F(1),MultivariateWitness(x,(0,0))) for _ in cycle)
        fs.append(Face("f"+str(i),tuple(cycle),WeightedFunctionalPolygon(vs,"dihedral")))
    return Polyhedron("A",tuple(fs))
def rejects(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid input accepted")
def main():
    x,y=parameters(2)
    p=(2,3)
    r=analyze(S,p)
    assert read(r,"rank")==6 and read(r,"nullity")==0
    assert read(r,"homogeneous_fixed_dimension")==4 and not r["fixed_set_empty"]
    for w in r["homogeneous_fixed_basis"]:
        f=_uw(w,p).expr
        assert s.expand(f-f.subs({x:y-1,y:x+1},simultaneous=True))==0
    assert read(analyze(S,p,period=2),"homogeneous_fixed_dimension")==6
    r=analyze(P,(0,0))
    assert read(r,"rank")==3 and read(r,"nullity")==3
    assert read(r,"homogeneous_fixed_dimension")==3
    for w in r["one_round_information_kernel"]:
        assert s.expand(_uw(w,(0,0)).expr.subs(x,0))==0
    r=analyze(I,(0,0),scale=2,offset=1)
    assert read(r,"homogeneous_fixed_dimension")==0 and not r["fixed_set_empty"]
    assert _uw(r["particular"],(0,0)).expr==-1
    r=analyze(I,(0,0),offset=1)
    assert r["fixed_set_empty"] and r["particular"] is None
    assert analyze(I,(0,0),offset=1,period=2)["fixed_set_empty"]
    r=analyze(I,(0,0),scale=-1,offset=2)
    assert _uw(r["particular"],(0,0)).expr==1
    r=analyze(I,(0,0),scale=-1,offset=2,period=2)
    assert read(r,"homogeneous_fixed_dimension")==6 and not r["fixed_set_empty"]
    r=analyze(I,(0,0),scale=0,offset=3)
    assert read(r,"nullity")==6 and _uw(r["particular"],(0,0)).expr==3
    assert read(analyze(((1,0,0),(0,1,0),(0,0,1)),(0,0,0),degree=2),"rank")==10
    rejects(lambda:analyze(S,(0,0),degree=5))
    rejects(lambda:analyze(S,(0,0),scale=0.5))
    rejects(lambda:analyze(S,(0,0),period=0))
    a=tetra()
    u,v=Port("A","f1","a"),Port("A","f2","a")
    def exact(M):return tuple(tuple(F(z) for z in row) for row in M)
    net=AssemblyPaths(Assembly((a,),()),(Internal("j",u,v,exact(S)),Internal("k",v,u,exact(I))))
    r=analyze_path(net,(("internal","j"),("internal","k")))
    assert r["path"]["closed"] and read(r["analysis"],"homogeneous_fixed_dimension")==4
    rejects(lambda:analyze_path(net,(("internal","j"),)))
    print("PASS polynomial invariants: centered swap; period-dividing spaces; projection kernel; affine fixed sets; inconsistent translation; closed-path integration")
if __name__=="__main__":main()

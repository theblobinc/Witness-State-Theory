from fractions import Fraction as F
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.multivariate_wire import _uq,_uw
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_polyhedron import Face,Polyhedron
from wsqit.weighted_assembly import Assembly
from wsqit.weighted_assembly_paths import Port,Internal,AssemblyPaths
from wsqit.weighted_assembly_design import design
from wsqit.wst_scalar import unpack

I=((F(1),F(0)),(F(0),F(1)))
def tetra():
    x,y=parameters(2)
    fs=[]
    for i,cycle in enumerate(("acb","abd","adc","bcd"),1):
        vs=tuple(FunctionalVertex("channel",F(1),MultivariateWitness(x if i==1 else y,(0,0))) for _ in cycle)
        fs.append(Face("f"+str(i),tuple(cycle),WeightedFunctionalPolygon(vs,"dihedral")))
    return Polyhedron("A",tuple(fs))
def main():
    x,y=parameters(2)
    a=tetra();p,q=Port("A","f1","a"),Port("A","f2","a")
    ab,ba=("internal","ab"),("internal","ba")
    assembly=Assembly((a,),())
    net=AssemblyPaths(assembly,(Internal("ab",p,q,I),Internal("ba",q,p,I)))
    actions=[]
    for j in range(3):
        e=tuple(int(i==j) for i in range(3))
        sym=e+e;anti=e+tuple(-v for v in e)
        actions.extend(((sym,sym),(anti,(0,)*6)))
    cons=tuple(tuple(int(i%3==j) for i in range(6)) for j in range(3))
    r=design(net,(q,p),(ba,ab),actions=tuple(actions),conserved=cons)
    assert not r["infeasible"] and r["solution"]==[r["solution"][0]]*4
    assert _uq(r["solution"][0])==F(1,2)
    assert len(r["homogeneous_basis"])==0
    d=r["realized"]
    assert unpack(d["rank"],"Z")==3 and len(d["conserved_covectors"])==3
    assert d["status"]=="fixed-point" and unpack(d["first"],"Z")==1
    for row in d["history"][-1]:
        assert _uw(row["germ"],(0,0)).expr==(x+y)/2
    r=design(net,(p,q),(ab,),actions=tuple(actions))
    assert r["infeasible"] and r["realized"] is None
    r=design(net,(p,q),(ab,ba),actions=tuple(actions[:1]))
    assert not r["infeasible"] and len(r["homogeneous_basis"])==2
    # Offset must be counted for absolute fixed conditions, but not differences.
    forced=AssemblyPaths(assembly,(Internal("ab",p,q,I,offset=F(1)),Internal("ba",q,p,I)))
    r=design(forced,(p,q),(ab,ba),actions=tuple(actions),fixed=((0,)*6,))
    assert r["infeasible"]
    r=design(forced,(p,q),(ab,ba),actions=tuple(actions))
    assert not r["infeasible"] and _uq(r["realized"]["offset"][3][0])==F(1,2)
    r=design(net,(p,q),(),rounds=0)
    assert not r["infeasible"] and len(r["homogeneous_basis"])==2
    assert unpack(r["realized"]["rank"],"Z")==0
    print("PASS inverse gain design: symmetric preservation; antisymmetric annihilation; conservation; infeasible topology; affine distinction; free family; forward realization")
if __name__=="__main__":main()

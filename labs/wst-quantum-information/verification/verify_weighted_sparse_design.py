from fractions import Fraction as F
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.multivariate_wire import _uq,_uw
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_polyhedron import Face,Polyhedron
from wsqit.weighted_assembly import Assembly
from wsqit.weighted_assembly_paths import Port,Internal,AssemblyPaths
from wsqit.weighted_sparse_design import sparse_design
from wsqit.wst_scalar import unpack

I=((F(1),F(0)),(F(0),F(1)))
def tetra():
    x,y=parameters(2)
    fs=[]
    for i,cycle in enumerate(("acb","abd","adc","bcd"),1):
        vs=tuple(FunctionalVertex("channel",F(1),MultivariateWitness(x if i==1 else y,(0,0))) for _ in cycle)
        fs.append(Face("f"+str(i),tuple(cycle),WeightedFunctionalPolygon(vs,"dihedral")))
    return Polyhedron("A",tuple(fs))
def number(r,k):return unpack(r[k],"Z")
def main():
    a=tetra();p,q=Port("A","f1","a"),Port("A","f2","a")
    ab,ba,ab2=("internal","ab"),("internal","ba"),("internal","ab2")
    net=AssemblyPaths(Assembly((a,),()),(Internal("ab",p,q,I),Internal("ba",q,p,I),Internal("ab2",p,q,I)))
    hops=(ba,ab2,ab)
    actions=[]
    for j in range(3):
        e=tuple(int(i==j) for i in range(3))
        sym=e+e;anti=e+tuple(-v for v in e)
        actions.extend(((sym,sym),(anti,(0,)*6)))
    actions=tuple(actions)
    r=sparse_design(net,(q,p),hops,actions=actions)
    assert r["status"]=="optimal"
    assert number(r,"lower_bound")==number(r,"upper_bound")==2
    assert number(r,"subsets_tested")==4
    assert r["selected_hops"]==(ab,ba)
    assert all(_uq(v)==F(1,2) for v in r["realized"]["solution"])
    assert all(z["complete_infeasible"] for z in r["levels"])
    r2=sparse_design(net,(p,q),hops[::-1],actions=actions)
    assert r==r2
    r=sparse_design(net,(p,q),hops,actions=actions,max_subsets=1)
    assert r["status"]=="budget-exhausted" and number(r,"lower_bound")==1 and number(r,"upper_bound")==2
    assert r["realized"] is not None
    r=sparse_design(net,(p,q),(ab,ab2),actions=actions)
    assert r["status"]=="infeasible" and r["selected_hops"] is None
    r=sparse_design(net,(p,q),hops,rounds=0)
    assert r["status"]=="optimal" and number(r,"upper_bound")==0 and number(r,"subsets_tested")==0
    # This system's initial basic solution uses two distinct channels even
    # though a later candidate can realize both equations with one gain.
    x,y=parameters(2)
    S=((F(0),F(1)),(F(1),F(0)))
    M=((F(1),F(1)),(F(1),F(1)))
    P=((F(1),F(0)),(F(0),F(0)))
    Q=((F(0),F(0)),(F(1),F(0)))
    # Same source x, different target linear outputs y+x. Earlier
    # candidate columns span the target; a later map does it alone.
    h0,h1,h2=tuple(("internal",z) for z in ("a","b","c"))
    n=AssemblyPaths(Assembly((a,),()),(Internal("a",p,q,P),Internal("b",p,q,S),Internal("c",p,q,M)))
    # layout per port: constant, y, x.
    act=(((0,0,1,0,0,0),(0,0,0,0,1,1)),)
    r=sparse_design(n,(p,q),(h0,h1,h2),actions=act)
    assert r["status"]=="optimal" and number(r,"upper_bound")==1 and r["selected_hops"]==(h2,)
    assert len(r["full_system"]["realized"]["channels"])==2
    assert number(r,"subsets_tested")==4
    print("PASS sparse assembly synthesis: exact minimum; redundant candidates; infeasible topology; budget bounds; zero support; strict improvement; canonical order")
if __name__=="__main__":main()

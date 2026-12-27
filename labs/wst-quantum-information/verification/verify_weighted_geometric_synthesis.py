from fractions import Fraction as F
from wsqit.multivariate_witness import MultivariateWitness
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_network import WeightedNetwork,Link
from wsqit.weighted_seam import WeightedSeam
from wsqit.weighted_geometric_synthesis import synthesize
from wsqit.multivariate_wire import _uq,_uw
from wsqit.wst_scalar import unpack

I=((F(1),F(0)),(F(0),F(1)))
def poly(n):
    return WeightedFunctionalPolygon(tuple(FunctionalVertex("channel",F(1),MultivariateWitness(1,(0,0))) for _ in range(n)),"dihedral")
def link(k,a,b,fs,ea,eb):
    return Link(k,a,b,WeightedSeam(fs[a],fs[b],ea,eb,I))
def main():
    fs={k:poly(4) for k in "ABC"}
    a=link("a","A","B",fs,(1,2),(2,1))
    b=link("b","A","C",fs,(1,2),(2,1))
    c=link("c","A","C",fs,(3,4),(2,1))
    v=(1,)*4+(0,)*8
    w=(0,)*4+(1,1,0,0)*2
    net=WeightedNetwork(tuple(fs.items()),(a,b,c))
    r=synthesize(net,degree=0,actions=((v,w),))
    assert r["status"]=="optimal" and r["result"]["seams"]==["a","c"]
    assert unpack(r["tested"],"Z")==6
    assert r["result"]["geometry"]["all_seams_consistent"]
    assert [_uq(g) for g in r["result"]["gains"]]==[1,1]
    assert any(d["result"]=="edge-ownership-conflict" for d in r["diagnostics"])
    assert [_uw(g["germ"],(0,0)).expr for g in r["result"]["next_state"]]==list(w)
    assert synthesize(net,degree=0,actions=((v,w),),max_subsets=5)["status"]=="budget-exhausted"
    r=synthesize(WeightedNetwork(tuple(fs.items()),(a,b)),degree=0,actions=((v,w),))
    assert r["status"]=="infeasible"
    assert synthesize(WeightedNetwork(tuple(fs.items()),(a,)),degree=0,actions=((v,w),))["status"]=="linearly-infeasible"
    fs={k:poly(4) for k in "ABCD"}
    links=(link("ab","A","B",fs,(2,3),(2,1)),link("bc","B","C",fs,(4,1),(2,1)),
           link("cd","C","D",fs,(4,1),(2,1)),link("da","D","A",fs,(4,1),(1,2)))
    actions=[]
    for l in links:
        src=tuple(int(k==l.source) for k in fs for i in range(1,5))
        dst=tuple(int(k==l.target and i in l.seam.target_edge) for k in fs for i in range(1,5))
        actions.append((src,dst))
    r=synthesize(WeightedNetwork(tuple(fs.items()),links),degree=0,actions=tuple(actions))
    assert r["status"]=="infeasible" and r["diagnostics"][-1]["result"]=="closure-conflict"
    # Nonconstant centered functions, shared gain, and affine forcing.
    from wsqit.multivariate_witness import parameters
    x,y=parameters(2)
    def functional(e):
        return WeightedFunctionalPolygon(tuple(FunctionalVertex("channel",F(1),MultivariateWitness(e,(0,0))) for _ in range(3)),"dihedral")
    fs={"A":functional(x),"B":functional(y)}
    S=((F(0),F(1)),(F(1),F(0)))
    l=Link("ab","A","B",WeightedSeam(fs["A"],fs["B"],(1,2),(2,1),S,F(2),F(1)))
    n=WeightedNetwork(tuple(fs.items()),(l,))
    v=(0,0,1)*3+(0,)*9
    w=(0,)*9+(0,1,0)*2+(0,)*3
    r=synthesize(n,degree=1,actions=((v,w),))
    assert r["status"]=="optimal" and _uq(r["result"]["gains"][0])==F(1,2)
    assert [_uw(g["germ"],(0,0)).expr for g in r["result"]["next_state"]]==[0,0,0,y+F(1,2),y+F(1,2),0]
    assert synthesize(n,degree=1,actions=((v,w),),fixed=((0,)*18,))["status"]=="linearly-infeasible"
    print("PASS geometric synthesis: minimum feasible support; edge conflict alternative; closure exclusion; linear infeasibility; budget exhaustion; exact forward verification; affine polynomial transport")
if __name__=="__main__":main()

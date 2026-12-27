from fractions import Fraction as F
from wsqit.weighted_assembly_spectrum import spectrum,spectrum_path
from wsqit.multivariate_wire import _uq,_uw
from wsqit.wst_scalar import unpack
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_polyhedron import Face,Polyhedron
from wsqit.weighted_assembly import Assembly
from wsqit.weighted_assembly_paths import Port,Internal,AssemblyPaths

def read(r,k):return unpack(r[k],"Z")
def blocks(r):return {tuple(F(str(_uq(c))) for c in b["factor"]):b for b in r["spectrum"]["blocks"]}
def rejects(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid spectral input")
def main():
    r=spectrum(((2,0),(0,F(1,2))),(0,0))
    b=blocks(r)
    assert len(b)==5 and r["spectrum"]["direct_sum_verified"]
    assert read(b[(1,-1)],"dimension")==2
    assert b[(1,-2)]["classification"]=="expanding"
    assert b[(1,-F(1,2))]["classification"]=="contracting"
    assert sum(read(v,"dimension") for v in b.values())==6
    r=spectrum(((1,1),(0,1)),(0,0),degree=1)
    b=blocks(r)[(1,-1)]
    assert read(b,"primary_exponent")==2 and read(b,"dimension")==3
    assert read(b,"factor_kernel_dimension")==2 and b["whole_block_period_divides"] is None
    r=spectrum(((0,1),(0,0)),(0,0),degree=1)
    b=blocks(r)[(1,0)]
    assert b["classification"]=="nilpotent" and read(b,"primary_exponent")==2
    assert read(b,"dimension")==2 and read(b,"factor_kernel_dimension")==1
    r=spectrum(((0,-1),(1,0)),(0,0),degree=1)
    b=blocks(r)[(1,0,1)]
    assert read(b,"whole_block_period_divides")==4
    r=spectrum(((F(3,5),-F(4,5)),(F(4,5),F(3,5))),(0,0),degree=1)
    b=blocks(r)[(1,-F(6,5),1)]
    assert b["classification"]=="unit-non-root" and b["root_order"] is None
    r=spectrum(((0,2),(1,0)),(0,0),degree=1)
    assert blocks(r)[(1,0,-2)]["classification"]=="unclassified-irreducible"
    assert not r["spectrum"]["all_factors_classified"]
    r=spectrum(((1,0),(0,1)),(0,0),offset=1)
    assert r["invariants"]["fixed_set_empty"]
    assert read(blocks(r)[(1,-1)],"whole_block_period_divides")==1
    # The linear difference operator is identity even when affine orbits translate.
    rejects(lambda:spectrum(((1,0),(0,1)),(0,0),scale=0.5))
    rejects(lambda:spectrum(tuple(tuple(int(i==j) for j in range(4)) for i in range(4)),(0,0,0,0),degree=3))
    x,y=parameters(2)
    fs=[]
    for i,cycle in enumerate(("acb","abd","adc","bcd"),1):
        vs=tuple(FunctionalVertex("channel",F(1),MultivariateWitness(x,(0,0))) for _ in cycle)
        fs.append(Face("f"+str(i),tuple(cycle),WeightedFunctionalPolygon(vs,"dihedral")))
    a=Polyhedron("A",tuple(fs))
    u,v=Port("A","f1","a"),Port("A","f2","a")
    I=((F(1),F(0)),(F(0),F(1)))
    S=((F(0),F(1)),(F(1),F(0)))
    net=AssemblyPaths(Assembly((a,),()),(Internal("j",u,v,S),Internal("k",v,u,I)))
    r=spectrum_path(net,(("internal","j"),("internal","k")),degree=2)
    assert read(blocks(r)[(1,1)],"dimension")==2
    assert read(blocks(r)[(1,-1)],"dimension")==4
    rejects(lambda:spectrum_path(net,(("internal","j"),)))
    print("PASS rational primary spectrum: exact direct sum; expansion/contraction; Jordan and nilpotent index; cyclotomic and non-root rotation; unresolved factors; affine distinction; closed path")
if __name__=="__main__":main()

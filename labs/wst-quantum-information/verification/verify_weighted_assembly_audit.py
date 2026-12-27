from fractions import Fraction as F
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_polyhedron import Face,Polyhedron,FaceGlue
from wsqit.weighted_face_transport import FaceTransport
from wsqit.weighted_assembly import Assembly
from wsqit.weighted_assembly_paths import Port,Internal,AssemblyPaths
from wsqit.weighted_assembly_audit import enumerate_cycles,audit

I=((F(1),F(0)),(F(0),F(1)))
S=((F(0),F(1)),(F(1),F(0)))
def tetra(k,expr):
    fs=[]
    for i,cycle in enumerate(("acb","abd","adc","bcd"),1):
        vs=tuple(FunctionalVertex("channel",F(1),MultivariateWitness(expr,(0,0))) for v in cycle)
        fs.append(Face("f"+str(i),tuple(cycle),WeightedFunctionalPolygon(vs,"dihedral")))
    return Polyhedron(k,tuple(fs))
def rejects(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("expected bounded refusal")
def main():
    x,y=parameters(2)
    a,b=tetra("A",x),tetra("B",x+y)
    # Two distinct face attachments, preserving corner a in both directions.
    ab=FaceTransport(FaceGlue(a,b,"f1","f1",(("a","a"),("c","b"),("b","c"))),I)
    ba=FaceTransport(FaceGlue(b,a,"f2","f3",(("a","a"),("b","c"),("d","d"))),I)
    assembly=Assembly((a,b),(ab,ba))
    j=Internal("j",Port("B","f1","a"),Port("B","f2","a"),S)
    k=Internal("k",Port("A","f3","a"),Port("A","f1","a"),I)
    net=AssemblyPaths(assembly,(j,k))
    cs=enumerate_cycles(net)
    assert len(cs)==4 and all(len(c)==4 for c in cs)
    r=audit(net)
    assert r["has_cycles"] and not r["all_maps_identity"]
    assert not r["all_starting_germs_fixed"] and r["all_reference_collapses_fixed"]
    for row in r["cycles"]:
        assert row["closed"] and not row["identity_map"]
        assert row["loop_relation"]["functional_match"]==(row["source"][0]=="B")
    assert enumerate_cycles(AssemblyPaths(assembly,(j,)))==()
    rejects(lambda:enumerate_cycles(net,max_cycles=3))
    rejects(lambda:enumerate_cycles(net,max_expansions=1))
    # All declarations, not just cycle-participating hops, must bind evidence.
    extra=Internal("extra",Port("A","f2","a"),Port("A","f4","b"),I)
    # f4 has no a; reject cross-corner transitions.
    rejects(lambda:AssemblyPaths(assembly,(j,k,extra)))
    extra=Internal("extra",Port("A","f2","a"),Port("A","f1","a"),I)
    other=audit(AssemblyPaths(assembly,(j,k,extra)))
    assert other["cycles"]==r["cycles"] and other["declaration_signature"]!=r["declaration_signature"]
    assert enumerate_cycles(AssemblyPaths(Assembly((b,a),(ba,ab)),(k,j)))==cs
    print("PASS assembly cycle audit: four rooted cross-cell cycles; root-dependent germ fixedness; full declaration binding; acyclic enumeration; bounded refusal")
if __name__=="__main__":main()

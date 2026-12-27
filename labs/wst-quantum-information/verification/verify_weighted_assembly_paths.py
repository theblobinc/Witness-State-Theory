from fractions import Fraction as F
from dataclasses import replace
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.multivariate_wire import _uw
from wsqit.weighted_functional_identity import FunctionalVertex,WeightedFunctionalPolygon
from wsqit.weighted_polyhedron import Face,Polyhedron,FaceGlue
from wsqit.weighted_face_transport import FaceTransport
from wsqit.weighted_assembly import Assembly
from wsqit.weighted_assembly_paths import Port,Internal,AssemblyPaths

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
    raise AssertionError("invalid path accepted")
def main():
    x,y=parameters(2)
    a,b,c=tetra("A",x),tetra("B",99*x),tetra("C",7*x+4)
    ab=FaceTransport(FaceGlue(a,b,"f1","f1",(("a","a"),("c","b"),("b","c"))),I,F(2),F(1))
    bc=FaceTransport(FaceGlue(b,c,"f2","f1",(("a","a"),("b","b"),("d","c"))),I,F(3),F(1))
    assembly=Assembly((a,b,c),(ab,bc))
    p=Port("B","f1","a");q=Port("B","f2","a")
    j=Internal("forward",p,q,I)
    k=Internal("alternate",p,q,S)
    back=Internal("back",q,p,I)
    g1=("glue","A","f1","a");g2=("glue","B","f2","a")
    net=AssemblyPaths(assembly,(j,k,back))
    route=(g1,("internal","forward"),g2)
    alt=(g1,("internal","alternate"),g2)
    r=net.path(route)
    assert _uw(r["transported"],(0,0)).expr==6*x+4
    assert not r["hops"][0]["functional_match"]
    assert _uw(r["hops"][1]["transported"],(0,0)).expr==2*x+1
    assert not r["hops"][-1]["functional_match"] and r["hops"][-1]["collapse_match"]
    d=net.compare(route,alt)
    assert not d["same_affine_map"] and not d["relation"]["functional_match"] and d["relation"]["collapse_match"]
    r=net.path((("internal","forward"),("internal","back")))
    assert r["closed"] and r["identity_map"] and r["loop_relation"]["functional_match"]
    r=net.path((("internal","alternate"),("internal","back")))
    assert r["closed"] and not r["identity_map"] and not r["loop_relation"]["functional_match"] and r["loop_relation"]["collapse_match"]
    rejects(lambda:net.path((g1,g2)))
    rejects(lambda:net.path((("glue","B","f1","a"),)))
    rejects(lambda:net.compare(route,(g1,)))
    rejects(lambda:AssemblyPaths(assembly,(replace(j,target=Port("B","f2","b")),)))
    rejects(lambda:AssemblyPaths(assembly,(j,j)))
    rejects(lambda:AssemblyPaths(assembly,(replace(j,matrix=((1,0),(0,1))),)))
    assert AssemblyPaths(Assembly((c,b,a),(bc,ab)),(back,k,j)).path(route)==net.path(route)
    print("PASS assembly functional paths: carried state; explicit face-local continuity; alternate routes; closed internal maps; typed residuals; order invariance")
if __name__=="__main__":main()

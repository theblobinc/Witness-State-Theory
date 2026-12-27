import hashlib,json
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble
from wsqit.edge_mesh import planar
from wsqit.adaptive_mesh import record,midpoint,double,edge
from wsqit.refinement_binding import derive
from wsqit.refined_network import RefinedNetwork,verify
from wsqit.network_transport import Port,Step
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0));q=encode(FunctionalPolygon.from_ket([a,-b],(2,),0))
h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
bundle=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,3,2)),2:(j,(0,),(1,2,3))})
e=next(iter(planar(1,1,"triangle").shared_edges()));m=midpoint(*e)
ref=record(bundle,((e,),))
binding=derive(ref,((1,1,m),(1,2,m)))
n=RefinedNetwork(binding)
u,v=Port(1,m),Port(2,m)
assert n.locate(u)[0]["kind"]=="derived-refinement-port"
assert n.locate(v)[0]["kind"]=="derived-refinement-port"
assert s.cancel(n.locate(u)[1].expr.subs(t,-t)-n.locate(v)[1].expr)==0
f=Step("seam",u,v,((-1,),));g=Step("seam",v,u,((-1,),))
raw=n.record((f,g));o=json.loads(raw)
assert verify(raw) and o["path"]["loop"]=="identity-map"
assert all(x["cumulative_comparison"]["kind"]=="identical-function" for x in o["path"]["trace"])
direct=Step("seam",u,v,((1,),))
comparison=n.compare((f,),(direct,));o=json.loads(comparison)
assert verify(comparison) and o["comparison"]["kind"]=="distinct-function"
assert o["comparison"]["reference_agreement"]=="agrees"
# Move from an original port to a derived port through an explicit intra-face map.
p=Port(1,double(e[0]));hop=Step("intra-face",p,u,((1,),))
raw=n.record((hop,f));o=json.loads(raw)
assert verify(raw)
assert o["path"]["trace"][0]["source_binding"]["kind"]=="original-witness-port"
assert o["path"]["trace"][0]["target_binding"]["kind"]=="derived-refinement-port"
assert o["path"]["trace"][1]["source_binding"]["kind"]=="derived-refinement-port"
# Carried result is not reset to the derived stored function.
assert o["path"]["trace"][1]["cumulative_comparison"]["kind"]=="distinct-function"
assert o["path"]["trace"][1]["declared_local_comparison"]["kind"]=="identical-function"
# Unbound or missing geometric adjacency cannot be interpreted as a neutral value.
n2=RefinedNetwork(derive(ref,((1,1,m),)))
reject(lambda:n2.record((f,)))
reject(lambda:n.record((Step("seam",p,v,((1,),)),)))
reject(lambda:n.record((f,f)))
# Tamper with ancestry, composite, or typed residual.
for mode in ("ancestry","map","residual"):
    o=json.loads(raw)
    if mode=="ancestry":o["path"]["trace"][0]["target_binding"]["derivation_digest"]="forged"
    elif mode=="map":o["path"]["composite"]["matrix"]=[]
    else:o["path"]["trace"][1]["cumulative_comparison"]["kind"]="forged"
    reject(lambda:verify(json.dumps(o,sort_keys=True,separators=(",",":")).encode()))
print("verified transport across derived shared ports, original-to-derived hops, noncollapse path comparison, absent-port and forgery rejection")


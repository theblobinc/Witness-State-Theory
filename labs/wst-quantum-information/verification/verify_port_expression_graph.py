import hashlib,json
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble,_raw
from wsqit.edge_mesh import planar
from wsqit.adaptive_mesh import record as refine,midpoint,double
from wsqit.refinement_binding import derive
from wsqit.network_transport import Network,Port,_port
from wsqit.refined_network import RefinedNetwork
from wsqit.port_expression_graph import record,verify,results
from wsqit.functional_expression_graph import record as expression_record
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0));q=encode(FunctionalPolygon.from_ket([a,-b],(2,),0))
h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
mesh=planar(1,1,"triangle")
bundle=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,3,2)),2:(j,(0,),(1,2,3))})
net=Network(bundle)
p=next(Port(1,v) for v in mesh.faces[0].vertices if net.locate(Port(1,v))[1].zero_type().kind=="finite-vanishing")
q=next(Port(2,v) for v in mesh.faces[1].vertices if s.cancel(net.locate(Port(2,v))[1].expr+net.locate(p)[1].expr)==0)
sources=(("a",p),("b",q),("copy",p))
steps=(("cancel","add",("a","b")),("square","mul",("a","copy")))
raw=record(bundle,sources,steps,("cancel","square"))
assert verify(raw)
o=json.loads(raw);v=results(raw)
assert v["cancel"].zero_type().kind=="identically-vanishing"
assert s.cancel(v["square"].expr-net.locate(p)[1].expr**2)==0
refs={r["id"]:r for r in o["graph"]["occurrences"]}
assert refs["a"]["node"]==refs["copy"]["node"] and refs["a"]["id"]!=refs["copy"]["id"]
# Replace the graph with a fully self-consistent but different source graph.
bad=json.loads(raw)
forged=expression_record([("a",net.locate(q)[1]),("b",net.locate(q)[1]),("copy",net.locate(p)[1])],steps,("cancel","square"))
bad["graph"]=json.loads(forged);bad["graph_digest"]=hashlib.sha256(forged).hexdigest()
reject(lambda:verify(_raw(bad)))
for mode in ("port","binding","bundle_digest","graph_digest","parent"):
    o=json.loads(raw)
    if mode=="port":o["sources"][0]["port"]=_port(q)
    elif mode=="binding":o["sources"][0]["binding"]["record_digest"]="f"*64
    elif mode in ("bundle_digest","graph_digest"):o[mode]="f"*64
    else:o["graph"]["occurrences"][-1]["parents"][0]="b"
    reject(lambda:verify(_raw(o)))
e=next(iter(mesh.shared_edges()));m=midpoint(*e)
ref=refine(bundle,((e,),))
binding=derive(ref,((1,1,m),(1,2,m)))
n=RefinedNetwork(binding);u,v=Port(1,m),Port(2,m);orig=Port(1,double(e[0]))
raw=record(binding,[("original",orig),("mid_a",u),("mid_b",v)],
           [("joined","add",("mid_a","mid_b"))],["joined"],True)
assert verify(raw)
o=json.loads(raw)
assert o["sources"][0]["binding"]["kind"]=="original-witness-port"
assert o["sources"][1]["binding"]["kind"]=="derived-refinement-port"
assert results(raw)["joined"]==n.locate(u)[1].add(n.locate(v)[1])
o["sources"][1]["binding"]["derivation_digest"]="f"*64
reject(lambda:verify(_raw(o)))
partial=derive(ref,((1,1,m),))
reject(lambda:record(partial,[("absent",v)],[],["absent"],True))
print("verified original and derived ports, shared expression identity, exact cancellation, forged self-consistent source graph, ancestry and Absent rejection")

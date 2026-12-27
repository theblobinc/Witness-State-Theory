import hashlib,json
import sympy as s
from wsqit.functional_witness import FunctionalWitness,t
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.functional_expression_graph import record as eager
from wsqit.deferred_expression_graph import record,verify,results
from wsqit.edge_witness import _raw,assemble
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_mesh import planar
from wsqit.network_transport import Network,Port
from wsqit.sparse_tensor_planner import plan
from wsqit.sparse_task_graph import graph,Coordinator,worker
from wsqit.task_expression_evidence import task_evidence,verify_task_evidence,completion_evidence,verify_completion_evidence
def reject(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid accepted")
w=FunctionalWitness(t**20,0)
sources=[("a",w),("b",FunctionalWitness(t,0))]
steps=[("square","mul",("a","a")),("negative","neg",("square",)),("cancel","add",("square","negative")),("result","add",("cancel","b"))]
reject(lambda:eager(sources,steps,["result"]))
raw=record(sources,steps,["result","cancel"])
assert verify(raw)
out=results(raw)
assert out["result"]==sources[1][1] and out["cancel"].zero_type().kind=="identically-vanishing"
o=json.loads(raw);nodes={n["id"]:n for n in o["nodes"]};refs={r["id"]:r["node"] for r in o["occurrences"]}
assert "value" not in nodes[refs["square"]] and "value" in nodes[refs["cancel"]]
reject(lambda:record(sources,steps,["square"]))
for mode in ("fake","checkpoint","parent"):
    bad=json.loads(raw)
    if mode=="fake":next(n for n in bad["nodes"] if n["id"]==refs["square"])["value"]=nodes[refs["result"]]["value"]
    elif mode=="checkpoint":bad["outputs"].append("square")
    else:bad["occurrences"][-1]["parents"][0]="a"
    reject(lambda:verify(_raw(bad)))
reject(lambda:record([("a",FunctionalWitness(t,0))],[("n"+str(i),"mul",("a" if i==1 else "n"+str(i-1),)*2) for i in range(1,20)],["n19"]))
x,y=parameters(2);w=MultivariateWitness(x**8+y**8,(0,0))
q=record([("a",w)],[("square","mul",("a","a")),("negative","neg",("square",)),("cancel","add",("square","negative"))],["cancel"])
assert verify(q) and results(q)["cancel"].zero_type().kind=="identically-vanishing"
# Genuine polygon coordinates whose products exceed the carrier degree cap,
# but whose summed contraction is identically vanishing.
a=(1-t**10)/(1+t**10);b=2*s.I*t**5/(1+t**10)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0));q=encode(FunctionalPolygon.from_ket([a,-b],(2,),0))
h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
mesh=planar(1,1,"triangle")
bundle=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,2,3)),2:(j,(0,),(1,2,3))})
net=Network(bundle)
f=next(Port(1,v) for v in mesh.faces[0].vertices if net.locate(Port(1,v))[1].zero_type().kind=="finite-vanishing")
g=next(Port(2,v) for v in mesh.faces[1].vertices if s.cancel(net.locate(Port(2,v))[1].expr+net.locate(f)[1].expr)==0)
fs=[(("j",),{(1,):f,(2,):g}),(("j",),{(1,):f,(2,):f})]
c=Coordinator(graph(plan(bundle,{"j":2},fs,())))
ident=c.ready()[0];req=c.request(ident);receipt=worker(req)
assert not json.loads(receipt)["output"]["entries"]
reject(lambda:task_evidence(req,receipt))
ev=task_evidence(req,receipt,deferred=True);assert verify_task_evidence(req,receipt,ev)
assert json.loads(ev)["outputs"][0]["classification"]=="identically-vanishing"
c.admit(ident,receipt)
while c.ready():
    ident=c.ready()[0];c.admit(ident,worker(c.request(ident)))
full=completion_evidence(c.completion(),deferred=True);assert verify_completion_evidence(full)
print("deferred univariate and multivariate high-degree cancellation, checkpoint limits, tree cap, tamper rejection and verified polygon task completion beyond eager degree bounds")

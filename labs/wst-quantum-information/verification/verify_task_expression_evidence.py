import json
from wsqit.sparse_tensor_planner import plan
from wsqit.sparse_task_graph import graph,Coordinator,worker,verify_completion
from wsqit.task_expression_evidence import task_evidence,verify_task_evidence,completion_evidence,verify_completion_evidence
from wsqit.edge_witness import _raw
from wsqit.wst_scalar import word
from verification.verify_persistent_array_tensor import fixture
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
bundle,_,factors,_,_=fixture()
f=factors[0][1][(1,1)];g=factors[1][1][(1,2)]
zero=factors[0][1][(1,2)]
dims={"i":2,"j":2}
# First output cancels exactly, second retains finite-order vanishing.
fs=[(("i","j"),{(1,1):f,(1,2):g,(2,1):f,(2,2):f})]
c=Coordinator(graph(plan(bundle,dims,fs,("i",))))
req=c.request(c.ready()[0]);rec=worker(req)
e=task_evidence(req,rec);assert verify_task_evidence(req,rec,e)
o=json.loads(e);assert len(o["source_bindings"])==4
assert o["outputs"][0]["classification"]=="identically-vanishing"
assert o["outputs"][1]["classification"]=="finite-vanishing"
assert len(json.loads(rec)["output"]["entries"])==1
for mode in ("leaf","cancel","request","parent"):
    bad=json.loads(e)
    if mode=="leaf":bad["source_bindings"][0]["index"]=[word(2),word(2)]
    elif mode=="cancel":bad["outputs"][0]["classification"]="nonvanishing"
    elif mode=="request":bad["request_digest"]="f"*64
    else:bad["graph"]["occurrences"][-1]["parents"][0]="unit"
    reject(lambda:verify_task_evidence(req,rec,_raw(bad)))
c.admit(c.ready()[0],rec)
while c.ready():
    task=c.ready()[0];c.admit(task,worker(c.request(task),index_backend="array_persistent",memoize=True))
done=c.completion();assert verify_completion(done)
full=completion_evidence(done);assert verify_completion_evidence(full)
q=json.loads(full);assert len(q["task_evidence"])==2
q["task_evidence"][1]["source_bindings"][0]["input"]="source:1"
reject(lambda:verify_completion_evidence(_raw(q)))
# An all-omitted input cannot become an observed mathematical leaf.
c=Coordinator(graph(plan(bundle,{"j":2},[(("j",),{(1,):zero,(2,):zero})],())))
req=c.request(c.ready()[0]);rec=worker(req)
o=json.loads(task_evidence(req,rec))
assert o["graph_status"]=="no-compatible-assignments" and o["graph"] is None and not o["outputs"] and not o["source_bindings"]
# Duplicate factors remain separate input occurrences.
fs=[(("j",),{(1,):f,(2,):zero})]*2
c=Coordinator(graph(plan(bundle,{"j":2},fs,())))
req=c.request(c.ready()[0]);rec=worker(req)
o=json.loads(task_evidence(req,rec))
assert len(o["source_bindings"])==2 and len({b["input"] for b in o["source_bindings"]})==2
print("task expression receipts, retained finite-order output, exact cancelled output, empty join distinction, repeated factors, complete graph ancestry and tamper rejection")

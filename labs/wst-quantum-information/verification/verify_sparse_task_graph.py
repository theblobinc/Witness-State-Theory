import hashlib,json
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble,_raw
from wsqit.edge_mesh import planar
from wsqit.network_transport import Network,Port
from wsqit.sparse_tensor_planner import plan
from wsqit.sparse_functional_tensor import contract
from wsqit.sparse_task_graph import graph,Coordinator,worker,verify_receipt,verify_completion
from wsqit.wst_scalar import unpack
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0));h=hashlib.sha256(r).hexdigest()
bundle=assemble("triangle",(1,1),{h:r},{1:(h,(0,),(1,2,3)),2:(h,(0,),(1,2,3))})
net=Network(bundle);ports=[Port(1,p) for p in planar(1,1,"triangle").faces[0].vertices]
f=next(p for p in ports if net.locate(p)[1].zero_type().kind=="finite-vanishing")
z=next(p for p in ports if net.locate(p)[1].expr==0)
u=next(p for p in ports if net.locate(p)[1].zero_type().kind=="nonvanishing")
# Two independent eliminations and a final assembly; repeated source tables
# are separate occurrences even though their mathematical hashes coincide.
d={"j":2,"k":2};fs=[(("j",),{(1,):f,(2,):z})]*2+[(("k",),{(1,):u,(2,):z})]
p=plan(bundle,d,fs,());g=graph(p);c=Coordinator(g)
ready=c.ready();assert len(ready)==2
reject(c.completion)
last=json.loads(g)["result"];reject(lambda:c.request(last))
reqs={i:c.request(i) for i in ready}
receipts={i:worker(reqs[i]) for i in ready}
assert all(verify_receipt(reqs[i],receipts[i]) for i in ready)
reject(lambda:c.admit(ready[0],receipts[ready[1]]))
bad=json.loads(receipts[ready[0]]);bad["output_digest"]="forged"
reject(lambda:c.admit(ready[0],_raw(bad)))
assert c.ready()==ready
for i in reversed(ready):c.admit(i,receipts[i])
reject(lambda:c.admit(ready[0],receipts[ready[0]]))
assert c.ready()==(last,)
c.admit(last,worker(c.request(last)))
done=c.completion();assert verify_completion(done)
o=json.loads(done);assert len(o["receipts"])==3
expected=json.loads(contract(bundle,d,fs,(),json.loads(p)["selected"]["elimination_order"]))
assert o["result"]==expected["result"]
assert o["result_digest"]==expected["result_digest"]
assert unpack(o["total_join_multiplications"],"Z")==sum(unpack(x["join_multiplications"],"Z") for x in expected["trace"])
# Arrival order does not affect canonical completion.
c2=Coordinator(g)
for i in ready:c2.admit(i,receipts[i])
c2.admit(last,worker(c2.request(last)));assert c2.completion()==done
for field in ("result","receipt","graph"):
    bad=json.loads(done)
    if field=="result":bad["result_digest"]="forged"
    elif field=="receipt":bad["receipts"][0]["request_digest"]="forged"
    else:bad["graph"]["tasks"][0]["inputs"].pop()
    reject(lambda:verify_completion(_raw(bad)))
print("independent ready tasks, repeated occurrence identity, reversed arrivals, wrong-task and forged receipt rejection, monolithic result and work parity")

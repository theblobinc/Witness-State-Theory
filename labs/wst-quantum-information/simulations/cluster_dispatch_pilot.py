"""Prepare, dispatch and collect finite batches for an operator-driven pilot."""
import argparse,json,hashlib
from pathlib import Path
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble
from wsqit.edge_mesh import planar
from wsqit.network_transport import Network,Port
from wsqit.sparse_tensor_planner import plan
from wsqit.sparse_task_graph import graph,verify_completion
from wsqit.sparse_functional_tensor import contract
from wsqit.task_scheduler import Scheduler
from wsqit.worker_exchange import publish,sha
from wsqit.cluster_dispatch import Capacity,dispatch,collect
from simulations.cross_host_worker_pilot import archive
def prepare(local,exchange):
    local.mkdir(mode=0o700,parents=True,exist_ok=False);exchange.mkdir(mode=0o700,exist_ok=False)
    a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
    r=encode(FunctionalPolygon.from_ket([a,b],(2,),0));h=sha(r)
    base=assemble("triangle",(1,1),{h:r},{1:(h,(0,),(1,2,3)),2:(h,(0,),(1,2,3))})
    n=Network(base);ps=[Port(1,p) for p in planar(1,1,"triangle").faces[0].vertices]
    f=next(p for p in ps if n.locate(p)[1].zero_type().kind=="finite-vanishing")
    z=next(p for p in ps if n.locate(p)[1].expr==0)
    u=next(p for p in ps if n.locate(p)[1].zero_type().kind=="nonvanishing")
    d={"j":2,"k":2};fs=[(("j",),{(1,):f,(2,):z})]*2+[(("k",),{(1,):u,(2,):z})]
    p=plan(base,d,fs,());g=graph(p)
    Scheduler(local/"job.sqlite",g).close()
    expected=json.loads(contract(base,d,fs,(),json.loads(p)["selected"]["elimination_order"]))["result"]
    publish(local/"expected.json",json.dumps(expected,sort_keys=True,separators=(",",":")).encode())
    publish(local/"worker.zip",archive())
if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("operation",choices=("prepare","dispatch","collect","finish"));p.add_argument("local",type=Path);p.add_argument("exchange",type=Path);p.add_argument("data",nargs="?",default="");a=p.parse_args()
    if a.operation=="prepare":prepare(a.local,a.exchange)
    elif a.operation=="dispatch":print(json.dumps(dispatch(a.local,a.exchange,(a.local/"worker.zip").read_bytes(),[Capacity(**c) for c in json.loads(a.data)])))
    elif a.operation=="collect":print(json.dumps(collect(a.local,a.exchange,a.data)))
    else:
        s=Scheduler(a.local/"job.sqlite");done=s.completion();s.close()
        assert verify_completion(done) and json.loads(done)["result"]==json.loads((a.local/"expected.json").read_bytes())
        publish(a.local/"completion.json",done);print("verified completion",sha(done),"monolithic parity true")

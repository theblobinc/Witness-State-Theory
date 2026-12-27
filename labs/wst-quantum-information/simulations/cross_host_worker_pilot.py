"""Explicit two-host worker pilot; prepare/admit on prod4, run on prod3.
No daemon, mount changes, or shared SQLite database.
"""
import argparse,hashlib,io,json,sys,zipfile
from pathlib import Path
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble,_raw
from wsqit.edge_mesh import planar
from wsqit.network_transport import Network,Port
from wsqit.sparse_tensor_planner import plan
from wsqit.sparse_task_graph import graph,worker,verify_completion
from wsqit.sparse_functional_tensor import contract
from wsqit.task_scheduler import Scheduler
from wsqit.worker_exchange import PROFILE,sha,publish,read,manifest
ROOT=Path(__file__).resolve().parents[1]
def archive():
    b=io.BytesIO()
    with zipfile.ZipFile(b,"w",compression=zipfile.ZIP_DEFLATED,compresslevel=9) as z:
        for p in sorted((ROOT/"wsqit").glob("*.py")):
            info=zipfile.ZipInfo("wsqit/"+p.name,(1980,1,1,0,0,0));info.compress_type=zipfile.ZIP_DEFLATED
            z.writestr(info,p.read_bytes())
    return b.getvalue()
def prepare(local,exchange):
    local.mkdir(parents=True,exist_ok=False);exchange.mkdir(exist_ok=False,mode=0o700)
    a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
    r=encode(FunctionalPolygon.from_ket([a,b],(2,),0));h=sha(r)
    base=assemble("triangle",(1,1),{h:r},{1:(h,(0,),(1,2,3)),2:(h,(0,),(1,2,3))})
    n=Network(base);ps=[Port(1,p) for p in planar(1,1,"triangle").faces[0].vertices]
    f=next(p for p in ps if n.locate(p)[1].zero_type().kind=="finite-vanishing")
    z=next(p for p in ps if n.locate(p)[1].expr==0)
    u=next(p for p in ps if n.locate(p)[1].zero_type().kind=="nonvanishing")
    d={"j":2,"k":2};fs=[(("j",),{(1,):f,(2,):z})]*2+[(("k",),{(1,):u,(2,):z})]
    p=plan(base,d,fs,());g=graph(p)
    scheduler=Scheduler(local/"job.sqlite",g)
    remote=scheduler.lease("tbi-production-3",3600)
    own=scheduler.lease("tbi-production-4",3600)
    if remote is None or own is None:raise RuntimeError("independent tasks not ready")
    scheduler.submit(own["task"],own["token"],worker(own["request"]))
    scheduler.close()
    code=archive()
    publish(exchange/"worker.zip",code)
    publish(exchange/"request.json",remote["request"])
    m=_raw({"profile":PROFILE,"package_digest":sha(code),"request_digest":sha(remote["request"]),"graph_digest":sha(g)})
    publish(exchange/"manifest.json",m)
    expected=json.loads(contract(base,d,fs,(),json.loads(p)["selected"]["elimination_order"]))["result"]
    publish(local/"pilot.json",_raw({"manifest_digest":sha(m),"task":remote["task"],"token":remote["token"],"expected":expected}))
    print("manifest",sha(m),"package",sha(code),"request",sha(remote["request"]))
def admit(local,exchange):
    meta=json.loads(read(local/"pilot.json"));m=manifest(exchange,meta["manifest_digest"])
    if sha(read(exchange/"worker.zip"))!=m["package_digest"] or sha(read(exchange/"request.json"))!=m["request_digest"]:raise ValueError("exchange changed")
    r=read(exchange/"receipt.json");scheduler=Scheduler(local/"job.sqlite")
    scheduler.submit(meta["task"],meta["token"],r)
    last=scheduler.lease("tbi-production-4",3600)
    if last:scheduler.submit(last["task"],last["token"],worker(last["request"]))
    done=scheduler.completion();scheduler.close()
    assert verify_completion(done)
    o=json.loads(done);assert o["result"]==meta["expected"]
    publish(local/"completion.json",done)
    print("verified remote receipt",sha(r),"completion",sha(done),"monolithic parity true")
if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("operation",choices=("prepare","admit"));p.add_argument("local",type=Path);p.add_argument("exchange",type=Path);a=p.parse_args()
    (prepare if a.operation=="prepare" else admit)(a.local,a.exchange)

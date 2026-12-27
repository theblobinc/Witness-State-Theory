import hashlib,json,tempfile
from pathlib import Path
from wsqit.cluster_dispatch import Capacity,choose,dispatch,collect
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_mesh import planar
from wsqit.edge_witness import assemble
from wsqit.network_transport import Port
from wsqit.sparse_tensor_planner import plan
from wsqit.sparse_task_graph import graph,verify_completion
from wsqit.task_scheduler import Scheduler
from wsqit.worker_exchange import run
from simulations.cross_host_worker_pilot import archive
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
a=Capacity("tbi-production-3",32,16,8388608,2)
b=Capacity("tbi-production-4",24,10,8388608,3)
assert choose((b,a))==(a.host,b.host)
assert choose((Capacity(a.host,32,48,8388608,2),b))==(b.host,)
assert choose((Capacity(a.host,32,1,10,2),Capacity(b.host,24,1,8388608,40)))==()
reject(lambda:choose((a,a)))
r=encode(FunctionalPolygon.from_ket([1,0],(2,),0));h=hashlib.sha256(r).hexdigest()
bundle=assemble("triangle",(1,1),{h:r},{1:(h,(0,),(1,2,3)),2:(h,(0,),(1,2,3))})
p=Port(1,planar(1,1,"triangle").faces[0].vertices[2])
g=graph(plan(bundle,{"j":1,"k":1},[(("j",),{(1,):p}),(("k",),{(1,):p})],()))
with tempfile.TemporaryDirectory() as tmp:
    local=Path(tmp)/"local";local.mkdir(mode=0o700)
    exchange=Path(tmp)/"exchange";exchange.mkdir(mode=0o700)
    Scheduler(local/"job.sqlite",g).close()
    jobs=dispatch(local,exchange,archive(),(b,a))
    assert [j["host"] for j in jobs]==[a.host,b.host]
    assert all("token" not in j for j in jobs)
    assert dispatch(local,exchange,archive(),(a,b))==[]
    for j in reversed(jobs):
        run(exchange/j["exchange_id"],j["manifest_digest"])
        assert collect(local,exchange,j["exchange_id"])["status"]=="admitted"
        assert collect(local,exchange,j["exchange_id"])["status"]=="already-admitted"
    final=dispatch(local,exchange,archive(),(a,b))
    assert len(final)==1 and final[0]["host"]==a.host
    j=final[0];run(exchange/j["exchange_id"],j["manifest_digest"])
    collect(local,exchange,j["exchange_id"])
    s=Scheduler(local/"job.sqlite");assert verify_completion(s.completion());s.close()
    reject(lambda:collect(local,exchange,"../other"))
print("preferred eligible worker, capacity exclusions, independent batches, token isolation, replay admission and idempotent collection")

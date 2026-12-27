import hashlib,tempfile,time,concurrent.futures
from pathlib import Path
from wsqit.cluster_dispatch import Capacity
from wsqit.cluster_controller import Controller,Sample,fresh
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
assert fresh((Sample(a,100),Sample(b,11)),100)==(a,b)
assert fresh((Sample(a,9),Sample(b,101)),100)==()
reject(lambda:fresh((Sample(a,100),Sample(a,99)),100))
r=encode(FunctionalPolygon.from_ket([1,0],(2,),0));h=hashlib.sha256(r).hexdigest()
bundle=assemble("triangle",(1,1),{h:r},{1:(h,(0,),(1,2,3)),2:(h,(0,),(1,2,3))})
p=Port(1,planar(1,1,"triangle").faces[0].vertices[2])
g=graph(plan(bundle,{"j":1,"k":1},[(("j",),{(1,):p}),(("k",),{(1,):p})],()))
with tempfile.TemporaryDirectory() as tmp:
    base=Path(tmp);c=Controller(base/"registry");entries=[]
    for i in range(2):
        local=base/("local"+str(i));local.mkdir()
        exchange=base/("exchange"+str(i));exchange.mkdir()
        Scheduler(local/"job.sqlite",g).close()
        ident=c.register(local,exchange);assert c.register(local,exchange)==ident
        entries.append((ident,local,exchange))
    pkg=archive()
    def samples():
        now=int(time.time());return (Sample(a,now),Sample(b,now))
    # Separate controller instances compete for the same host reservations.
    def attempt(entry):
        cc=Controller(base/"registry")
        return cc.dispatch(entry[0],pkg,samples())
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
        batches=list(pool.map(attempt,entries))
    assert sum(map(len,batches))==2
    assert sorted(j["host"] for batch in batches for j in batch)==sorted((a.host,b.host))
    assert all(len(v)==1 for v in c.active().values())
    c=Controller(base/"registry")
    assert all(c.dispatch(entry[0],pkg,samples())==[] for entry in entries)
    # Independent local worker invocations, with admission in reverse order.
    jobs=[(entry,j) for entry,batch in zip(entries,batches) for j in batch]
    for entry,j in reversed(jobs):
        run(entry[2]/j["exchange_id"],j["manifest_digest"])
        assert c.collect(entry[0],j["exchange_id"])["status"]=="admitted"
    assert all(not v for v in c.active().values())
    stale=tuple(Sample(v,int(time.time())-1000) for v in (a,b))
    assert c.dispatch(entries[0][0],pkg,stale)==[]
    # Complete both independent graphs through the same registry.
    for ident,local,exchange in entries:
        for _ in range(3):
            js=c.dispatch(ident,pkg,samples())
            for j in js:
                run(exchange/j["exchange_id"],j["manifest_digest"])
                c.collect(ident,j["exchange_id"])
        s=Scheduler(local/"job.sqlite")
        assert verify_completion(s.completion());s.close()
    assert all(not v for v in c.active().values())
print("freshness and future rejection, simultaneous dispatcher contention, registry restart, cross-job host lease exclusion and verified completion")

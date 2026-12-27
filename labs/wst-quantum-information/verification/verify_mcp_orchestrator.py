import hashlib,json,tempfile,time
from pathlib import Path
from wsqit import mcp_orchestrator as bridge
from wsqit.cluster_controller import Controller,Sample
from wsqit.cluster_dispatch import Capacity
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
def reject(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid accepted")
r=encode(FunctionalPolygon.from_ket([1,0],(2,),0));h=hashlib.sha256(r).hexdigest()
bundle=assemble("triangle",(1,1),{h:r},{1:(h,(0,),(1,2,3)),2:(h,(0,),(1,2,3))})
p=Port(1,planar(1,1,"triangle").faces[0].vertices[2])
g=graph(plan(bundle,{"j":1,"k":1},[(("j",),{(1,):p}),(("k",),{(1,):p})],()))
with tempfile.TemporaryDirectory() as tmp:
    base=Path(tmp);bridge.SHARED=str(base/"shared");Path(bridge.SHARED).mkdir()
    local=base/"job";local.mkdir()
    exchange=Path(bridge.SHARED)/"wst-quantum-information-test";exchange.mkdir()
    Scheduler(local/"job.sqlite",g).close()
    c=Controller(base/"registry");job=c.register(local,exchange)
    o=bridge.Orchestrator(c);pkg=archive()
    def samples():return tuple(Sample(Capacity(host,8,1,8388608,1),int(time.time())) for host in bridge.HOSTS)
    intents=o.dispatch(job,pkg,samples());assert len(intents)==2
    assert o.unresolved_hosts()==set(bridge.HOSTS)
    assert o.dispatch(job,pkg,samples())==[]
    for i,intent in enumerate(intents):
        ident=intent["binding"]["exchange_id"]
        assert o.stage(job,ident)==intent
        reject(lambda:o.start_arguments(ident))
        reg=intent["registration"]
        wrong={"ok":True,"name":reg["name"],"command":dict(reg,argv=["bad"])}
        reject(lambda:o.registration_observed(ident,wrong))
        o.registration_observed(ident,{"ok":True,"name":reg["name"],"command":reg})
        start=o.start_arguments(ident)
        # Simulate process loss after a start request was issued.
        o=bridge.Orchestrator(Controller(base/"registry"))
        assert o.start_arguments(ident)==start
        reject(lambda:o.collect(ident))
        binding={"invocation_id":start["invocation_id"],"operation_digest":"a"*64,"challenge":"b"*64,"action_id":"test-action-"+str(i)}
        launched={"name":start["name"],"job_id":"20261213T000000Z-"+str(i+1)*10,"launch_binding":binding}
        reject(lambda:o.launch_observed(ident,dict(launched,launch_binding=dict(binding,invocation_id="f"*32))))
        # Terminal observation may reconcile an uncertain launch without its initial response.
        if i==0:o.launch_observed(ident,launched)
        status=dict(launched,status="exited",returncode=0,terminal_receipt_pending=False)
        reject(lambda:o.terminal_observed(ident,dict(status,terminal_receipt_pending=True),{}))
        receipt=run(exchange/ident,intent["binding"]["manifest_digest"])
        reject(lambda:o.terminal_observed(ident,status,{"host":"wrong","receipt_digest":receipt}))
        o.terminal_observed(ident,status,{"host":intent["binding"]["host"],"receipt_digest":receipt})
        assert o.collect(ident)["status"]=="admitted"
        assert o.collect(ident)["status"]=="already-admitted"
        reject(lambda:o.start_arguments(ident))
    assert not o.unresolved_hosts()
    final=o.dispatch(job,pkg,samples())[0];ident=final["binding"]["exchange_id"]
    reg=final["registration"];o.registration_observed(ident,{"ok":True,"name":reg["name"],"command":reg})
    start=o.start_arguments(ident)
    binding={"invocation_id":start["invocation_id"],"operation_digest":"c"*64,"challenge":"d"*64,"action_id":"test-final"}
    status={"name":start["name"],"job_id":"20261213T000001Z-3333333333","launch_binding":binding,"status":"exited","returncode":0,"terminal_receipt_pending":False}
    receipt=run(exchange/ident,final["binding"]["manifest_digest"])
    o.terminal_observed(ident,status,{"host":final["binding"]["host"],"receipt_digest":receipt})
    o.collect(ident)
    s=Scheduler(local/"job.sqlite");assert verify_completion(s.completion());s.close()
print("durable fixed registration/start arguments, restart recovery, uncertain launch binding, terminal observation gating, exact admission and canonical completion")

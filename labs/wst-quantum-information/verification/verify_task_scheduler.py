import hashlib,json,tempfile,subprocess,sys,os
from pathlib import Path
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_mesh import planar
from wsqit.edge_witness import assemble,_raw
from wsqit.network_transport import Port
from wsqit.sparse_tensor_planner import plan
from wsqit.sparse_task_graph import graph,worker,verify_completion
from wsqit.task_scheduler import Scheduler,MAX_ATTEMPTS
def reject(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid accepted")
r=encode(FunctionalPolygon.from_ket([1,0],(2,),0));h=hashlib.sha256(r).hexdigest()
bundle=assemble("triangle",(1,1),{h:r},{1:(h,(0,),(1,2,3)),2:(h,(0,),(1,2,3))})
p=Port(1,planar(1,1,"triangle").faces[0].vertices[2])
g=graph(plan(bundle,{"j":1,"k":1},[(("j",),{(1,):p}),(("k",),{(1,):p})],()))
with tempfile.TemporaryDirectory() as tmp:
    db=Path(tmp)/"job.sqlite"
    s=Scheduler(db,g)
    a=s.lease("worker-a",10,100);b=s.lease("worker-b",10,100)
    assert a["task"]!=b["task"] and s.lease("worker-c",10,100) is None
    s.close()
    # A second process produces actual portable receipt bytes.
    result=subprocess.run([sys.executable,"-m","wsqit.task_worker_cli"],input=b["request"],stdout=subprocess.PIPE,stderr=subprocess.PIPE,check=True,timeout=30).stdout
    assert result==worker(b["request"])
    s=Scheduler(db)
    assert s.submit(b["task"],b["token"],result,101)=="admitted"
    assert s.submit(b["task"],b["token"],result,101)=="already-admitted"
    reject(lambda:s.submit(a["task"],a["token"],worker(a["request"]),110))
    new=s.lease("worker-c",10,110)
    assert new["task"]==a["task"] and new["token"]!=a["token"] and new["request"]==a["request"]
    reject(lambda:s.submit(a["task"],a["token"],worker(a["request"]),111))
    bad=json.loads(worker(new["request"]));bad["output_digest"]="forged"
    reject(lambda:s.submit(new["task"],new["token"],_raw(bad),111))
    assert s.status(111)[new["task"]]["state"]=="leased"
    assert s.submit(new["task"],new["token"],worker(new["request"]),111)=="admitted"
    s.close();s=Scheduler(db)
    final=s.lease("worker-a",10,112);assert final
    s.submit(final["task"],final["token"],worker(final["request"]),113)
    done=s.completion();assert verify_completion(done)
    s.close();s=Scheduler(db,g);assert s.completion()==done
    # Database corruption cannot become an admitted mathematical result.
    s.db.execute("UPDATE task SET receipt=? WHERE id=?",(b"{}",final["task"]))
    reject(s.completion);s.close()
    bad_db=Path(tmp)/"attempts.sqlite";s=Scheduler(bad_db,g)
    for i in range(MAX_ATTEMPTS):
        a=s.lease("retry",1,200+i)
        assert a
    assert any(x["state"]=="attempt-limit" for x in s.status(200+MAX_ATTEMPTS).values())
    s.close()
print("durable restart/replay, standalone subprocess worker, independent leases, expiry/reissue, stale and forged rejection, idempotence, tamper and retry bound")

import hashlib,json,io,zipfile,tempfile,subprocess
from pathlib import Path
from wsqit.bounded_worker import launch,sha
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_mesh import planar
from wsqit.edge_witness import assemble,_raw
from wsqit.network_transport import Port
from wsqit.sparse_tensor_planner import plan
from wsqit.sparse_task_graph import graph,Coordinator,worker,verify_receipt
from simulations.cross_host_worker_pilot import archive
def reject(fn,ex=ValueError):
    try:fn()
    except ex:return
    raise AssertionError("invalid accepted")
r=encode(FunctionalPolygon.from_ket([1,0],(2,),0));h=sha(r)
base=assemble("triangle",(1,1),{h:r},{1:(h,(0,),(1,2,3)),2:(h,(0,),(1,2,3))})
p=Port(1,planar(1,1,"triangle").faces[0].vertices[2])
c=Coordinator(graph(plan(base,{"j":1},[(("j",),{(1,):p})],())))
req=c.request(c.ready()[0]);pkg=archive()
with tempfile.TemporaryDirectory() as temp:
    root=Path(temp)
    def fixture(ident,code):
        d=root/ident;d.mkdir()
        (d/"worker.zip").write_bytes(code);(d/"request.json").write_bytes(req)
        m=_raw({"profile":"WSQIT-offline-worker-exchange-v1","package_digest":sha(code),"request_digest":sha(req),"graph_digest":c.digest})
        (d/"manifest.json").write_bytes(m)
        return d,sha(m)
    ident="1"*16+"-"+"2"*16;d,m=fixture(ident,pkg)
    reject(lambda:launch(root,"../escape",m,sha(pkg)))
    reject(lambda:launch(root,ident,m,"0"*64))
    (d/"request.json").write_bytes(b"{}")
    reject(lambda:launch(root,ident,m,sha(pkg)))
    (d/"request.json").write_bytes(req)
    result=launch(root,ident,m,sha(pkg))
    assert verify_receipt(req,(d/"receipt.json").read_bytes())
    assert result["receipt_digest"]==sha(worker(req))
    assert launch(root,ident,m,sha(pkg))["receipt_digest"]==result["receipt_digest"]
    # Intentionally nonmathematical fixture to exercise timeout, never admitted.
    b=io.BytesIO()
    with zipfile.ZipFile(b,"w") as z:
        z.writestr("wsqit/__init__.py","")
        z.writestr("wsqit/task_worker_cli.py","import time\ndef main():time.sleep(10)\n")
    code=b.getvalue();ident2="3"*16+"-"+"4"*16;d2,m2=fixture(ident2,code)
    reject(lambda:launch(root,ident2,m2,sha(code),wall=1),subprocess.TimeoutExpired)
    assert not (d2/"receipt.json").exists()
print("pinned package and request, private copy execution, receipt replay, idempotence, traversal rejection and enforced subprocess timeout")

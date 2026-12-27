import json,tempfile
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
from wsqit.functional_witness import FunctionalWitness,t
from wsqit.functional_expression_graph import record
from wsqit.expression_object_store import Store,sha
from wsqit.edge_witness import _raw
from wsqit.port_expression_graph import record as port_record
from wsqit.sparse_tensor_planner import plan
from wsqit.sparse_task_graph import graph,Coordinator,worker
from wsqit.task_expression_evidence import completion_evidence
from verification.verify_persistent_array_tensor import fixture
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
w=FunctionalWitness(t,0)
a=record([("a",w)],[("p","mul",("a","a"))],["p"])
b=record([("b",w),("copy",w)],[("q","mul",("b","copy"))],["q"])
c=record([("c",FunctionalWitness(t,1))],[("r","mul",("c","c"))],["r"])
with tempfile.TemporaryDirectory() as tmp:
    p=Path(tmp)/"objects.sqlite"
    s=Store(p)
    assert s.put(a)==sha(a)
    first=s.stats()
    assert first["nodes"]==2 and first["records"]==1
    assert s.put(b)==sha(b) and s.stats()["nodes"]==2
    assert s.stats()["records"]==2 and s.put(a)==sha(a)
    assert s.put(c)==sha(c) and s.stats()["nodes"]==4
    s.close()
    def insert(raw):
        db=Store(p)
        try:return db.put(raw)
        finally:db.close()
    with ThreadPoolExecutor(max_workers=2) as pool:
        assert list(pool.map(insert,[a,b]))==[sha(a),sha(b)]
    s=Store(p)
    assert s.get(sha(a))==a and s.get(sha(b))==b and s.get(sha(c))==c
    assert s.audit()["records"]==3
    bundle,_,fs,_,_=fixture()
    f=fs[0][1][(1,1)]
    bound=port_record(bundle,[("port_a",f),("port_b",f)],[("sum","add",("port_a","port_b"))],["sum"])
    ident=s.put(bound);assert s.get(ident)==bound
    co=Coordinator(graph(plan(bundle,{"j":1},[(("j",),{(1,):f})],())))
    while co.ready():
        tid=co.ready()[0];co.admit(tid,worker(co.request(tid)))
    full=completion_evidence(co.completion())
    ident=s.put(full);assert s.get(ident)==full
    before=s.stats()
    forged=json.loads(a);forged["nodes"][0]["value"]={"bad":True}
    reject(lambda:s.put(_raw(forged)))
    assert s.stats()==before
    # Corrupt the stored value without changing the address or definition.
    hid=json.loads(a)["nodes"][0]["id"]
    original=s.db.execute("SELECT payload FROM nodes WHERE id=?",(hid,)).fetchone()[0]
    bad=json.loads(original);bad["node"]["value"]={"bad":True}
    s.db.execute("UPDATE nodes SET payload=? WHERE id=?",(_raw(bad),hid))
    reject(lambda:s.get(sha(a)))
    reject(lambda:s.put(a))
    s.db.execute("UPDATE nodes SET payload=? WHERE id=?",(original,hid))
    assert s.get(sha(a))==a
    s.db.execute("DELETE FROM nodes WHERE id=?",(hid,))
    reject(lambda:s.get(sha(a)))
    s.close()
    tiny=Store(Path(tmp)/"tiny.sqlite",max_bytes=1)
    reject(lambda:tiny.put(a));assert tiny.stats()["nodes"]==tiny.stats()["records"]==0
    tiny.close()
print("persistent deduplication, exact round-trip, concurrent duplicate insertion, domain separation, port and completion records, corruption rejection and atomic capacity rollback")

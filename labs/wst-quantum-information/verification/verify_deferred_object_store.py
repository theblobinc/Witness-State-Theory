import json,sqlite3,tempfile
from pathlib import Path
from wsqit.functional_witness import FunctionalWitness,t
from wsqit.functional_expression_graph import record as eager
from wsqit.deferred_expression_graph import record,verify
from wsqit.expression_object_store import Store,sha,PROFILE
from wsqit.edge_witness import _raw,_function_wire
from wsqit.sparse_tensor_planner import plan
from wsqit.sparse_task_graph import graph,Coordinator,worker
from wsqit.task_expression_evidence import completion_evidence
from verification.verify_persistent_array_tensor import fixture
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
w=FunctionalWitness(t,0)
sources=[("a",w)]
steps=[("square","mul",("a","a")),("neg","neg",("square",)),("cancel","add",("square","neg"))]
a=record(sources,steps,["cancel"])
b=record(sources,steps,["square","cancel"])
old=eager(sources,steps,["cancel"])
assert verify(a) and verify(b)
hid=next(n["id"] for n in json.loads(b)["nodes"] if n["definition"]["op"]=="mul")
with tempfile.TemporaryDirectory() as tmp:
    for reverse in (False,True):
        path=Path(tmp)/("reverse.sqlite" if reverse else "forward.sqlite")
        # Simulate original v1 schema before the additive checkpoint migration.
        db=sqlite3.connect(path)
        db.executescript("CREATE TABLE metadata (id INTEGER PRIMARY KEY CHECK(id=1),profile TEXT NOT NULL);CREATE TABLE nodes (id TEXT PRIMARY KEY,payload BLOB NOT NULL);CREATE TABLE records (id TEXT PRIMARY KEY,envelope BLOB NOT NULL);")
        db.execute("INSERT INTO metadata VALUES(1,?)",(PROFILE,));db.commit();db.close()
        store=Store(path)
        store.put(old)
        for raw in ((b,a) if reverse else (a,b)):store.put(raw)
        assert store.stats()["nodes"]==8 and store.stats()["checkpoints"]==3 and store.stats()["records"]==3
        assert store.put(a)==sha(a)
        store.close();store=Store(path)
        assert store.get(sha(a))==a and store.get(sha(b))==b and store.get(sha(old))==old
        assert store.audit()["records"]==3
        payload=store.db.execute("SELECT payload FROM checkpoints WHERE id=?",(hid,)).fetchone()[0]
        assert "value" not in json.loads(store.db.execute("SELECT payload FROM nodes WHERE id=?",(hid,)).fetchone()[0])["node"]
        store.db.execute("UPDATE checkpoints SET payload=? WHERE id=?",(_raw(_function_wire(w)),hid))
        reject(lambda:store.get(sha(b)))
        reject(lambda:store.put(b))
        assert store.get(sha(a))==a
        store.db.execute("DELETE FROM checkpoints WHERE id=?",(hid,))
        reject(lambda:store.get(sha(b)))
        assert store.get(sha(a))==a
        store.db.execute("INSERT INTO checkpoints VALUES(?,?)",(hid,payload))
        assert store.get(sha(b))==b
        store.close()
    bundle,_,fs,_,_=fixture()
    f=fs[0][1][(1,1)]
    co=Coordinator(graph(plan(bundle,{"j":1},[(("j",),{(1,):f})],())))
    while co.ready():
        ident=co.ready()[0];co.admit(ident,worker(co.request(ident)))
    full=completion_evidence(co.completion(),deferred=True)
    store=Store(Path(tmp)/"tasks.sqlite")
    ident=store.put(full);assert store.get(ident)==full
    assert store.audit()["records"]==1
    store.close()
    tiny=Store(Path(tmp)/"tiny.sqlite",max_bytes=1)
    reject(lambda:tiny.put(b))
    assert tiny.stats()["nodes"]==tiny.stats()["checkpoints"]==tiny.stats()["records"]==0
    tiny.close()
print("deferred checkpoints independent of node identity; both insertion orders; v1 schema upgrade; exact restart reconstruction; checkpoint corruption and missing-value rejection; deferred task completion; atomic rollback")

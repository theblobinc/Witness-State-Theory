import tempfile,json
from pathlib import Path
from wsqit.functional_witness import FunctionalWitness,t
from wsqit.functional_expression_graph import record,verify
from wsqit.expression_object_store import Store
from wsqit.cross_task_expression_reuse import admit_expression,admit_completion
from wsqit.edge_witness import _raw,_function_wire
from wsqit.sparse_tensor_planner import plan
from wsqit.sparse_task_graph import graph,Coordinator,worker
from wsqit.task_expression_evidence import completion_evidence,verify_completion_evidence
from verification.verify_persistent_array_tensor import fixture
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
a=FunctionalWitness(t,0)
with tempfile.TemporaryDirectory() as tmp:
    p=Path(tmp)/"reuse.sqlite"
    s=Store(p)
    x=[("a",a)];steps=[("square","mul",("a","a"))]
    raw,cold=admit_expression(s,x,steps,["square"])
    assert cold["candidate_hits"]==0 and cold["candidate_misses"]==1
    s.close();s=Store(p)
    y=[("b",a),("copy",a)];steps2=[("product","mul",("b","copy"))]
    r,hit=admit_expression(s,y,steps2,["product"])
    assert hit["candidate_hits"]==1 and hit["candidate_misses"]==0
    assert r==record(y,steps2,["product"]) and verify(r) and raw!=r
    # A well-formed but mathematically wrong cached result is not trusted.
    o=json.loads(raw);hid=next(n["id"] for n in o["nodes"] if n["definition"]["op"]=="mul")
    before=s.stats();stored=s.db.execute("SELECT payload FROM nodes WHERE id=?",(hid,)).fetchone()[0]
    bad=json.loads(stored);bad["node"]["value"]=_function_wire(FunctionalWitness(t,0))
    s.db.execute("UPDATE nodes SET payload=? WHERE id=?",(_raw(bad),hid))
    reject(lambda:admit_expression(s,[("z",a)],[("wrong","mul",("z","z"))],["wrong"]))
    assert s.stats()["records"]==before["records"]
    s.db.execute("UPDATE nodes SET payload=? WHERE id=?",(stored,hid))
    # Different tensor graphs, same retained expression arithmetic.
    bundle,_,fs,_,_=fixture()
    f=fs[0][1][(1,1)];zero=fs[0][1][(1,2)]
    def complete(n):
        c=Coordinator(graph(plan(bundle,{"j":n},[(("j",),{(i,):f if i==1 else zero for i in range(1,n+1)})],())))
        while c.ready():
            ident=c.ready()[0];c.admit(ident,worker(c.request(ident)))
        return c.completion()
    first=complete(1);second=complete(2)
    assert first!=second
    a1,c1=admit_completion(s,first)
    s.close();s=Store(p)
    a2,c2=admit_completion(s,second)
    assert c2["candidate_hits"]>0 and c2["candidate_misses"]==0
    assert a2==completion_evidence(second) and verify_completion_evidence(a2)
    assert s.get(c1["record_digest"])==a1 and s.get(c2["record_digest"])==a2
    print(json.dumps({"expression_reopen_hits":hit["candidate_hits"],"second_task_graph_hits":c2["candidate_hits"],"second_task_graph_misses":c2["candidate_misses"],"uncached_admission":True,"records":s.stats()["records"]},sort_keys=True))
    s.close()

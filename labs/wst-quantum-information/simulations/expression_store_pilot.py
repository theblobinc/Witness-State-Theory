"""Small persistent deduplication pilot; no service or shared database."""
import json,sys
from pathlib import Path
from wsqit.functional_witness import FunctionalWitness,t
from wsqit.functional_expression_graph import record
from wsqit.expression_object_store import Store,sha
def run(path):
    path=Path(path)
    path.mkdir(parents=True,exist_ok=False)
    dbpath=path/"objects.sqlite"
    w=FunctionalWitness(t,0);v=FunctionalWitness(-t,0)
    raw=[]
    for i in range(12):
        a="a"+str(i+1);b="b"+str(i+1);p="product"+str(i+1);c="cancel"+str(i+1)
        raw.append(record([(a,w),(b,v)],[(p,"mul",(a,a)),(c,"add",(a,b))],[p,c]))
    store=Store(dbpath)
    try:
        ids=[store.put(x) for x in raw]
        stats=store.stats()
        assert stats["nodes"]==4 and stats["records"]==12
    finally:store.close()
    store=Store(dbpath)
    try:
        assert all(store.get(h)==r for h,r in zip(ids,raw))
        assert store.audit()==stats
    finally:store.close()
    result={"canonical_records":len(raw),"node_occurrences_across_records":48,"unique_nodes":stats["nodes"],
        "original_canonical_bytes":sum(map(len,raw)),**stats,"sqlite_file_bytes":dbpath.stat().st_size,
        "record_digests":ids,"restart_and_replay":True}
    (path/"summary.json").write_text(json.dumps(result,sort_keys=True,indent=2)+"\n")
    return result
if __name__=="__main__":
    print(json.dumps(run(sys.argv[1]),sort_keys=True))

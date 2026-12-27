import sys,subprocess,json
from wsqit.functional_witness import FunctionalWitness,t
from wsqit.witness_memo import WitnessMemo
from wsqit.sparse_tensor_planner import plan
from wsqit.sparse_task_graph import graph,Coordinator,worker,verify_receipt,verify_completion
from wsqit.sparse_functional_tensor import contract
from verification.verify_persistent_array_tensor import fixture
def reject(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid accepted")
m=WitnessMemo(entries=2)
a=FunctionalWitness(t,0);b=FunctionalWitness(t,0)
assert a==b and m.intern(a) is a and m.intern(b) is a
assert m.intern(FunctionalWitness(-t,0)) is not a
assert m.intern(FunctionalWitness(t,0,(("named",t,1),)))!=a
assert len(m._interned)<=2
assert m.multiply(t,-t)==-t*t and m.multiply(t,-t)==-t*t
assert m.hits["product"]==1
assert m.multiply(t,t)==t*t and m.multiply(t,1)==t and len(m._products)<=2
bundle,dims,fs,out,order=fixture()
# Repeated occurrences are not removed when coefficients are interned.
fs=fs+[fs[0]]
g=graph(plan(bundle,dims,fs,out))
c=Coordinator(g);r=Coordinator(g)
count=0
while c.ready():
    task=c.ready()[0];req=c.request(task)
    assert req==r.request(task)
    reference=worker(req)
    fast=worker(req,index_backend="array_persistent",memoize=True)
    assert fast==reference and verify_receipt(req,fast)
    assert worker(req,memoize=True)==reference
    if count==0:
        proc=subprocess.run([sys.executable,"-m","wsqit.task_worker_cli","--accelerated"],input=req,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=30,check=True)
        assert proc.stdout==reference and not proc.stderr
        reject(lambda:worker(req,index_backend="unknown"))
    c.admit(task,fast);r.admit(task,reference);count+=1
done=c.completion()
assert done==r.completion() and verify_completion(done)
assert json.loads(done)["result"]==json.loads(contract(bundle,dims,fs,out,c.obj["plan"]["selected"]["elimination_order"]))["result"]
print("interning, attribution isolation, bounded exact products, accelerated worker/CLI byte parity,",count,"verified graph tasks")

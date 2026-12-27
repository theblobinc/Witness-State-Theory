import json,time
from wsqit.sparse_clifford import ExactPauli
for n in [4,8,10,12]:
    t=time.perf_counter(); p=ExactPauli.zero(n).h(0)
    for i in range(1,n): p=p.cx(0,i)
    elapsed=time.perf_counter()-t
    assert p.expectation("X"*n)==1
    print(json.dumps({"qubits":n,"stored_coefficients":len(p.values),"full_coefficients":4**n,"seconds":elapsed}))

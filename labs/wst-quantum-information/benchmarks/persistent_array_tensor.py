"""End-to-end contraction timing including canonical wire and exact arithmetic."""
import time,statistics,json,socket
from verification.verify_persistent_array_tensor import fixture
from wsqit.sparse_functional_tensor import contract
def run():
    rows=[]
    for n in (2,4,8):
        args=fixture(n,constant=True)
        names=("python","array","array_persistent")
        expected=contract(*args)
        vals={k:[] for k in names}
        for rep in range(3):
            for j in range(3):
                k=names[(rep+j)%3];start=time.perf_counter_ns()
                actual=contract(*args,index_backend=k);elapsed=(time.perf_counter_ns()-start)/1e6
                assert actual==expected;vals[k].append(elapsed)
        rows.append({"extent":n,"factors":3,"input_slots":3*n*n,"median_ms":{k:round(statistics.median(v),3) for k,v in vals.items()}})
    return {"host":socket.gethostname(),"repeats":3,"fixture":"constant exact chain; two eliminated axes","results":rows}
if __name__=="__main__":print(json.dumps(run(),sort_keys=True))

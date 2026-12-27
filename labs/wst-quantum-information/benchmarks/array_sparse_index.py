"""Compare prepared array support with tuple API and reference hash join."""
import time,statistics,json,platform,socket
import numpy as np
from benchmarks.sparse_index_backends import fixture,reference
from wsqit.numpy_sparse_index import match as tuple_match
from wsqit.array_sparse_index import IndexRows,match
def run():
    rows=[]
    for n,w,k,alphabet in [(128,4,2,64),(512,8,2,64),(2048,8,4,64),(4096,16,8,64),(4096,16,16,64),(512,8,2,8),(1024,8,2,8)]:
        a,b,li,ri=fixture(n,w,k,alphabet=alphabet)
        ax=tuple("a"+str(i) for i in range(w));bx=tuple(ax[li[ri.index(i)]] if i in ri else "b"+str(i) for i in range(w))
        start=time.perf_counter_ns();l=IndexRows(ax,a);r=IndexRows(bx,b);build=(time.perf_counter_ns()-start)/1e6
        expected=reference(a,b,li,ri)
        assert match(l,r).tolist()==[list(p) for p in expected]
        fs=(lambda:reference(a,b,li,ri),lambda:tuple_match(a,b,li,ri),lambda:match(l,r))
        times=[[],[],[]]
        for rep in range(7):
            for i in ((rep+j)%3 for j in range(3)):
                start=time.perf_counter_ns();fs[i]();times[i].append((time.perf_counter_ns()-start)/1e6)
        rows.append(dict(rows=n,width=w,common=k,alphabet=alphabet,pairs=len(expected),build_ms=round(build,4),python_ms=round(statistics.median(times[0]),4),tuple_numpy_ms=round(statistics.median(times[1]),4),prepared_array_ms=round(statistics.median(times[2]),4)))
    return dict(host=socket.gethostname(),numpy=np.__version__,python=platform.python_version(),repeats=7,results=rows)
if __name__=="__main__":print(json.dumps(run(),sort_keys=True))

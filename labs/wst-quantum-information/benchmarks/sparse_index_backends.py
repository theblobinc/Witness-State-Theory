"""Bounded reproducible structural-index benchmark (no symbolic timing claim)."""
import random,time,statistics,json,platform,socket
from collections import defaultdict
import numpy as np
from wsqit.numpy_sparse_index import match
def reference(a,b,li,ri):
    idx=defaultdict(list)
    for j,r in enumerate(b):idx[tuple(r[k] for k in ri)].append(j)
    return [(i,j) for i,r in enumerate(a) for j in idx.get(tuple(r[k] for k in li),())]
def fixture(n,width,common,seed=713,alphabet=64):
    rng=random.Random(seed)
    def rows():
        out=set()
        while len(out)<n:out.add(tuple(rng.randrange(1,alphabet+1) for _ in range(width)))
        return tuple(sorted(out))
    a=rows();b=rows();li=tuple(range(common));ri=li[::-1]
    return a,b,li,ri
def run():
    results=[]
    for n,width,common,alphabet in [(16,4,2,64),(128,4,2,64),(512,8,2,64),(2048,8,4,64),(4096,8,4,64),(4096,16,8,64),(4096,16,16,64),(512,16,16,64),(512,8,2,8),(1024,8,2,8),(2048,8,2,16),(4096,8,2,32)]:
        a,b,li,ri=fixture(n,width,common,alphabet=alphabet)
        expected=reference(a,b,li,ri)
        assert match(a,b,li,ri).tolist()==[list(x) for x in expected]
        measurements=[[],[]]
        for rep in range(7):
            for k in (range(2) if rep%2==0 else (1,0)):
                start=time.perf_counter_ns()
                if k==0:reference(a,b,li,ri)
                else:match(a,b,li,ri)
                measurements[k].append(time.perf_counter_ns()-start)
        p,q=map(statistics.median,measurements)
        results.append(dict(rows=n,width=width,common=common,alphabet=alphabet,pairs=len(expected),python_ms=round(p/1e6,4),numpy_ms=round(q/1e6,4),ratio=round(p/q,3)))
    return dict(host=socket.gethostname(),python=platform.python_version(),numpy=np.__version__,repeats=7,seed=713,results=results)
if __name__=="__main__":print(json.dumps(run(),sort_keys=True))

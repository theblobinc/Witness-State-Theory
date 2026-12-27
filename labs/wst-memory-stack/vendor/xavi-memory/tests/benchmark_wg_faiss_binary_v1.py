# SPDX-License-Identifier: MIT OR Apache-2.0
"""Synthetic qualification of binary candidate shortlist; no admission authority."""
import json,time
import numpy as np
import faiss
def norm(a):
    return np.ascontiguousarray(a/np.linalg.norm(a,axis=1,keepdims=True),dtype=np.float32)
def bench(mode,n=4096,d=128,nq=64,k=10):
    rng=np.random.default_rng(5721)
    if mode=="clustered":
        centers=norm(rng.normal(size=(64,d)).astype(np.float32))
        x=norm(centers[rng.integers(64,size=n)]+0.12*rng.normal(size=(n,d)))
        q=norm(centers[rng.integers(64,size=nq)]+0.12*rng.normal(size=(nq,d)))
    else:
        x=norm(rng.normal(size=(n,d)))
        q=norm(rng.normal(size=(nq,d)))
    exact=faiss.IndexFlatIP(d);exact.add(x)
    t=time.perf_counter_ns();_,truth=exact.search(q,k);exact_ms=(time.perf_counter_ns()-t)/1e6
    result=[]
    for bits in (128,512):
        # Compare native sign projection with a seeded hyperplane extension.
        if bits==d:a,b=x,q
        else:
            p=rng.choice(np.array([-1,1],dtype=np.float32),size=(d,bits))
            a,b=x@p,q@p
        a=np.ascontiguousarray(np.packbits(a>=0,axis=1,bitorder="big"))
        b=np.ascontiguousarray(np.packbits(b>=0,axis=1,bitorder="big"))
        ix=faiss.IndexBinaryFlat(bits);ix.add(a)
        for shortlist in (64,256,1024,n):
            t=time.perf_counter_ns()
            _,ids=ix.search(b,shortlist)
            candidates=[]
            for i,row in enumerate(ids):
                assert len(set(row))==shortlist and np.all(row>=0) and np.all(row<n)
                scores=x[row]@q[i]
                ranks=np.lexsort((row,-scores))[:k]
                candidates.append(row[ranks])
            ms=(time.perf_counter_ns()-t)/1e6
            recall=sum(len(set(a)&set(b)) for a,b in zip(truth,candidates))/(nq*k)
            assert 0<=recall<=1
            if shortlist==n:assert recall==1.0
            result.append(dict(bits=bits,shortlist=shortlist,recall_at_10=recall,retrieval_ms=ms,qualified=recall>=0.99))
    return dict(mode=mode,entries=n,dimension=d,queries=nq,k=k,exact_ms=exact_ms,rows=result)
if __name__=="__main__":
    faiss.omp_set_num_threads(1)
    print(json.dumps(dict(schema="wg-faiss-binary-benchmark/v1",faiss=faiss.__version__,synthetic=True,results=[bench("clustered"),bench("unstructured")],memory_admission=False,production_authority=False),sort_keys=True))

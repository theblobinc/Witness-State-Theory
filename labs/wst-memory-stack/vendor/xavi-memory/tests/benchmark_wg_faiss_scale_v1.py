# SPDX-License-Identifier: MIT OR Apache-2.0
"""Bounded synthetic retrieval benchmark; never authorizes index admission."""
import json,time,gc
import numpy as np
import faiss
def norm(a):
    return np.ascontiguousarray(a/np.linalg.norm(a,axis=1,keepdims=True),dtype=np.float32)
def ms():return time.perf_counter_ns()/1e6
def corpus(n,d,mode):
    rng=np.random.default_rng(6301+n)
    if mode=="clustered":
        c=norm(np.random.default_rng(98432).standard_normal((128,d),dtype=np.float32))
        a=norm(c[rng.integers(128,size=n)]+np.float32(.15)*rng.standard_normal((n,d),dtype=np.float32))
        q=norm(c[rng.integers(128,size=128)]+np.float32(.15)*rng.standard_normal((128,d),dtype=np.float32))
    else:
        a=norm(rng.standard_normal((n,d),dtype=np.float32));q=norm(rng.standard_normal((128,d),dtype=np.float32))
    return a,q
def query(ix,q,x,truth,k,shortlist):
    ix.search(q[:8],shortlist)
    timings=[];recall=0
    for _ in range(3):
        start=ms();_,ids=ix.search(q,shortlist)
        if np.any(ids<0):raise ValueError("incomplete shortlist")
        if shortlist>k:
            # Chunked batch reranking, not Python per-candidate loops.
            out=[]
            for i in range(0,len(q),16):
                jj=ids[i:i+16];scores=np.einsum("qkd,qd->qk",x[jj],q[i:i+16],optimize=True)
                rank=np.argsort(-scores,axis=1,kind="stable")[:,:k]
                out.append(np.take_along_axis(jj,rank,axis=1))
            ids=np.concatenate(out)
        timings.append(ms()-start)
        recall=sum(len(set(a)&set(b)) for a,b in zip(truth,ids))/(len(q)*k)
    return {"median_batch_ms":round(float(np.median(timings)),3),"recall_at_10":round(recall,6),"queries":len(q),"shortlist":shortlist}
def build(factory,x,train=None):
    t=ms();ix=factory()
    if not ix.is_trained:ix.train(train)
    ix.add(x)
    return ix,round(ms()-t,3),int(faiss.serialize_index(ix).nbytes)
def run(n,mode,d=128,k=10):
    x,q=corpus(n,d,mode)
    exact,build_ms,size=build(lambda:faiss.IndexFlatIP(d),x)
    _,truth=exact.search(q,k)
    base=query(exact,q,x,truth,k,k)
    result=[dict(engine="flat",build_ms=build_ms,index_bytes=size,**base)]
    del exact;gc.collect()
    h,t,z=build(lambda:faiss.IndexHNSWFlat(d,24,faiss.METRIC_INNER_PRODUCT),x)
    for ef in (32,128,256):
        h.hnsw.efSearch=ef
        result.append(dict(engine="hnsw",ef_search=ef,build_ms=t,index_bytes=z,**query(h,q,x,truth,k,k)))
    del h;gc.collect()
    # Independent training set, no heldout query leakage.
    train,_=corpus(20000,d,mode)
    p,t,z=build(lambda:faiss.IndexIVFPQ(faiss.IndexFlatIP(d),d,128,16,8,faiss.METRIC_INNER_PRODUCT),x,train)
    for probe in (8,32):
        p.nprobe=probe
        result.append(dict(engine="ivfpq-rerank",nprobe=probe,build_ms=t,index_bytes=z,full_vector_bytes=x.nbytes,**query(p,q,x,truth,k,64)))
    del p;gc.collect()
    iv,t,z=build(lambda:faiss.IndexIVFFlat(faiss.IndexFlatIP(d),d,128,faiss.METRIC_INNER_PRODUCT),x,train)
    for probe in (8,32,64):
        iv.nprobe=probe
        result.append(dict(engine="ivfflat",nprobe=probe,build_ms=t,index_bytes=z,**query(iv,q,x,truth,k,k)))
    del iv,train;gc.collect()
    for r in result:
        r["provisional_speed_recall_pass"]=r["recall_at_10"]>=.99 and r["median_batch_ms"]<base["median_batch_ms"]
    return {"mode":mode,"entries":n,"dimension":d,"results":result}
if __name__=="__main__":
    import sys
    faiss.omp_set_num_threads(1)
    n=int(sys.argv[1]) if len(sys.argv)>1 else 16384
    mode=sys.argv[2] if len(sys.argv)>2 else "clustered"
    assert n in (16384,65536) and mode in ("clustered","unstructured")
    print(json.dumps({"schema":"wg-faiss-scale-benchmark/v1","synthetic":True,"faiss":faiss.__version__,"production_authority":False,"result":run(n,mode)},sort_keys=True))

# SPDX-License-Identifier: MIT OR Apache-2.0
"""Real operational summary retrieval pilot. No semantic truth or admission."""
import hashlib,json,os,time,stat,tempfile
from pathlib import Path
import numpy as np
import faiss
PIN="shake256-512:e76e01cf9479f923de20aeb3442d8c2c05aca7e490fd95ee47d5411b99184960de41daaa2736b306a0a7ca6651bb442311fac207dafd5f47e373ae7f6fcd519c"
def canon(x):return json.dumps(x,sort_keys=True,separators=(",",":"),ensure_ascii=False,allow_nan=False).encode()
def ref(x):return "shake256-512:"+hashlib.shake_256(b"XAVI/WG-FAISS/SIEM-EVALUATION/v1\0"+canon(x)).hexdigest(64)
def read(p):
    fd=os.open(p,os.O_RDONLY|os.O_NOFOLLOW)
    with os.fdopen(fd,"rb") as f:
        s=os.fstat(f.fileno())
        if not stat.S_ISREG(s.st_mode) or s.st_size>2_000_000:raise ValueError("file")
        return json.load(f)
def norm(a):
    a=np.asarray(a,dtype=np.float32);n=np.linalg.norm(a,axis=1,keepdims=True)
    if np.any(n<=0) or not np.all(np.isfinite(n)):raise ValueError("vector")
    return np.ascontiguousarray(a/n)
def bench(c):
    body={k:v for k,v in c.items() if k!="corpus_ref"}
    if c["corpus_ref"]!=PIN or ref(body)!=PIN or c["schema"]!="wg-faiss-siem-eval-corpus/v1" or c["split"]!=152 or c["production_authority"] is not False or c["independent_signature"] is not False:raise ValueError("corpus")
    rows=c["rows"];split=c["split"]
    if len(rows)!=304 or len({r["receipt_ref"] for r in rows})!=304 or any(a["end"]!=b["start"] for a,b in zip(rows,rows[1:])):raise ValueError("lineage")
    x=norm([r["vector"] for r in rows[:split]]);q=norm([r["vector"] for r in rows[split:]])
    if x.shape!=(152,256) or q.shape!=(152,256):raise ValueError("dimension")
    k=10;scores=q.astype(np.float64)@x.astype(np.float64).T
    truth=np.argsort(-scores,axis=1,kind="stable")[:,:k]
    threshold=np.take_along_axis(scores,truth,axis=1)[:,-1,None]
    def accuracy(ids):
        if ids.shape!=truth.shape or np.any(ids<0) or np.any(ids>=len(x)) or any(len(set(r))!=k for r in ids):raise ValueError("candidate_ids")
        strict=sum(len(set(a)&set(b)) for a,b in zip(truth,ids))/(len(q)*k)
        matched=np.take_along_axis(scores,ids,axis=1)
        tie=np.mean(matched>=threshold-1e-6)
        regret=np.maximum(0,np.take_along_axis(scores,truth,axis=1).sum(axis=1)-matched.sum(axis=1)).mean()/k
        return dict(identity_recall_ppm=round(strict*1e6),tie_aware_recall_ppm=round(float(tie)*1e6),mean_score_regret_ppb=round(float(regret)*1e9))
    def timeit(fn):
        fn();t=[];ids=None
        for _ in range(7):
            a=time.perf_counter_ns();ids=fn();t.append(time.perf_counter_ns()-a)
        return dict(median_batch_us=round(float(np.median(t))/1000),**accuracy(ids))
    flat=faiss.IndexFlatIP(256);flat.add(x)
    base=timeit(lambda:flat.search(q,k)[1])
    out=[dict(engine="flat",**base)]
    for bits in (256,512):
        if bits==256:a,b=x,q
        else:
            p=np.random.default_rng(1703).choice(np.array([-1,1],np.float32),size=(256,bits));a,b=x@p,q@p
        aa=np.ascontiguousarray(np.packbits(a>=0,axis=1));bb=np.ascontiguousarray(np.packbits(b>=0,axis=1))
        ix=faiss.IndexBinaryFlat(bits);ix.add(aa)
        for shortlist in (32,64,128):
            def run():
                _,ids=ix.search(bb,shortlist)
                s=np.einsum("qkd,qd->qk",x[ids],q)
                rank=np.argsort(-s,axis=1,kind="stable")[:,:k]
                return np.take_along_axis(ids,rank,axis=1)
            out.append(dict(engine="binary-rerank",bits=bits,shortlist=shortlist,**timeit(run)))
    h=faiss.IndexHNSWFlat(256,16,faiss.METRIC_INNER_PRODUCT);h.add(x)
    for ef in (32,64):
        h.hnsw.efSearch=ef
        out.append(dict(engine="hnsw",ef_search=ef,**timeit(lambda:h.search(q,k)[1])))
    for r in out:r["provisional_speed_recall_pass"]=r["tie_aware_recall_ppm"]>=990000 and r["median_batch_us"]<base["median_batch_us"] and r["engine"]!="flat"
    return dict(schema="wg-faiss-siem-pilot/v1",corpus_ref=PIN,faiss=faiss.__version__,events=sum(r["events"] for r in rows),index_windows=split,query_windows=len(rows)-split,dimension=256,results=out,synthetic=False,independent_signature=False,semantic_relevance_verified=False,training_overlap_unknown=True,production_authority=False,observed_ms=int(time.time()*1000))
def main():
    os.umask(0o077);faiss.omp_set_num_threads(1)
    body=bench(read(Path("/corpus/corpus.json")));r=dict(body,evaluation_ref=ref(body))
    out=Path("/evaluation")/("siem-pilot-"+r["evaluation_ref"].split(":")[1]+".json")
    fd,tmp=tempfile.mkstemp(prefix=".siem-pilot-",dir=out.parent)
    try:
        with os.fdopen(fd,"wb") as f:f.write(canon(r));f.flush();os.fsync(f.fileno())
        os.link(tmp,out)
        d=os.open(out.parent,os.O_RDONLY|os.O_DIRECTORY)
        try:os.fsync(d)
        finally:os.close(d)
    finally:os.unlink(tmp)
    print(json.dumps(r,sort_keys=True))
if __name__=="__main__":main()

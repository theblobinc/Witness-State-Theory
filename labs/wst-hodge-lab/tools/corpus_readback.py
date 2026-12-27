#!/usr/bin/env python3
"""Read-only corpus verification using the existing WCAS refresh and query interface."""
import pathlib,os,json,hashlib,subprocess,sys,time,fcntl
from datetime import datetime,timezone
ROOT=pathlib.Path(__file__).resolve().parents[1]
W=ROOT.parents[1]
I=W/"corpus/corpus-index";S=I/"store";A=W/"labs/wst-arithmetic-synthesis-lab"
R=ROOT/"results"/"corpus-readback-latest.json"
def sha(b):return hashlib.sha256(b).hexdigest()
def atomic(d):
    t=R.with_name("."+R.name+"."+str(os.getpid())+".tmp");t.write_text(json.dumps(d,indent=2)+"\n");os.replace(t,R)
def stamp():
    return {n:[(p:=S/n).stat().st_ino,p.stat().st_size,p.stat().st_mtime_ns] for n in ("chunks_meta.jsonl","vectors_sketch.npy","vectors_neural.npy","neural_mask.npy")}
def verify():
    with (ROOT/"results"/"corpus-readback.lock").open("a") as l:
        fcntl.flock(l,fcntl.LOCK_EX|fcntl.LOCK_NB)
        docs=sorted((A/"recursive-state/crosslab-evidence").glob("hodge-research-*.md"))
        src={str(p.resolve()):sha(p.read_bytes()) for p in docs}
        report={"schema":"wst-hodge-corpus-readback/v1","index":str(I),"source_documents":src,"timestamp":datetime.now(timezone.utc).isoformat(),"scope":"retrieval only; not proof or production authority"}
        def pending(reason):
            report.update(status="pending",reason=reason);atomic(report);print("CORPUS_PENDING",reason,flush=True)
        if not src:return pending("no published Hodge evidence")
        lock=S/".cycle.lock"
        if lock.exists():return pending("existing corpus owner lock; readback deferred")
        snap=stamp()
        if R.exists():
            prior=json.loads(R.read_text())
            if prior.get("status")=="passed" and prior.get("source_documents")==src and prior.get("index_snapshot")==snap:
                print("CORPUS_CACHE_PASSED",flush=True);return
        hits=[];rows=0
        with (S/"chunks_meta.jsonl").open() as f:
            for line in f:
                if not line.strip():continue
                rows+=1
                if "hodge-research-" not in line:continue
                m=json.loads(line);path=m.get("source_path","")
                if m.get("corpus")!="wcas-crosslab" or not path:continue
                if str(pathlib.Path(path).resolve()) not in src:continue
                assert m.get("kind")=="first-party-crosslab-bounded-evidence"
                assert sha(m["text"].strip().encode())==m["chunk_id"]
                hits.append(m)
        if lock.exists() or stamp()!=snap:return pending("index generation changed during scan")
        report["visible_documents"]=sorted({str(pathlib.Path(m["source_path"]).resolve()) for m in hits})
        report["metadata_matches"]=len(hits)
        if set(report["visible_documents"])!=set(src):
            return pending("not all published Hodge evidence is indexed; existing motif refresh owns ingestion")
        import numpy as np
        shapes={n:list(np.load(S/n,mmap_mode="r").shape) for n in ("vectors_sketch.npy","vectors_neural.npy","neural_mask.npy")}
        assert all(v[0]==rows for v in shapes.values()), ("index metadata/vector row mismatch",rows,shapes)
        # Exact indexed chunk is a positive control for native retrieval, not evidence of novel semantic ranking.
        target=hits[0]
        q=target["text"].strip()
        assert len(q.encode())<100000
        r=subprocess.run([sys.executable,str(I/"query_index.py"),q,"--space","sketch","--corpus","wcas-crosslab","--k","15","--json"],cwd=I,capture_output=True,text=True,timeout=90,env=dict(os.environ,OPENBLAS_NUM_THREADS="1",OMP_NUM_THREADS="1"))
        if r.returncode:raise RuntimeError(r.stderr[-1200:])
        raw=[json.loads(l) for l in r.stdout.splitlines() if l.strip().startswith("{")];out=json.dumps(raw)
        assert any(x.get("chunk_id") and target["chunk_id"].startswith(x["chunk_id"]) and x.get("source_path")==target["source_path"] for x in raw), "native query did not return exact positive control"
        if lock.exists() or stamp()!=snap:return pending("index generation changed during native query")
        report.update(status="passed",index_snapshot=snap,rows=rows,vector_shapes=shapes,
                      query_mode="native sketch exact positive control",retrieved_chunk_id=target["chunk_id"],
                      retrieved_source_path=target["source_path"],query_result_sha256=sha(out.encode()),query_text_sha256=sha(q.encode()))
        atomic(report);print("CORPUS_READBACK_PASSED",json.dumps({k:report[k] for k in ("metadata_matches","retrieved_chunk_id","retrieved_source_path","rows")}),flush=True)
if __name__=="__main__":verify()

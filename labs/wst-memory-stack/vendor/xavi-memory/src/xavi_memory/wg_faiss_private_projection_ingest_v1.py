# SPDX-License-Identifier: MIT
"""Import existing private transcript feature pages into isolated NFS candidates.

No raw text, model training, snapshot signing, or production admission. Legacy
exporter checksums prove page integrity, not independent source authenticity.
"""
from __future__ import annotations
import hashlib,json,math,re
from pathlib import Path
import numpy as np
from .wg_faiss_v1 import commitment,_canon,ref_ok
from .wg_faiss_content_store_v1 import _private_dir,_read,_publish
HEX=re.compile(r"[a-f0-9]{64}\Z")
PAGE_SCHEMA="private-postgres-text-projection-page/v1"
def _legacy_sha(x):
    return hashlib.sha256(json.dumps(x,sort_keys=True,separators=(",",":"),ensure_ascii=False,allow_nan=False).encode()).hexdigest()
def ingest(source,destination):
    source=Path(source);destination=Path(destination);_private_dir(source);_private_dir(destination)
    files=sorted(source.glob("text-page-*.json"))
    if not 1<=len(files)<=128:raise ValueError("page_budget")
    groups={"development":{},"heldout":{}}
    events={};seen={};page_refs=[];empty=0
    for p in files:
        raw=_read(p);a=json.loads(raw);h=p.stem.removeprefix("text-page-")
        if not HEX.fullmatch(h) or set(a)!={"schema","samples_sha256","samples","production_authority"} or a["schema"]!=PAGE_SCHEMA or a["production_authority"] is not False or a["samples_sha256"]!=h or _legacy_sha(a["samples"])!=h:raise ValueError("source_page_integrity")
        if not isinstance(a["samples"],list) or len(a["samples"])>512:raise ValueError("sample_budget")
        page_refs.append(h)
        for r in a["samples"]:
            if set(r)!={"chunk","chunk_digest","event_digest","field","reserved","vector"} or not ref_ok(r["event_digest"]) or r["field"] not in ("conversation","response_text") or type(r["chunk"]) is not int or not 1<=r["chunk"]<=128 or not isinstance(r["chunk_digest"],str) or not HEX.fullmatch(r["chunk_digest"]) or type(r["reserved"]) is not bool:raise ValueError("source_sample")
            vec=r["vector"]
            if not isinstance(vec,list) or len(vec)!=256 or any(type(x) not in (int,float) or not math.isfinite(x) or abs(x)>1.000001 for x in vec):raise ValueError("source_vector")
            norm=math.sqrt(sum(x*x for x in vec))
            if not (norm<1e-12 or abs(norm-1)<1e-6):raise ValueError("source_norm")
            split="heldout" if r["reserved"] else "development"
            event=r["event_digest"]
            if event in events and events[event]!=split:raise ValueError("event_split_conflict")
            events[event]=split
            identity=dict(event_digest=event,field=r["field"],chunk=r["chunk"])
            key=commitment("PRIVATE-PROJECTION-CHUNK",_canon(identity))
            value=dict(identity,chunk_digest=r["chunk_digest"],vector_f32le=np.asarray(vec,dtype="<f4").tobytes().hex(),split=split)
            vref=commitment("PRIVATE-PROJECTION-RECORD",_canon(value))
            if key in seen:
                if seen[key]!=vref:raise ValueError("source_chunk_conflict")
                continue
            seen[key]=vref
            if norm<1e-12:empty+=1;continue
            groups[split][key]=dict(value,record_ref=vref)
    refs={};counts={}
    for split,rows in groups.items():
        directory=destination/split;directory.mkdir(mode=0o700,exist_ok=True);_private_dir(directory)
        # Each record and manifest is independently immutable and content addressed.
        for r in rows.values():_publish(directory/(r["record_ref"].split(":")[1]+".json"),_canon(r))
        body=dict(schema="xavi-memory/wg-faiss-private-projection-batch/v1",namespace="owner-private-transcript-features",split=split,
                  source_schema=PAGE_SCHEMA,source_page_sha256=page_refs,record_refs=sorted(r["record_ref"] for r in rows.values()),
                  projection_revision_verified=False,independent_source_custody_verified=False,raw_payload_exported=False,training_admission=False,production_authority=False)
        ref=commitment("PRIVATE-PROJECTION-BATCH",_canon(body))
        _publish(directory/("batch-"+ref.split(":")[1]+".json"),_canon(dict(body,batch_ref=ref)))
        refs[split]=ref;counts[split]=len(rows)
    return dict(schema="xavi-memory/wg-faiss-private-projection-ingest/v1",source_pages=len(files),counts=counts,batch_refs=refs,
                unique_event_count=len(events),empty_vectors_withheld=empty,raw_payload_exported=False,training_admission=False,production_authority=False)
def load_batch(destination,split,ref):
    if split not in ("development","heldout") or not ref_ok(ref):raise ValueError("batch_scope")
    p=Path(destination)/split;_private_dir(p)
    b=json.loads(_read(p/("batch-"+ref.split(":")[1]+".json")))
    if b.pop("batch_ref")!=ref or b["split"]!=split or commitment("PRIVATE-PROJECTION-BATCH",_canon(b))!=ref:raise ValueError("batch_integrity")
    out=[]
    for rr in b["record_refs"]:
        if not ref_ok(rr):raise ValueError("record_ref")
        r=json.loads(_read(p/(rr.split(":")[1]+".json")))
        if r.pop("record_ref")!=rr or r["split"]!=split or commitment("PRIVATE-PROJECTION-RECORD",_canon(r))!=rr:raise ValueError("record_integrity")
        v=np.frombuffer(bytes.fromhex(r["vector_f32le"]),dtype="<f4")
        if v.shape!=(256,) or not np.isfinite(v).all() or not np.linalg.norm(v)>0:raise ValueError("readback_vector")
        out.append((rr,v.copy()))
    return out

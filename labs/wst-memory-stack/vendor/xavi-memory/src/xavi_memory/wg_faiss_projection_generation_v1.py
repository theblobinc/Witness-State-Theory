# SPDX-License-Identifier: MIT
"""Immutable cumulative private projection generations.

A generation commits both partitions atomically through one manifest. It is a
candidate ledger, not an authenticated latest-head service. The caller must
supply the previous accepted reference from a trusted external authority.
"""
from __future__ import annotations
import json
from pathlib import Path
from .wg_faiss_v1 import commitment,_canon,ref_ok
from .wg_faiss_content_store_v1 import _private_dir,_read,_publish
from .wg_faiss_private_projection_ingest_v1 import load_batch

SPLITS=("development","heldout")
SCHEMA="xavi-memory/wg-faiss-private-projection-generation/v1"
def _batch(root,split,ref):
    if not ref_ok(ref):raise ValueError("batch_ref")
    p=root/split
    b=json.loads(_read(p/("batch-"+ref.split(":")[1]+".json")))
    body={k:v for k,v in b.items() if k!="batch_ref"}
    if b.get("batch_ref")!=ref or commitment("PRIVATE-PROJECTION-BATCH",_canon(body))!=ref or b.get("split")!=split or b.get("namespace")!="owner-private-transcript-features":raise ValueError("batch_scope")
    if b.get("training_admission") is not False or b.get("production_authority") is not False:raise ValueError("batch_authority")
    refs=b["record_refs"]
    if not isinstance(refs,list) or len(refs)>65536 or len(set(refs))!=len(refs):raise ValueError("record_budget")
    # Single-read validation binds the identity and vector to the same record
    # bytes. Avoid duplicate NFS reads and inconsistent readback under mutation.
    import math,re,struct
    hex64=re.compile(r"[0-9a-f]{64}\Z")
    _private_dir(p)
    records={}
    for rr in refs:
        if not ref_ok(rr):raise ValueError("record_ref")
        r=json.loads(_read(p/(rr.split(":")[1]+".json")))
        if set(r)!={"event_digest","field","chunk","chunk_digest","vector_f32le","split","record_ref"} or r["record_ref"]!=rr or r["split"]!=split:raise ValueError("record_scope")
        rb={k:v for k,v in r.items() if k!="record_ref"}
        if commitment("PRIVATE-PROJECTION-RECORD",_canon(rb))!=rr:raise ValueError("record_integrity")
        event=r["event_digest"]
        if not ref_ok(event) or r["field"] not in ("conversation","response_text") or type(r["chunk"]) is not int or not 1<=r["chunk"]<=128 or not isinstance(r["chunk_digest"],str) or not hex64.fullmatch(r["chunk_digest"]):raise ValueError("record_identity")
        v=r["vector_f32le"]
        if not isinstance(v,str) or len(v)!=2048 or any(c not in "0123456789abcdef" for c in v):raise ValueError("vector_encoding")
        a=struct.unpack("<256f",bytes.fromhex(v))
        if not all(math.isfinite(x) for x in a) or not math.isclose(math.hypot(*a),1.0,abs_tol=2e-6):raise ValueError("vector_norm")
        key=commitment("PRIVATE-PROJECTION-CHUNK",_canon({k:r[k] for k in ("event_digest","field","chunk")}))
        if key in records:raise ValueError("duplicate_chunk")
        records[key]=(rr,event,split)
    pages=b["source_page_sha256"]
    if not isinstance(pages,list) or not 1<=len(pages)<=128 or any(not isinstance(x,str) or not hex64.fullmatch(x) for x in pages) or len(set(pages))!=len(pages):raise ValueError("source_pages")
    return records,set(pages)
def _state(root,refs):
    if not isinstance(refs,dict) or set(refs)!=set(SPLITS):raise ValueError("both_partitions_required")
    records={};events={};pages=None;counts={}
    for split in SPLITS:
        r,p=_batch(root,split,refs[split]);counts[split]=len(r)
        if pages is not None and p!=pages:raise ValueError("partition_source_mismatch")
        pages=p
        for key,value in r.items():
            rr,event,part=value
            if key in records or (event in events and events[event]!=part):raise ValueError("cross_partition_identity")
            records[key]=value;events[event]=part
    return records,events,pages,counts
def read_generation(directory,ref):
    if not ref_ok(ref):raise ValueError("generation_ref")
    d=Path(directory);_private_dir(d)
    a=json.loads(_read(d/(ref.split(":")[1]+".json")))
    body={k:v for k,v in a.items() if k!="generation_ref"}
    if a.get("schema")!=SCHEMA or a.get("generation_ref")!=ref or commitment("PRIVATE-PROJECTION-GENERATION",_canon(body))!=ref:raise ValueError("generation_integrity")
    return a
def publish_generation(root,directory,batch_refs,*,previous_ref=None):
    root=Path(root);directory=Path(directory);_private_dir(root);_private_dir(directory)
    records,events,pages,counts=_state(root,batch_refs)
    sequence=1;added=len(records)
    if previous_ref is not None:
        previous=read_generation(directory,previous_ref)
        old,old_events,old_pages,old_counts=_state(root,previous["batch_refs"])
        if previous["counts"]!=old_counts or previous["event_count"]!=len(old_events) or previous["source_page_count"]!=len(old_pages):raise ValueError("previous_readback")
        if not old_pages<=pages:raise ValueError("source_page_regression")
        if any(records.get(k)!=v for k,v in old.items()):raise ValueError("prior_chunk_missing_or_changed")
        if any(events.get(k)!=v for k,v in old_events.items()):raise ValueError("prior_event_split_changed")
        if previous["batch_refs"]==batch_refs:return previous
        sequence=previous["sequence"]+1;added=len(records)-len(old)
    body=dict(schema=SCHEMA,namespace="owner-private-transcript-features",sequence=sequence,
              predecessor_ref=previous_ref,batch_refs=dict(batch_refs),counts=counts,
              event_count=len(events),source_page_count=len(pages),new_record_count=added,
              source_custody_verified=False,external_head_authenticated=False,
              training_admission=False,production_authority=False)
    ref=commitment("PRIVATE-PROJECTION-GENERATION",_canon(body))
    a=dict(body,generation_ref=ref);_publish(directory/(ref.split(":")[1]+".json"),_canon(a))
    return a

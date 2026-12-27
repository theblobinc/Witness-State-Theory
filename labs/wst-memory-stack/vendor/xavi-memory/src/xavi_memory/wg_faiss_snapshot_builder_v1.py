# SPDX-License-Identifier: MIT
"""Rebuildable WG-FAISS candidate snapshots from private canonical NFS graphs.

Projection is a deterministic signed feature-count sketch, not an embedding
model or a proof. It has no signing key, training admission, or head authority.
"""
from __future__ import annotations
import json,hashlib
from pathlib import Path
from . import faiss_candidate_index_v1 as features
from . import faiss_meta_graph_bridge_v1 as graph_bridge
from .wg_faiss_v1 import commitment,_canon,ref_ok,propose_snapshot
from .wg_faiss_content_store_v1 import _private_dir,_publish,_read
from .wg_faiss_native_readback_v1 import NATIVE_DOMAIN,index_row,_closure,_check,OCCURRENCE_TYPE,OBJECT_TYPE

MAX_GRAPHS=64
MAX_ROWS=1024
MAX_BODY_BYTES=32*1024*1024
def projection_ref(dimension):
    if type(dimension) is not int or not 32<=dimension<=1024:raise ValueError("projection_dimension")
    desc=dict(profile="wg-faiss/signed-feature-count/v1",dimension=dimension,
              feature_source_sha256=hashlib.sha256(Path(features.__file__).read_bytes()).hexdigest(),
              expansion_source_sha256=hashlib.sha256(Path(graph_bridge.__file__).read_bytes()).hexdigest(),
              builder_source_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
    return commitment("PROJECTION",_canon(desc))
def project(body,dimension):
    _,counts=features.project(body)
    v=[0]*dimension
    for feature,count in sorted(counts.items()):
        h=hashlib.shake_256(b"XAVI/WG-FAISS/FEATURE-COUNT/v1\0"+feature.encode()).digest(16)
        i=int.from_bytes(h[:8],"big")%dimension
        v[i]+=count if h[8]&1 else -count
    if not any(v):raise ValueError("empty_projection")
    return v

def build(store,graph_refs,*,dimension=256,policy_ref,sequence=1,predecessor_ref=None):
    if not isinstance(graph_refs,list) or not 1<=len(graph_refs)<=MAX_GRAPHS or not all(ref_ok(r) for r in graph_refs) or len(set(graph_refs))!=len(graph_refs):
        raise ValueError("graph_refs")
    if not ref_ok(policy_ref):raise ValueError("policy_ref")
    p=projection_ref(dimension)
    scope=dict(store.scope,projection_ref=p,domain=dict(NATIVE_DOMAIN),dimension=dimension,policy_ref=policy_ref)
    rows={};origins={};body_bytes=0;budget=[16384]
    for ref in sorted(graph_refs):
        manifest,contents=store.read_graph(ref)
        comp_id=manifest["composition_content_id"]
        cid,comp=_check(contents[comp_id],"duotronic_information_composition/v2")
        if cid!=comp_id or comp["information_content_id"]!=manifest["root_content_id"]:raise ValueError("composition_root")
        ids=comp["ordered_occurrence_ids"]
        if not isinstance(ids,list) or len(ids)>MAX_ROWS or len(set(ids))!=len(ids):raise ValueError("occurrence_budget")
        for oid in ids:
            o,ob=_check(contents[oid],OCCURRENCE_TYPE)
            if o!=oid or ob["information_content_id"]!=comp["information_content_id"]:raise ValueError("occurrence_root")
            mid=ob["meta_object_id"];_closure(contents.__getitem__,mid,ob,budget)
            origins.setdefault(oid,set()).add(ref)
            if oid in rows:continue
            if len(rows)>=MAX_ROWS:raise ValueError("row_budget")
            expanded=graph_bridge._expand(contents,mid,set(),1,[0])
            r=index_row(contents[mid],contents[oid],vector=project(expanded,dimension),perceived_witness_state="unverified",witness_refs=[])
            body_bytes+=len(r["raw_value"].encode())
            if body_bytes>MAX_BODY_BYTES:raise ValueError("body_budget")
            rows[oid]=r
    if not rows:raise ValueError("empty_snapshot")
    ordered=[rows[k] for k in sorted(rows)]
    proposal=propose_snapshot(scope,ordered,sequence=sequence,predecessor_ref=predecessor_ref)
    artifact=dict(schema="xavi-memory/wg-faiss-rebuild-plan/v1",scope=scope,content_scope_ref=store.scope_ref,
                  graph_refs=sorted(graph_refs),sequence=sequence,predecessor_ref=predecessor_ref,
                  snapshot_ref=proposal["snapshot_ref"],row_count=len(ordered),
                  occurrence_graph_refs=[dict(occurrence_id=k,graph_refs=sorted(origins[k])) for k in sorted(origins)],
                  signing_required=True,training_admission=False,production_authority=False)
    return dict(artifact,artifact_ref=commitment("REBUILD-PLAN",_canon(artifact))),ordered

def publish(directory,artifact):
    directory=Path(directory);_private_dir(directory)
    ref=artifact.get("artifact_ref")
    body={k:v for k,v in artifact.items() if k!="artifact_ref"}
    if not ref_ok(ref) or ref!=commitment("REBUILD-PLAN",_canon(body)):raise ValueError("artifact_integrity")
    _publish(directory/(ref.split(":")[1]+".json"),_canon(artifact))
    return ref

def restore(directory,ref,store):
    directory=Path(directory);_private_dir(directory)
    if not ref_ok(ref):raise ValueError("artifact_ref")
    a=json.loads(_read(directory/(ref.split(":")[1]+".json")))
    if a.get("artifact_ref")!=ref or a.get("content_scope_ref")!=store.scope_ref:raise ValueError("artifact_scope")
    s=a["scope"]
    rebuilt,rows=build(store,a["graph_refs"],dimension=s["dimension"],policy_ref=s["policy_ref"],sequence=a["sequence"],predecessor_ref=a["predecessor_ref"])
    if rebuilt!=a:raise ValueError("artifact_rebuild_mismatch")
    return rebuilt,rows

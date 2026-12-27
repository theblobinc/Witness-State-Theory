# SPDX-License-Identifier: MIT OR Apache-2.0
"""Recursive WG Memory meta-object projection into FAISS candidate retrieval.

The trusted caller supplies an access-controlled graph partition. Validate
existing semantic content commitments before dereferencing children. This
index is derived, rebuildable, and never a witness/signature verifier.
"""
from __future__ import annotations
from .crypto_primitives import semantic_content_id
from .faiss_candidate_index_v1 import CandidateIndex, candidate, digest
import json

SCHEMA="xavi-memory/faiss-meta-graph/v1"
META="duotronic_meta_object/v2"
MAX_CONTENTS=20000
MAX_EXPANDED_NODES=4096
MAX_EXPANDED_DEPTH=12

def _validated_graph(graph):
    if not isinstance(graph,dict) or graph.get("schema_version")!="wgrnn_meta_object_composition_observation/v3":
        raise ValueError("unsupported graph")
    rows=graph.get("contents")
    if not isinstance(rows,list) or not 1<=len(rows)<=MAX_CONTENTS:raise ValueError("graph budget")
    by_id={}
    for row in rows:
        if not isinstance(row,dict):raise ValueError("invalid content")
        cid=row.get("semantic_content_id");kind=row.get("content_type");body=row.get("body")
        if not isinstance(cid,str) or not isinstance(kind,str) or not isinstance(body,dict) or semantic_content_id(kind,body)!=cid:
            raise ValueError("content commitment mismatch")
        if cid in by_id:raise ValueError("duplicate content")
        by_id[cid]=row
    root=by_id.get(graph.get("root_content_id"))
    composition=by_id.get(graph.get("composition_content_id"))
    if not root or root["content_type"]!="wgrnn_information_object/v3" or not composition:
        raise ValueError("missing information composition")
    if composition["body"].get("information_content_id")!=root["semantic_content_id"]:
        raise ValueError("composition root mismatch")
    top=graph.get("top_level_meta_object_ids")
    if not isinstance(top,list) or len(top)>MAX_EXPANDED_NODES or len(set(top))!=len(top):
        raise ValueError("invalid top-level references")
    # Index only roots committed by composition occurrences; never trust a
    # detached list of object IDs supplied alongside the committed graph.
    committed=set()
    if composition["content_type"]!="duotronic_information_composition/v2":raise ValueError("invalid composition type")
    occurrences=composition["body"].get("ordered_occurrence_ids")
    if not isinstance(occurrences,list) or len(occurrences)>MAX_CONTENTS or any(not isinstance(x,str) for x in occurrences):raise ValueError("invalid composition occurrences")
    for oid in occurrences:
        o=by_id.get(oid)
        if not o or o["content_type"]!="duotronic_meta_object_occurrence/v2" or o["body"].get("information_content_id")!=root["semantic_content_id"]:raise ValueError("occurrence root mismatch")
        committed.add(o["body"].get("meta_object_id"))
    if set(top)!=committed:raise ValueError("uncommitted top-level reference")
    return by_id,top,root["semantic_content_id"],composition["semantic_content_id"]

def _expand(by_id,cid,trail,depth,budget):
    if depth>MAX_EXPANDED_DEPTH or cid in trail:raise ValueError("graph cycle or depth budget")
    budget[0]+=1
    if budget[0]>MAX_EXPANDED_NODES:raise ValueError("graph expansion budget")
    row=by_id.get(cid)
    if not row or row["content_type"]!=META:raise ValueError("missing meta-object commitment")
    body=row["body"];children=body.get("children")
    if not isinstance(children,list):raise ValueError("invalid child references")
    projected={k:v for k,v in body.items() if k!="children"}
    projected["children"]=[]
    for child in children:
        if not isinstance(child,dict) or not isinstance(child.get("role"),str) or type(child.get("ordinal")) is not int or not isinstance(child.get("meta_object_id"),str):
            raise ValueError("invalid child reference")
        # Preserve the exact historical ordinal in a named legacy field.
        # CandidateIndex adds separate one-origin traversal ordinals.
        projected["children"].append({"role":child["role"],"source_ordinal":child["ordinal"],
            "object":_expand(by_id,child["meta_object_id"],trail|{cid},depth+1,budget)})
    return projected

def graph_candidates(graph):
    rows,top,root,composition=_validated_graph(graph)
    budget=[0]
    return [{"source_id":cid,"information_content_id":root,"composition_content_id":composition,
             "projection":_expand(rows,cid,set(),1,budget)}
            for cid in top]

class MetaGraphIndex:
    """Single authorized partition, single writer; no live data mutation."""
    def __init__(self,partition,*,capacity=100000):
        self.index=CandidateIndex(partition,capacity=capacity)
        self.origins={}
    def add_graph(self,graph):
        rows=graph_candidates(graph)
        for row in rows:
            cid=row["source_id"]
            origin=(row["information_content_id"],row["composition_content_id"])
            existing=self.origins.get(cid)
            if existing is None:
                self.index.add(cid,row["projection"])
                self.origins[cid]={origin}
            else:existing.add(origin)
        return len(rows)
    def search(self,query_graph,*,k=10):
        queries=graph_candidates(query_graph)
        if len(queries)>64:raise ValueError("query object budget")
        out=[]
        for row in queries:
            hits=self.index.search(row["projection"],k=k)
            for hit in hits["candidates"]:
                origins=sorted(self.origins[hit["source_id"]])
                out.append({"query_object_ref":row["source_id"],**hit,
                    "source_occurrences":[{"information_content_id":a,"composition_content_id":b} for a,b in origins[:64]],
                    "source_occurrences_truncated":len(origins)>64,
                    "source_commitment_checked":True,"native_comparison_required":True})
        return {"schema":SCHEMA,"partition":self.index.partition,"candidates":out,
                "authority":"candidate_observation_only","training_admission":"NotAdmitted",
                "signature_verified":False,"extrapolation_authorized":False,"execution_authority":False}

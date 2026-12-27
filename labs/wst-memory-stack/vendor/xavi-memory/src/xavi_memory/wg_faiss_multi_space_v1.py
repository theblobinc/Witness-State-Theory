# SPDX-License-Identifier: MIT
"""Partition candidate indexes by committed representation space; no score
comparison across incompatible projections. Results are candidate evidence."""
from __future__ import annotations
import numpy as np
from .wg_representation_space_v1 import validate,comparable
class MultiSpaceIndex:
    def __init__(self,*,namespace,split,max_vector_bytes,max_spaces=32):
        if not isinstance(namespace,str) or not namespace or split not in ("development","heldout","operational"):raise ValueError("scope")
        if type(max_vector_bytes) is not int or max_vector_bytes<1 or type(max_spaces) is not int or not 1<=max_spaces<=256:raise ValueError("budget")
        self.namespace=namespace;self.split=split;self.max_vector_bytes=max_vector_bytes;self.max_spaces=max_spaces
        self.spaces={};self.vector_bytes=0
    def add(self,space,vector,*,object_ref,witness_ref):
        import faiss
        s=validate(space)
        if s["role"] not in ("embedding","structural","witness_feature") or s["dtype"]!="float32" or s["metric"]!="cosine":raise ValueError("unsupported_space")
        if not isinstance(object_ref,str) or not object_ref or not isinstance(witness_ref,str) or not witness_ref:raise ValueError("evidence_refs")
        d=s["dimension"];v=np.asarray(vector,dtype=np.float32)
        if v.shape!=(d,) or not np.isfinite(v).all():raise ValueError("vector_shape")
        n=float(np.linalg.norm(v.astype(np.float64)))
        if not n>0:raise ValueError("empty_vector")
        v=np.ascontiguousarray((v/n).reshape(1,d),dtype=np.float32)
        key=s["space_ref"]
        entry=self.spaces.get(key)
        if entry is not None:
            if not comparable(entry["space"],s):raise ValueError("space_mismatch")
            if object_ref in entry["ids"]:raise ValueError("duplicate_object")
        if self.vector_bytes+d*4>self.max_vector_bytes:raise ValueError("vector_budget")
        if entry is None:
            if len(self.spaces)>=self.max_spaces:raise ValueError("space_budget")
            entry=dict(space=dict(s),index=faiss.IndexFlatIP(d),records=[],ids=set());self.spaces[key]=entry
        entry["index"].add(v);entry["records"].append((object_ref,witness_ref));entry["ids"].add(object_ref)
        self.vector_bytes+=d*4
    def search(self,space,vector,*,k=10):
        s=validate(space);entry=self.spaces.get(s["space_ref"])
        if entry is None or not comparable(entry["space"],s):raise ValueError("unknown_space")
        if type(k) is not int or not 1<=k<=100:raise ValueError("k")
        v=np.asarray(vector,dtype=np.float32);d=s["dimension"]
        if v.shape!=(d,) or not np.isfinite(v).all():raise ValueError("vector_shape")
        n=float(np.linalg.norm(v.astype(np.float64)))
        if not n>0:raise ValueError("empty_vector")
        scores,ids=entry["index"].search(np.ascontiguousarray((v/n).reshape(1,d),dtype=np.float32),min(k,len(entry["records"])))
        return dict(namespace=self.namespace,split=self.split,space_ref=s["space_ref"],dimension=d,
            candidates=[dict(object_ref=entry["records"][i][0],witness_ref=entry["records"][i][1],score=float(score)) for i,score in zip(ids[0],scores[0]) if i>=0],
            source_custody_verified=False,semantic_truth_verified=False,production_authority=False)

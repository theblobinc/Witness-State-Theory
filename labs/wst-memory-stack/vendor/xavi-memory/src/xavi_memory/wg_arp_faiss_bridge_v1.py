# SPDX-License-Identifier: MIT
"""Bridge the shared WG-ARP envelope to typed, per-space FAISS candidates.
The common envelope and typed binding are committed together; neither a
witness reference nor a matching digest is independent witness validation.
A trusted caller must enforce ACLs, source custody and revocation.
"""
from __future__ import annotations
from copy import deepcopy
import numpy as np
from .wg_adaptive_representation_v1 import RepresentationProfile,candidate_binding
from . import wg_representation_contract_v1 as typed

def profile(s,encoder_id):
    typed.checked_space(s)
    return RepresentationProfile(encoder_id=encoder_id,encoder_digest=s["model_ref"],
        space_id=s["space_ref"],modality=s["modality"],dimension=s["dimension"],
        metric=s["metric"],encoding="float32-le",normalization="unit_l2")

def bind(s,values,*,encoder_id,object_ref,object_type,source_ref,witness_ref,byte_budget):
    t,a=typed.bind(s,values,object_ref=object_ref,source_ref=source_ref,
                   witness_ref=witness_ref,byte_budget=byte_budget)
    p=profile(s,encoder_id)
    envelope=candidate_binding(object_id=object_ref,object_type=object_type,profile=p,
         values=a.tolist(),witness_ref=witness_ref,max_dimension=byte_budget//4)
    b=dict(schema="xavi-wg/arp-typed-bridge/v1",arp=envelope,typed_binding=t,
           source_ref=source_ref,type_domain_ref=s["type_domain_ref"],projection_ref=s["projection_ref"],
           witness_signature_verified=False,production_authority=False)
    return dict(b,binding_ref=typed.commit("ARP-BRIDGE",typed.canon(b))),a

class ArpCandidateIndex:
    """Single-writer, candidate-only indexes; immutable scope from service config."""
    def __init__(self,*,namespace,split,byte_budget,max_spaces=32):
        if not isinstance(namespace,str) or not namespace or split not in ("development","heldout","review_only","operational"):raise ValueError("scope")
        if type(byte_budget) is not int or byte_budget<4 or type(max_spaces) is not int or not 1<=max_spaces<=256:raise ValueError("budget")
        self._scope=(namespace,split);self._budget=byte_budget;self._max_spaces=max_spaces
        self._used=0;self._spaces={};self._poisoned=False
    def add(self,s,values,*,encoder_id,object_ref,object_type,source_ref,witness_ref):
        import faiss
        if self._poisoned:raise RuntimeError("rebuild_required")
        typed.checked_space(s);d=s["dimension"]
        if self._used+4*d>self._budget:raise ValueError("index_vector_budget")
        p=profile(s,encoder_id);key=p.partition;e=self._spaces.get(key)
        if e is None and len(self._spaces)>=self._max_spaces:raise ValueError("space_budget")
        b,a=bind(s,values,encoder_id=encoder_id,object_ref=object_ref,object_type=object_type,source_ref=source_ref,witness_ref=witness_ref,byte_budget=self._budget-self._used)
        identity=(object_ref,source_ref,witness_ref)
        if e is not None and identity in e["ids"]:raise ValueError("duplicate_representation")
        if e is None:e=dict(index=faiss.IndexFlatIP(d),rows=[],ids=set(),space=deepcopy(s))
        try:
            e["index"].add(a.reshape(1,d));e["rows"].append(b);e["ids"].add(identity)
            self._spaces[key]=e;self._used+=4*d
        except BaseException:self._poisoned=True;raise
        return deepcopy(b)
    def search(self,s,values,*,encoder_id,k=10):
        if self._poisoned:raise RuntimeError("rebuild_required")
        p=profile(s,encoder_id);e=self._spaces.get(p.partition)
        if e is None or e["space"]!=s:raise ValueError("incompatible_space")
        if type(k) is not int or not 1<=k<=100:raise ValueError("k")
        a=typed.vector(s,values,byte_budget=self._budget)
        scores,ids=e["index"].search(a.reshape(1,s["dimension"]),min(k,len(e["rows"])))
        hits=[]
        for score,i in zip(scores[0],ids[0]):
            if not 0<=i<len(e["rows"]):raise RuntimeError("index_readback")
            hits.append(dict(binding=deepcopy(e["rows"][i]),score=float(score)))
        return dict(namespace=self._scope[0],split=self._scope[1],space_ref=s["space_ref"],
                    candidates=hits,source_custody_verified=False,witness_signature_verified=False,
                    semantic_truth_verified=False,production_authority=False)

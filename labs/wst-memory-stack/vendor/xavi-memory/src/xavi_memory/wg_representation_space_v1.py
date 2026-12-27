# SPDX-License-Identifier: MIT
"""Shared representation-space identity and bounded dimension selection.
Dimensions are representation parameters, never semantic object identities.
Fixed-shape checkpoints must not be resized by this advisory policy.
"""
from __future__ import annotations
from .crypto_primitives import framed_shake256_digest,contract_canonical_bytes
import re
REF=re.compile(r"shake256-512:[a-f0-9]{128}\Z")
def _ref(v):return isinstance(v,str) and REF.fullmatch(v) is not None
def _commit(label,body):
    return "shake256-512:"+framed_shake256_digest("XAVI/WG-REPRESENTATION/"+label+"/v1",[contract_canonical_bytes(body)]).hex()
def space(*,producer_ref,projection_ref,dimension,modality,role,metric="cosine",dtype="float32"):
    if not _ref(producer_ref) or not _ref(projection_ref):raise ValueError("producer_projection_ref")
    if type(dimension) is not int or not 1<=dimension<=1048576:raise ValueError("dimension")
    if role not in ("embedding","structural","recurrent_input","recurrent_state","witness_feature"):raise ValueError("role")
    if not isinstance(modality,str) or not 1<=len(modality)<=128:raise ValueError("modality")
    if metric not in ("cosine","inner_product","l2","none") or dtype not in ("float32","float64"):raise ValueError("representation_format")
    b=dict(schema="xavi-wg/representation-space/v1",producer_ref=producer_ref,projection_ref=projection_ref,dimension=dimension,modality=modality,role=role,metric=metric,dtype=dtype)
    return dict(b,space_ref=_commit("SPACE",b))
def validate(s):
    if not isinstance(s,dict) or s.get("schema")!="xavi-wg/representation-space/v1":raise ValueError("space_schema")
    b={k:v for k,v in s.items() if k not in ("space_ref","schema")}
    if space(**b)!=s:raise ValueError("space_integrity")
    return s
def comparable(a,b):
    return validate(a)["space_ref"]==validate(b)["space_ref"]
def plan(profiles,*,rows,available_bytes,max_spaces=3):
    """Advisory resource filtering. Estimates raw vector bytes only, not leases.
    Candidate ordering is provided by the caller; no quality assertion."""
    if type(rows) is not int or rows<1 or type(available_bytes) is not int or available_bytes<0 or type(max_spaces) is not int or not 1<=max_spaces<=32:raise ValueError("resource_budget")
    if not isinstance(profiles,list) or len(profiles)>256:raise ValueError("profiles")
    result=[];seen=set();left=available_bytes
    for p in profiles:
        s=validate(p);key=s["space_ref"]
        if key in seen:continue
        seen.add(key)
        need=rows*s["dimension"]*(4 if s["dtype"]=="float32" else 8)
        if need<=left and len(result)<max_spaces:
            result.append(dict(space=s,raw_vector_bytes=need));left-=need
    return dict(schema="xavi-wg/representation-plan/v1",selected=result,remaining_raw_vector_bytes=left,
                runtime_capacity_verified=False,quality_verified=False,execution_authorized=False,checkpoint_resize_authorized=False)

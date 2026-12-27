# SPDX-License-Identifier: MIT OR Apache-2.0
"""Shared variable-dimension WG representation contract.
A vector is a derived representation, not an object identity or witness.
Model-native hidden state is never resized by this module.
"""
import math
import numpy as np
from .crypto_primitives import contract_canonical_bytes,framed_shake256_digest
import re
REF=re.compile(r"shake256-512:[a-f0-9]{128}\Z")
def ref_ok(v):return isinstance(v,str) and REF.fullmatch(v) is not None
def commit(domain,*fields):
    return "shake256-512:"+framed_shake256_digest("XAVI/WG-REPRESENTATION/"+domain+"/v1",fields).hex()
def canon(v):return contract_canonical_bytes(v)
def space(*,model_ref,projection_ref,modality,dimension,metric="cosine",encoding="f32le",type_domain_ref):
    if not all(ref_ok(v) for v in (model_ref,projection_ref,type_domain_ref)):raise ValueError("space_commitments")
    if not isinstance(modality,str) or not 1<=len(modality)<=64 or not modality.isascii() or not all(c.isalnum() or c in "-_." for c in modality):raise ValueError("modality")
    if type(dimension) is not int or dimension<1 or dimension>2**31-1:raise ValueError("dimension")
    if metric!="cosine" or encoding!="f32le":raise ValueError("unsupported_encoding_metric")
    body=dict(schema="xavi-wg-representation-space/v1",model_ref=model_ref,projection_ref=projection_ref,modality=modality,dimension=dimension,metric=metric,encoding=encoding,type_domain_ref=type_domain_ref)
    return dict(body,space_ref=commit("SPACE",canon(body)))
def checked_space(s):
    if not isinstance(s,dict) or set(s)!={"schema","model_ref","projection_ref","modality","dimension","metric","encoding","type_domain_ref","space_ref"}:raise ValueError("space_fields")
    if s!=space(**{k:v for k,v in s.items() if k not in ("schema","space_ref")}):raise ValueError("space_identity")
    return s
def vector(s,values,*,byte_budget):
    s=checked_space(s);d=s["dimension"]
    if type(byte_budget) is not int or byte_budget<4*d:raise ValueError("vector_budget")
    a=np.asarray(values,dtype="<f4")
    if a.shape!=(d,) or not np.isfinite(a).all():raise ValueError("vector")
    n=float(np.linalg.norm(a.astype(np.float64)))
    if not math.isfinite(n) or n<=0:raise ValueError("zero_vector")
    a=np.ascontiguousarray(a/n,dtype="<f4");a.setflags(write=False)
    return a
def bind(s,values,*,object_ref,source_ref,witness_ref,byte_budget):
    if not all(ref_ok(v) for v in (object_ref,source_ref,witness_ref)):raise ValueError("object_binding")
    a=vector(s,values,byte_budget=byte_budget)
    body=dict(schema="xavi-wg-representation/v1",space_ref=s["space_ref"],object_ref=object_ref,source_ref=source_ref,witness_ref=witness_ref,vector_ref=commit("VECTOR",s["space_ref"].encode(),a.tobytes()),witness_signature_verified=False,memory_admitted=False,production_authority=False)
    return dict(body,representation_ref=commit("BINDING",canon(body))),a
def compare(a_space,a,b_space,b,*,byte_budget):
    checked_space(a_space);checked_space(b_space)
    if a_space!=b_space:raise ValueError("incompatible_spaces_use_witnessed_alignment")
    av=vector(a_space,a,byte_budget=byte_budget);bv=vector(b_space,b,byte_budget=byte_budget)
    return float(np.dot(av.astype(np.float64),bv.astype(np.float64)))
def candidates(spaces,*,entry_count,byte_budget):
    """Bounded portfolio suggestions; no claim of model support or quality."""
    if type(entry_count) is not int or entry_count<1 or type(byte_budget) is not int or byte_budget<1:raise ValueError("budget")
    if not isinstance(spaces,list) or len(spaces)>128:raise ValueError("space_count")
    seen=set();out=[]
    for s in spaces:
        checked_space(s)
        if s["space_ref"] in seen:continue
        seen.add(s["space_ref"])
        required=entry_count*s["dimension"]*4
        if required<=byte_budget:out.append(dict(space_ref=s["space_ref"],dimension=s["dimension"],raw_vector_bytes=required,qualification_required=True))
    return sorted(out,key=lambda x:(x["raw_vector_bytes"],x["space_ref"]))

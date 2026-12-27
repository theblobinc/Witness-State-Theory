# SPDX-License-Identifier: MIT OR Apache-2.0
"""Exact replayable lexical/structural projection. Candidate evidence, not authority."""
from __future__ import annotations
import re, math, unicodedata
from .crypto_primitives import contract_canonical_bytes, framed_shake256_digest
from .meta_witness_codec_v1 import encode, decode, MAX_BYTES
def _ref(label,*fields):
    return "shake256-512:"+framed_shake256_digest("XAVI/WG-REVERSIBLE-PROJECTION/"+label+"/v1",fields).hex()
def _profile(d):
    if type(d) is not int or not 8<=d<=1024: raise ValueError("feature_dimension")
    return {"schema":"xavi-wg/lexical-structural-projection/v1","feature_dimension":d,"unicode_version":unicodedata.unidata_version,"tokenizer":"unicode-word-casefold/v1","binning":"shake256-64-mod-dimension/v1"}
def _features(raw,d):
    bins=[0]*d
    for token in ["typed:meta-object"]+["token:"+x for x in re.findall(r"\w+",raw.decode("utf-8").casefold())]:
        h=framed_shake256_digest("XAVI/WG-PROJECTION/TOKEN/v1",[token.encode("utf-8")],output_bytes=8)
        bins[int.from_bytes(h,"big")%d]+=1
    return bins
def project(obj,*,feature_dimension):
    e=encode(obj); profile=_profile(feature_dimension)
    raw=bytes(x-1 for x in e["vector"]); features=_features(raw,feature_dimension)
    state={"schema":"xavi-wg/reversible-semantic-projection/v1","profile":profile,
           "profile_ref":_ref("PROFILE",contract_canonical_bytes(profile)),
           "dimension":feature_dimension+len(e["vector"]),"residual_dimension":len(e["vector"]),
           "exact_state":e["state"]}
    vector=features+e["vector"]
    state["projection_ref"]=_ref("PROJECTION",contract_canonical_bytes(state),contract_canonical_bytes(vector))
    return {"state":state,"vector":vector}
def reverse(projection):
    if type(projection) is not dict or set(projection)!={"state","vector"}: raise ValueError("projection_fields")
    s=projection["state"]; v=projection["vector"]
    if type(s) is not dict or type(v) is not list or not 9<=len(v)<=MAX_BYTES+1024: raise ValueError("shape")
    d=s["profile"]["feature_dimension"]; _profile(d)
    if any(type(x) not in (int,float) or not math.isfinite(x) or not 0<=x<=MAX_BYTES or int(x)!=x for x in v): raise ValueError("coordinate")
    ints=[int(x) for x in v]
    obj=decode({"state":s["exact_state"],"vector":ints[d:]})
    if project(obj,feature_dimension=d)!={"state":s,"vector":ints}: raise ValueError("projection_replay_mismatch")
    return obj
def search_vector(projection):
    reverse(projection)
    d=projection["state"]["profile"]["feature_dimension"]
    return [int(x) for x in projection["vector"][:d]]
def _check_scope(scope):
    keys={"namespace","policy_ref","principal_ref","predecessor_ref","sequence"}
    if type(scope) is not dict or set(scope)!=keys or type(scope["sequence"]) is not int or scope["sequence"]<1: raise ValueError("scope")
    if not isinstance(scope["namespace"],str) or not scope["namespace"]: raise ValueError("namespace")
    for n in ("policy_ref","principal_ref","predecessor_ref"):
        if n=="predecessor_ref" and scope[n] is None and scope["sequence"]==1:continue
        if not isinstance(scope[n],str) or not re.fullmatch(r"shake256-512:[a-f0-9]{128}",scope[n]):raise ValueError(n)
    if scope["sequence"]==1 and scope["predecessor_ref"] is not None:raise ValueError("genesis_predecessor")
def replay_message(projection,scope):
    reverse(projection);_check_scope(scope)
    return framed_shake256_digest("XAVI/WG-PROJECTION/REPLAY-SIGNATURE/v1",[contract_canonical_bytes(projection["state"]),contract_canonical_bytes(scope)])
def sign_replay(projection,scope,private_key):
    return private_key.sign(replay_message(projection,scope))
def verify_replay(projection,scope,signature,*,trusted_public_key,expected_scope):
    _check_scope(expected_scope)
    if scope!=expected_scope: raise ValueError("scope_mismatch")
    trusted_public_key.verify(signature,replay_message(projection,scope))
    return {"schema":"xavi-wg/projection-replay-evidence/v1","projection_ref":projection["state"]["projection_ref"],
            "replay_verified":True,"signature_verified":True,"scope_verified":True,
            "production_authority":False,"semantic_truth_verified":False,"witness_gate_required":True}

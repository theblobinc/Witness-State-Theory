# SPDX-License-Identifier: MIT OR Apache-2.0
"""Temporal envelope for reversible WG projections. Verification is evidence, not admission."""
from __future__ import annotations
from math import gcd
import re
from .crypto_primitives import contract_canonical_bytes, framed_shake256_digest
from .reversible_semantic_projection_v1 import project, reverse, sign_replay, verify_replay
def _ref(v):
    if not isinstance(v,str) or not re.fullmatch(r"shake256-512:[a-f0-9]{128}",v):raise ValueError("reference")
    return v
def _int(v):
    if type(v) is not int:raise ValueError("integer_time")
    return v
def _temporal(t):
    fields={"clock_ref","observed_at_ns","source_time_num","source_time_den","uncertainty_ns"}
    if type(t) is not dict or set(t)!=fields:raise ValueError("temporal_fields")
    _ref(t["clock_ref"])
    n,d=_int(t["source_time_num"]),_int(t["source_time_den"])
    if d<=0 or gcd(abs(n),d)!=1:raise ValueError("noncanonical_time_fraction")
    if _int(t["observed_at_ns"])<0 or _int(t["uncertainty_ns"])<0:raise ValueError("time_range")
    return t
def make(obj,*,temporal,scope,feature_dimension):
    _temporal(temporal)
    # Scope is also included in the recoverable object; signature binds it again.
    return project({"schema":"xavi-wg/temporal-meta-witness/v1","object":obj,"temporal":temporal,"scope":scope},feature_dimension=feature_dimension)
def transition_ref(projection,scope,signature):
    return "shake256-512:"+framed_shake256_digest("XAVI/WG-TEMPORAL/TRANSITION/v1",[contract_canonical_bytes(projection["state"]),contract_canonical_bytes(scope),signature]).hex()
def verify_transition(projection,scope,signature,*,trusted_public_key,expected_scope,prior=None):
    evidence=verify_replay(projection,scope,signature,trusted_public_key=trusted_public_key,expected_scope=expected_scope)
    payload=reverse(projection)
    if payload.get("schema")!="xavi-wg/temporal-meta-witness/v1" or payload.get("scope")!=scope:raise ValueError("temporal_binding")
    t=_temporal(payload["temporal"])
    if scope["sequence"]==1:
        if prior is not None:raise ValueError("unexpected_prior")
    else:
        if type(prior) is not dict or set(prior)!={"projection","scope","signature"}:raise ValueError("prior_required")
        ps=prior["scope"]
        verify_replay(prior["projection"],ps,prior["signature"],trusted_public_key=trusted_public_key,expected_scope=ps)
        prev=reverse(prior["projection"])
        if prev.get("schema")!="xavi-wg/temporal-meta-witness/v1" or prev.get("scope")!=ps:raise ValueError("prior_binding")
        pt=_temporal(prev["temporal"])
        if ps["namespace"]!=scope["namespace"] or ps["principal_ref"]!=scope["principal_ref"] or ps["sequence"]+1!=scope["sequence"]:raise ValueError("prior_scope")
        if scope["predecessor_ref"]!=transition_ref(prior["projection"],ps,prior["signature"]):raise ValueError("predecessor_mismatch")
        if t["clock_ref"]==pt["clock_ref"] and t["observed_at_ns"]<pt["observed_at_ns"]:raise ValueError("observation_time_regression")
    return dict(evidence,temporal_transition_ref=transition_ref(projection,scope,signature),temporal_link_verified=True,full_chain_verified=False,freshness_verified=False,current_policy_verified=False,production_authority=False)

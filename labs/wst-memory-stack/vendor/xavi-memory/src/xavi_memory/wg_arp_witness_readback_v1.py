# SPDX-License-Identifier: MIT
"""Detached representation witness readback for the existing ARP bridge.

Trust, current policy head, time, and revocations MUST come from a trusted
deployment boundary, never a search client. This module verifies a signed
representation claim, not authorization to execute, train or assert truth.
"""
from __future__ import annotations
import hmac,hashlib
import numpy as np
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey
from . import wg_representation_contract_v1 as typed
from .wg_arp_faiss_bridge_v1 import profile

FIELDS={"schema","binding_ref","witness_ref","namespace","split","principal_ref","purpose","policy_head_ref","issuer_ref","issued_at","expires_at"}
def signing_bytes(payload):
    if not isinstance(payload,dict) or set(payload)!=FIELDS or payload["schema"]!="xavi-wg/arp-witness-receipt/v1":raise ValueError("receipt_shape")
    for k in ("binding_ref","witness_ref","principal_ref","policy_head_ref","issuer_ref"):
        if not typed.ref_ok(payload[k]):raise ValueError("receipt_reference")
    if not isinstance(payload["namespace"],str) or not 1<=len(payload["namespace"])<=256 or payload["split"] not in ("development","heldout","review_only","operational") or payload["purpose"]!="representation-retrieval":raise ValueError("receipt_scope")
    a,b=payload["issued_at"],payload["expires_at"]
    if type(a) is not int or type(b) is not int or not 0<=a<b<=2**53-1 or b-a>3600:raise ValueError("receipt_lifetime")
    return bytes.fromhex(typed.commit("ARP-WITNESS-RECEIPT",typed.canon(payload)).split(":")[1])
def verify(binding,space,actual_vector,receipt,*,trusted_public_key,issuer_ref,namespace,split,principal_ref,current_policy_head_ref,revoked_refs,now,byte_budget):
    typed.checked_space(space)
    if not isinstance(binding,dict) or set(binding)!={"schema","arp","typed_binding","source_ref","type_domain_ref","projection_ref","witness_signature_verified","production_authority","binding_ref"}:raise ValueError("binding_shape")
    b={k:v for k,v in binding.items() if k!="binding_ref"}
    if b["schema"]!="xavi-wg/arp-typed-bridge/v1" or b["production_authority"] is not False or b["witness_signature_verified"] is not False or not hmac.compare_digest(typed.commit("ARP-BRIDGE",typed.canon(b)),binding["binding_ref"]):raise ValueError("binding_integrity")
    a=b["arp"];t=b["typed_binding"];p=profile(space,a["profile"]["encoder_id"])
    from dataclasses import asdict
    if a.get("schema")!="wg-arp-v1" or a["profile"]!=asdict(p) or a["object_id"]!=t["object_ref"] or a["witness_ref"]!=t["witness_ref"] or t["space_ref"]!=space["space_ref"] or t["source_ref"]!=b["source_ref"] or b["type_domain_ref"]!=space["type_domain_ref"] or b["projection_ref"]!=space["projection_ref"]:raise ValueError("binding_scope")
    tb={k:v for k,v in t.items() if k!="representation_ref"}
    if t["representation_ref"]!=typed.commit("BINDING",typed.canon(tb)) or t["production_authority"] is not False:raise ValueError("typed_binding")
    d=space["dimension"]
    if type(byte_budget) is not int or byte_budget<4*d:raise ValueError("vector_budget")
    v=np.asarray(actual_vector,dtype="<f4")
    if v.shape!=(d,) or not np.isfinite(v).all():raise ValueError("actual_vector")
    raw=np.ascontiguousarray(v,dtype="<f4").tobytes()
    if t["vector_ref"]!=typed.commit("VECTOR",space["space_ref"].encode(),raw) or a["vector_digest"]!=p.vector_digest(v.tolist(),max_dimension=byte_budget//4):raise ValueError("vector_digest_mismatch")
    if not isinstance(receipt,dict) or set(receipt)!={"payload","signature"}:raise ValueError("receipt")
    payload=receipt["payload"];msg=signing_bytes(payload)
    expected=dict(binding_ref=binding["binding_ref"],witness_ref=a["witness_ref"],namespace=namespace,split=split,principal_ref=principal_ref,policy_head_ref=current_policy_head_ref,issuer_ref=issuer_ref)
    if any(payload[k]!=v for k,v in expected.items()):raise ValueError("receipt_context_mismatch")
    if type(now) is not int or not payload["issued_at"]<=now<payload["expires_at"]:raise ValueError("receipt_expired")
    if not isinstance(revoked_refs,(set,frozenset)):raise ValueError("revocation_state_required")
    if any(x in revoked_refs for x in (binding["binding_ref"],a["witness_ref"],issuer_ref,current_policy_head_ref)):raise ValueError("revoked")
    if type(trusted_public_key) is not bytes or len(trusted_public_key)!=32 or type(receipt["signature"]) is not bytes or len(receipt["signature"])!=64:raise ValueError("key_signature_shape")
    from cryptography.exceptions import InvalidSignature
    try:Ed25519PublicKey.from_public_bytes(trusted_public_key).verify(receipt["signature"],msg)
    except InvalidSignature:raise ValueError("invalid_witness_signature") from None
    r=dict(schema="xavi-wg/arp-witness-readback/v1",binding_ref=binding["binding_ref"],witness_ref=a["witness_ref"],policy_head_ref=current_policy_head_ref,principal_ref=principal_ref,namespace=namespace,split=split,receipt_ref=typed.commit("ARP-WITNESS-SIGNED",msg,receipt["signature"]),vector_integrity_verified=True,witness_signature_verified=True,external_policy_authentication_performed_here=False,revocation_source_authenticated_here=False,semantic_truth_verified=False,memory_admitted=False,production_authority=False)
    return dict(r,readback_ref=typed.commit("ARP-WITNESS-READBACK",typed.canon(r)))

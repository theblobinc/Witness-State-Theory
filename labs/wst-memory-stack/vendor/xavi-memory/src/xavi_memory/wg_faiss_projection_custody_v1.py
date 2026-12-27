# SPDX-License-Identifier: MIT
"""Verify independent signed source custody for a pinned private generation.

Signers and current pins must be authenticated by the deployment. This module
does not issue keys, authorize training, select a current head or admit models.
"""
from __future__ import annotations
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey
from cryptography.exceptions import InvalidSignature
from .wg_faiss_v1 import ROLES,trust_policy_ref,commitment,_canon,ref_ok
from .wg_faiss_projection_source_audit_v1 import audit

SCHEMA="xavi-memory/private-projection-custody/v1"
PURPOSE="private-projection-source-custody"
def signing_bytes(payload):
    if not isinstance(payload,dict) or set(payload)!={"schema","purpose","namespace","generation_ref","audit_ref","policy_ref","challenge_ref","role","key_id","issued_at","expires_at"}:raise ValueError("custody_shape")
    if payload["schema"]!=SCHEMA or payload["purpose"]!=PURPOSE or payload["namespace"]!="owner-private-transcript-features" or payload["role"] not in ROLES:raise ValueError("custody_scope")
    if not all(ref_ok(payload[k]) for k in ("generation_ref","audit_ref","policy_ref","challenge_ref")) or not isinstance(payload["key_id"],str) or not 1<=len(payload["key_id"])<=512:raise ValueError("custody_identity")
    a,b=payload["issued_at"],payload["expires_at"]
    if type(a) is not int or type(b) is not int or not 0<=a<b<=2**53-1 or b-a>3600:raise ValueError("custody_lifetime")
    return bytes.fromhex(commitment("PRIVATE-PROJECTION-CUSTODY-SIGNATURE",_canon(payload)).split(":")[1])

def verify(source,destination,generations,receipts,*,external_generation_ref,external_audit_ref,external_policy_ref,external_challenge_ref,trust,revoked_refs,clock,scratch_root):
    if not all(ref_ok(x) for x in (external_generation_ref,external_audit_ref,external_policy_ref,external_challenge_ref)) or trust_policy_ref(trust)!=external_policy_ref:raise ValueError("external_pin_mismatch")
    if not isinstance(revoked_refs,(set,frozenset)) or not callable(clock):raise ValueError("trusted_context_required")
    if any(x in revoked_refs for x in (external_generation_ref,external_audit_ref,external_policy_ref,external_challenge_ref)):raise ValueError("revoked_context")
    now=clock()
    if type(now) is not int:raise ValueError("clock")
    if not isinstance(receipts,list) or len(receipts)!=len(ROLES):raise ValueError("witness_quorum")
    refs=[];expiry=[]
    for role in ROLES:
        matches=[r for r in receipts if isinstance(r,dict) and isinstance(r.get("payload"),dict) and r["payload"].get("role")==role]
        if len(matches)!=1:raise ValueError("witness_role")
        r=matches[0];p=r["payload"];key=trust[role]
        if set(r)!={"payload","signature"} or type(r["signature"]) is not bytes or len(r["signature"])!=64:raise ValueError("receipt_shape")
        msg=signing_bytes(p)
        if (p["generation_ref"],p["audit_ref"],p["policy_ref"],p["challenge_ref"],p["key_id"])!=(external_generation_ref,external_audit_ref,external_policy_ref,external_challenge_ref,key["key_id"]):raise ValueError("custody_binding")
        if key["key_id"] in revoked_refs:raise ValueError("revoked_signer")
        if not p["issued_at"]<=now<p["expires_at"]:raise ValueError("custody_expired")
        try:Ed25519PublicKey.from_public_bytes(key["public_key"]).verify(r["signature"],msg)
        except InvalidSignature:raise ValueError("custody_signature") from None
        refs.append(commitment("PRIVATE-PROJECTION-CUSTODY-RECEIPT",msg,r["signature"]));expiry.append(p["expires_at"])
    a=audit(source,destination,generations,generation_ref=external_generation_ref,scratch_root=scratch_root)
    if a["audit_ref"]!=external_audit_ref:raise ValueError("audit_readback")
    end=clock()
    if type(end) is not int or not now<=end<min(expiry):raise ValueError("custody_expired_during_readback")
    result=dict(schema="xavi-memory/private-projection-custody-verification/v1",generation_ref=external_generation_ref,audit_ref=external_audit_ref,policy_ref=external_policy_ref,challenge_ref=external_challenge_ref,receipt_refs=refs,source_replay_verified=True,independent_key_signatures_verified=True,external_authority_authenticated_here=False,revocation_source_authenticated_here=False,global_current_head_verified_here=False,training_admission=False,production_authority=False)
    return dict(result,verification_ref=commitment("PRIVATE-PROJECTION-CUSTODY-VERIFICATION",_canon(result)))

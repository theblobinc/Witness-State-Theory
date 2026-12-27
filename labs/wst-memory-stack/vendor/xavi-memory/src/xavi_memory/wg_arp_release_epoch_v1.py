# SPDX-License-Identifier: MIT
"""Candidate-only verification of a detached signed release-epoch decision.

The trusted caller must supply independently authenticated current pins and
a fresh challenge. This verifier neither issues nor consumes permission,
and cannot establish atomic distributed ACL enforcement.
"""
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey
from cryptography.exceptions import InvalidSignature
from . import wg_representation_contract_v1 as t

SCHEMA="xavi-wg/arp-release-epoch/v1"
FIELDS={"schema","purpose","decision","namespace","split","principal_ref","issuer_ref","head_ref","policy_ref","acl_epoch_ref","revocation_ref","search_ref","challenge_ref","issued_at","expires_at"}
REFS=("principal_ref","issuer_ref","head_ref","policy_ref","acl_epoch_ref","revocation_ref","search_ref","challenge_ref")
def key_pin(key):
    if type(key) is not bytes or len(key)!=32:raise ValueError("issuer_key")
    return t.commit("RELEASE-EPOCH-KEY",key)
def signing_bytes(p):
    if not isinstance(p,dict) or set(p)!=FIELDS or p["schema"]!=SCHEMA or p["purpose"]!="candidate-release" or p["decision"]!="allow":raise ValueError("release_shape")
    if not isinstance(p["namespace"],str) or not 1<=len(p["namespace"])<=256 or p["split"] not in ("development","heldout","review_only","operational"):raise ValueError("release_scope")
    if not all(t.ref_ok(p[k]) for k in REFS):raise ValueError("release_reference")
    a,b=p["issued_at"],p["expires_at"]
    if type(a) is not int or type(b) is not int or not 0<=a<b<=2**53-1 or b-a>30:raise ValueError("release_lifetime")
    return bytes.fromhex(t.commit("RELEASE-EPOCH-DECISION",t.canon(p)).split(":")[1])
def search_ref(result):
    if not isinstance(result,dict) or result.get("schema")!="xavi-wg/arp-current-search/v1" or result.get("head_pin_signature_verified") is not True or result.get("selected_candidate_access_rechecked") is not True or result.get("atomic_acl_epoch_verified") is not False or result.get("production_authority") is not False or result.get("semantic_truth_verified") is not False:raise ValueError("search_candidate_required")
    body={k:v for k,v in result.items() if k!="receipt_ref"}
    ref=t.commit("CURRENT-SEARCH",t.canon(body))
    if result.get("receipt_ref")!=ref:raise ValueError("search_integrity")
    return ref
def verify(result,envelope,*,expected,public_key,external_key_ref,revoked_refs,clock):
    # Expected comes from a trusted deployment, not a remote query.
    if not isinstance(expected,dict) or set(expected)!={"namespace","split",*REFS} or key_pin(public_key)!=external_key_ref:raise ValueError("external_context")
    if not isinstance(revoked_refs,(set,frozenset)) or not callable(clock):raise ValueError("trusted_context_required")
    if search_ref(result)!=expected["search_ref"] or result["head_ref"]!=expected["head_ref"] or result["result"]["scope"]!={"namespace":expected["namespace"],"split":expected["split"]}:raise ValueError("search_binding")
    if any(x in revoked_refs for x in (*[expected[k] for k in REFS],external_key_ref)):raise ValueError("revoked_release_context")
    if not isinstance(envelope,dict) or set(envelope)!={"payload","signature"}:raise ValueError("release_envelope")
    p=envelope["payload"];msg=signing_bytes(p);sig=envelope["signature"]
    if any(p[k]!=v for k,v in expected.items()):raise ValueError("release_context_changed")
    if type(sig) is not bytes or len(sig)!=64:raise ValueError("release_signature_shape")
    now=clock()
    if type(now) is not int or not p["issued_at"]<=now<p["expires_at"]:raise ValueError("release_expired")
    try:Ed25519PublicKey.from_public_bytes(public_key).verify(sig,msg)
    except InvalidSignature:raise ValueError("release_signature") from None
    end=clock()
    if type(end) is not int or not now<=end<p["expires_at"]:raise ValueError("release_expired_during_verification")
    body=dict(schema="xavi-wg/arp-release-epoch-verification/v1",search_ref=p["search_ref"],head_ref=p["head_ref"],acl_epoch_ref=p["acl_epoch_ref"],revocation_ref=p["revocation_ref"],challenge_ref=p["challenge_ref"],issuer_key_ref=external_key_ref,signed_decision_ref=t.commit("RELEASE-EPOCH-SIGNED",msg,sig),expires_at=p["expires_at"],signature_verified=True,external_pins_authenticated_here=False,challenge_consumed=False,atomic_acl_epoch_verified=False,release_authorized_here=False,production_authority=False)
    return dict(body,verification_ref=t.commit("RELEASE-EPOCH-VERIFICATION",t.canon(body)))

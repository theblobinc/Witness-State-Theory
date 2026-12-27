# SPDX-License-Identifier: MIT
"""Detached WG-SFM teacher candidate attestations; never a learning grant.

Trust anchors, policy, clock, revocations and request context must come from
the authenticated deployment boundary, not from the submitted candidate.
"""
import hashlib
import json
import re

from .wg_adaptive_representation_v1 import verify_recurrent_teacher_candidate

SCHEMA = "wg-sfm-teacher-witness/v1"
ROLES = {"source": "source_ref", "outcome": "outcome_ref",
         "promotion": "promotion_witness_ref"}
REF = re.compile(r"shake256-512:[0-9a-f]{128}")
FIELDS = {"schema", "role", "binding_ref", "witness_ref", "issuer_ref",
          "principal_ref", "namespace", "split", "policy_head_ref",
          "request_ref", "issued_at", "expires_at"}


def _ref(value):
    if type(value) is not str or not REF.fullmatch(value):
        raise ValueError("teacher_witness_reference")
    return value


def _commit(domain, value):
    encoded = json.dumps(value, sort_keys=True, separators=(",", ":"),
                         ensure_ascii=False, allow_nan=False).encode("utf-8")
    return "shake256-512:" + hashlib.shake_256(domain + b"\x00" + encoded).hexdigest(64)


def signing_bytes(payload):
    if type(payload) is not dict or set(payload) != FIELDS or payload["schema"] != SCHEMA:
        raise ValueError("teacher_witness_schema")
    if type(payload["role"]) is not str or payload["role"] not in ROLES:
        raise ValueError("teacher_witness_role")
    for field in ("binding_ref", "witness_ref", "issuer_ref", "principal_ref",
                  "policy_head_ref", "request_ref"):
        _ref(payload[field])
    if (type(payload["namespace"]) is not str or not 1 <= len(payload["namespace"]) <= 256
            or not payload["namespace"].strip()
            or payload["split"] not in ("development", "heldout", "review_only", "operational")):
        raise ValueError("teacher_witness_scope")
    start, end = payload["issued_at"], payload["expires_at"]
    if (type(start) is not int or type(end) is not int
            or not 0 <= start < end <= 2**53-1 or end-start > 3600):
        raise ValueError("teacher_witness_lifetime")
    return bytes.fromhex(_commit(b"XAVI/WG-SFM/TEACHER-WITNESS/v1", payload).split(":")[1])


def verify_teacher_witnesses(candidate, receipts, *, trusted_roles, namespace,
                             split, principal_ref, current_policy_head_ref,
                             request_ref, revoked_refs, now, max_dimension,
                             max_vector_bytes):
    """Verify role-scoped signatures over one exact candidate.

    This is a stateless readback. It neither proves semantic truth nor consumes
    the request nonce. A durable admission service must prevent replay.
    """
    from cryptography.exceptions import InvalidSignature
    from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey

    verified = verify_recurrent_teacher_candidate(
        candidate, max_dimension=max_dimension, max_vector_bytes=max_vector_bytes)
    if type(receipts) is not dict or set(receipts) != set(ROLES):
        raise ValueError("teacher_witness_receipts")
    if type(trusted_roles) is not dict or set(trusted_roles) != set(ROLES):
        raise ValueError("teacher_witness_trust")
    if type(revoked_refs) not in (set, frozenset) or type(now) is not int:
        raise ValueError("teacher_witness_context")
    for value in (principal_ref, current_policy_head_ref, request_ref):
        _ref(value)
    keys, issuers, readbacks = [], [], {}
    for role, field in ROLES.items():
        trust = trusted_roles[role]
        if type(trust) is not dict or set(trust) != {"issuer_ref", "public_key"}:
            raise ValueError("teacher_witness_trust")
        issuer, key = _ref(trust["issuer_ref"]), trust["public_key"]
        if type(key) is not bytes or len(key) != 32:
            raise ValueError("teacher_witness_key")
        if issuer in issuers or key in keys:
            raise ValueError("teacher_witness_role_independence")
        issuers.append(issuer)
        keys.append(key)
        receipt = receipts[role]
        if type(receipt) is not dict or set(receipt) != {"payload", "signature"}:
            raise ValueError("teacher_witness_receipt_shape")
        payload, signature = receipt["payload"], receipt["signature"]
        message = signing_bytes(payload)
        expected = dict(role=role, binding_ref=verified["binding_digest"],
                        witness_ref=verified[field], issuer_ref=issuer,
                        principal_ref=principal_ref, namespace=namespace, split=split,
                        policy_head_ref=current_policy_head_ref, request_ref=request_ref)
        if any(payload[k] != v for k, v in expected.items()):
            raise ValueError("teacher_witness_context_mismatch")
        if not payload["issued_at"] <= now < payload["expires_at"]:
            raise ValueError("teacher_witness_expired")
        if type(signature) is not bytes or len(signature) != 64:
            raise ValueError("teacher_witness_signature_shape")
        signed_ref = _commit(b"XAVI/WG-SFM/TEACHER-SIGNED/v1",
                             {"message": message.hex(), "signature": signature.hex()})
        if any(ref in revoked_refs for ref in (
            issuer, verified["binding_digest"], verified[field], principal_ref,
            current_policy_head_ref, request_ref, signed_ref
        )):
            raise ValueError("teacher_witness_revoked")
        try:
            Ed25519PublicKey.from_public_bytes(key).verify(signature, message)
        except InvalidSignature:
            raise ValueError("teacher_witness_invalid_signature") from None
        readbacks[role] = signed_ref
    result = dict(schema="wg-sfm-teacher-witness-readback/v1",
                  binding_ref=verified["binding_digest"], receipt_refs=readbacks,
                  namespace=namespace, split=split, principal_ref=principal_ref,
                  policy_head_ref=current_policy_head_ref, request_ref=request_ref,
                  candidate_integrity_verified=True, role_signatures_verified=True,
                  trust_source_authenticated_here=False, semantic_truth_verified=False,
                  request_consumed=False, replay_protected=False, training_admitted=False,
                  execution_authorized=False, production_authority=False)
    return dict(result, readback_ref=_commit(b"XAVI/WG-SFM/TEACHER-READBACK/v1", result))

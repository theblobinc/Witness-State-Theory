# SPDX-License-Identifier: MIT
"""Development-only teacher dispatch reservation; not a training executor.

The deployment supplies the authenticated context, independent dispatch key,
checkpoint/plan identities and clock. A reservation is single-use on one SQL
primary, not a distributed fence or permission to install learned parameters.
"""
import copy
from psycopg.rows import tuple_row
from .wg_sfm_teacher_witness_v1 import _commit, _ref
from .wg_sfm_teacher_postgres_v1 import (
    TABLE as CONSUMPTION_TABLE, _idle, _context, _json, recover_teacher_candidate,
)

TABLE = "wg_sfm_teacher_dispatch_v1"
SCHEMA = "wg-sfm-teacher-dispatch-permit/v1"
FIELDS = {"schema", "permit_ref", "issuer_ref", "consumption_ref", "binding_ref",
          "request_ref", "namespace", "principal_ref", "policy_head_ref",
          "parent_checkpoint_ref", "training_plan_ref", "issued_at", "expires_at"}


def signing_bytes(payload):
    if type(payload) is not dict or set(payload) != FIELDS or payload["schema"] != SCHEMA:
        raise ValueError("teacher_dispatch_permit_schema")
    for field in FIELDS - {"schema", "namespace", "issued_at", "expires_at"}:
        _ref(payload[field])
    if type(payload["namespace"]) is not str or not 1 <= len(payload["namespace"]) <= 256:
        raise ValueError("teacher_dispatch_namespace")
    start, end = payload["issued_at"], payload["expires_at"]
    if type(start) is not int or type(end) is not int or not 0 <= start < end <= 2**53-1 or end-start > 900:
        raise ValueError("teacher_dispatch_lifetime")
    return bytes.fromhex(_commit(b"XAVI/WG-SFM/TEACHER-DISPATCH-PERMIT/v1", payload).split(":")[1])


def initialize(conn):
    _idle(conn)
    with conn.transaction():
        with conn.cursor() as cur:
            cur.execute("""
                CREATE TABLE IF NOT EXISTS wg_sfm_teacher_dispatch_v1 (
                    permit_ref TEXT PRIMARY KEY,
                    consumption_ref TEXT NOT NULL UNIQUE
                        REFERENCES wg_sfm_teacher_postgres_consumption_v1(consumption_ref),
                    reservation_ref TEXT NOT NULL UNIQUE,
                    payload TEXT NOT NULL
                )
            """)


def _snapshot(provider):
    data = copy.deepcopy(provider())
    if type(data) is not dict or set(data) != {"teacher_context", "dispatch_trust",
                                               "parent_checkpoint_ref", "training_plan_ref"}:
        raise ValueError("teacher_dispatch_context")
    context = _context(lambda: data["teacher_context"])
    trust = data["dispatch_trust"]
    if type(trust) is not dict or set(trust) != {"issuer_ref", "public_key"}:
        raise ValueError("teacher_dispatch_trust")
    _ref(trust["issuer_ref"])
    if type(trust["public_key"]) is not bytes or len(trust["public_key"]) != 32:
        raise ValueError("teacher_dispatch_key")
    for role in context["trusted_roles"].values():
        if trust["issuer_ref"] == role["issuer_ref"] or trust["public_key"] == role["public_key"]:
            raise ValueError("teacher_dispatch_role_independence")
    _ref(data["parent_checkpoint_ref"])
    _ref(data["training_plan_ref"])
    return data


def reserve_dispatch(conn, permit, *, context_provider, clock):
    """Atomically reserve one permit and consumption identity for offline work.

    Recovery is read-only; the consumed SQL row is rechecked under lock before
    reservation. No callback or neural mutation occurs inside the transaction.
    A lost acknowledgement is not permission to dispatch again.
    """
    from cryptography.exceptions import InvalidSignature
    from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey

    _idle(conn)
    permit = copy.deepcopy(permit)
    if type(permit) is not dict or set(permit) != {"payload", "signature"}:
        raise ValueError("teacher_dispatch_permit_shape")
    p, signature = permit["payload"], permit["signature"]
    message = signing_bytes(p)
    if type(signature) is not bytes or len(signature) != 64:
        raise ValueError("teacher_dispatch_signature_shape")
    snapshot = _snapshot(context_provider)
    ctx, trust = snapshot["teacher_context"], snapshot["dispatch_trust"]
    expected = dict(issuer_ref=trust["issuer_ref"], namespace=ctx["namespace"],
                    request_ref=ctx["request_ref"], principal_ref=ctx["principal_ref"],
                    policy_head_ref=ctx["current_policy_head_ref"],
                    parent_checkpoint_ref=snapshot["parent_checkpoint_ref"],
                    training_plan_ref=snapshot["training_plan_ref"])
    if any(p[k] != v for k,v in expected.items()):
        raise ValueError("teacher_dispatch_context_mismatch")
    signed_ref = _commit(b"XAVI/WG-SFM/TEACHER-DISPATCH-SIGNED/v1",
                         {"message":message.hex(), "signature":signature.hex()})
    if any(v in ctx["revoked_refs"] for v in [signed_ref]+[
            p[k] for k in FIELDS-{"schema","namespace","issued_at","expires_at"}]):
        raise ValueError("teacher_dispatch_revoked")
    try:
        Ed25519PublicKey.from_public_bytes(trust["public_key"]).verify(signature,message)
    except InvalidSignature:
        raise ValueError("teacher_dispatch_invalid_signature") from None
    first = clock()
    if type(first) is not int or not p["issued_at"] <= first < p["expires_at"]:
        raise ValueError("teacher_dispatch_expired")
    recovered = recover_teacher_candidate(conn, expected_consumption_ref=p["consumption_ref"],
        context_provider=lambda: _snapshot(context_provider)["teacher_context"], clock=clock)
    consumed = recovered["consumption"]
    if consumed["binding_ref"] != p["binding_ref"]:
        raise ValueError("teacher_dispatch_binding")
    envelope = dict(candidate=recovered["candidate"], receipts={
        role:dict(payload=r["payload"],signature=r["signature"].hex())
        for role,r in recovered["receipts"].items()})
    expires = min(p["expires_at"], consumed["expires_at"])
    with conn.transaction():
        with conn.cursor(row_factory=tuple_row) as cur:
            cur.execute("SET LOCAL synchronous_commit = on")
            cur.execute("SELECT payload,candidate_envelope FROM "+CONSUMPTION_TABLE+
                        " WHERE consumption_ref=%s FOR UPDATE", (p["consumption_ref"],))
            row = cur.fetchone()
            if row != (_json({k:v for k,v in consumed.items() if k!="consumption_ref"}), _json(envelope)):
                raise ValueError("teacher_dispatch_consumption_changed")
            now = clock()
            if type(now) is not int or not max(first,consumed["consumed_at"]) <= now < expires:
                raise ValueError("teacher_dispatch_expired")
            body = dict(schema="wg-sfm-teacher-dispatch-reservation/v1",
                        permit=p, permit_signature=signature.hex(), signed_permit_ref=signed_ref,
                        reserved_at=now, expires_at=expires,
                        single_primary_reservation=True, dispatch_executed=False,
                        training_admitted=False, execution_authorized=False,
                        production_authority=False, external_continuity_verified=False)
            ref = _commit(b"XAVI/WG-SFM/TEACHER-DISPATCH-RESERVATION/v1",body)
            cur.execute("INSERT INTO "+TABLE+
                        " (permit_ref,consumption_ref,reservation_ref,payload) VALUES (%s,%s,%s,%s)"
                        " ON CONFLICT DO NOTHING",(p["permit_ref"],p["consumption_ref"],ref,_json(body)))
            if cur.rowcount != 1:
                raise ValueError("teacher_dispatch_already_reserved")
            if _snapshot(context_provider) != snapshot:
                raise ValueError("teacher_dispatch_context_changed")
            final = clock()
            if type(final) is not int or not now <= final < expires:
                raise ValueError("teacher_dispatch_expired")
    return dict(body,reservation_ref=ref)

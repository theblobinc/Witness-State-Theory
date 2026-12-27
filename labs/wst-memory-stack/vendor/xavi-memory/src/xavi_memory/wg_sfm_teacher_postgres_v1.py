# SPDX-License-Identifier: MIT
"""Shared PostgreSQL teacher candidate ledger; no training or execution grant.

The connection, policy provider and clock must belong to a trusted deployment.
This module does not authenticate that provider or fence database restoration,
multi-primary divergence, or policy changes outside its SQL transaction.
Initialize only as a separately authorized schema migration.
"""
import copy
import json
from psycopg.pq import TransactionStatus
from .wg_sfm_teacher_witness_v1 import verify_teacher_witnesses, _commit

TABLE = "wg_sfm_teacher_postgres_consumption_v1"
DDL = """
CREATE TABLE IF NOT EXISTS wg_sfm_teacher_postgres_consumption_v1 (
 request_ref TEXT PRIMARY KEY,
 namespace TEXT NOT NULL,
 binding_ref TEXT NOT NULL,
 consumption_ref TEXT NOT NULL UNIQUE,
 payload TEXT NOT NULL,
 candidate_envelope TEXT NOT NULL,
 UNIQUE(namespace,binding_ref)
)
"""


def _idle(conn):
    if conn.info.transaction_status != TransactionStatus.IDLE:
        raise ValueError("top_level_transaction_required")


def initialize(conn):
    _idle(conn)
    with conn.transaction():
        with conn.cursor() as cur:
            cur.execute(DDL)


def _context(provider):
    context = copy.deepcopy(provider())
    required = {"trusted_roles", "namespace", "split", "principal_ref",
                "current_policy_head_ref", "request_ref", "revoked_refs",
                "max_dimension", "max_vector_bytes"}
    if type(context) is not dict or set(context) != required:
        raise ValueError("teacher_postgres_context")
    if context["split"] != "development":
        raise ValueError("teacher_consumption_development_only")
    return context


def _json(value):
    return json.dumps(value, sort_keys=True, separators=(",", ":"),
                      ensure_ascii=False, allow_nan=False)


def consume_teacher_request(conn, candidate, receipts, *, context_provider, clock):
    """Reverify the exact request, then consume once on a shared SQL primary.

    Context refresh detects observed policy changes, but is not a distributed
    policy lock. No neural call or checkpoint mutation occurs here.
    """
    _idle(conn)
    candidate, receipts = copy.deepcopy(candidate), copy.deepcopy(receipts)
    with conn.transaction():
        with conn.cursor() as cur:
            cur.execute("SET LOCAL synchronous_commit = on")
            context = _context(context_provider)
            now = clock()
            readback = verify_teacher_witnesses(candidate, receipts, now=now, **context)
            expires = min(r["payload"]["expires_at"] for r in receipts.values())
            envelope = dict(candidate=candidate, receipts={
                role: dict(payload=r["payload"], signature=r["signature"].hex())
                for role, r in receipts.items()})
            envelope_ref = _commit(b"XAVI/WG-SFM/TEACHER-ENVELOPE/v1", envelope)
            consumed = clock()
            if type(consumed) is not int or not now <= consumed < expires:
                raise ValueError("teacher_request_expired_before_commit")
            body = dict(schema="wg-sfm-teacher-postgres-consumption/v1",
                        request_ref=context["request_ref"], namespace=context["namespace"],
                        binding_ref=readback["binding_ref"], witness_readback_ref=readback["readback_ref"],
                        receipt_refs=readback["receipt_refs"], envelope_ref=envelope_ref,
                        split=context["split"], principal_ref=context["principal_ref"],
                        policy_head_ref=context["current_policy_head_ref"],
                        consumed_at=consumed, expires_at=expires,
                        shared_primary_request_consumed=True, shared_primary_binding_replay_blocked=True,
                        external_continuity_verified=False, distributed_policy_fenced=False,
                        trust_source_authenticated_here=False, training_admitted=False,
                        execution_authorized=False, production_authority=False)
            ref = _commit(b"XAVI/WG-SFM/TEACHER-POSTGRES-CONSUMPTION/v1", body)
            cur.execute(
                "INSERT INTO " + TABLE +
                " (request_ref,namespace,binding_ref,consumption_ref,payload,candidate_envelope)"
                " VALUES (%s,%s,%s,%s,%s,%s) ON CONFLICT DO NOTHING",
                (body["request_ref"], body["namespace"], body["binding_ref"], ref,
                 _json(body), _json(envelope)),
            )
            if cur.rowcount != 1:
                raise ValueError("teacher_request_or_binding_already_consumed")
            # The INSERT can block behind another transaction. Recheck policy,
            # revocations and expiry after uniqueness arbitration.
            refreshed = _context(context_provider)
            if refreshed != context:
                raise ValueError("teacher_postgres_context_changed")
            final = clock()
            if type(final) is not int or not consumed <= final < expires:
                raise ValueError("teacher_request_expired_before_commit")
    return dict(body, consumption_ref=ref)


def recover_teacher_candidate(conn, *, expected_consumption_ref, context_provider, clock):
    """Read back an exact consumed envelope for development-only staging.

    The expected consumption identity and context must be supplied by a
    trusted caller. Reverification is current, not historical authorization.
    This operation is repeatable and never grants or consumes a dispatch.
    """
    from psycopg.rows import tuple_row

    _idle(conn)
    with conn.transaction():
        with conn.cursor(row_factory=tuple_row) as cur:
            context = _context(context_provider)
            cur.execute(
                "SELECT namespace,binding_ref,consumption_ref,payload,candidate_envelope"
                " FROM " + TABLE + " WHERE request_ref=%s",
                (context["request_ref"],),
            )
            row = cur.fetchone()
            if row is None or row[0] != context["namespace"] or row[2] != expected_consumption_ref:
                raise ValueError("teacher_postgres_recovery_identity")
            body, envelope = json.loads(row[3]), json.loads(row[4])
            if (_json(body) != row[3] or _json(envelope) != row[4]
                    or type(envelope) is not dict or set(envelope) != {"candidate", "receipts"}):
                raise ValueError("teacher_postgres_recovery_envelope")
            if _commit(b"XAVI/WG-SFM/TEACHER-POSTGRES-CONSUMPTION/v1", body) != row[2]:
                raise ValueError("teacher_postgres_recovery_consumption_digest")
            if _commit(b"XAVI/WG-SFM/TEACHER-ENVELOPE/v1", envelope) != body.get("envelope_ref"):
                raise ValueError("teacher_postgres_recovery_envelope_digest")
            candidate = envelope["candidate"]
            receipts = {}
            for role, receipt in envelope["receipts"].items():
                if (type(receipt) is not dict or set(receipt) != {"payload", "signature"}
                        or type(receipt["signature"]) is not str
                        or len(receipt["signature"]) != 128):
                    raise ValueError("teacher_postgres_recovery_signature")
                sig = bytes.fromhex(receipt["signature"])
                if sig.hex() != receipt["signature"]:
                    raise ValueError("teacher_postgres_recovery_signature")
                receipts[role] = dict(payload=receipt["payload"], signature=sig)
            now = clock()
            readback = verify_teacher_witnesses(candidate, receipts, now=now, **context)
            consumed = body.get("consumed_at")
            expires = min(r["payload"]["expires_at"] for r in receipts.values())
            if type(consumed) is not int or not consumed <= now < expires:
                raise ValueError("teacher_postgres_recovery_time")
            verify_teacher_witnesses(candidate, receipts, now=consumed, **context)
            expected = dict(schema="wg-sfm-teacher-postgres-consumption/v1",
                            request_ref=context["request_ref"], namespace=context["namespace"],
                            binding_ref=readback["binding_ref"], witness_readback_ref=readback["readback_ref"],
                            receipt_refs=readback["receipt_refs"], envelope_ref=body["envelope_ref"],
                            split=context["split"], principal_ref=context["principal_ref"],
                            policy_head_ref=context["current_policy_head_ref"],
                            consumed_at=consumed, expires_at=expires,
                            shared_primary_request_consumed=True, shared_primary_binding_replay_blocked=True,
                            external_continuity_verified=False, distributed_policy_fenced=False,
                            trust_source_authenticated_here=False, training_admitted=False,
                            execution_authorized=False, production_authority=False)
            if _json(expected) != row[3] or row[1] != readback["binding_ref"]:
                raise ValueError("teacher_postgres_recovery_binding")
            if _context(context_provider) != context:
                raise ValueError("teacher_postgres_context_changed")
            final = clock()
            if type(final) is not int or not now <= final < expires:
                raise ValueError("teacher_request_expired_before_commit")
    return dict(schema="wg-sfm-teacher-postgres-recovery/v1",
                candidate=candidate, receipts=receipts,
                consumption=dict(body, consumption_ref=expected_consumption_ref),
                current_witness_readback=readback, read_only=True,
                dispatch_consumed=False, training_admitted=False,
                execution_authorized=False, production_authority=False)

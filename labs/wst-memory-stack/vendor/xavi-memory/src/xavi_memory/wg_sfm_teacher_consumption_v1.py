# SPDX-License-Identifier: MIT
"""Local durable teacher request consumption; no training or execution grant.

A deployment-owned database, trusted context and clock are prerequisites.
This fixture does not establish distributed fencing, policy freshness, external
continuity after database restore, or authority to mutate a learned core.
"""
import copy
import json
import sqlite3

from .wg_sfm_teacher_witness_v1 import verify_teacher_witnesses, _commit

TABLE = "wg_sfm_teacher_consumption_v1"


def _ready(conn):
    if not isinstance(conn, sqlite3.Connection) or conn.in_transaction:
        raise ValueError("top_level_transaction_required")
    if (conn.execute("PRAGMA synchronous").fetchone()[0] < 2
            or conn.execute("PRAGMA journal_mode").fetchone()[0].lower()
            not in ("wal", "delete", "truncate", "persist")
            or not conn.execute("PRAGMA database_list").fetchall()[0][2]):
        raise ValueError("durable_database_required")


def initialize(conn):
    _ready(conn)
    conn.execute("BEGIN IMMEDIATE")
    try:
        conn.execute(
            "CREATE TABLE IF NOT EXISTS " + TABLE + " ("
            "request_ref TEXT PRIMARY KEY NOT NULL, namespace TEXT NOT NULL, "
            "binding_ref TEXT NOT NULL, consumption_ref TEXT NOT NULL UNIQUE, "
            "payload TEXT NOT NULL, UNIQUE(namespace,binding_ref))"
        )
        conn.commit()
    except BaseException:
        conn.rollback()
        raise


def consume_teacher_request(conn, candidate, receipts, *, trusted_roles,
                            namespace, split, principal_ref, current_policy_head_ref,
                            request_ref, revoked_refs, clock, max_dimension,
                            max_vector_bytes):
    """Consume once locally, only for development candidate staging.

    Raw candidate plus receipts are reverified; a caller-supplied readback is
    never accepted. No model call or checkpoint write occurs here. Rollback
    of the database itself requires a separate external continuity anchor.
    """
    _ready(conn)
    if split != "development":
        raise ValueError("teacher_consumption_development_only")
    conn.execute("BEGIN IMMEDIATE")
    try:
        # Keep the exact receipt/candidate snapshot used for verification and
        # expiry checks stable over the remainder of the transaction.
        candidate, receipts = copy.deepcopy(candidate), copy.deepcopy(receipts)
        now = clock()
        readback = verify_teacher_witnesses(
            candidate, receipts, trusted_roles=trusted_roles, namespace=namespace,
            split=split, principal_ref=principal_ref,
            current_policy_head_ref=current_policy_head_ref, request_ref=request_ref,
            revoked_refs=revoked_refs, now=now, max_dimension=max_dimension,
            max_vector_bytes=max_vector_bytes)
        expires = min(r["payload"]["expires_at"] for r in receipts.values())
        if conn.execute("SELECT 1 FROM " + TABLE + " WHERE request_ref=? OR "
                        "(namespace=? AND binding_ref=?)",
                        (request_ref, namespace, readback["binding_ref"])).fetchone():
            raise ValueError("teacher_request_or_binding_already_consumed")
        consumed = clock()
        if type(consumed) is not int or not now <= consumed < expires:
            raise ValueError("teacher_request_expired_before_commit")
        body = dict(schema="wg-sfm-teacher-consumption/v1",
                    request_ref=request_ref, binding_ref=readback["binding_ref"],
                    witness_readback_ref=readback["readback_ref"],
                    receipt_refs=readback["receipt_refs"], namespace=namespace,
                    split=split, principal_ref=principal_ref,
                    policy_head_ref=current_policy_head_ref, consumed_at=consumed,
                    expires_at=expires, local_request_consumed=True,
                    local_binding_replay_blocked=True, distributed_replay_protected=False,
                    external_continuity_verified=False, external_policy_authenticated_here=False,
                    training_admitted=False, execution_authorized=False,
                    production_authority=False)
        ref = _commit(b"XAVI/WG-SFM/TEACHER-CONSUMPTION/v1", body)
        conn.execute("INSERT INTO " + TABLE +
                     " (request_ref,namespace,binding_ref,consumption_ref,payload) VALUES (?,?,?,?,?)",
                     (request_ref, namespace, body["binding_ref"], ref,
                      json.dumps(body, sort_keys=True, separators=(",", ":"),
                                 ensure_ascii=False, allow_nan=False)))
        final = clock()
        if type(final) is not int or not consumed <= final < expires:
            raise ValueError("teacher_request_expired_before_commit")
        conn.commit()
    except BaseException:
        conn.rollback()
        raise
    return dict(body, consumption_ref=ref)

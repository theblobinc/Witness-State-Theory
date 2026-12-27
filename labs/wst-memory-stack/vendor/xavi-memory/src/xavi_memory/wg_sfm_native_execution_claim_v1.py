# SPDX-License-Identifier: MIT
"""Single-primary native checkpoint execution claims; no training executor.

The trusted deployment must authenticate its context and resource lease.
A durable claim is not proof of an executed training step or promotion.
"""
import copy
import json
from psycopg.rows import tuple_row
from .wg_sfm_teacher_witness_v1 import _commit, _ref
from .wg_sfm_teacher_postgres_v1 import _idle, _json, recover_teacher_candidate, TABLE as TEACHER_TABLE
from .wg_sfm_teacher_dispatch_v1 import TABLE as DISPATCH_TABLE, _snapshot, signing_bytes as dispatch_bytes
from .wg_sfm_native_checkpoint_plan_v1 import plan_ref, prepare_native_sample
from .wg_adaptive_representation_v1 import RepresentationProfile

TABLE = "wg_sfm_native_execution_claim_v1"
SCHEMA = "wg-sfm-native-execution-permit/v1"
FIELDS = {"schema","execution_ref","issuer_ref","deployment_ref","executor_ref",
          "lease_ref","reservation_ref","consumption_ref","binding_ref",
          "request_ref","namespace","principal_ref","policy_head_ref",
          "parent_checkpoint_ref","training_plan_ref","issued_at","expires_at"}


def signing_bytes(payload):
    if type(payload) is not dict or set(payload) != FIELDS or payload["schema"] != SCHEMA:
        raise ValueError("native_execution_schema")
    for field in FIELDS - {"schema","namespace","issued_at","expires_at"}:
        _ref(payload[field])
    ns = payload["namespace"]
    if type(ns) is not str or not 1 <= len(ns) <= 256 or not ns.strip():
        raise ValueError("native_execution_namespace")
    start,end = payload["issued_at"],payload["expires_at"]
    if type(start) is not int or type(end) is not int or not 0 <= start < end <= 2**53-1 or end-start > 300:
        raise ValueError("native_execution_lifetime")
    return bytes.fromhex(_commit(b"XAVI/WG-SFM/NATIVE-EXECUTION-PERMIT/v1",payload).split(":")[1])


def initialize(conn):
    _idle(conn)
    with conn.transaction():
        with conn.cursor() as cur:
            cur.execute("""
                CREATE TABLE IF NOT EXISTS wg_sfm_native_execution_claim_v1 (
                    execution_ref TEXT PRIMARY KEY,
                    reservation_ref TEXT NOT NULL UNIQUE
                      REFERENCES wg_sfm_teacher_dispatch_v1(reservation_ref),
                    claim_ref TEXT NOT NULL UNIQUE,
                    payload TEXT NOT NULL
                )
            """)


def _context(provider):
    s=copy.deepcopy(provider())
    if type(s) is not dict or set(s) != {"dispatch_context","execution_trust","deployment_ref",
            "executor_ref","lease_ref","lease_expires_at","plan","target_profile","max_projection_bytes"}:
        raise ValueError("native_execution_context")
    d=_snapshot(lambda:s["dispatch_context"])
    trust=s["execution_trust"]
    if type(trust) is not dict or set(trust)!={"issuer_ref","public_key"}:
        raise ValueError("native_execution_trust")
    _ref(trust["issuer_ref"])
    if type(trust["public_key"]) is not bytes or len(trust["public_key"])!=32:
        raise ValueError("native_execution_key")
    for other in [d["dispatch_trust"],*d["teacher_context"]["trusted_roles"].values()]:
        if trust["issuer_ref"]==other["issuer_ref"] or trust["public_key"]==other["public_key"]:
            raise ValueError("native_execution_role_independence")
    for field in ("deployment_ref","executor_ref","lease_ref"):
        _ref(s[field])
    if type(s["lease_expires_at"]) is not int or not 0<s["lease_expires_at"]<=2**53-1:
        raise ValueError("native_execution_lease")
    if plan_ref(s["plan"])!=d["training_plan_ref"]:
        raise ValueError("native_execution_plan_identity")
    if type(s["target_profile"]) is not dict:
        raise ValueError("native_execution_target")
    RepresentationProfile(**s["target_profile"])
    if type(s["max_projection_bytes"]) is not int or s["max_projection_bytes"]<1:
        raise ValueError("native_execution_budget")
    return s


def _signature(key,signature,message):
    from cryptography.exceptions import InvalidSignature
    from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey
    if type(signature) is not bytes or len(signature)!=64:
        raise ValueError("native_execution_signature_shape")
    try:
        Ed25519PublicKey.from_public_bytes(key).verify(signature,message)
    except InvalidSignature:
        raise ValueError("native_execution_invalid_signature") from None


def claim_execution(conn, permit, *, context_provider, clock):
    return _verify_or_claim(conn,permit,context_provider=context_provider,clock=clock)


def recover_execution_claim(conn, permit, *, expected_claim_ref, context_provider, clock):
    """Reconstruct an existing claim and sample under current trusted context.

    Read-only reconciliation never renews a permit, consumes a new identity,
    starts a worker or authorizes training. A missing claim fails closed.
    """
    _ref(expected_claim_ref)
    return _verify_or_claim(conn,permit,context_provider=context_provider,clock=clock,
                            expected_claim_ref=expected_claim_ref)


def _verify_or_claim(conn, permit, *, context_provider, clock, expected_claim_ref=None, start_request=None):
    _idle(conn)
    permit=copy.deepcopy(permit)
    if type(permit) is not dict or set(permit)!={"payload","signature"}:
        raise ValueError("native_execution_permit_shape")
    p,sig=permit["payload"],permit["signature"]
    message=signing_bytes(p)
    s=_context(context_provider)
    d=s["dispatch_context"]
    c=d["teacher_context"]
    expected=dict(issuer_ref=s["execution_trust"]["issuer_ref"],deployment_ref=s["deployment_ref"],
                  executor_ref=s["executor_ref"],lease_ref=s["lease_ref"],
                  request_ref=c["request_ref"],namespace=c["namespace"],principal_ref=c["principal_ref"],
                  policy_head_ref=c["current_policy_head_ref"],parent_checkpoint_ref=d["parent_checkpoint_ref"],
                  training_plan_ref=d["training_plan_ref"])
    if any(p[k]!=v for k,v in expected.items()):
        raise ValueError("native_execution_context_mismatch")
    _signature(s["execution_trust"]["public_key"],sig,message)
    signed_ref=_commit(b"XAVI/WG-SFM/NATIVE-EXECUTION-SIGNED/v1",
                       {"message":message.hex(),"signature":sig.hex()})
    revoked=c["revoked_refs"]
    if any(v in revoked for v in [signed_ref]+[p[k] for k in FIELDS-{"schema","namespace","issued_at","expires_at"}]):
        raise ValueError("native_execution_revoked")
    first=clock()
    if type(first) is not int or not p["issued_at"]<=first<min(p["expires_at"],s["lease_expires_at"]):
        raise ValueError("native_execution_expired")
    with conn.transaction():
        with conn.cursor(row_factory=tuple_row) as cur:
            cur.execute("SELECT permit_ref,consumption_ref,payload FROM "+DISPATCH_TABLE+
                        " WHERE reservation_ref=%s",(p["reservation_ref"],))
            reserved=cur.fetchone()
    if reserved is None or reserved[1]!=p["consumption_ref"]:
        raise ValueError("native_execution_reservation_identity")
    body=json.loads(reserved[2])
    if _json(body)!=reserved[2] or _commit(b"XAVI/WG-SFM/TEACHER-DISPATCH-RESERVATION/v1",body)!=p["reservation_ref"]:
        raise ValueError("native_execution_reservation_digest")
    dp=body["permit"]
    dm=dispatch_bytes(dp)
    ds=bytes.fromhex(body["permit_signature"])
    _signature(d["dispatch_trust"]["public_key"],ds,dm)
    dr=_commit(b"XAVI/WG-SFM/TEACHER-DISPATCH-SIGNED/v1",{"message":dm.hex(),"signature":ds.hex()})
    if (dp["permit_ref"]!=reserved[0] or dp["issuer_ref"]!=d["dispatch_trust"]["issuer_ref"]
            or any(dp[k]!=p[k] for k in ("consumption_ref","binding_ref","request_ref","namespace",
                    "principal_ref","policy_head_ref","parent_checkpoint_ref","training_plan_ref"))
            or any(v in revoked for v in [dr,dp["permit_ref"],dp["issuer_ref"]])):
        raise ValueError("native_execution_dispatch_binding")
    recovered=recover_teacher_candidate(conn,expected_consumption_ref=p["consumption_ref"],
                   context_provider=lambda:_context(context_provider)["dispatch_context"]["teacher_context"],clock=clock)
    consumed=recovered["consumption"]
    if consumed["binding_ref"]!=p["binding_ref"]:
        raise ValueError("native_execution_teacher_binding")
    expiry=min(dp["expires_at"],consumed["expires_at"])
    reserved_at=body["reserved_at"]
    expected_body=dict(schema="wg-sfm-teacher-dispatch-reservation/v1",permit=dp,
        permit_signature=ds.hex(),signed_permit_ref=dr,reserved_at=reserved_at,expires_at=expiry,
        single_primary_reservation=True,dispatch_executed=False,training_admitted=False,
        execution_authorized=False,production_authority=False,external_continuity_verified=False)
    if (_json(expected_body)!=reserved[2] or type(reserved_at) is not int
            or not max(dp["issued_at"],consumed["consumed_at"])<=reserved_at<=first<expiry):
        raise ValueError("native_execution_reservation_binding")
    sample=prepare_native_sample(recovered["candidate"],s["plan"],expected_plan_ref=p["training_plan_ref"],
        expected_parent_checkpoint_ref=p["parent_checkpoint_ref"],trusted_target_profile=RepresentationProfile(**s["target_profile"]),
        max_dimension=c["max_dimension"],max_vector_bytes=c["max_vector_bytes"],max_projection_bytes=s["max_projection_bytes"])
    sample_ref=_commit(b"XAVI/WG-SFM/NATIVE-EXECUTION-SAMPLE/v1",sample)
    envelope=dict(candidate=recovered["candidate"],receipts={role:dict(payload=r["payload"],signature=r["signature"].hex())
                     for role,r in recovered["receipts"].items()})
    expires=min(expiry,p["expires_at"],s["lease_expires_at"])
    with conn.transaction():
        with conn.cursor(row_factory=tuple_row) as cur:
            cur.execute("SET LOCAL synchronous_commit = on")
            cur.execute("SELECT payload,candidate_envelope FROM "+TEACHER_TABLE+" WHERE consumption_ref=%s FOR UPDATE",
                        (p["consumption_ref"],))
            if cur.fetchone()!=(_json({k:v for k,v in consumed.items() if k!="consumption_ref"}),_json(envelope)):
                raise ValueError("native_execution_teacher_changed")
            cur.execute("SELECT permit_ref,consumption_ref,payload FROM "+DISPATCH_TABLE+" WHERE reservation_ref=%s FOR UPDATE",
                        (p["reservation_ref"],))
            if cur.fetchone()!=reserved:
                raise ValueError("native_execution_reservation_changed")
            now=clock()
            if type(now) is not int or not first<=now<expires:
                raise ValueError("native_execution_expired")
            claim=dict(schema="wg-sfm-native-execution-claim/v1",permit=p,permit_signature=sig.hex(),
                       signed_permit_ref=signed_ref,sample_ref=sample_ref,claimed_at=now,expires_at=expires,
                       single_primary_claim=True,execution_permit_verified=True,execution_started=False,
                       training_admitted=False,execution_authorized=False,production_authority=False,
                       promotion_authority=False,external_continuity_verified=False)
            if expected_claim_ref is None:
                ref=_commit(b"XAVI/WG-SFM/NATIVE-EXECUTION-CLAIM/v1",claim)
                cur.execute("INSERT INTO "+TABLE+" (execution_ref,reservation_ref,claim_ref,payload) VALUES (%s,%s,%s,%s)"
                            " ON CONFLICT DO NOTHING",(p["execution_ref"],p["reservation_ref"],ref,_json(claim)))
                if cur.rowcount!=1:
                    raise ValueError("native_execution_already_claimed")
            else:
                cur.execute("SELECT reservation_ref,claim_ref,payload FROM "+TABLE+
                            " WHERE execution_ref=%s FOR UPDATE",(p["execution_ref"],))
                row=cur.fetchone()
                if row is None or row[:2]!=(p["reservation_ref"],expected_claim_ref):
                    raise ValueError("native_execution_claim_identity")
                stored=json.loads(row[2])
                claimed=stored.get("claimed_at")
                if type(claimed) is not int or not max(reserved_at,p["issued_at"])<=claimed<=now:
                    raise ValueError("native_execution_claim_time")
                claim["claimed_at"]=claimed
                ref=_commit(b"XAVI/WG-SFM/NATIVE-EXECUTION-CLAIM/v1",claim)
                if ref!=expected_claim_ref or _json(claim)!=row[2]:
                    raise ValueError("native_execution_claim_binding")
            if _context(context_provider)!=s:
                raise ValueError("native_execution_context_changed")
            final=clock()
            if type(final) is not int or not now<=final<expires:
                raise ValueError("native_execution_expired")
    result=dict(claim,claim_ref=ref)
    if expected_claim_ref is not None:
        return dict(schema="wg-sfm-native-execution-recovery/v1",claim=result,
                    sample=sample,read_only=True,execution_started=False,
                    training_admitted=False,execution_authorized=False,
                    production_authority=False,promotion_authority=False)
    return result

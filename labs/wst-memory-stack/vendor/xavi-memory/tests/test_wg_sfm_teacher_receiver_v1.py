"""Independent Memory-side wire-contract regression tests (synthetic evidence)."""
import hashlib
import json
import struct

import pytest

from xavi_memory.wg_adaptive_representation_v1 import verify_recurrent_teacher_candidate


def digest(data):
    return "shake256-512:" + hashlib.shake_256(data).hexdigest(64)


def seal(candidate):
    binding = {k: v for k, v in candidate.items()
               if k not in ("input_values", "target_values", "binding_digest")}
    candidate["binding_digest"] = digest(
        b"XAVI/WG-SFM/RECURRENT-TEACHER/v1\x00" +
        json.dumps(binding, sort_keys=True, separators=(",", ":"),
                   ensure_ascii=False, allow_nan=False).encode("utf-8"))
    return candidate


def fixture():
    def profile(name, dim):
        return dict(encoder_id=name, encoder_digest=digest(name.encode()),
                    space_id=name + "-space", modality="reasoning", dimension=dim,
                    metric="l2", encoding="float32-le", normalization="none")
    x, y = [1.0, 2.0, 3.0, 4.0], [1.0, 2.0, 3.0, 4.0, 5.0, 6.0]
    return seal(dict(
        schema="wg-sfm-recurrent-teacher-candidate/v1",
        teacher_id="wg-sfm-python-shared-cell-v1",
        input_profile=profile("input", 4), target_profile=profile("target", 6),
        input_values=x, target_values=y,
        input_vector_digest=digest(struct.pack("<4f", *x)),
        target_vector_digest=digest(struct.pack("<6f", *y)),
        vector_bytes=40, source_ref=digest(b"source"),
        outcome_ref=digest(b"outcome"), promotion_witness_ref=digest(b"promotion"),
        proposal_only=True, source_witness_verified=False, outcome_witness_verified=False,
        promotion_witness_verified=False, encoder_verified=False, training_authority=False,
        production_authority=False, profile_id="WG-SFM-SHARED-CELL-PY/1",
        proposal_authority=False, truth_authority=False, proof_authority=False,
        promotion_authority=False, execution_authority=False, external_mutation_authority=False,
        self_model_write_authority=False, self_kernel_write_authority=False,
        witness_gate_required=True, positive_cross_training_requires_promotion_witness=True,
        negative_outcome_trains_sfm_avoidance_only=True,
    ))


def verify(candidate, **limits):
    return verify_recurrent_teacher_candidate(
        candidate, **dict(dict(max_dimension=16, max_vector_bytes=40), **limits))


def _signed_fixture():
    from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
    from cryptography.hazmat.primitives.serialization import Encoding, PublicFormat
    from xavi_memory.wg_sfm_teacher_witness_v1 import ROLES, SCHEMA, signing_bytes
    candidate = fixture()
    context = dict(namespace="tenant-a", split="development",
                   principal_ref=digest(b"principal"), current_policy_head_ref=digest(b"policy"),
                   request_ref=digest(b"request"), revoked_refs=set(), now=100,
                   max_dimension=16, max_vector_bytes=40)
    keys, trusted, receipts = {}, {}, {}
    for role, field in ROLES.items():
        key = Ed25519PrivateKey.from_private_bytes(hashlib.sha256(role.encode()).digest())
        issuer = digest(role.encode())
        keys[role] = key
        trusted[role] = dict(issuer_ref=issuer, public_key=key.public_key().public_bytes(
            Encoding.Raw, PublicFormat.Raw))
        payload = dict(schema=SCHEMA, role=role, binding_ref=candidate["binding_digest"],
                       witness_ref=candidate[field], issuer_ref=issuer,
                       namespace=context["namespace"], split=context["split"],
                       principal_ref=context["principal_ref"],
                       policy_head_ref=context["current_policy_head_ref"],
                       request_ref=context["request_ref"], issued_at=90, expires_at=110)
        receipts[role] = dict(payload=payload, signature=key.sign(signing_bytes(payload)))
    return candidate, receipts, trusted, context, keys


def _verify_signed(candidate, receipts, trusted, context):
    from xavi_memory.wg_sfm_teacher_witness_v1 import verify_teacher_witnesses
    return verify_teacher_witnesses(candidate, receipts, trusted_roles=trusted, **context)


def test_signed_teacher_readback_is_not_admission():
    c, r, t, ctx, _ = _signed_fixture()
    result = _verify_signed(c, r, t, ctx)
    assert result["role_signatures_verified"] is True
    assert set(result["receipt_refs"]) == {"source", "outcome", "promotion"}
    for field in ("training_admitted", "request_consumed", "replay_protected",
                  "execution_authorized", "production_authority", "semantic_truth_verified"):
        assert result[field] is False


@pytest.mark.parametrize("field,value", [
    ("namespace", "tenant-b"), ("split", "heldout"), ("now", 110),
    ("request_ref", digest(b"wrong-request")),
    ("principal_ref", digest(b"wrong-principal")),
    ("current_policy_head_ref", digest(b"wrong-policy")),
])
def test_signed_teacher_context_mismatch(field, value):
    c, r, t, ctx, _ = _signed_fixture()
    ctx[field] = value
    with pytest.raises(ValueError):
        _verify_signed(c, r, t, ctx)


def test_signed_teacher_revoked():
    c, r, t, ctx, _ = _signed_fixture()
    ctx["revoked_refs"].add(t["outcome"]["issuer_ref"])
    with pytest.raises(ValueError):
        _verify_signed(c, r, t, ctx)


def test_signed_teacher_corrupted_signature():
    c, r, t, ctx, _ = _signed_fixture()
    r["source"]["signature"] = bytes(64)
    with pytest.raises(ValueError):
        _verify_signed(c, r, t, ctx)


def test_signed_teacher_missing_role():
    c, r, t, ctx, _ = _signed_fixture()
    del r["promotion"]
    with pytest.raises(ValueError):
        _verify_signed(c, r, t, ctx)


def test_signed_teacher_reused_key():
    c, r, t, ctx, _ = _signed_fixture()
    t["outcome"]["public_key"] = t["source"]["public_key"]
    with pytest.raises(ValueError):
        _verify_signed(c, r, t, ctx)


def test_signed_teacher_resealed_candidate_rejected():
    c, r, t, ctx, _ = _signed_fixture()
    c["target_profile"]["encoder_id"] = "different-encoder"
    with pytest.raises(ValueError):
        _verify_signed(seal(c), r, t, ctx)


def test_signed_teacher_role_swap():
    c, r, t, ctx, _ = _signed_fixture()
    r["source"], r["outcome"] = r["outcome"], r["source"]
    with pytest.raises(ValueError):
        _verify_signed(c, r, t, ctx)


def _consume(conn, signed, *, clock=lambda: 100):
    from xavi_memory.wg_sfm_teacher_consumption_v1 import consume_teacher_request
    c, r, t, ctx, _ = signed
    return consume_teacher_request(conn, c, r, trusted_roles=t, clock=clock,
                                   **{k: v for k, v in ctx.items() if k != "now"})


def _ledger(path):
    import sqlite3
    from xavi_memory.wg_sfm_teacher_consumption_v1 import initialize
    conn = sqlite3.connect(path)
    conn.execute("PRAGMA synchronous=FULL")
    initialize(conn)
    return conn


def test_consumption_is_durable_and_not_training(tmp_path):
    from xavi_memory.wg_sfm_teacher_consumption_v1 import TABLE
    path = tmp_path / "teacher.sqlite"
    signed = _signed_fixture()
    with _ledger(path) as conn:
        result = _consume(conn, signed)
        assert result["local_request_consumed"] is True
        assert result["local_binding_replay_blocked"] is True
        for key in ("training_admitted", "execution_authorized", "production_authority",
                    "distributed_replay_protected", "external_continuity_verified"):
            assert result[key] is False
    conn.close()
    with _ledger(path) as reopened:
        assert reopened.execute("SELECT count(*) FROM " + TABLE).fetchone()[0] == 1
        with pytest.raises(ValueError, match="already_consumed"):
            _consume(reopened, signed)
    reopened.close()


def test_consumption_rejects_reissued_binding(tmp_path):
    from xavi_memory.wg_sfm_teacher_witness_v1 import signing_bytes
    signed = _signed_fixture()
    c, receipts, trust, ctx, keys = signed
    with _ledger(tmp_path / "teacher.sqlite") as conn:
        _consume(conn, signed)
        ctx["request_ref"] = digest(b"new-request")
        for role, receipt in receipts.items():
            receipt["payload"]["request_ref"] = ctx["request_ref"]
            receipt["signature"] = keys[role].sign(signing_bytes(receipt["payload"]))
        with pytest.raises(ValueError, match="already_consumed"):
            _consume(conn, signed)
    conn.close()


@pytest.mark.parametrize("ticks", [[100, 110], [100, 101, 110], [100, 101, 99]])
def test_consumption_expiry_rolls_back(tmp_path, ticks):
    from xavi_memory.wg_sfm_teacher_consumption_v1 import TABLE
    signed = _signed_fixture()
    times = iter(ticks)
    with _ledger(tmp_path / "teacher.sqlite") as conn:
        with pytest.raises(ValueError, match="expired_before_commit"):
            _consume(conn, signed, clock=lambda: next(times))
        assert not conn.in_transaction
        assert conn.execute("SELECT count(*) FROM " + TABLE).fetchone()[0] == 0
        assert _consume(conn, signed)["local_request_consumed"]
    conn.close()


def test_consumption_requires_development(tmp_path):
    from xavi_memory.wg_sfm_teacher_consumption_v1 import TABLE
    signed = _signed_fixture()
    signed[3]["split"] = "heldout"
    with _ledger(tmp_path / "teacher.sqlite") as conn:
        with pytest.raises(ValueError, match="development_only"):
            _consume(conn, signed)
        assert conn.execute("SELECT count(*) FROM " + TABLE).fetchone()[0] == 0
    conn.close()


def test_consumption_rejects_bad_signature_without_write(tmp_path):
    from xavi_memory.wg_sfm_teacher_consumption_v1 import TABLE
    signed = _signed_fixture()
    signed[1]["promotion"]["signature"] = bytes(64)
    with _ledger(tmp_path / "teacher.sqlite") as conn:
        with pytest.raises(ValueError, match="invalid_signature"):
            _consume(conn, signed)
        assert conn.execute("SELECT count(*) FROM " + TABLE).fetchone()[0] == 0
    conn.close()


def test_consumption_requires_durable_top_level_transaction(tmp_path):
    import sqlite3
    from xavi_memory.wg_sfm_teacher_consumption_v1 import initialize
    conn = sqlite3.connect(":memory:")
    with pytest.raises(ValueError, match="durable_database_required"):
        initialize(conn)
    conn.close()
    with _ledger(tmp_path / "teacher.sqlite") as conn:
        conn.execute("BEGIN")
        with pytest.raises(ValueError, match="top_level_transaction_required"):
            _consume(conn, _signed_fixture())
        conn.rollback()
        conn.execute("PRAGMA synchronous=OFF")
        with pytest.raises(ValueError, match="durable_database_required"):
            _consume(conn, _signed_fixture())
    conn.close()


def test_consumption_concurrent_single_winner(tmp_path):
    from concurrent.futures import ThreadPoolExecutor
    from threading import Barrier
    path = tmp_path / "teacher.sqlite"
    _ledger(path).close()
    barrier = Barrier(2)
    def attempt():
        conn = _ledger(path)
        try:
            barrier.wait(timeout=10)
            try:
                _consume(conn, _signed_fixture())
                return "consumed"
            except ValueError as exc:
                assert "already_consumed" in str(exc)
                return "duplicate"
        finally:
            conn.close()
    with ThreadPoolExecutor(max_workers=2) as pool:
        results = list(pool.map(lambda _: attempt(), range(2)))
    assert sorted(results) == ["consumed", "duplicate"]


@pytest.fixture
def postgres_teacher():
    import os
    import uuid
    import psycopg
    from xavi_memory.wg_sfm_teacher_postgres_v1 import initialize
    from xavi_memory.wg_sfm_teacher_witness_v1 import signing_bytes
    dsn = os.environ.get("XAVI_DISPOSABLE_STATE_CAS_DSN")
    if not dsn:
        pytest.skip("requires disposable PostgreSQL")
    c, r, t, ctx, keys = _signed_fixture()
    ctx = dict(ctx, trusted_roles=t, namespace="teacher-test-" + uuid.uuid4().hex,
               request_ref=digest(uuid.uuid4().bytes))
    ctx.pop("now")
    for role, receipt in r.items():
        receipt["payload"].update(namespace=ctx["namespace"], request_ref=ctx["request_ref"])
        receipt["signature"] = keys[role].sign(signing_bytes(receipt["payload"]))
    with psycopg.connect(dsn) as conn:
        initialize(conn)
    return dsn, c, r, ctx, keys


def _pg_teacher(fixture, *, provider=None, clock=lambda:100):
    import psycopg
    from xavi_memory.wg_sfm_teacher_postgres_v1 import consume_teacher_request
    dsn, c, r, ctx, _ = fixture
    with psycopg.connect(dsn) as conn:
        return consume_teacher_request(conn,c,r,context_provider=provider or (lambda:ctx),clock=clock)


def test_postgres_teacher_durable_single_use(postgres_teacher):
    import psycopg
    from xavi_memory.wg_sfm_teacher_postgres_v1 import TABLE
    dsn,c,r,ctx,_=postgres_teacher
    result=_pg_teacher(postgres_teacher)
    assert result["shared_primary_request_consumed"] is True
    assert result["shared_primary_binding_replay_blocked"] is True
    for field in ("training_admitted","execution_authorized","production_authority",
                  "external_continuity_verified","distributed_policy_fenced"):
        assert result[field] is False
    with psycopg.connect(dsn) as conn:
        row=conn.execute("SELECT payload,candidate_envelope FROM "+TABLE+
                         " WHERE request_ref=%s",(ctx["request_ref"],)).fetchone()
        assert json.loads(row[0])["binding_ref"]==c["binding_digest"]
        assert json.loads(row[1])["candidate"]==c
        assert json.loads(row[1])["receipts"]["source"]["signature"]==r["source"]["signature"].hex()
    with pytest.raises(ValueError,match="already_consumed"):
        _pg_teacher(postgres_teacher)


def test_postgres_teacher_reissued_binding(postgres_teacher):
    import copy
    from xavi_memory.wg_sfm_teacher_witness_v1 import signing_bytes
    dsn,c,r,ctx,keys=postgres_teacher
    _pg_teacher(postgres_teacher)
    ctx=dict(ctx,request_ref=digest(b"reissued-"+ctx["request_ref"].encode()))
    r=copy.deepcopy(r)
    for role, receipt in r.items():
        receipt["payload"]["request_ref"]=ctx["request_ref"]
        receipt["signature"]=keys[role].sign(signing_bytes(receipt["payload"]))
    with pytest.raises(ValueError,match="already_consumed"):
        _pg_teacher((dsn,c,r,ctx,keys))


@pytest.mark.parametrize("ticks",[[100,110],[100,101,110],[100,101,99]])
def test_postgres_teacher_expiry_rollback(postgres_teacher,ticks):
    clock=iter(ticks).__next__
    with pytest.raises(ValueError,match="expired_before_commit"):
        _pg_teacher(postgres_teacher,clock=clock)
    assert _pg_teacher(postgres_teacher)["shared_primary_request_consumed"]


def test_postgres_teacher_policy_refresh_rollback(postgres_teacher):
    _,_,_,ctx,_=postgres_teacher
    changes=iter([ctx,dict(ctx,current_policy_head_ref=digest(b"new-policy"))])
    with pytest.raises(ValueError,match="context_changed"):
        _pg_teacher(postgres_teacher,provider=changes.__next__)
    assert _pg_teacher(postgres_teacher)["shared_primary_request_consumed"]


def test_postgres_teacher_signature_failure_rolls_back(postgres_teacher):
    import copy
    dsn,c,r,ctx,keys=postgres_teacher
    bad=copy.deepcopy(r)
    bad["promotion"]["signature"]=bytes(64)
    with pytest.raises(ValueError,match="invalid_signature"):
        _pg_teacher((dsn,c,bad,ctx,keys))
    assert _pg_teacher(postgres_teacher)["shared_primary_request_consumed"]


def test_postgres_teacher_concurrent_single_winner(postgres_teacher):
    from concurrent.futures import ThreadPoolExecutor
    from threading import Barrier
    barrier=Barrier(2)
    def run(_):
        barrier.wait(timeout=10)
        try:
            _pg_teacher(postgres_teacher)
            return True
        except ValueError as exc:
            assert "already_consumed" in str(exc)
            return False
    with ThreadPoolExecutor(max_workers=2) as pool:
        assert sorted(pool.map(run,range(2)))==[False,True]


def test_postgres_teacher_nested_transaction_rejected(postgres_teacher):
    import psycopg
    from xavi_memory.wg_sfm_teacher_postgres_v1 import consume_teacher_request
    dsn,c,r,ctx,_=postgres_teacher
    with psycopg.connect(dsn) as conn:
        with conn.transaction():
            with pytest.raises(ValueError,match="top_level_transaction_required"):
                consume_teacher_request(conn,c,r,context_provider=lambda:ctx,clock=lambda:100)
    assert _pg_teacher(postgres_teacher)["shared_primary_request_consumed"]


def _pg_recover(fixture, ref, *, provider=None, clock=lambda:101):
    import psycopg
    from xavi_memory.wg_sfm_teacher_postgres_v1 import recover_teacher_candidate
    dsn,c,r,ctx,_=fixture
    with psycopg.connect(dsn) as conn:
        return recover_teacher_candidate(conn,expected_consumption_ref=ref,
            context_provider=provider or (lambda:ctx),clock=clock)


def test_postgres_teacher_recovery_exact_read_only(postgres_teacher):
    _,c,r,ctx,_=postgres_teacher
    consumed=_pg_teacher(postgres_teacher)
    restored=_pg_recover(postgres_teacher,consumed["consumption_ref"])
    assert restored["candidate"]==c and restored["receipts"]==r
    assert restored["consumption"]==consumed
    assert restored["read_only"] is True
    for field in ("dispatch_consumed","training_admitted","execution_authorized","production_authority"):
        assert restored[field] is False
    assert _pg_recover(postgres_teacher,consumed["consumption_ref"])==restored


def test_postgres_teacher_recovery_wrong_identity(postgres_teacher):
    consumed=_pg_teacher(postgres_teacher)
    with pytest.raises(ValueError,match="recovery_identity"):
        _pg_recover(postgres_teacher,digest(b"wrong-consumption"))


@pytest.mark.parametrize("change",["expiry","revocation","policy"])
def test_postgres_teacher_recovery_rechecks_authority(postgres_teacher,change):
    _,_,_,ctx,_=postgres_teacher
    consumed=_pg_teacher(postgres_teacher)
    clock=lambda:110 if change=="expiry" else 101
    context=dict(ctx)
    if change=="revocation":
        context["revoked_refs"]={ctx["request_ref"]}
    if change=="policy":
        context["current_policy_head_ref"]=digest(b"new-policy")
    with pytest.raises(ValueError):
        _pg_recover(postgres_teacher,consumed["consumption_ref"],provider=lambda:context,clock=clock)


def test_postgres_teacher_recovery_envelope_tamper(postgres_teacher):
    import psycopg
    from xavi_memory.wg_sfm_teacher_postgres_v1 import TABLE
    dsn,_,_,ctx,_=postgres_teacher
    consumed=_pg_teacher(postgres_teacher)
    with psycopg.connect(dsn) as conn:
        conn.execute("UPDATE "+TABLE+" SET candidate_envelope=%s WHERE request_ref=%s",
                     ('{"candidate":{},"receipts":{}}',ctx["request_ref"]))
    with pytest.raises(ValueError,match="recovery_envelope_digest"):
        _pg_recover(postgres_teacher,consumed["consumption_ref"])


@pytest.fixture
def postgres_dispatch(postgres_teacher):
    import psycopg
    from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
    from cryptography.hazmat.primitives.serialization import Encoding, PublicFormat
    from xavi_memory.wg_sfm_teacher_dispatch_v1 import initialize, SCHEMA, signing_bytes
    dsn,c,r,ctx,_ = postgres_teacher
    consumed = _pg_teacher(postgres_teacher)
    key = Ed25519PrivateKey.from_private_bytes(hashlib.sha256(b"dispatch-independent").digest())
    issuer = digest(b"dispatch-issuer")
    provider = dict(teacher_context=ctx,
                    dispatch_trust=dict(issuer_ref=issuer, public_key=key.public_key().public_bytes(
                        Encoding.Raw, PublicFormat.Raw)),
                    parent_checkpoint_ref=digest(b"parent-checkpoint"),
                    training_plan_ref=digest(b"training-plan"))
    payload = dict(schema=SCHEMA, permit_ref=digest(b"permit-"+ctx["request_ref"].encode()),
                   issuer_ref=issuer, consumption_ref=consumed["consumption_ref"],
                   binding_ref=c["binding_digest"], request_ref=ctx["request_ref"],
                   namespace=ctx["namespace"], principal_ref=ctx["principal_ref"],
                   policy_head_ref=ctx["current_policy_head_ref"],
                   parent_checkpoint_ref=provider["parent_checkpoint_ref"],
                   training_plan_ref=provider["training_plan_ref"], issued_at=100, expires_at=109)
    permit=dict(payload=payload,signature=key.sign(signing_bytes(payload)))
    with psycopg.connect(dsn) as conn:
        initialize(conn)
    return dsn,permit,provider,key


def _reserve_dispatch(fixture, *, provider=None, clock=lambda:101):
    import psycopg
    from xavi_memory.wg_sfm_teacher_dispatch_v1 import reserve_dispatch
    dsn,permit,context,_=fixture
    with psycopg.connect(dsn) as conn:
        return reserve_dispatch(conn,permit,context_provider=provider or (lambda:context),clock=clock)


def test_postgres_dispatch_reservation_is_not_training(postgres_dispatch):
    import psycopg
    from xavi_memory.wg_sfm_teacher_dispatch_v1 import TABLE
    dsn,permit,_,_=postgres_dispatch
    result=_reserve_dispatch(postgres_dispatch)
    assert result["single_primary_reservation"] is True
    for field in ("dispatch_executed","training_admitted","execution_authorized","production_authority"):
        assert result[field] is False
    with psycopg.connect(dsn) as conn:
        row=conn.execute("SELECT reservation_ref,payload FROM "+TABLE+" WHERE permit_ref=%s",
                         (permit["payload"]["permit_ref"],)).fetchone()
    assert row[0]==result["reservation_ref"]
    assert json.loads(row[1])["permit"]==permit["payload"]
    with pytest.raises(ValueError,match="already_reserved"):
        _reserve_dispatch(postgres_dispatch)


def test_postgres_dispatch_reissued_permit_rejected(postgres_dispatch):
    import copy
    from xavi_memory.wg_sfm_teacher_dispatch_v1 import signing_bytes
    dsn,permit,ctx,key=postgres_dispatch
    _reserve_dispatch(postgres_dispatch)
    another=copy.deepcopy(permit)
    another["payload"]["permit_ref"]=digest(b"reissue-"+permit["payload"]["permit_ref"].encode())
    another["signature"]=key.sign(signing_bytes(another["payload"]))
    with pytest.raises(ValueError,match="already_reserved"):
        _reserve_dispatch((dsn,another,ctx,key))


@pytest.mark.parametrize("field",["parent_checkpoint_ref","training_plan_ref","binding_ref"])
def test_postgres_dispatch_wrong_binding(postgres_dispatch,field):
    import copy
    from xavi_memory.wg_sfm_teacher_dispatch_v1 import signing_bytes
    dsn,permit,ctx,key=postgres_dispatch
    bad=copy.deepcopy(permit)
    bad["payload"][field]=digest(b"wrong")
    bad["signature"]=key.sign(signing_bytes(bad["payload"]))
    with pytest.raises(ValueError,match="context_mismatch|dispatch_binding"):
        _reserve_dispatch((dsn,bad,ctx,key))
    assert _reserve_dispatch(postgres_dispatch)["single_primary_reservation"]


def test_postgres_dispatch_invalid_signature(postgres_dispatch):
    dsn,permit,ctx,key=postgres_dispatch
    bad=dict(permit,signature=bytes(64))
    with pytest.raises(ValueError,match="invalid_signature"):
        _reserve_dispatch((dsn,bad,ctx,key))
    assert _reserve_dispatch(postgres_dispatch)["single_primary_reservation"]


def test_postgres_dispatch_independent_key_required(postgres_dispatch):
    dsn,permit,ctx,key=postgres_dispatch
    bad=dict(ctx,dispatch_trust=ctx["teacher_context"]["trusted_roles"]["source"])
    with pytest.raises(ValueError,match="role_independence"):
        _reserve_dispatch((dsn,permit,bad,key))
    assert _reserve_dispatch(postgres_dispatch)["single_primary_reservation"]


def test_postgres_dispatch_expiry_after_insert_rolls_back(postgres_dispatch):
    clock=iter([101,101,101,101,109]).__next__
    with pytest.raises(ValueError,match="dispatch_expired"):
        _reserve_dispatch(postgres_dispatch,clock=clock)
    assert _reserve_dispatch(postgres_dispatch)["single_primary_reservation"]


def test_postgres_dispatch_context_change_rolls_back(postgres_dispatch):
    _,_,ctx,_=postgres_dispatch
    changed=dict(ctx,training_plan_ref=digest(b"changed-plan"))
    provider=iter([ctx,ctx,ctx,changed]).__next__
    with pytest.raises(ValueError,match="context_changed"):
        _reserve_dispatch(postgres_dispatch,provider=provider)
    assert _reserve_dispatch(postgres_dispatch)["single_primary_reservation"]


def test_postgres_dispatch_concurrent_single_winner(postgres_dispatch):
    from concurrent.futures import ThreadPoolExecutor
    from threading import Barrier
    barrier=Barrier(2)
    def run(_):
        barrier.wait(timeout=10)
        try:
            _reserve_dispatch(postgres_dispatch)
            return True
        except ValueError as exc:
            assert "already_reserved" in str(exc)
            return False
    with ThreadPoolExecutor(max_workers=2) as pool:
        assert sorted(pool.map(run,range(2)))==[False,True]


def _native_plan_fixture():
    from xavi_memory.wg_sfm_native_checkpoint_plan_v1 import SCHEMA
    candidate = fixture()
    plan = dict(schema=SCHEMA, parent_checkpoint_ref=digest(b"parent"),
                binding_ref=candidate["binding_digest"],
                input_profile=dict(candidate["input_profile"]),
                target_profile=dict(candidate["target_profile"]),
                state_dim=6, learning_rate_ppm=10000, max_grad_norm_milli=5000,
                steps=1, max_projection_bytes=1024, state_update=False,
                target_transform="exact-native-state", input_normalization="native-unit-l2",
                target_normalization="native-unit-l2")
    return candidate, plan


def _prepare_native_plan(candidate, plan, **overrides):
    from xavi_memory.wg_sfm_native_checkpoint_plan_v1 import plan_ref, prepare_native_sample
    from xavi_memory.wg_adaptive_representation_v1 import RepresentationProfile
    context = dict(expected_plan_ref=plan_ref(plan),
                   expected_parent_checkpoint_ref=plan["parent_checkpoint_ref"],
                   trusted_target_profile=RepresentationProfile(**candidate["target_profile"]),
                   max_dimension=16, max_vector_bytes=40, max_projection_bytes=1024)
    context.update(overrides)
    return prepare_native_sample(candidate,plan,**context)


def test_native_checkpoint_sample_exact_profile_and_no_authority():
    from xavi_memory.wg_sfm_teacher_witness_v1 import _commit
    c,p=_native_plan_fixture()
    result=_prepare_native_plan(c,p)
    expected=_commit(b"XAVI/WG-ARP/RECURRENT-INPUT/v1",c["input_profile"])
    assert result["modality"]=="arp-profile:"+expected
    assert result["input_vector"]==c["input_values"]
    assert result["teacher_vector"]==c["target_values"]
    assert result["projection_parameter_bytes"]==8*6*5
    assert result["learning_rate"]==0.01
    for field in ("update_state","training_admitted","execution_authorized",
                  "production_authority","promotion_authority"):
        assert result[field] is False


@pytest.mark.parametrize("field,value",[
    ("steps",2),("state_update",True),("state_dim",5),
    ("target_transform","implicit-projection"),("learning_rate_ppm",True),
    ("max_grad_norm_milli",5001),("target_normalization","none"),
])
def test_native_checkpoint_plan_rejects_unsupported_mode(field,value):
    from xavi_memory.wg_sfm_native_checkpoint_plan_v1 import plan_ref
    _,p=_native_plan_fixture()
    p[field]=value
    with pytest.raises(ValueError):
        plan_ref(p)


def test_native_checkpoint_plan_rejects_same_width_wrong_target():
    from xavi_memory.wg_adaptive_representation_v1 import RepresentationProfile
    c,p=_native_plan_fixture()
    wrong=RepresentationProfile(**dict(c["target_profile"],space_id="wrong-state-space"))
    with pytest.raises(ValueError,match="profile_binding"):
        _prepare_native_plan(c,p,trusted_target_profile=wrong)


@pytest.mark.parametrize("field",["expected_plan_ref","expected_parent_checkpoint_ref"])
def test_native_checkpoint_plan_rejects_wrong_identity(field):
    c,p=_native_plan_fixture()
    with pytest.raises(ValueError,match="plan_identity"):
        _prepare_native_plan(c,p,**{field:digest(b"wrong")})


def test_native_checkpoint_plan_rejects_dimension_projection():
    from xavi_memory.wg_sfm_native_checkpoint_plan_v1 import plan_ref
    _,p=_native_plan_fixture()
    p["state_dim"]=8
    with pytest.raises(ValueError,match="target_dimension"):
        plan_ref(p)


def test_native_checkpoint_plan_enforces_projection_ceiling():
    c,p=_native_plan_fixture()
    with pytest.raises(ValueError,match="projection_budget"):
        _prepare_native_plan(c,p,max_projection_bytes=239)


def test_native_checkpoint_plan_rejects_candidate_binding_change():
    c,p=_native_plan_fixture()
    c["source_ref"]=digest(b"other-source")
    seal(c)
    with pytest.raises(ValueError,match="profile_binding"):
        _prepare_native_plan(c,p)


@pytest.fixture
def postgres_execution(postgres_dispatch):
    import copy
    import psycopg
    from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
    from cryptography.hazmat.primitives.serialization import Encoding, PublicFormat
    from xavi_memory.wg_sfm_teacher_dispatch_v1 import signing_bytes as dispatch_bytes
    from xavi_memory.wg_sfm_native_checkpoint_plan_v1 import plan_ref
    from xavi_memory.wg_sfm_native_execution_claim_v1 import initialize,SCHEMA,signing_bytes
    dsn,dp,dctx,dkey=copy.deepcopy(postgres_dispatch[:3])+(postgres_dispatch[3],)
    candidate,plan=_native_plan_fixture()
    plan["parent_checkpoint_ref"]=dctx["parent_checkpoint_ref"]
    dctx["training_plan_ref"]=plan_ref(plan)
    dp["payload"]["training_plan_ref"]=dctx["training_plan_ref"]
    dp["signature"]=dkey.sign(dispatch_bytes(dp["payload"]))
    reservation=_reserve_dispatch((dsn,dp,dctx,dkey))
    key=Ed25519PrivateKey.from_private_bytes(hashlib.sha256(b"execution-independent").digest())
    ctx=dict(dispatch_context=dctx,execution_trust=dict(issuer_ref=digest(b"execution-issuer"),
             public_key=key.public_key().public_bytes(Encoding.Raw,PublicFormat.Raw)),
             deployment_ref=digest(b"deployment"),executor_ref=digest(b"executor"),
             lease_ref=digest(b"lease"),lease_expires_at=108,plan=plan,
             target_profile=candidate["target_profile"],max_projection_bytes=1024)
    p={k:dp["payload"][k] for k in ("consumption_ref","binding_ref","request_ref","namespace",
                                   "principal_ref","policy_head_ref","parent_checkpoint_ref","training_plan_ref")}
    p.update(schema=SCHEMA,execution_ref=digest(b"execution-"+p["request_ref"].encode()),
             issuer_ref=ctx["execution_trust"]["issuer_ref"],deployment_ref=ctx["deployment_ref"],
             executor_ref=ctx["executor_ref"],lease_ref=ctx["lease_ref"],
             reservation_ref=reservation["reservation_ref"],issued_at=101,expires_at=109)
    permit=dict(payload=p,signature=key.sign(signing_bytes(p)))
    with psycopg.connect(dsn) as conn:
        initialize(conn)
    return dsn,permit,ctx,key


def _claim_native_execution(fixture, *, provider=None, clock=lambda:102):
    import psycopg
    from xavi_memory.wg_sfm_native_execution_claim_v1 import claim_execution
    dsn,permit,ctx,_=fixture
    with psycopg.connect(dsn) as conn:
        return claim_execution(conn,permit,context_provider=provider or (lambda:ctx),clock=clock)


def test_native_execution_claim_is_durable_but_not_training(postgres_execution):
    import psycopg
    from xavi_memory.wg_sfm_native_execution_claim_v1 import TABLE
    dsn,permit,_,_=postgres_execution
    result=_claim_native_execution(postgres_execution)
    assert result["single_primary_claim"] is True
    assert result["execution_permit_verified"] is True
    for flag in ("execution_started","training_admitted","execution_authorized","production_authority","promotion_authority"):
        assert result[flag] is False
    with psycopg.connect(dsn) as conn:
        row=conn.execute("SELECT claim_ref,payload FROM "+TABLE+" WHERE execution_ref=%s",
                         (permit["payload"]["execution_ref"],)).fetchone()
    assert row[0]==result["claim_ref"]
    assert json.loads(row[1])["permit"]==permit["payload"]
    with pytest.raises(ValueError,match="already_claimed"):
        _claim_native_execution(postgres_execution)


def test_native_execution_claim_reissued_identity_rejected(postgres_execution):
    import copy
    from xavi_memory.wg_sfm_native_execution_claim_v1 import signing_bytes
    dsn,permit,ctx,key=postgres_execution
    _claim_native_execution(postgres_execution)
    p=copy.deepcopy(permit)
    p["payload"]["execution_ref"]=digest(b"reissue-"+p["payload"]["execution_ref"].encode())
    p["signature"]=key.sign(signing_bytes(p["payload"]))
    with pytest.raises(ValueError,match="already_claimed"):
        _claim_native_execution((dsn,p,ctx,key))


@pytest.mark.parametrize("field",["deployment_ref","lease_ref","training_plan_ref"])
def test_native_execution_claim_rejects_wrong_context(postgres_execution,field):
    import copy
    from xavi_memory.wg_sfm_native_execution_claim_v1 import signing_bytes
    dsn,permit,ctx,key=postgres_execution
    p=copy.deepcopy(permit)
    p["payload"][field]=digest(b"wrong")
    p["signature"]=key.sign(signing_bytes(p["payload"]))
    with pytest.raises(ValueError,match="context_mismatch"):
        _claim_native_execution((dsn,p,ctx,key))
    assert _claim_native_execution(postgres_execution)["single_primary_claim"]


def test_native_execution_claim_bad_signature(postgres_execution):
    dsn,permit,ctx,key=postgres_execution
    with pytest.raises(ValueError,match="invalid_signature"):
        _claim_native_execution((dsn,dict(permit,signature=bytes(64)),ctx,key))
    assert _claim_native_execution(postgres_execution)["single_primary_claim"]


def test_native_execution_claim_independent_key(postgres_execution):
    dsn,permit,ctx,key=postgres_execution
    bad=dict(ctx,execution_trust=ctx["dispatch_context"]["dispatch_trust"])
    with pytest.raises(ValueError,match="role_independence"):
        _claim_native_execution((dsn,permit,bad,key))


def test_native_execution_claim_expiry_rolls_back(postgres_execution):
    clock=iter([102,102,102,102,108]).__next__
    with pytest.raises(ValueError,match="native_execution_expired"):
        _claim_native_execution(postgres_execution,clock=clock)
    assert _claim_native_execution(postgres_execution)["single_primary_claim"]


def test_native_execution_claim_context_refresh_rolls_back(postgres_execution):
    _,_,ctx,_=postgres_execution
    changed=dict(ctx,lease_expires_at=107)
    provider=iter([ctx,ctx,ctx,changed]).__next__
    with pytest.raises(ValueError,match="context_changed"):
        _claim_native_execution(postgres_execution,provider=provider)
    assert _claim_native_execution(postgres_execution)["single_primary_claim"]


def test_native_execution_claim_concurrent_single_winner(postgres_execution):
    from concurrent.futures import ThreadPoolExecutor
    from threading import Barrier
    barrier=Barrier(2)
    def run(_):
        barrier.wait(timeout=10)
        try:
            _claim_native_execution(postgres_execution)
            return True
        except ValueError as exc:
            assert "already_claimed" in str(exc)
            return False
    with ThreadPoolExecutor(max_workers=2) as pool:
        assert sorted(pool.map(run,range(2)))==[False,True]


def test_native_execution_claim_revoked_lease(postgres_execution):
    import copy
    dsn,permit,ctx,key=postgres_execution
    bad=copy.deepcopy(ctx)
    bad["dispatch_context"]["teacher_context"]["revoked_refs"].add(ctx["lease_ref"])
    with pytest.raises(ValueError,match="native_execution_revoked"):
        _claim_native_execution((dsn,permit,bad,key))


def test_native_execution_claim_reservation_tamper(postgres_execution):
    import psycopg
    from xavi_memory.wg_sfm_teacher_dispatch_v1 import TABLE
    dsn,permit,_,_=postgres_execution
    with psycopg.connect(dsn) as conn:
        conn.execute("UPDATE "+TABLE+" SET payload=%s WHERE reservation_ref=%s",
                     ("{}",permit["payload"]["reservation_ref"]))
    with pytest.raises(ValueError,match="reservation_digest"):
        _claim_native_execution(postgres_execution)


def _recover_native_execution(fixture, claim_ref, *, provider=None, clock=lambda:103):
    import psycopg
    from xavi_memory.wg_sfm_native_execution_claim_v1 import recover_execution_claim
    dsn,permit,ctx,_=fixture
    with psycopg.connect(dsn) as conn:
        return recover_execution_claim(conn,permit,expected_claim_ref=claim_ref,
                                       context_provider=provider or (lambda:ctx),clock=clock)


def test_native_execution_recovery_exact_readback(postgres_execution):
    import psycopg
    from xavi_memory.wg_sfm_native_execution_claim_v1 import TABLE
    from xavi_memory.wg_sfm_teacher_witness_v1 import _commit
    dsn,permit,_,_=postgres_execution
    claim=_claim_native_execution(postgres_execution)
    with psycopg.connect(dsn) as conn:
        before=conn.execute("SELECT payload FROM "+TABLE+" WHERE execution_ref=%s",
                            (permit["payload"]["execution_ref"],)).fetchone()
    result=_recover_native_execution(postgres_execution,claim["claim_ref"])
    assert result["claim"]==claim
    assert result["read_only"] is True
    assert _commit(b"XAVI/WG-SFM/NATIVE-EXECUTION-SAMPLE/v1",result["sample"])==claim["sample_ref"]
    assert result==_recover_native_execution(postgres_execution,claim["claim_ref"],clock=lambda:104)
    for flag in ("execution_started","training_admitted","execution_authorized","production_authority","promotion_authority"):
        assert result[flag] is False
    with psycopg.connect(dsn) as conn:
        after=conn.execute("SELECT payload FROM "+TABLE+" WHERE execution_ref=%s",
                           (permit["payload"]["execution_ref"],)).fetchone()
    assert before==after
    with pytest.raises(ValueError,match="already_claimed"):
        _claim_native_execution(postgres_execution)


def test_native_execution_recovery_missing_claim_does_not_insert(postgres_execution):
    with pytest.raises(ValueError,match="claim_identity"):
        _recover_native_execution(postgres_execution,digest(b"absent"))
    assert _claim_native_execution(postgres_execution)["single_primary_claim"]


def test_native_execution_recovery_wrong_claim_identity(postgres_execution):
    _claim_native_execution(postgres_execution)
    with pytest.raises(ValueError,match="claim_identity"):
        _recover_native_execution(postgres_execution,digest(b"wrong"))


def test_native_execution_recovery_tampered_claim(postgres_execution):
    import psycopg
    from xavi_memory.wg_sfm_native_execution_claim_v1 import TABLE
    dsn,permit,_,_=postgres_execution
    claim=_claim_native_execution(postgres_execution)
    body={k:v for k,v in claim.items() if k!="claim_ref"}
    body["sample_ref"]=digest(b"foreign-sample")
    with psycopg.connect(dsn) as conn:
        conn.execute("UPDATE "+TABLE+" SET payload=%s WHERE execution_ref=%s",
                     (json.dumps(body,sort_keys=True,separators=(",",":")),permit["payload"]["execution_ref"]))
    with pytest.raises(ValueError,match="claim_binding"):
        _recover_native_execution(postgres_execution,claim["claim_ref"])


@pytest.mark.parametrize("mode",["expiry","revocation","policy","lease"])
def test_native_execution_recovery_requires_current_context(postgres_execution,mode):
    import copy
    dsn,permit,ctx,key=postgres_execution
    claim=_claim_native_execution(postgres_execution)
    changed=copy.deepcopy(ctx)
    clock=lambda:103
    if mode=="expiry":
        clock=lambda:108
    elif mode=="revocation":
        changed["dispatch_context"]["teacher_context"]["revoked_refs"].add(ctx["lease_ref"])
    elif mode=="policy":
        changed["dispatch_context"]["teacher_context"]["current_policy_head_ref"]=digest(b"new-policy")
    else:
        changed["lease_ref"]=digest(b"new-lease")
    with pytest.raises(ValueError,match="native_execution_(expired|revoked|context_mismatch)"):
        _recover_native_execution(postgres_execution,claim["claim_ref"],provider=lambda:changed,clock=clock)


def test_native_execution_recovery_context_changes_fail_closed(postgres_execution):
    _,_,ctx,_=postgres_execution
    claim=_claim_native_execution(postgres_execution)
    changed=dict(ctx,lease_expires_at=107)
    provider=iter([ctx,ctx,ctx,changed]).__next__
    with pytest.raises(ValueError,match="context_changed"):
        _recover_native_execution(postgres_execution,claim["claim_ref"],provider=provider)
    assert _recover_native_execution(postgres_execution,claim["claim_ref"])["read_only"]


def test_independent_wire_fixture():
    c = fixture()
    result = verify(c)
    assert result["integrity_verified"] is True
    assert result["binding_digest"] == c["binding_digest"]
    assert result["input_values"] == c["input_values"]
    assert result["target_values"] == c["target_values"]
    assert result["witnesses_authenticated"] is False
    assert result["execution_authorized"] is False
    assert result["training_admitted"] is False


@pytest.mark.parametrize("key", ["input_values", "target_values"])
def test_vector_tampering(key):
    c = fixture()
    c[key][0] += 1
    with pytest.raises(ValueError):
        verify(c)


@pytest.mark.parametrize("key", ["source_ref", "outcome_ref", "promotion_witness_ref"])
def test_evidence_reference_tampering(key):
    c = fixture()
    c[key] = digest(b"other")
    with pytest.raises(ValueError):
        verify(c)


def test_profile_tampering():
    c = fixture()
    c["target_profile"]["encoder_id"] = "other"
    with pytest.raises(ValueError):
        verify(c)
    # Re-sealing proves consistency, not authentication of the changed profile.
    result = verify(seal(c))
    assert result["encoder_verified"] is False
    assert result["witnesses_authenticated"] is False


@pytest.mark.parametrize("key", ["training_authority", "production_authority",
                                "promotion_witness_verified", "execution_authority"])
def test_resealed_authority_escalation_rejected(key):
    c = fixture()
    c[key] = True
    with pytest.raises(ValueError):
        verify(seal(c))


def test_resealed_unknown_field_rejected():
    c = fixture()
    c["extra"] = True
    with pytest.raises(ValueError):
        verify(seal(c))


def test_resealed_vector_size_lie_rejected():
    c = fixture()
    c["vector_bytes"] = 39
    with pytest.raises(ValueError):
        verify(seal(c))


@pytest.mark.parametrize("limits", [{"max_dimension": 5}, {"max_vector_bytes": 39}])
def test_receiver_limits(limits):
    with pytest.raises(ValueError):
        verify(fixture(), **limits)


@pytest.mark.parametrize("value", [True, "1", float("nan"), float("inf")])
def test_invalid_vector_component(value):
    c = fixture()
    c["input_values"][0] = value
    with pytest.raises(ValueError):
        verify(c)


def test_boolean_authority_requires_exact_type():
    c = fixture()
    c["training_authority"] = 0
    with pytest.raises(ValueError):
        verify(seal(c))


def test_missing_profile_field_rejected():
    c = fixture()
    del c["input_profile"]["encoding"]
    with pytest.raises(ValueError):
        verify(seal(c))

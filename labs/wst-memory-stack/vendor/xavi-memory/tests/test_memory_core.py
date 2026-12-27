import json
from pathlib import Path

from xavi_memory.memory_core import SCHEMA_VERSION, XaviMemoryAuthority
from xavi_memory.witness_gate import WitnessGate


class FakeStore:
    def __init__(self):
        self.states = {}
        self.records_by_ns = {}
        self.commits = []
        self.next_memory_id = 1
        self.next_commit_id = 1
    def load_state(self, namespace): return self.states.get(namespace)
    def create_pending_commit(self, **kw):
        cid=self.next_commit_id; self.next_commit_id += 1
        self.commits.append({"commit_id":cid,"status":"pending",**kw})
        return cid
    def finalize_commit(self, *, commit_id, namespace, schema_version, state_dim, state_vector, state_digest, checkpoint_digest, graph_root_digest, step_count, record):
        mid=None
        if record is not None:
            mid=self.next_memory_id; self.next_memory_id += 1
            row={"memory_id":mid,"namespace":namespace,"schema_version":schema_version,**record,"state_digest":state_digest,"checkpoint_digest":checkpoint_digest}
            self.records_by_ns.setdefault(namespace,[]).append(row)
        self.states[namespace]={"namespace":namespace,"schema_version":schema_version,"state_dim":state_dim,"state_vector":list(state_vector),"state_digest":state_digest,"checkpoint_digest":checkpoint_digest,"graph_root_digest":graph_root_digest,"step_count":step_count}
        for c in self.commits:
            if c["commit_id"]==commit_id: c.update(status="committed",memory_id=mid)
        return mid
    def mark_failed(self, commit_id, reason):
        for c in self.commits:
            if c["commit_id"]==commit_id: c.update(status="failed", failure_reason=reason)
    def records(self, *, namespace, trust_status=None, limit=50):
        rows=list(reversed(self.records_by_ns.get(namespace,[])))
        if trust_status: rows=[r for r in rows if r.get("trust_status")==trust_status]
        return rows[:limit]
    def record(self, *, memory_id):
        for rows in self.records_by_ns.values():
            for row in rows:
                if row["memory_id"]==memory_id:
                    return row
        raise KeyError(memory_id)
    def finalize_trust_commit(self, *, commit_id, memory_id, namespace, trust_status, schema_version, state_dim, state_vector, state_digest, checkpoint_digest, graph_root_digest, step_count):
        row=self.record(memory_id=memory_id)
        if row["namespace"] != namespace:
            raise KeyError(memory_id)
        row["trust_status"]=trust_status
        self.states[namespace]={"namespace":namespace,"schema_version":schema_version,"state_dim":state_dim,"state_vector":list(state_vector),"state_digest":state_digest,"checkpoint_digest":checkpoint_digest,"graph_root_digest":graph_root_digest,"step_count":step_count}
        for c in self.commits:
            if c["commit_id"]==commit_id:
                c.update(status="committed",memory_id=memory_id)
                break
        return row
    def commit_tail(self, *, namespace, limit=50):
        return [c for c in reversed(self.commits) if c["namespace"]==namespace][:limit]


class FakeVector:
    def __init__(self): self.points={}
    def upsert(self, *, memory_id, vector, payload): self.points[memory_id]=(list(vector),dict(payload))
    def search(self, *, vector, limit=12, namespace=None): return []


def authority(tmp_path: Path):
    store=FakeStore(); vector=FakeVector()
    memory=XaviMemoryAuthority(data_dir=tmp_path, state_dim=256, postgres_store=store, vector_store=vector)
    seen=[]
    def context(**kw):
        seen.append(("context",kw))
        return {"epoch":1,"parent_state_digest":kw["parent_state_digest"],"namespace":kw["namespace"],"global_commit_sequence":1,"lease_witness_digest":"lease","precommit_witness_id":"w1","precommit_payload_digest":"d1"}
    def commit(**kw):
        seen.append(("commit",kw)); return {"advanced":True,"parent_state_digest":kw["new_state_digest"]}
    memory.set_authority_context_provider(context); memory.set_authority_commit_callback(commit)
    return memory,store,vector,seen


def test_step_is_256d_variable_record_and_witness_gated(tmp_path):
    memory,store,vector,seen=authority(tmp_path)
    result=memory.step(prompt="alpha",response_text="beta",evidence_quality=.8)
    assert result["schema_version"]==SCHEMA_VERSION
    assert result["memory_update"]["memory_id"]==1
    assert store.states["system/default-agent/default-thread"]["state_dim"]==256
    assert len(store.states["system/default-agent/default-thread"]["state_vector"])==256
    assert 1 in vector.points
    assert [x[0] for x in seen]==["context","commit"]
    assert list((tmp_path/"state-receipts").glob("*.json"))


def test_records_are_one_origin_and_variable(tmp_path):
    memory,store,_,_=authority(tmp_path)
    a=memory.step(prompt="a",response_text="1")["memory_update"]["memory_id"]
    b=memory.step(prompt="b",response_text="2")["memory_update"]["memory_id"]
    assert (a,b)==(1,2)
    rows=memory.inspect_records(limit=10)
    assert [row["memory_id"] for row in rows]==[2,1]
    snap=memory.snapshot(include_records=True)
    assert "slots" not in snap
    assert len(snap["records"])==2


def test_candidate_checkpoint_cannot_self_promote(tmp_path):
    memory,store,_,_=authority(tmp_path)
    mid=memory.step(prompt="a",response_text="b")["memory_update"]["memory_id"]
    row=store.records(namespace="system/default-agent/default-thread")[0]
    assert row["trust_status"]=="candidate"
    assert memory.core.authority_profile["promotion_authority"] is False
    before=store.states["system/default-agent/default-thread"]["state_digest"]
    seen_before=len(memory.store.commits)
    promoted=memory.promote(memory_id=mid,reason="external gate")
    assert promoted["memory"]["trust_status"]=="promoted"
    assert promoted["idempotent"] is False
    assert promoted["state_digest"] != before
    assert len(memory.store.commits)==seen_before+1
    assert memory.store.commits[-1]["operation"]=="memory.promote"
    assert memory.store.commits[-1]["status"]=="committed"


def test_old_state_schema_is_rejected(tmp_path):
    store=FakeStore(); store.states["system/default-agent/default-thread"]={"schema_version":"wgrnn-residual-register/v1","state_dim":32,"state_vector":[0.0]*32,"state_digest":"old"}
    try:
        XaviMemoryAuthority(data_dir=tmp_path,state_dim=256,postgres_store=store,vector_store=FakeVector())
    except RuntimeError as exc:
        assert "unsupported Xavi Memory state schema" in str(exc)
    else:
        raise AssertionError("old 32-D state schema must be rejected")


def test_trust_transition_requires_authority_callbacks(tmp_path):
    memory,store,_,_=authority(tmp_path)
    mid=memory.step(prompt="a",response_text="b")["memory_update"]["memory_id"]
    memory._authority_context_provider=None
    before=store.record(memory_id=mid)["trust_status"]
    try:
        memory.reject(memory_id=mid,reason="must fail closed")
    except RuntimeError as exc:
        assert "authority callbacks are required" in str(exc)
    else:
        raise AssertionError("trust transition must fail closed without authority callbacks")
    assert store.record(memory_id=mid)["trust_status"]==before


def test_external_witness_gate_receipts_are_bound_and_persisted(tmp_path):
    memory,store,_,seen=authority(tmp_path)
    result=memory.step(
        prompt="evidence-bearing observation",
        response_text="candidate interpretation",
        evidence_quality=.91,
        metadata={
            "epistemic_status":"reported",
            "source":"unit-test-observer",
            "evidence":{"support":["witness-a"]},
            "freshness":{"policy":"session"},
            "dependencies":[{"ref":"witness-a","resolved":True}],
            "learning":{
                "outcome_witnessed":True,
                "temporal_credit_available":True,
                "dependency_credit_available":True,
                "validation_passed":True,
            },
        },
    )
    gates=result["gates"]
    assert gates["state"]["admissible"] is True
    assert gates["state"]["neural_self_authority"] is False
    assert gates["retention"]["promotion_eligible"] is True
    assert gates["retention"]["automatic_promotion"] is False
    assert gates["retention"]["retrieval_implies_trust"] is False
    assert gates["learning"]["candidate_training_eligible"] is True
    assert gates["learning"]["checkpoint_self_promotion"] is False
    row=store.record(memory_id=result["memory_update"]["memory_id"])
    assert row["trust_status"]=="candidate"
    assert row["health_receipt"]==gates["state"]
    assert row["claim_contract"]["retention_gate"]==gates["retention"]
    assert row["claim_contract"]["learning_gate"]==gates["learning"]
    assert result["memory_update"]["promotion_eligible"] is True
    assert result["memory_update"]["candidate_training_eligible"] is True
    assert seen[0][1]["details"]["gate_receipt_digest"]==result["memory_update"]["gate_receipt_digest"]
    assert result["ledger_entry"]["gate_receipt_digest"]==result["memory_update"]["gate_receipt_digest"]


def test_state_gate_rejects_before_authority_or_storage_mutation(tmp_path):
    memory,store,_,seen=authority(tmp_path)
    memory.witness_gate=WitnessGate(expected_state_dim=257)
    try:
        memory.step(prompt="must not commit",response_text="dimension mismatch")
    except RuntimeError as exc:
        assert "state gate rejected candidate" in str(exc)
        assert "state-dimension-mismatch" in str(exc)
    else:
        raise AssertionError("inadmissible recurrent state must fail closed")
    assert seen==[]
    assert store.commits==[]
    assert store.records_by_ns=={}
    assert store.states=={}


def test_runtime_state_is_transactional_and_survives_restart_trust_transitions_and_failed_commit(tmp_path):
    memory,store,vector,_=authority(tmp_path)
    first=memory.step(
        prompt="temporal source",
        response_text="first witnessed transition",
        input_vector=[float((i % 17) - 8) / 8.0 for i in range(256)],
        modality="synthetic",
    )
    namespace="system/default-agent/default-thread"
    memory_id=first["memory_update"]["memory_id"]
    committed_runtime_digest=memory.core.runtime_state_digest()
    committed_state_digest=store.states[namespace]["state_digest"]
    row=store.record(memory_id=memory_id)
    assert row["content"]["runtime_state_digest"]==first["memory_update"]["runtime_state_digest"]
    assert row["content"]["runtime_state_digest"]==committed_runtime_digest
    assert row["content"]["runtime_state"]["observation_steps"]==1

    restarted=XaviMemoryAuthority(
        data_dir=tmp_path/"restart-a",
        state_dim=256,
        postgres_store=store,
        vector_store=vector,
    )
    assert restarted.core.runtime_state_digest()==committed_runtime_digest
    assert restarted.core.observation_steps==1

    def context(**kw):
        return {
            "epoch":1,
            "parent_state_digest":kw["parent_state_digest"],
            "namespace":kw["namespace"],
            "global_commit_sequence":2,
            "lease_witness_digest":"lease-2",
            "precommit_witness_id":"w2",
            "precommit_payload_digest":"d2",
        }
    def commit(**kw):
        return {"advanced":True,"parent_state_digest":kw["new_state_digest"]}
    restarted.set_authority_context_provider(context)
    restarted.set_authority_commit_callback(commit)
    restarted.promote(memory_id=memory_id, reason="trust-only transition")
    assert restarted.core.runtime_state_digest()==committed_runtime_digest

    restarted_again=XaviMemoryAuthority(
        data_dir=tmp_path/"restart-b",
        state_dim=256,
        postgres_store=store,
        vector_store=vector,
    )
    assert restarted_again.core.runtime_state_digest()==committed_runtime_digest
    assert restarted_again.core.observation_steps==1
    restarted_again.set_authority_context_provider(context)

    def fail_commit(**kw):
        raise RuntimeError("simulated authority commit failure")
    restarted_again.set_authority_commit_callback(fail_commit)
    before_runtime=restarted_again.core.runtime_state_digest()
    before_state=store.states[namespace]["state_digest"]
    try:
        restarted_again.step(
            prompt="must roll back",
            response_text="candidate runtime must not leak",
            input_vector=[float((i % 11) - 5) / 5.0 for i in range(256)],
            modality="synthetic",
        )
    except RuntimeError as exc:
        assert "simulated authority commit failure" in str(exc)
    else:
        raise AssertionError("authority commit failure must abort memory transition")

    assert restarted_again.core.runtime_state_digest()==before_runtime
    assert store.states[namespace]["state_digest"]==before_state
    assert store.states[namespace]["state_digest"]!=committed_state_digest
    assert store.commits[-1]["status"]=="failed"


def test_verify_replay_v2_proves_hidden_runtime_state(tmp_path):
    memory,store,_,_=authority(tmp_path)
    result=memory.step(
        prompt="replay runtime source",
        response_text="replay runtime candidate",
        input_vector=[float((i % 13) - 6) / 6.0 for i in range(256)],
        modality="synthetic",
    )
    replay=memory.verify_replay()
    assert replay["schema_version"]=="xavi-memory-replay/v2"
    assert replay["verified"] is True
    assert replay["hidden_runtime_verified"] is True
    assert replay["committed"]==1
    assert replay["receipts_verified"]==1
    assert replay["runtime_records_verified"]==1
    assert replay["failures"]==[]

    row=store.record(memory_id=result["memory_update"]["memory_id"])
    row["content"]["runtime_state"]["h"][0] += 0.125
    tampered=memory.verify_replay()
    reasons={item["reason"] for item in tampered["failures"]}
    assert tampered["verified"] is False
    assert tampered["hidden_runtime_verified"] is False
    assert "runtime_state_digest_mismatch" in reasons
    assert "runtime_record_vector_mismatch" in reasons


def test_verify_replay_v2_detects_state_receipt_tamper(tmp_path):
    memory,store,_,_=authority(tmp_path)
    memory.step(
        prompt="receipt source",
        response_text="receipt candidate",
        input_vector=[float((i % 9) - 4) / 4.0 for i in range(256)],
        modality="synthetic",
    )
    commit=store.commits[-1]
    receipt_path=Path(commit["payload"]["state_receipt"])
    receipt=json.loads(receipt_path.read_text(encoding="utf-8"))
    receipt["gate_receipt_digest"]="shake256-512:tampered"
    receipt_path.write_text(json.dumps(receipt,sort_keys=True,separators=(",",":")),encoding="utf-8")

    replay=memory.verify_replay()
    reasons={item["reason"] for item in replay["failures"]}
    assert replay["verified"] is False
    assert replay["receipts_verified"]==0
    assert "state_receipt_digest_mismatch" in reasons


def test_retrieve_hydrates_semantic_hit_from_authoritative_record(tmp_path):
    memory, store, vector, _ = authority(tmp_path)
    memory_id = memory.step(
        prompt="Project Blue Book evidence",
        response_text="governed UFO corpus observation",
        evidence_quality=.8,
    )["memory_update"]["memory_id"]

    def search(*, vector, limit=12, namespace=None, retrieval_vector_version=None):
        if retrieval_vector_version != "hashed-lexical-v2":
            return []
        return [{
            "id": memory_id,
            "score": 0.91,
            "payload": {"namespace": namespace, "trust_status": "candidate", "retrieval_vector_version": retrieval_vector_version},
        }]

    memory.vector_store.search = search
    report = memory.retrieve(query="Project Blue Book", limit=1)
    assert report["schema_version"] == "xavi-memory-retrieval/v2"
    assert report["results"][0]["memory_id"] == memory_id
    assert report["results"][0]["vector_score"] == 0.91
    assert report["results"][0]["effective_score"] == report["results"][0]["score"]
    assert report["results"][0]["score"] >= 0.91
    assert report["results"][0]["retrieval_source"] == "vector"
    assert report["results"][0]["content"]["response_text"] == "governed UFO corpus observation"
    assert "vector" not in report["results"][0]


def test_retrieve_queries_v1_and_v2_with_matching_payload_filters(tmp_path):
    from xavi_memory.memory_core import _LEGACY_RETRIEVAL_VECTOR_VERSION, _RETRIEVAL_VECTOR_VERSION

    memory, store, vector, _ = authority(tmp_path)
    calls = []

    def search(**kwargs):
        calls.append(kwargs.get("retrieval_vector_version"))
        return []

    vector.search = search
    memory.retrieve(query="migration compatibility", limit=2)
    assert calls == [_RETRIEVAL_VECTOR_VERSION, _LEGACY_RETRIEVAL_VECTOR_VERSION]


def test_retrieve_is_read_only_and_does_not_load_recurrent_namespace(tmp_path):
    from xavi_memory.memory_core import _RETRIEVAL_VECTOR_VERSION

    memory, store, vector, _ = authority(tmp_path)
    memory_id = memory.step(
        prompt="Read isolation corpus evidence",
        response_text="retrieval should not mutate recurrent state",
        evidence_quality=.8,
    )["memory_update"]["memory_id"]
    before_state = list(memory.core.get_state())
    before_namespace = memory._active_namespace

    def forbidden_load(namespace):
        raise AssertionError(f"retrieve attempted recurrent namespace load: {namespace}")

    memory._load_namespace = forbidden_load
    vector.search = lambda **kwargs: ([{
        "id": memory_id,
        "score": 0.88,
        "payload": {
            "namespace": memory.namespace_id(),
            "trust_status": "candidate",
            "retrieval_vector_version": kwargs.get("retrieval_vector_version"),
        },
    }] if kwargs.get("retrieval_vector_version") == _RETRIEVAL_VECTOR_VERSION else [])

    report = memory.retrieve(query="read isolation corpus", limit=1)
    assert report["results"][0]["memory_id"] == memory_id
    assert memory._active_namespace == before_namespace
    assert list(memory.core.get_state()) == before_state


def test_retrieval_vector_prefers_shared_terms_over_unrelated_text():
    from xavi_memory.memory_core import _retrieval_vector
    import numpy as np

    query = np.asarray(_retrieval_vector("Project Blue Book UFO investigation", 256), dtype=float)
    related = np.asarray(_retrieval_vector("Project Blue Book investigation records and UFO evidence", 256), dtype=float)
    unrelated = np.asarray(_retrieval_vector("hello weather banana compiler socket", 256), dtype=float)
    assert float(query @ related) > float(query @ unrelated) + 0.15


def test_record_retrieval_text_extracts_governed_graph_evidence_without_state_arrays():
    from xavi_memory.memory_core import _record_retrieval_text

    record = {
        "content": {
            "prompt": "Specialized image-describe produced evidence for Project Blue Book cover.jpg",
            "response_text": "candidate evidence",
            "runtime_state": {"h": [0.0] * 256},
        },
        "graph_fragment": {
            "observations": [
                {"value": "The cover reads Project Blue Book and depicts a UFO investigation file.", "confidence": 0.8},
            ],
            "objects": [],
        },
        "provenance": {
            "base_object": {"source_ref": "xavi-training://books/Project Blue Book/cover.jpg"},
        },
    }
    text = _record_retrieval_text(record)
    assert "Project Blue Book" in text
    assert "UFO investigation" in text
    assert "xavi-training://books/Project Blue Book/cover.jpg" in text
    assert "0.0, 0.0" not in text


def test_lexical_verifier_prefers_real_shared_terms():
    from xavi_memory.memory_core import _lexical_verification_score
    query = "Dungeon Crawler Carl Dungeon Anarchist Cookbook Matt Dinniman"
    related = "Dungeon Crawler Carl 03 The Dungeon Anarchist's Cookbook by Matt Dinniman"
    unrelated = "Aquaponic beginners guide fish tanks gardening pumps"
    assert _lexical_verification_score(query, related) > 0.70
    assert _lexical_verification_score(query, unrelated) == 0.0


def test_retrieve_reranks_hydrated_content_over_hash_collision(tmp_path):
    memory, store, vector, _ = authority(tmp_path)
    unrelated_id = memory.step(prompt="Aquaponic beginners guide", response_text="fish tanks gardening pumps")["memory_update"]["memory_id"]
    related_id = memory.step(prompt="Dungeon Crawler Carl", response_text="The Dungeon Anarchist's Cookbook by Matt Dinniman")["memory_update"]["memory_id"]

    def search(*, vector, limit=12, namespace=None, retrieval_vector_version=None):
        return [
            {"id": unrelated_id, "score": 0.99, "payload": {"namespace": namespace, "retrieval_vector_version": retrieval_vector_version}},
            {"id": related_id, "score": 0.45, "payload": {"namespace": namespace, "retrieval_vector_version": retrieval_vector_version}},
        ]

    memory.vector_store.search = search
    report = memory.retrieve(query="Dungeon Crawler Carl Dungeon Anarchist Cookbook Matt Dinniman", limit=2)
    assert report["results"][0]["memory_id"] == related_id
    assert report["results"][0]["lexical_score"] > 0.75
    assert report["results"][0]["retrieval_vector_version"] in {"hashed-lexical-v1", "hashed-lexical-v2"}
    assert all(row["memory_id"] != unrelated_id for row in report["results"] if row.get("retrieval_source") == "vector")


def test_retrieval_lexical_score_prefers_exact_title_over_collision_text():
    from xavi_memory.memory_core import _retrieval_lexical_score

    query = "Chess Endgames for Kids"
    exact = _retrieval_lexical_score(query, "Chess Endgames for Kids.pdf chess endgame instruction")
    collision = _retrieval_lexical_score(query, "The Scouting Guide to Survival handbook staying warm")
    assert exact["phrase_match"] == 1.0
    assert exact["token_coverage"] == 1.0
    assert exact["lexical_score"] > 0.95
    assert collision["lexical_score"] == 0.0


def test_retrieval_minimum_evidence_rejects_single_generic_term_for_multiword_query():
    from xavi_memory.memory_core import _retrieval_has_minimum_evidence, _retrieval_lexical_score
    q = "zzzxqv nonexistent memory phrase"
    lexical = _retrieval_lexical_score(q, "this record mentions a phrase only")
    assert lexical["token_coverage"] < 0.5
    assert not _retrieval_has_minimum_evidence(q, lexical)

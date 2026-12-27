"""Revocation boundary tests (Novelty Review fix #4).

These are characterization tests: they pin the CURRENT, verified boundary
of a trust revocation (reject / quarantine via ``_set_trust``) so that any
future change to that boundary fails loudly instead of silently. The
boundary itself is documented in docs/revocation-boundary.md:

- the record's trust_status and its vector-index payload change;
- retrieval is NOT excluded (retrieve() applies no trust_status filter);
- graph descendants are NOT cascaded (graph root and later records are
  untouched);
- the committed hidden state is NOT rolled back (the state vector and the
  runtime state are byte-identical after a revocation; only the
  receipt-level state_digest changes, because the receipt payload names
  the trust operation);
- the next checkpoint is NOT changed (checkpoint digest and step ordinal
  are carried over unchanged; a revocation consumes no step).
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

from test_memory_core import authority

NS = "system/default-agent/default-thread"
TEXT_A = (
    "zebra quasar ledger entry the zebra quasar ledger records "
    "a unique calibration phrase"
)


def _setup(tmp_path):
    memory, store, vector, _seen = authority(tmp_path)
    ra = memory.step(
        prompt="zebra quasar ledger entry",
        response_text="the zebra quasar ledger records a unique calibration phrase",
        evidence_quality=.9,
    )
    mid_a = ra["memory_update"]["memory_id"]
    rb = memory.step(
        prompt="second ordinary observation",
        response_text="a plain followup note about routine operations",
        evidence_quality=.8,
    )
    mid_b = rb["memory_update"]["memory_id"]
    return memory, store, vector, mid_a, mid_b


def _state(store):
    s = store.states[NS]
    return {
        "state_vector": list(s["state_vector"]),
        "state_digest": s["state_digest"],
        "checkpoint_digest": s["checkpoint_digest"],
        "graph_root_digest": s["graph_root_digest"],
        "step_count": s["step_count"],
    }


def _stub_search(memory, vector, mid_a):
    """Give the fake vector store a working search over its own points.

    FakeVector.search returns [] by design; this stub returns hits in the
    shape retrieve() consumes, built from the payloads step()/trust
    transitions actually upserted.
    """
    real_upsert = vector.upsert
    points = vector.points

    def search(*, vector, limit=12, namespace=None, **kw):
        hits = []
        for mid, (_vec, payload) in list(points.items()):
            hits.append({
                "id": mid,
                "score": 0.95,
                "payload": {
                    **payload,
                    "retrieval_text": TEXT_A if mid == mid_a else "",
                },
            })
        return hits

    vector.search = search
    return real_upsert


def _result_ids(out):
    return [int(r["memory_id"]) for r in out.get("results", [])]


def test_revocation_changes_record_and_index_trust(tmp_path):
    memory, store, vector, mid_a, _mid_b = _setup(tmp_path)
    memory.reject(memory_id=mid_a, reason="boundary test revocation")
    assert store.record(memory_id=mid_a)["trust_status"] == "rejected"
    assert vector.points[mid_a][1].get("trust_status") == "rejected"


def test_revoked_record_is_still_retrievable(tmp_path):
    memory, store, vector, mid_a, _mid_b = _setup(tmp_path)
    _stub_search(memory, vector, mid_a)
    before = memory.retrieve(query="zebra quasar ledger")
    assert mid_a in _result_ids(before)
    memory.reject(memory_id=mid_a, reason="boundary test revocation")
    after = memory.retrieve(query="zebra quasar ledger")
    # Boundary: retrieve() applies no trust_status filter, so a revoked
    # record still surfaces, now carrying its rejected status.
    assert mid_a in _result_ids(after)
    item = [r for r in after["results"] if int(r["memory_id"]) == mid_a][0]
    assert item["trust_status"] == "rejected"


def test_revocation_leaves_hidden_state_unchanged(tmp_path):
    memory, store, vector, mid_a, _mid_b = _setup(tmp_path)
    before = _state(store)
    h_before = [float(x) for x in memory.core.get_runtime_state().get("h") or []]
    memory.reject(memory_id=mid_a, reason="boundary test revocation")
    after = _state(store)
    h_after = [float(x) for x in memory.core.get_runtime_state().get("h") or []]
    # The committed hidden state is NOT rolled back: the vector that the
    # revoked source helped produce is carried verbatim, and the live
    # runtime state is identical (the transition itself asserts this).
    assert after["state_vector"] == before["state_vector"]
    assert h_after == h_before
    assert after["step_count"] == before["step_count"]
    # Only the receipt-level digest changes: the new state receipt names
    # the trust operation, so its digest differs even though the state
    # vector inside it does not.
    assert after["state_digest"] != before["state_digest"]


def test_revocation_leaves_graph_and_descendants_unchanged(tmp_path):
    memory, store, vector, mid_a, mid_b = _setup(tmp_path)
    before = _state(store)
    descendant_before = dict(store.record(memory_id=mid_b))
    memory.quarantine(memory_id=mid_a, reason="boundary test revocation")
    after = _state(store)
    assert after["graph_root_digest"] == before["graph_root_digest"]
    # Later records chained on the state the revoked source contributed
    # to are not re-evaluated, demoted or removed.
    assert store.record(memory_id=mid_b) == descendant_before
    assert store.record(memory_id=mid_b)["trust_status"] == "candidate"


def test_next_checkpoint_after_revocation_is_unchanged(tmp_path):
    memory, store, vector, mid_a, _mid_b = _setup(tmp_path)
    before = _state(store)
    memory.reject(memory_id=mid_a, reason="boundary test revocation")
    memory.step(
        prompt="third observation after revocation",
        response_text="post revocation routine note",
        evidence_quality=.8,
    )
    after = _state(store)
    # checkpoint_digest is the model-parameter digest: a trust transition
    # does not touch parameters, and it consumes no step, so the next
    # step lands exactly one ordinal past the pre-revocation count.
    assert after["checkpoint_digest"] == before["checkpoint_digest"]
    assert after["step_count"] == before["step_count"] + 1

from xavi_memory.witness_gate import WitnessGate

GATE = WitnessGate(expected_state_dim=3)


def _kwargs():
    return dict(
        epistemic_status="supported",
        evidence={"support": [{"id": "ev-1"}]},
        provenance={"source": "unit-test"},
        freshness={"observed_at": 1_700_000_000},
        dependencies=[{"id": "dep-1", "resolved": True}],
    )


def test_retention_accepts_complete_record():
    out = GATE.assess_retention(**_kwargs())
    assert all(out["contracts"].values()), out
    assert out["promotion_eligible"] is True


def test_contradiction_only_evidence_is_not_bounded():
    kw = _kwargs()
    kw["evidence"] = {"contradictions": [{"id": "c-1"}]}
    out = GATE.assess_retention(**kw)
    assert out["contracts"]["evidence_bounded"] is False
    assert out["promotion_eligible"] is False


def test_expired_ttl_fails_freshness():
    kw = _kwargs()
    kw["freshness"] = {"observed_at": 1000, "ttl_seconds": 60}
    out = GATE.assess_retention(evaluated_at=2000, **kw)
    assert out["contracts"]["freshness_declared"] is False
    assert out["promotion_eligible"] is False


def test_unexpired_ttl_passes_freshness():
    kw = _kwargs()
    kw["freshness"] = {"observed_at": 1000, "ttl_seconds": 60}
    out = GATE.assess_retention(evaluated_at=1030, **kw)
    assert out["contracts"]["freshness_declared"] is True
    assert out["promotion_eligible"] is True


def test_ttl_without_anchor_fails_freshness():
    kw = _kwargs()
    kw["freshness"] = {"ttl_seconds": 60}
    out = GATE.assess_retention(evaluated_at=1030, **kw)
    assert out["contracts"]["freshness_declared"] is False


def test_empty_dependencies_fail():
    kw = _kwargs()
    kw["dependencies"] = []
    out = GATE.assess_retention(**kw)
    assert out["contracts"]["dependencies_complete"] is False
    assert out["promotion_eligible"] is False
    kw["dependencies"] = None
    out = GATE.assess_retention(**kw)
    assert out["contracts"]["dependencies_complete"] is False


def test_unresolved_dependency_fails():
    kw = _kwargs()
    kw["dependencies"] = [{"id": "dep-1", "resolved": False}]
    out = GATE.assess_retention(**kw)
    assert out["contracts"]["dependencies_complete"] is False

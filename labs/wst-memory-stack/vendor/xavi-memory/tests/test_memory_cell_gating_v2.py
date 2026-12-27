from types import SimpleNamespace

from xavi_memory.memory_cell import FullMemoryCell


class _Faculty:
    def select(self, **kwargs):
        return [SimpleNamespace(observer_id="observer:test")]

    def observe_many(self, **kwargs):
        return {"selected": [], "outputs": [], "errors": []}


class _Reservoir:
    def __init__(self):
        self.calls = []

    def admit(self, **kwargs):
        self.calls.append(dict(kwargs))
        return SimpleNamespace(sample_id=f"sample-{len(self.calls)}", **kwargs)


def test_prediction_gap_expands_research_without_truth_authority():
    cell = object.__new__(FullMemoryCell)
    cell.faculty = _Faculty()
    plan = cell.research_plan(
        modality="structured",
        assessment={
            "epistemic_status": "supported",
            "group_count": 2,
            "disagreement": 0.0,
        },
        base_object={"base_object_id": "base:test"},
        temporal_receipt={"timed_object_count": 0, "source_unit_count": 0},
        prediction_receipt={
            "evidence_gap_signal": True,
            "novelty": 0.91,
            "resolved_count": 4,
            "prediction_is_not_truth": True,
        },
    )

    tasks = {item["task"] for item in plan["tasks"]}
    assert plan["needs_further_observation"] is True
    assert plan["prediction_followup_required"] is True
    assert plan["internet_search_allowed"] is True
    assert plan["prediction_is_not_truth"] is True
    assert plan["authority"] == "plan-only-no-truth-promotion"
    assert "prediction_novelty_followup" in tasks
    followup = next(item for item in plan["tasks"] if item["task"] == "prediction_novelty_followup")
    assert followup["required_independence"] is True
    assert followup["prediction_is_not_truth"] is True


def test_learning_sample_admission_requires_learning_gate_receipt():
    reservoir = _Reservoir()
    cell = object.__new__(FullMemoryCell)
    cell.distillation = SimpleNamespace(reservoir=reservoir)
    base = {"modality": "structured", "source_digest": "source:test"}
    outputs = [
        {
            "observer_id": "teacher",
            "group_id": "source-a",
            "vector": [0.1, 0.2, 0.3],
            "teacher_vector": [0.3, 0.2, 0.1],
        }
    ]
    assessment = {"epistemic_status": "supported", "evidence_quality": 0.9}

    denied = cell._admit_learning_samples(
        base_object=base,
        outputs=outputs,
        assessment=assessment,
        learning_receipt={"candidate_training_eligible": False},
    )
    assert denied == []
    assert reservoir.calls == []

    admitted = cell._admit_learning_samples(
        base_object=base,
        outputs=outputs,
        assessment=assessment,
        learning_receipt={"candidate_training_eligible": True},
    )
    assert len(admitted) == 1
    assert len(reservoir.calls) == 1


class _Archive:
    def preserve(self, item):
        return {
            "base_object_id": "base:prediction-gap",
            "modality": str(item.get("modality") or "structured"),
            "source_ref": str(item.get("source_ref") or "source://test"),
            "storage_ref": str(item.get("source_ref") or "source://test"),
            "source_digest": "source:prediction-gap",
            "created_at_ms": 1,
            "metadata": {},
        }


class _Temporal:
    def derive(self, fragment):
        return fragment, {
            "timed_object_count": 0,
            "source_unit_count": 2,
            "receipt_digest": "temporal:none",
        }

    def prediction_features(self, receipt):
        return [0.0, 0.0]

    def commit_fragment(self, fragment):
        return {"inserted_edges": 0, "existing_edges": 0}


class _Investigations:
    def __init__(self):
        self.calls = []

    def enqueue(self, **kwargs):
        call = dict(kwargs)
        call["investigation_id"] = f"investigation-{len(self.calls) + 1}"
        self.calls.append(call)
        return call


class _Authority:
    state_dim = 256

    def step(self, **kwargs):
        return {
            "gates": {
                "prediction": {
                    "evidence_gap_signal": True,
                    "novelty": 0.88,
                    "resolved_count": 4,
                    "prediction_is_not_truth": True,
                    "authority": "investigation-signal-only",
                },
                "learning": {
                    "candidate_training_eligible": False,
                    "prediction_novelty_gate": {"blocks_candidate_training": True},
                },
            },
            "memory_update": {"candidate_training_eligible": False},
        }


def test_ingest_prediction_gap_queues_followup_and_blocks_distillation():
    reservoir = _Reservoir()
    investigations = _Investigations()
    cell = object.__new__(FullMemoryCell)
    cell.authority = _Authority()
    cell.archive = _Archive()
    cell.faculty = _Faculty()
    cell.temporal = _Temporal()
    cell.investigations = investigations
    cell.distillation = SimpleNamespace(reservoir=reservoir)

    observer_outputs = [
        {
            "observer_id": "teacher-a",
            "group_id": "source-a",
            "stance": "support",
            "confidence": 0.95,
            "reliability": 0.95,
            "vector": [0.1, 0.2],
            "teacher_vector": [0.2, 0.1],
        },
        {
            "observer_id": "teacher-b",
            "group_id": "source-b",
            "stance": "support",
            "confidence": 0.95,
            "reliability": 0.95,
            "vector": [0.2, 0.1],
            "teacher_vector": [0.1, 0.2],
        },
    ]
    result = cell.ingest(
        {
            "base_object": {
                "modality": "structured",
                "data": {"value": 7},
                "source_ref": "source://prediction-gap",
            },
            "observer_outputs": observer_outputs,
            "run_observers": False,
            "outcome_witnessed": True,
            "temporal_credit_available": True,
            "dependency_credit_available": True,
            "validation_passed": True,
        }
    )

    assert result["evidence_assessment"]["epistemic_status"] == "supported"
    assert result["research_plan"]["prediction_followup_required"] is True
    assert result["prediction_investigation"] is not None
    assert result["prediction_investigation"]["reason"] == "prediction-novelty-gap"
    assert result["learning_gate_receipt"]["candidate_training_eligible"] is False
    assert result["learning_samples_admitted"] == []
    assert reservoir.calls == []
    assert any(
        item["task"] == "prediction_novelty_followup"
        and item["prediction_is_not_truth"] is True
        for item in result["research_plan"]["tasks"]
    )

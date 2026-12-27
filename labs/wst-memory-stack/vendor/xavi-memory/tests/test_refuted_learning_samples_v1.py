from types import SimpleNamespace

from xavi_memory.memory_cell import FullMemoryCell


class _Record:
    def __init__(self, **kwargs):
        self.__dict__.update(kwargs)


class _Reservoir:
    def __init__(self):
        self.calls = []

    def admit(self, **kwargs):
        self.calls.append(kwargs)
        return _Record(
            sample_id="sample-1",
            modality=kwargs["modality"],
            teacher_id=kwargs["teacher_id"],
            specialty=kwargs["specialty"],
            group_id=kwargs["group_id"],
            evidence_weight=kwargs["evidence_weight"],
            outcome_score=kwargs["outcome_score"],
            provenance_digest=kwargs["provenance_digest"],
            split="train",
        )


def _cell(reservoir):
    cell = FullMemoryCell.__new__(FullMemoryCell)
    cell.distillation = SimpleNamespace(reservoir=reservoir)
    return cell


BASE = {"modality": "text", "source_digest": "src-1", "base_object_id": "obj-1"}
RECEIPT = {"candidate_training_eligible": True, "receipt_digest": "lr-1"}


def _assessment(status):
    return {
        "epistemic_status": status,
        "evidence_quality": 0.8,
        "assessment_digest": "asmt-1",
    }


def _vector_output(outcome=0.9):
    return {
        "observer_id": "obs-1",
        "vector": [0.1, 0.2],
        "teacher_vector": [0.3, 0.4],
        "outcome_score": outcome,
    }


def test_supported_trains_as_support_with_its_outcome():
    reservoir = _Reservoir()
    admitted = _cell(reservoir)._admit_learning_samples(
        base_object=BASE,
        outputs=[_vector_output()],
        assessment=_assessment("supported"),
        learning_receipt=RECEIPT,
    )
    assert len(admitted) == 1
    assert reservoir.calls[0]["outcome_score"] == 0.9
    assert "refuted-correction" not in str(reservoir.calls[0]["source_kind"])
    assert admitted[0]["training_role"] == "support"
    assert admitted[0]["epistemic_status"] == "supported"


def test_refuted_trains_as_correction_not_support():
    reservoir = _Reservoir()
    admitted = _cell(reservoir)._admit_learning_samples(
        base_object=BASE,
        outputs=[_vector_output(outcome=0.9)],
        assessment=_assessment("refuted"),
        learning_receipt=RECEIPT,
    )
    assert len(admitted) == 1
    # The refuted item's own positive outcome must not survive: a refuted
    # sample is a correction, so its outcome is the floor (0.0), which the
    # reservoir translates into the minimum effective training weight.
    assert reservoir.calls[0]["outcome_score"] == 0.0
    assert admitted[0]["outcome_score"] == 0.0
    assert "refuted-correction" in str(reservoir.calls[0]["source_kind"])
    assert admitted[0]["training_role"] == "correction"
    assert admitted[0]["epistemic_status"] == "refuted"


def test_refuted_paired_embedding_path_is_also_a_correction():
    reservoir = _Reservoir()
    cell = _cell(reservoir)
    cell._paired_text_embeddings = lambda **kwargs: {
        "input_vector": [0.1, 0.2],
        "teacher_vector": [0.3, 0.4],
        "input_observer_id": "in-1",
        "teacher_observer_id": "teach-1",
        "input_model": "m-in",
        "teacher_model": "m-teach",
        "input_dim": 2,
        "teacher_dim": 2,
    }
    admitted = cell._admit_learning_samples(
        base_object=BASE,
        outputs=[{"observer_id": "obs-1", "text": "the refuted claim"}],
        assessment=_assessment("refuted"),
        learning_receipt=RECEIPT,
        learning_text="the refuted claim",
    )
    assert len(admitted) == 1
    assert reservoir.calls[0]["outcome_score"] == 0.0
    assert "refuted-correction" in str(reservoir.calls[0]["source_kind"])
    assert admitted[0]["training_role"] == "correction"


def test_supported_paired_embedding_path_stays_support():
    reservoir = _Reservoir()
    cell = _cell(reservoir)
    cell._paired_text_embeddings = lambda **kwargs: {
        "input_vector": [0.1, 0.2],
        "teacher_vector": [0.3, 0.4],
        "input_observer_id": "in-1",
        "teacher_observer_id": "teach-1",
        "input_model": "m-in",
        "teacher_model": "m-teach",
        "input_dim": 2,
        "teacher_dim": 2,
    }
    admitted = cell._admit_learning_samples(
        base_object=BASE,
        outputs=[{"observer_id": "obs-1", "text": "a supported claim"}],
        assessment=_assessment("supported"),
        learning_receipt=RECEIPT,
        learning_text="a supported claim",
    )
    assert len(admitted) == 1
    assert reservoir.calls[0]["outcome_score"] is None
    assert "refuted-correction" not in str(reservoir.calls[0]["source_kind"])
    assert admitted[0]["training_role"] == "support"


def test_uncertain_and_ineligible_still_admit_nothing():
    reservoir = _Reservoir()
    cell = _cell(reservoir)
    assert cell._admit_learning_samples(
        base_object=BASE, outputs=[_vector_output()],
        assessment=_assessment("uncertain"), learning_receipt=RECEIPT,
    ) == []
    assert cell._admit_learning_samples(
        base_object=BASE, outputs=[_vector_output()],
        assessment=_assessment("refuted"), learning_receipt={},
    ) == []
    assert reservoir.calls == []

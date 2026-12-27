from __future__ import annotations

from xavi_memory.memory_cell import FullMemoryCell


class _Distillation:
    def __init__(self, *, reservoir_status=None):
        self.train_calls = 0
        self._reservoir_status = reservoir_status or {
            "unconsumed_train_count": 64,
            "holdout_count": 16,
        }

        class _Reservoir:
            def __init__(inner_self, owner):
                inner_self.owner = owner

            def status(inner_self):
                return dict(inner_self.owner._reservoir_status)

        self.reservoir = _Reservoir(self)

    def train_candidate(self, **kwargs):
        self.train_calls += 1
        return {"candidate_id": "candidate:test", "candidate_qualified_for_further_evaluation": False}


class _InactiveAuthority:
    min_holdout_samples = 8
    min_holdout_groups = 2

    def latest_active_promotion(self):
        return None

    def evaluate(self, candidate):
        return {"authorized": False, "candidate_id": candidate["candidate_id"], "reasons": ["test"]}

    def promote(self, *args, **kwargs):
        raise AssertionError("unauthorized candidate must not promote")


class _ValidAuthority(_InactiveAuthority):
    def latest_active_promotion(self):
        return {"promotion_digest": "promotion:valid"}

    def validate_promotion_state(self, promotion):
        assert promotion["promotion_digest"] == "promotion:valid"
        return {"status": "ok", "promotion_digest": "promotion:valid", "installed_checkpoint_digest": "file:ok"}


class _InvalidAuthority(_ValidAuthority):
    def validate_promotion_state(self, promotion):
        raise RuntimeError("incumbent checkpoint digest mismatch")


def _cell(authority, distillation):
    cell = object.__new__(FullMemoryCell)
    cell.learning_authority = authority
    cell.distillation = distillation
    return cell


def test_candidate_training_preserves_legacy_no_promotion_compatibility():
    distillation = _Distillation()
    cell = _cell(_InactiveAuthority(), distillation)

    result = cell.train_candidate(auto_promote=False, batch_limit=4)

    assert distillation.train_calls == 1
    assert result["safety_blocked"] is False
    assert result["incumbent_integrity"] == {"status": "inactive", "authority": False}
    assert result["candidate"]["candidate_id"] == "candidate:test"


def test_candidate_training_revalidates_valid_active_incumbent_before_training():
    distillation = _Distillation()
    cell = _cell(_ValidAuthority(), distillation)

    result = cell.train_candidate(auto_promote=False)

    assert distillation.train_calls == 1
    assert result["safety_blocked"] is False
    assert result["incumbent_integrity"]["status"] == "ok"
    assert result["incumbent_integrity"]["promotion_digest"] == "promotion:valid"


def test_candidate_training_blocks_invalid_active_incumbent_before_training():
    distillation = _Distillation()
    cell = _cell(_InvalidAuthority(), distillation)

    result = cell.train_candidate(auto_promote=False)

    assert distillation.train_calls == 0
    assert result["candidate"] is None
    assert result["safety_blocked"] is True
    assert result["reason"] == "active-incumbent-integrity-error"
    assert result["incumbent_integrity"]["status"] == "error"
    assert result["promotion_gate"]["authorized"] is False
    assert "active-incumbent-integrity-error" in result["promotion_gate"]["reasons"]


def test_self_management_reports_second_check_failure_as_safety_blocked():
    class _RaceAuthority(_InactiveAuthority):
        def __init__(self):
            self.latest_calls = 0

        def latest_active_promotion(self):
            self.latest_calls += 1
            if self.latest_calls == 1:
                # Initial self-management check sees no active promotion.
                return None
            # The immediate pre-training recheck detects a ledger/integrity failure.
            raise RuntimeError("promotion ledger changed during cycle")

    authority = _RaceAuthority()
    distillation = _Distillation()
    cell = _cell(authority, distillation)
    cell.backfill_semantic_training = lambda *, limit: {"admitted": 0, "limit": limit}

    result = cell.self_manage_learning_once(
        backfill_limit=1,
        min_unconsumed_train=1,
        batch_limit=1,
        holdout_limit=8,
    )

    assert authority.latest_calls == 2
    assert distillation.train_calls == 0
    assert result["action"] == "safety-blocked"
    assert result["safety_blocked"] is True
    assert result["reason"] == "promotion-ledger-integrity-error"
    assert result["promotion_integrity"]["status"] == "error"
    assert result["candidate"] is None

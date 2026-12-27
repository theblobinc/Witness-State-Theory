from __future__ import annotations

from pathlib import Path

import numpy as np
import pytest

from xavi_memory.learned_core import LearnedWGRNNCore
from xavi_memory.learning_authority import LearningPromotionAuthority


def _tamper_checkpoint_array(base: Path, *, delta: float = 0.25) -> None:
    npz_path = base.with_suffix(base.suffix + ".npz")
    with np.load(npz_path, allow_pickle=False) as data:
        arrays = {name: np.asarray(data[name]).copy() for name in data.files}
    arrays["W_z"] = np.asarray(arrays["W_z"]).copy()
    arrays["W_z"].flat[0] += delta
    np.savez_compressed(npz_path, **arrays)


def _qualified_candidate(checkpoint: dict[str, object]) -> dict[str, object]:
    return {
        "candidate_id": "candidate:checkpoint-integrity",
        "candidate_qualified_for_further_evaluation": True,
        "checkpoint": checkpoint,
        "train_before": {"sample_count": 8, "mean_loss": 1.0},
        "train_after": {"sample_count": 8, "mean_loss": 0.9},
        "holdout_before": {"sample_count": 8, "mean_loss": 1.0},
        "holdout_after": {"sample_count": 8, "mean_loss": 0.9},
        "evaluation_evidence": {
            "holdout_groups": ["group:a", "group:b"],
            "holdout_provenance_digests": ["prov:a", "prov:b"],
            "holdout_is_separate_split": True,
        },
    }


def test_checkpoint_loader_accepts_matching_expected_digest(tmp_path):
    base = tmp_path / "core"
    receipt = LearnedWGRNNCore(8, seed=41).save_checkpoint(base)

    restored = LearnedWGRNNCore.load_checkpoint(
        base,
        expected_digest=str(receipt["checkpoint_digest"]),
    )

    assert restored.state_dim == 8
    assert restored.train_steps == 0


def test_checkpoint_loader_rejects_semantically_tampered_npz(tmp_path):
    base = tmp_path / "core"
    receipt = LearnedWGRNNCore(8, seed=43).save_checkpoint(base)
    _tamper_checkpoint_array(base)

    with pytest.raises(ValueError, match="checkpoint digest mismatch"):
        LearnedWGRNNCore.load_checkpoint(
            base,
            expected_digest=str(receipt["checkpoint_digest"]),
        )


def test_promotion_evaluation_rejects_tampered_candidate_checkpoint(tmp_path):
    base = tmp_path / "candidate"
    checkpoint = LearnedWGRNNCore(8, seed=47).save_checkpoint(base)
    _tamper_checkpoint_array(base)
    authority = LearningPromotionAuthority(
        data_dir=tmp_path / "authority",
        incumbent_base=tmp_path / "incumbent",
        state_dim=8,
        min_holdout_samples=8,
        min_holdout_groups=2,
    )

    receipt = authority.evaluate(_qualified_candidate(checkpoint))

    assert receipt["authorized"] is False
    assert "checkpoint-load-failed:ValueError" in receipt["reasons"]
    assert receipt["candidate_checkpoint_digest"] == checkpoint["checkpoint_digest"]


def test_promotion_rechecks_candidate_digest_after_authorization(tmp_path):
    base = tmp_path / "candidate"
    checkpoint = LearnedWGRNNCore(8, seed=53).save_checkpoint(base)
    candidate = _qualified_candidate(checkpoint)
    authority = LearningPromotionAuthority(
        data_dir=tmp_path / "authority",
        incumbent_base=tmp_path / "incumbent",
        state_dim=8,
        min_holdout_samples=8,
        min_holdout_groups=2,
    )
    receipt = authority.evaluate(candidate)
    assert receipt["authorized"] is True

    _tamper_checkpoint_array(base)

    with pytest.raises(ValueError, match="checkpoint digest mismatch"):
        authority.promote(candidate, receipt)

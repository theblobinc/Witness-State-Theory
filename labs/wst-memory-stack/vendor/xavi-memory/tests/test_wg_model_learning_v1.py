from __future__ import annotations

import importlib.util
from pathlib import Path

import pytest

MODULE_PATH = Path(__file__).resolve().parents[1] / "src" / "xavi_memory" / "wg_model_learning.py"
SPEC = importlib.util.spec_from_file_location("xavi_memory_wg_model_learning_test", MODULE_PATH)
assert SPEC is not None and SPEC.loader is not None
MOD = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MOD)

AUTHORITY_PROFILE = MOD.AUTHORITY_PROFILE
assess_checkpoint_promotion = MOD.assess_checkpoint_promotion
assess_replay_admission = MOD.assess_replay_admission
project_candidate_checkpoint = MOD.project_candidate_checkpoint
project_model_proposal = MOD.project_model_proposal
training_weight_hint = MOD.training_weight_hint


def _model(model_id: str = "example/model-a", revision: str = "rev-a") -> dict:
    return {"modelId": model_id, "revision": revision, "license": "Apache-2.0"}


def _proposal(model_id: str = "example/model-a") -> dict:
    return project_model_proposal(
        {
            "model": _model(model_id),
            "inputDigest": "sha256:input",
            "outputDigest": "sha256:output",
            "inputRef": "memory://input/1",
            "outputRef": "memory://output/1",
            "proposalWitnessDigest": "sha256:proposal-witness",
            "routeWitnessDigest": "sha256:route-witness",
            "evidenceWitnessDigests": ["sha256:z", "sha256:a", "sha256:a"],
            "capability": "reasoning",
        }
    )


def _learning(**overrides) -> dict:
    value = {
        "outcomeWitnessed": True,
        "temporalCreditAvailable": True,
        "dependencyCreditAvailable": True,
        "validationPassed": True,
        "lineageSafe": True,
    }
    value.update(overrides)
    return value


def _external_label(**overrides) -> dict:
    value = {
        "contentDigest": "sha256:external-target",
        "contentRef": "memory://label/1",
        "origin": "external-observed",
        "epistemicStatus": "observed",
        "witnessDigest": "sha256:label-witness",
        "authorityFamily": "independent-evaluator",
    }
    value.update(overrides)
    return value


def test_model_proposal_is_model_agnostic_reported_evidence_only() -> None:
    a = _proposal("vendor/model-a")
    b = _proposal("vendor/model-b")
    assert a["model"]["modelId"] == "vendor/model-a"
    assert b["model"]["modelId"] == "vendor/model-b"
    assert a["authority"] is False
    assert a["neuralSelfAuthority"] is False
    assert a["proposalOnly"] is True
    assert a["trainingLabelAuthority"] is False
    assert a["evidenceWitnessDigests"] == ["sha256:a", "sha256:z"]
    assert AUTHORITY_PROFILE["automaticCheckpointPromotion"] is False


def test_replay_admits_independently_observed_target() -> None:
    gate = assess_replay_admission(_proposal(), _learning(), _external_label())
    assert gate["trainingEligible"] is True
    assert gate["blockers"] == []
    assert gate["automaticAdmission"] is False
    assert gate["authority"] is False


def test_replay_admits_validated_model_output_only_with_independent_witness() -> None:
    proposal = _proposal()
    label = _external_label(
        contentDigest=proposal["outputDigest"],
        origin="validated-proposal",
        epistemicStatus="supported",
        authorityFamily="different-model-family",
    )
    gate = assess_replay_admission(proposal, _learning(), label)
    assert gate["trainingEligible"] is True
    assert gate["validatedProposalTarget"] is True


def test_replay_rejects_self_certification() -> None:
    proposal = _proposal("vendor/model-a")
    label = _external_label(
        contentDigest=proposal["outputDigest"],
        origin="validated-proposal",
        authorityFamily="vendor/model-a",
        witnessDigest=proposal["proposalWitnessDigest"],
    )
    gate = assess_replay_admission(proposal, _learning(), label)
    assert gate["trainingEligible"] is False
    assert "independentLabelWitness" in gate["blockers"]
    assert gate["selfCertificationBlocked"] is True
    assert gate["modelOutputValidatesItself"] is False


def test_replay_rejects_missing_temporal_credit() -> None:
    gate = assess_replay_admission(_proposal(), _learning(temporalCreditAvailable=False), _external_label())
    assert gate["trainingEligible"] is False
    assert "temporalCreditAvailable" in gate["blockers"]


def test_checkpoint_requires_external_evaluator() -> None:
    with pytest.raises(TypeError):
        project_candidate_checkpoint(
            {
                "model": _model("vendor/model-a"),
                "artifactDigest": "sha256:artifact",
                "replayManifestDigest": "sha256:replay",
                "trainingReceiptDigest": "sha256:training",
                "evaluationWitnessDigest": "sha256:evaluation",
                "evaluationAuthorityFamily": "vendor/model-a",
                "metrics": {},
            }
        )


def test_checkpoint_gate_is_eligibility_only_never_self_promotion() -> None:
    checkpoint = project_candidate_checkpoint(
        {
            "model": _model(),
            "artifactDigest": "sha256:artifact",
            "artifactRef": "file:///candidate/model.bin",
            "replayManifestDigest": "sha256:replay",
            "admittedReplayCount": 20,
            "rejectedReplayCount": 0,
            "trainingReceiptDigest": "sha256:training",
            "evaluationWitnessDigest": "sha256:evaluation",
            "evaluationAuthorityFamily": "external-holdout-evaluator",
            "metrics": {
                "heldoutCount": 32,
                "candidateScore": 0.81,
                "incumbentScore": 0.79,
                "maxComponentRegression": 0.01,
            },
        }
    )
    gate = assess_checkpoint_promotion(checkpoint)
    assert gate["eligibleForExternalPromotion"] is True
    assert gate["automaticPromotion"] is False
    assert gate["checkpointSelfPromotion"] is False
    assert gate["authority"] is False


def test_checkpoint_gate_rejects_dirty_or_regressed_candidate() -> None:
    checkpoint = project_candidate_checkpoint(
        {
            "model": _model(),
            "artifactDigest": "sha256:artifact",
            "artifactRef": "file:///candidate/model.bin",
            "replayManifestDigest": "sha256:replay",
            "admittedReplayCount": 10,
            "rejectedReplayCount": 2,
            "trainingReceiptDigest": "sha256:training",
            "evaluationWitnessDigest": "sha256:evaluation",
            "evaluationAuthorityFamily": "external-holdout-evaluator",
            "metrics": {
                "heldoutCount": 8,
                "candidateScore": 0.70,
                "incumbentScore": 0.80,
                "maxComponentRegression": 0.03,
            },
        }
    )
    gate = assess_checkpoint_promotion(checkpoint)
    assert gate["eligibleForExternalPromotion"] is False
    assert {"replayClosed", "heldoutSufficient", "improvementSufficient", "componentRegressionBounded"} <= set(gate["blockers"])


def test_training_weight_hint_is_bounded_and_contested_zero() -> None:
    assert training_weight_hint(reward=1.0, confidence=1.0) == 1.0
    assert training_weight_hint(reward=-1.0, confidence=1.0) == 0.0
    assert training_weight_hint(reward=1.0, confidence=1.0, contested=True) == 0.0

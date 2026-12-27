from __future__ import annotations

"""Model-independent witnessed-learning evidence contracts.

This module does not execute models, train parameters, admit replay automatically, or
promote checkpoints.  It projects bounded evidence envelopes which the existing
Python training/runtime and non-neural promotion authority may consume.
"""

from math import isfinite
from typing import Any, Mapping

MODEL_PROPOSAL_SCHEMA = "xavi-wg-model-proposal/v1"
REPLAY_ADMISSION_SCHEMA = "xavi-wg-model-replay-admission/v1"
CANDIDATE_CHECKPOINT_SCHEMA = "xavi-wg-model-candidate-checkpoint/v1"
CHECKPOINT_GATE_SCHEMA = "xavi-wg-model-checkpoint-gate/v1"

AUTHORITY_PROFILE = {
    "authority": False,
    "neuralSelfAuthority": False,
    "proposalOnly": True,
    "selfGeneratedOutputIsTrainingAuthority": False,
    "automaticReplayAdmission": False,
    "automaticCheckpointPromotion": False,
}


def _text(value: Any, maximum: int = 512) -> str:
    if value is None:
        return ""
    return str(value).strip()[:maximum]


def _uniq(values: Any) -> list[str]:
    if values is None:
        raw: list[Any] = []
    elif isinstance(values, (list, tuple, set)):
        raw = list(values)
    else:
        raw = [values]
    return sorted({_text(value, 512) for value in raw if _text(value, 512)})


def _require_digest(value: Any, label: str) -> str:
    out = _text(value, 256)
    if not out or ":" not in out:
        raise TypeError(f"WG model {label} digest is required")
    return out


def _optional_digest(value: Any) -> str | None:
    out = _text(value, 256)
    return out or None


def _finite(value: Any) -> bool:
    try:
        return isfinite(float(value))
    except (TypeError, ValueError):
        return False


def _clamp(value: Any, minimum: float = 0.0, maximum: float = 1.0) -> float:
    try:
        number = float(value)
    except (TypeError, ValueError):
        number = 0.0
    if not isfinite(number):
        number = 0.0
    return min(maximum, max(minimum, number))


def model_descriptor(model: Mapping[str, Any] | None = None) -> dict[str, Any]:
    model = model or {}
    model_id = _text(model.get("modelId", model.get("model_id")), 256)
    revision = _text(model.get("revision"), 160)
    if not model_id or not revision:
        raise TypeError("WG model id and revision are required")
    return {
        "modelId": model_id,
        "revision": revision,
        "license": _text(model.get("license"), 64) or None,
    }


def learning_requirements(value: Mapping[str, Any] | None = None) -> dict[str, bool]:
    value = value or {}
    return {
        # Only explicit affirmation satisfies a requirement. Typed non-values,
        # missing evidence, numeric sentinels and strings are not witnesses.
        "outcomeWitnessed": value.get("outcomeWitnessed") is True,
        "temporalCreditAvailable": value.get("temporalCreditAvailable") is True,
        "dependencyCreditAvailable": value.get("dependencyCreditAvailable") is True,
        "validationPassed": value.get("validationPassed") is True,
        "lineageSafe": value.get("lineageSafe") is True,
    }


def project_model_proposal(input_value: Mapping[str, Any] | None = None) -> dict[str, Any]:
    value = input_value or {}
    model = model_descriptor(value.get("model") if isinstance(value.get("model"), Mapping) else {})
    input_digest = _require_digest(value.get("inputDigest", value.get("promptDigest")), "input")
    output_digest = _require_digest(value.get("outputDigest", value.get("completionDigest")), "output")
    return {
        "schema": MODEL_PROPOSAL_SCHEMA,
        "kind": _text(value.get("kind"), 64) or "model-proposal",
        "model": model,
        "inputDigest": input_digest,
        "outputDigest": output_digest,
        "inputRef": _text(value.get("inputRef", value.get("promptRef")), 512) or None,
        "outputRef": _text(value.get("outputRef", value.get("completionRef")), 512) or None,
        "routeWitnessDigest": _optional_digest(value.get("routeWitnessDigest")),
        "evidenceWitnessDigests": _uniq(value.get("evidenceWitnessDigests")),
        "proposalWitnessDigest": _optional_digest(value.get("proposalWitnessDigest")),
        "capability": _text(value.get("capability"), 160) or None,
        "strategyId": _text(value.get("strategyId"), 160) or None,
        "epistemicStatus": "reported",
        "authority": False,
        "neuralSelfAuthority": False,
        "proposalOnly": True,
        "trainingLabelAuthority": False,
    }


def assess_replay_admission(
    proposal: Mapping[str, Any],
    learning_evidence: Mapping[str, Any] | None = None,
    label: Mapping[str, Any] | None = None,
) -> dict[str, Any]:
    if proposal.get("schema") != MODEL_PROPOSAL_SCHEMA:
        raise TypeError("canonical WG model proposal required")
    learning_evidence = learning_evidence or {}
    label = label or {}
    requirements = learning_requirements(learning_evidence)
    label_witness_digest = _optional_digest(label.get("witnessDigest", label.get("labelWitnessDigest")))
    label_authority_family = _text(
        label.get("authorityFamily", label.get("sourceFamily", label.get("sourceModelId"))), 256
    )
    label_content_digest = _optional_digest(label.get("contentDigest", label.get("targetDigest")))
    # Missing or typed non-values cannot default to observed evidence.
    raw_origin = label.get("origin")
    raw_status = label.get("epistemicStatus")
    label_origin = raw_origin if type(raw_origin) is str and 1 <= len(raw_origin) <= 64 else None
    label_epistemic_status = raw_status if type(raw_status) is str and 1 <= len(raw_status) <= 64 else None
    external_status = label_epistemic_status in {"observed", "supported"}
    model_id = str((proposal.get("model") or {}).get("modelId") or "")
    independent_label_witness = bool(
        label_witness_digest
        and label_witness_digest != proposal.get("proposalWitnessDigest")
        and label_authority_family
        and label_authority_family != model_id
    )
    input_addressable = bool(_text(proposal.get("inputRef"), 512))
    target_addressable = bool(
        label_content_digest and (_text(label.get("contentRef"), 512) or label.get("contentInline") is True)
    )
    validated_proposal_target = (
        label_origin == "validated-proposal" and external_status
        and label_content_digest == proposal.get("outputDigest")
    )
    external_observed_target = label_origin == "external-observed" and external_status
    target_semantics_valid = validated_proposal_target or external_observed_target
    checks = {
        **requirements,
        "independentLabelWitness": independent_label_witness,
        "inputAddressable": input_addressable,
        "targetAddressable": target_addressable,
        "targetSemanticsValid": target_semantics_valid,
    }
    blockers = [name for name, ok in checks.items() if not ok]
    return {
        "schema": REPLAY_ADMISSION_SCHEMA,
        "checks": checks,
        "blockers": blockers,
        "trainingEligible": not blockers,
        "labelOrigin": label_origin,
        "labelEpistemicStatus": label_epistemic_status,
        "labelWitnessDigest": label_witness_digest,
        "labelAuthorityFamily": label_authority_family or None,
        "labelContentDigest": label_content_digest,
        "validatedProposalTarget": validated_proposal_target,
        "externalObservedTarget": external_observed_target,
        "selfCertificationBlocked": True,
        "modelOutputValidatesItself": False,
        "automaticAdmission": False,
        "authority": False,
    }


def _observed_count(value: Any) -> int | None:
    """Unknown or invalid counts remain unobserved, not measured absence."""
    return value if type(value) is int and value >= 0 else None


def project_candidate_checkpoint(input_value: Mapping[str, Any] | None = None) -> dict[str, Any]:
    value = input_value or {}
    model = model_descriptor(value.get("model") if isinstance(value.get("model"), Mapping) else {})
    artifact_digest = _require_digest(value.get("artifactDigest"), "candidate artifact")
    replay_manifest_digest = _require_digest(value.get("replayManifestDigest"), "replay manifest")
    training_receipt_digest = _require_digest(value.get("trainingReceiptDigest"), "training receipt")
    evaluation_witness_digest = _require_digest(value.get("evaluationWitnessDigest"), "evaluation witness")
    evaluation_authority_family = _text(value.get("evaluationAuthorityFamily"), 256)
    if not evaluation_authority_family or evaluation_authority_family == model["modelId"]:
        raise TypeError("WG model checkpoint evaluation must be externally witnessed")
    metrics = value.get("metrics") if isinstance(value.get("metrics"), Mapping) else {}
    heldout_count = _observed_count(metrics.get("heldoutCount"))
    candidate_score = float(metrics["candidateScore"]) if _finite(metrics.get("candidateScore")) else None
    incumbent_score = float(metrics["incumbentScore"]) if _finite(metrics.get("incumbentScore")) else None
    component_regression = (
        float(metrics["maxComponentRegression"]) if _finite(metrics.get("maxComponentRegression")) else None
    )
    return {
        "schema": CANDIDATE_CHECKPOINT_SCHEMA,
        "model": model,
        "kind": _text(value.get("kind", "adapter"), 64) or "adapter",
        "artifactDigest": artifact_digest,
        "artifactRef": _text(value.get("artifactRef"), 512) or None,
        "parentCheckpointDigest": _optional_digest(value.get("parentCheckpointDigest")),
        "replayManifestDigest": replay_manifest_digest,
        "admittedReplayCount": _observed_count(value.get("admittedReplayCount")),
        "rejectedReplayCount": _observed_count(value.get("rejectedReplayCount")),
        "trainingReceiptDigest": training_receipt_digest,
        "evaluationWitnessDigest": evaluation_witness_digest,
        "evaluationAuthorityFamily": evaluation_authority_family,
        "metrics": {
            "heldoutCount": heldout_count,
            "candidateScore": candidate_score,
            "incumbentScore": incumbent_score,
            "maxComponentRegression": component_regression,
        },
        "authority": False,
        "neuralSelfAuthority": False,
        "checkpointSelfPromotion": False,
        "automaticPromotion": False,
    }


def assess_checkpoint_promotion(
    checkpoint: Mapping[str, Any],
    *,
    min_holdout: int = 16,
    min_improvement: float = 0.005,
    max_component_regression: float = 0.02,
) -> dict[str, Any]:
    if checkpoint.get("schema") != CANDIDATE_CHECKPOINT_SCHEMA:
        raise TypeError("canonical WG model candidate checkpoint required")
    metrics = checkpoint.get("metrics") if isinstance(checkpoint.get("metrics"), Mapping) else {}
    improvement = None
    if _finite(metrics.get("candidateScore")) and _finite(metrics.get("incumbentScore")):
        improvement = float(metrics["candidateScore"]) - float(metrics["incumbentScore"])
    model_id = str((checkpoint.get("model") or {}).get("modelId") or "")
    admitted = _observed_count(checkpoint.get("admittedReplayCount"))
    rejected = _observed_count(checkpoint.get("rejectedReplayCount"))
    heldout = _observed_count(metrics.get("heldoutCount"))
    checks = {
        "replayPresent": admitted is not None and admitted > 0,
        "replayClosed": rejected is not None and rejected == 0,
        "heldoutSufficient": heldout is not None and heldout >= max(1, int(min_holdout)),
        "improvementSufficient": improvement is not None and improvement >= float(min_improvement),
        "componentRegressionBounded": _finite(metrics.get("maxComponentRegression"))
        and float(metrics["maxComponentRegression"]) <= float(max_component_regression),
        "externalEvaluation": bool(
            checkpoint.get("evaluationWitnessDigest")
            and checkpoint.get("evaluationAuthorityFamily")
            and checkpoint.get("evaluationAuthorityFamily") != model_id
        ),
        "artifactAddressable": bool(checkpoint.get("artifactDigest") and checkpoint.get("artifactRef")),
    }
    blockers = [name for name, ok in checks.items() if not ok]
    return {
        "schema": CHECKPOINT_GATE_SCHEMA,
        "checks": checks,
        "blockers": blockers,
        "improvement": None if improvement is None else round(improvement, 9),
        "eligibleForExternalPromotion": not blockers,
        "automaticPromotion": False,
        "checkpointSelfPromotion": False,
        "promotionAuthority": "external-witnessed-candidate-incumbent-gate",
        "authority": False,
    }


def training_weight_hint(*, reward: float = 0.0, confidence: float = 1.0, contested: bool = False) -> float:
    if contested:
        return 0.0
    reward_weight = _clamp((float(reward) + 1.0) / 2.0)
    confidence_weight = _clamp(confidence)
    return round(reward_weight * confidence_weight, 9)

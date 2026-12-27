from __future__ import annotations

"""Synthetic-teacher provenance and latent-contamination gate.

The gate is deliberately structural.  Content filtering is not considered
sufficient provenance for synthetic training data.
"""

from typing import Any, Mapping, Sequence

from .meta_objects import stable_digest

SCHEMA_VERSION = "xavi-memory-synthetic-lineage/v1"

_REQUIRED_SCALAR_FIELDS = (
    "generator_model_id",
    "generator_checkpoint_digest",
    "generator_architecture_family",
    "generation_parameters_digest",
    "prompt_policy_digest",
    "route_history_digest",
)
_REQUIRED_LIST_FIELDS = ("source_object_ids", "witness_ids")


def _nonempty_list(value: Any) -> list[str]:
    if not isinstance(value, Sequence) or isinstance(value, (str, bytes, bytearray)):
        return []
    return [str(x) for x in value if str(x).strip()]


def normalize_synthetic_lineage(lineage: Mapping[str, Any] | None) -> dict[str, Any]:
    raw = dict(lineage or {})
    synthetic = bool(
        raw.get("synthetic")
        or raw.get("is_synthetic")
        or raw.get("generator_model_id")
        or raw.get("teacher_model_id")
    )
    normalized = {
        "schema_version": SCHEMA_VERSION,
        "synthetic": synthetic,
        "generator_model_id": str(raw.get("generator_model_id") or raw.get("teacher_model_id") or "").strip(),
        "generator_checkpoint_digest": str(raw.get("generator_checkpoint_digest") or raw.get("teacher_checkpoint_digest") or "").strip(),
        "generator_architecture_family": str(raw.get("generator_architecture_family") or raw.get("teacher_architecture_family") or "").strip().lower(),
        "adapter_digests": _nonempty_list(raw.get("adapter_digests")),
        "generation_parameters_digest": str(raw.get("generation_parameters_digest") or "").strip(),
        "prompt_policy_digest": str(raw.get("prompt_policy_digest") or "").strip(),
        "route_history_digest": str(raw.get("route_history_digest") or "").strip(),
        "source_object_ids": _nonempty_list(raw.get("source_object_ids")),
        "witness_ids": _nonempty_list(raw.get("witness_ids")),
    }
    normalized["lineage_digest"] = stable_digest({k: v for k, v in normalized.items() if k != "lineage_digest"})
    return normalized


def assess_synthetic_lineage(
    lineage: Mapping[str, Any] | None,
    *,
    learner_architecture_family: str = "",
    independent_architecture_validation: bool = False,
) -> dict[str, Any]:
    normalized = normalize_synthetic_lineage(lineage)
    synthetic = bool(normalized["synthetic"])
    learner_family = str(learner_architecture_family or "").strip().lower()

    scalar_complete = all(bool(normalized.get(key)) for key in _REQUIRED_SCALAR_FIELDS)
    list_complete = all(bool(normalized.get(key)) for key in _REQUIRED_LIST_FIELDS)
    learner_declared = bool(learner_family)
    lineage_complete = (not synthetic) or bool(scalar_complete and list_complete and learner_declared)

    generator_family = str(normalized.get("generator_architecture_family") or "")
    architecture_match = bool(synthetic and learner_family and generator_family and learner_family == generator_family)
    architecture_unknown = bool(synthetic and (not learner_family or not generator_family))
    independent = bool(independent_architecture_validation)

    if not synthetic:
        risk = "none"
    elif architecture_match:
        risk = "high"
    elif architecture_unknown:
        risk = "unknown"
    else:
        risk = "medium"

    requires_independent = bool(synthetic and (architecture_match or architecture_unknown))
    architecture_safe = (not requires_independent) or independent
    eligible = bool((not synthetic) or (lineage_complete and architecture_safe))

    return {
        "schema_version": SCHEMA_VERSION,
        "synthetic": synthetic,
        "lineage": normalized,
        "lineage_digest": normalized["lineage_digest"],
        "lineage_complete": lineage_complete,
        "learner_architecture_family": learner_family,
        "learner_architecture_declared": learner_declared,
        "architecture_match": architecture_match,
        "architecture_unknown": architecture_unknown,
        "latent_contamination_risk": risk,
        "requires_independent_architecture_validation": requires_independent,
        "independent_architecture_validation": independent,
        "training_lineage_eligible": eligible,
        "content_filtering_is_not_lineage_validation": True,
    }

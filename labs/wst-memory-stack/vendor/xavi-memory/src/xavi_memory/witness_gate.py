from __future__ import annotations

import time
from dataclasses import dataclass
from datetime import datetime, timezone
from typing import Any, Iterable, Mapping, Sequence

from .duo_math import (
    DUO_MATH_PROFILE,
    DUO_NUMERAL_CONTEXT_SCHEMA_VERSION,
    decompose_mod_count,
)
from .memory_health import state_health
from .synthetic_lineage import assess_synthetic_lineage

STATE_GATE_SCHEMA_VERSION = "xavi-memory-state-gate/v1"
RETENTION_GATE_SCHEMA_VERSION = "xavi-memory-retention-gate/v1"
LEARNING_GATE_SCHEMA_VERSION = "xavi-memory-learning-gate/v1"
DUO_NUMERAL_GATE_SCHEMA_VERSION = "xavi-memory-duo-numeral-gate/v1"

_ALLOWED_EPISTEMIC = {"observed", "reported", "inferred", "derived", "speculative", "supported", "refuted", "uncertain", "contested"}


def _epoch_seconds(value):
    """Coerce an epoch number or ISO-8601 timestamp to epoch seconds."""
    if isinstance(value, bool):
        return None
    if isinstance(value, (int, float)):
        return float(value)
    if isinstance(value, str):
        text = value.strip()
        if not text:
            return None
        try:
            return float(text)
        except ValueError:
            pass
        try:
            parsed = datetime.fromisoformat(text.replace("Z", "+00:00"))
        except ValueError:
            return None
        if parsed.tzinfo is None:
            parsed = parsed.replace(tzinfo=timezone.utc)
        return parsed.timestamp()
    return None


@dataclass(frozen=True)
class WitnessGate:
    """Deterministic external gate evaluator.

    This object is intentionally not a neural module.  It produces assessments;
    authority remains with the external witness/lease/CAS protocol.
    """

    expected_state_dim: int

    def assess_duo_numeral(self, context: Mapping[str, Any]) -> dict[str, Any]:
        """Validate a complete modulus-bound DUO numeral identity.

        A glyph is never standalone numeric authority. The external count and
        modulus are authoritative inputs to the deterministic decomposition;
        every stored field must match the recomputed canonical context.
        """
        reasons: list[str] = []
        if not isinstance(context, Mapping):
            return {
                "schema_version": DUO_NUMERAL_GATE_SCHEMA_VERSION,
                "admissible": False,
                "reasons": ["duo-numeral-context-invalid"],
                "authority": "deterministic-duo-numeral-contract",
                "neural_self_authority": False,
            }
        count = context.get("external_count")
        modulus = context.get("modulus")
        expected: dict[str, Any] | None = None
        if context.get("schema_version") != DUO_NUMERAL_CONTEXT_SCHEMA_VERSION:
            reasons.append("duo-numeral-context-schema-mismatch")
        if context.get("profile") != DUO_MATH_PROFILE:
            reasons.append("duo-numeral-profile-mismatch")
        try:
            if type(count) is not int or count < 1:
                raise ValueError("external count must be >= 1")
            if type(modulus) is not int or modulus < 1:
                raise ValueError("modulus must be >= 1")
            expected = decompose_mod_count(count, modulus)
        except (TypeError, ValueError):
            reasons.append("duo-numeral-context-invalid")
        if expected is not None:
            for field, expected_value in expected.items():
                if context.get(field) != expected_value:
                    reasons.append(f"duo-numeral-{field.replace('_', '-')}-mismatch")
        return {
            "schema_version": DUO_NUMERAL_GATE_SCHEMA_VERSION,
            "admissible": not reasons,
            "reasons": reasons,
            "context": dict(context),
            "expected": expected,
            "authority": "deterministic-duo-numeral-contract",
            "neural_self_authority": False,
        }

    def assess_candidate_state(
        self,
        state_vector: Iterable[float],
        *,
        step_numeral: Mapping[str, Any] | None = None,
    ) -> dict[str, Any]:
        health = state_health(state_vector)
        reasons: list[str] = []
        if int(health["dimension"]) != int(self.expected_state_dim):
            reasons.append("state-dimension-mismatch")
        if not bool(health["finite"]):
            reasons.append("non-finite-state")
        duo_numeral = None
        if step_numeral is not None:
            duo_numeral = self.assess_duo_numeral(step_numeral)
            if not duo_numeral["admissible"]:
                reasons.extend(str(reason) for reason in duo_numeral["reasons"])
        return {
            "schema_version": STATE_GATE_SCHEMA_VERSION,
            "admissible": not reasons,
            "reasons": reasons,
            "health": health,
            "duo_numeral": duo_numeral,
            "authority": "external-witness-lease-cas",
            "neural_self_authority": False,
        }

    def assess_retention(
        self,
        *,
        epistemic_status: str,
        evidence: Mapping[str, Any] | None,
        provenance: Mapping[str, Any] | None,
        freshness: Mapping[str, Any] | None,
        dependencies: Sequence[Any] | None,
        addressable: bool = True,
        evaluated_at: float | None = None,
    ) -> dict[str, Any]:
        status = str(epistemic_status or "observed").strip().lower()
        if status not in _ALLOWED_EPISTEMIC:
            status = "speculative"
        evidence_map = dict(evidence or {})
        provenance_map = dict(provenance or {})
        freshness_map = dict(freshness or {})
        dependency_list = list(dependencies or [])

        # Contradictions are counter-evidence: they never count as positive
        # evidence bounding a record.
        evidence_bounded = bool(
            evidence_map.get("support")
            or evidence_map.get("source_witnesses")
            or evidence_map.get("observed_directly")
        )
        provenance_valid = bool(
            provenance_map.get("source")
            or provenance_map.get("source_kind")
            or provenance_map.get("observer_id")
            or provenance_map.get("witness_id")
        )
        # A declared TTL is only fresh while the computed expiry
        # (anchor + ttl_seconds) is still ahead of the evaluation time.
        # A TTL with no parseable anchor cannot be verified and fails.
        ttl_raw = freshness_map.get("ttl_seconds")
        if ttl_raw is not None:
            ttl_value = _epoch_seconds(ttl_raw)
            anchor = _epoch_seconds(freshness_map.get("observed_at"))
            if anchor is None:
                anchor = _epoch_seconds(freshness_map.get("valid_at"))
            reference = _epoch_seconds(evaluated_at)
            if reference is None:
                for _key in ("evaluated_at", "as_of", "now"):
                    reference = _epoch_seconds(freshness_map.get(_key))
                    if reference is not None:
                        break
            if reference is None:
                reference = time.time()
            freshness_declared = bool(
                ttl_value is not None
                and ttl_value > 0
                and anchor is not None
                and reference < anchor + ttl_value
            )
        else:
            freshness_declared = bool(
                freshness_map.get("observed_at")
                or freshness_map.get("valid_at")
                or freshness_map.get("policy")
            )
        # An empty dependency list declares nothing to check against and
        # cannot satisfy the dependency contract.
        dependencies_complete = bool(dependency_list) and not any(
            isinstance(item, Mapping) and item.get("resolved") is False
            for item in dependency_list
        )
        contracts = {
            "addressable": bool(addressable),
            "evidence_bounded": evidence_bounded,
            "provenance_valid": provenance_valid,
            "freshness_declared": freshness_declared,
            "dependencies_complete": dependencies_complete,
        }
        # Promotion is never automatic. This is merely eligibility for an
        # independent witnessed promotion decision.
        promotion_eligible = all(contracts.values()) and status != "speculative"
        return {
            "schema_version": RETENTION_GATE_SCHEMA_VERSION,
            "epistemic_status": status,
            "contracts": contracts,
            "promotion_eligible": promotion_eligible,
            "automatic_promotion": False,
            "retrieval_implies_trust": False,
        }

    @staticmethod
    def learning_candidate(
        *,
        outcome_witnessed: bool,
        temporal_credit_available: bool,
        dependency_credit_available: bool,
        validation_passed: bool,
        synthetic_lineage: Mapping[str, Any] | None = None,
        learner_architecture_family: str = "",
        independent_architecture_validation: bool = False,
    ) -> dict[str, Any]:
        lineage_gate = assess_synthetic_lineage(
            synthetic_lineage,
            learner_architecture_family=learner_architecture_family,
            independent_architecture_validation=independent_architecture_validation,
        )
        requirements = {
            "outcome_witnessed": bool(outcome_witnessed),
            "temporal_credit_available": bool(temporal_credit_available),
            "dependency_credit_available": bool(dependency_credit_available),
            "validation_passed": bool(validation_passed),
            "synthetic_lineage_safe": bool(lineage_gate["training_lineage_eligible"]),
        }
        return {
            "schema_version": LEARNING_GATE_SCHEMA_VERSION,
            "candidate_training_eligible": all(requirements.values()),
            "requirements": requirements,
            "synthetic_lineage_gate": lineage_gate,
            "checkpoint_self_promotion": False,
        }

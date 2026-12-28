#!/usr/bin/env python3
"""Validate the Local Witness Research Agent v1.0 package schemas and examples."""
from __future__ import annotations

import json
import sys
from pathlib import Path

try:
    from jsonschema import Draft202012Validator
except ImportError as exc:  # pragma: no cover - environment dependent
    raise SystemExit("Install requirements-dev.txt before running this validator") from exc

ROOT = Path(__file__).resolve().parents[1]
SCHEMA_DIR = ROOT / "schemas"
EXAMPLE_DIR = ROOT / "examples"


def load_json(path: Path):
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        raise SystemExit(f"Cannot load {path.relative_to(ROOT)}: {exc}") from exc


def main() -> int:
    schemas: dict[str, dict] = {}
    for path in sorted(SCHEMA_DIR.glob("*.schema.json")):
        schema = load_json(path)
        Draft202012Validator.check_schema(schema)
        schemas[path.name] = schema
        print(f"SCHEMA_OK {path.relative_to(ROOT)}")

    goal = load_json(EXAMPLE_DIR / "goal_find_kalmar_boundary_witness.json")
    Draft202012Validator(schemas["research_goal_v1.schema.json"]).validate(goal)
    print("EXAMPLE_OK examples/goal_find_kalmar_boundary_witness.json")

    asset_request = load_json(EXAMPLE_DIR / "ASSET_INTAKE_REQUEST.json")
    assert asset_request["asset_manifest_created"] is False
    assert asset_request["auto_load_allowed"] is False
    print("INTAKE_GUARD_OK examples/ASSET_INTAKE_REQUEST.json")

    # Promotion gate: a claimed kernel-checked witness must carry a Lean receipt id.
    candidate_schema = schemas["witness_candidate_v1.schema.json"]
    candidate_validator = Draft202012Validator(candidate_schema)
    invalid_candidate = {
        "schema_version": "witness_candidate/v1",
        "candidate_id": "candidate-no-receipt",
        "goal_id": "kalmar-boundary-audit-001",
        "candidate_kind": "lean_source",
        "epistemic_status": "kernel_checked",
        "origin": {
            "producer_kind": "local_language_model",
            "producer_id": "fixture-model",
            "model_asset_id": "fixture-asset",
            "runtime_witness_id": "fixture-runtime"
        },
        "claim_statement": "The target identity is proved.",
        "formal_statement": "True",
        "assumptions": [],
        "scope_limitations": ["test fixture only"],
        "source_refs": [],
        "artifact_refs": [],
        "verification_receipt_ids": [],
        "model_confidence": 1.0,
        "model_confidence_is_authority": False,
        "unresolved_obligations": [],
        "created_at": "2026-12-28T22:00:00Z",
        "supersedes_candidate_id": None
    }
    errors = list(candidate_validator.iter_errors(invalid_candidate))
    if not errors:
        raise SystemExit("PROMOTION_GUARD_FAILED: kernel_checked candidate without receipt was accepted")
    print("PROMOTION_GUARD_OK kernel_checked-without-receipt rejected")

    return 0


if __name__ == "__main__":
    sys.exit(main())

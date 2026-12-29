"""WR-M2 — goal binder / validator (contract §4.1, §5; conformance B).

Loads a ResearchGoal/v1 JSON file, validates it against the vendored
``research_goal_v1.schema.json``, and on success writes an immutable
bound-goal record to the store's ``goals`` stream. The bound record
carries the goal_id, acceptance criteria, verification policy, resource
budget, stop conditions, source snapshots, and the sha256 of the exact
source goal file that was bound.

Invalid goals are REJECTED with the specific schema violations recorded
as a typed failure in the store's ``failures`` stream. Nothing is ever
silently repaired, defaulted, or coerced into validity.
"""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from wr_common import LAB_ROOT, SCHEMA_DIR, sha256_bytes, utcnow_iso
from wr_schema import engine_name, validate
from wr_store import WitnessStore

GOAL_SCHEMA_PATH = SCHEMA_DIR / "research_goal_v1.schema.json"


def load_schema() -> dict:
    return json.loads(GOAL_SCHEMA_PATH.read_text(encoding="utf-8"))


def bind_goal(goal_path, store: WitnessStore) -> dict:
    """Bind one goal file. Returns an outcome dict; never raises on bad input."""
    goal_path = Path(goal_path)
    raw = goal_path.read_bytes()
    file_sha = sha256_bytes(raw)

    try:
        goal = json.loads(raw.decode("utf-8"))
    except (UnicodeDecodeError, json.JSONDecodeError) as exc:
        store.append_failure(
            "goal_parse_error",
            str(goal_path),
            f"goal file is not valid JSON: {exc}",
            epistemic_status="rejected",
            extra={"source_goal_sha256": file_sha},
        )
        return {
            "outcome": "rejected",
            "reason": "goal_parse_error",
            "detail": str(exc),
            "source_goal_sha256": file_sha,
        }

    violations = validate(goal, load_schema())
    if violations:
        store.append_failure(
            "goal_validation_failed",
            goal.get("goal_id", str(goal_path)) if isinstance(goal, dict) else str(goal_path),
            "research_goal/v1 schema violations; goal NOT bound and NOT repaired",
            epistemic_status="rejected",
            extra={
                "source_goal_sha256": file_sha,
                "violations": violations,
                "validation_engine": engine_name(),
            },
        )
        return {
            "outcome": "rejected",
            "reason": "goal_validation_failed",
            "violations": violations,
            "validation_engine": engine_name(),
            "source_goal_sha256": file_sha,
        }

    bound = {
        "record_kind": "bound_goal",
        "goal_id": goal["goal_id"],
        "goal_kind": goal["goal_kind"],
        "title": goal["title"],
        "statement": goal["statement"],
        "formal_statement": goal.get("formal_statement"),
        "definitions": goal["definitions"],
        "assumptions": goal["assumptions"],
        "scope": goal["scope"],
        "acceptance_criteria": goal["acceptance_criteria"],
        "search_methods": goal["search_methods"],
        "verification_policy": goal["verification_policy"],
        "resource_budget": goal["resource_budget"],
        "network_policy": goal["network_policy"],
        "stop_conditions": goal["stop_conditions"],
        "source_snapshots": goal["source_snapshots"],
        "authority": goal["authority"],
        "source_goal_file": str(goal_path),
        "source_goal_sha256": file_sha,
        "validation": {
            "schema": "research_goal/v1",
            "schema_path": "contract-package/v1.0/schemas/research_goal_v1.schema.json",
            "engine": engine_name(),
            "violations": [],
        },
        "lifecycle_state": "goal_bound",
        "bound_at": utcnow_iso(),
    }
    envelope = store.append("goals", bound)
    return {
        "outcome": "bound",
        "goal_id": bound["goal_id"],
        "source_goal_sha256": file_sha,
        "validation_engine": engine_name(),
        "store_seq": envelope["seq"],
        "record_sha256": envelope["record_sha256"],
    }


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description="WR-M2 goal binder")
    parser.add_argument("goal_file", help="path to a research_goal/v1 JSON file")
    parser.add_argument(
        "--store",
        default=str(LAB_ROOT / "store"),
        help="witness store root (default: lab store/)",
    )
    args = parser.parse_args(argv)
    store = WitnessStore(args.store)
    result = bind_goal(args.goal_file, store)
    print(json.dumps(result, indent=2, sort_keys=True))
    return 0 if result["outcome"] == "bound" else 2


if __name__ == "__main__":
    sys.exit(main())

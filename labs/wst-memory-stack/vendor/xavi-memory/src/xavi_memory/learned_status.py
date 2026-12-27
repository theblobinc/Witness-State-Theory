from __future__ import annotations

"""Read-only status snapshot for the learned WG-RNN candidate lane."""

import json
import sqlite3
from pathlib import Path
from typing import Any

SCHEMA_VERSION = "wgrnn-learned-status/v1"


def _reservoir_status(path: Path) -> dict[str, Any]:
    if not path.exists():
        return {
            "exists": False,
            "path": str(path),
            "sample_count": 0,
            "train_count": 0,
            "holdout_count": 0,
            "specialties": {},
        }
    uri = f"file:{path}?mode=ro"
    with sqlite3.connect(uri, uri=True, timeout=5) as conn:
        total = int(conn.execute("SELECT COUNT(*) FROM distillation_samples").fetchone()[0])
        train = int(conn.execute("SELECT COUNT(*) FROM distillation_samples WHERE split='train'").fetchone()[0])
        holdout = int(conn.execute("SELECT COUNT(*) FROM distillation_samples WHERE split='holdout'").fetchone()[0])
        specialties = {
            str(row[0]): int(row[1])
            for row in conn.execute(
                "SELECT specialty, COUNT(*) FROM distillation_samples GROUP BY specialty ORDER BY specialty"
            )
        }
    return {
        "exists": True,
        "path": str(path),
        "sample_count": total,
        "train_count": train,
        "holdout_count": holdout,
        "specialties": specialties,
    }


def _checkpoint_metadata(base: Path) -> dict[str, Any] | None:
    metadata_path = base.with_suffix(base.suffix + ".json")
    if not metadata_path.exists():
        return None
    try:
        payload = json.loads(metadata_path.read_text())
    except Exception as exc:
        return {"path": str(metadata_path), "error": f"{type(exc).__name__}: {exc}"}
    return {
        "path": str(metadata_path),
        "schema_version": payload.get("schema_version"),
        "core_schema_version": payload.get("core_schema_version"),
        "state_dim": payload.get("state_dim"),
        "train_steps": payload.get("train_steps"),
        "observation_steps": payload.get("observation_steps"),
        "adapter_count": len(payload.get("adapters") or []),
        "mode": payload.get("mode"),
        "promotion_authority": bool(payload.get("promotion_authority", False)),
        "identity_authority": bool(payload.get("identity_authority", False)),
        "truth_authority": bool(payload.get("truth_authority", False)),
    }


def learned_shadow_status(data_dir: str | Path) -> dict[str, Any]:
    root = Path(data_dir)
    candidate_dir = root / "candidates"
    candidates: list[dict[str, Any]] = []
    if candidate_dir.exists():
        for metadata_path in sorted(candidate_dir.glob("*.json"), key=lambda p: p.stat().st_mtime, reverse=True)[:10]:
            base = metadata_path.with_suffix("")
            row = _checkpoint_metadata(base)
            if row is not None:
                candidates.append(row)

    incumbent = _checkpoint_metadata(root / "incumbent")
    return {
        "schema_version": SCHEMA_VERSION,
        "mode": "shadow_candidate",
        "data_dir": str(root),
        "reservoir": _reservoir_status(root / "reservoir.sqlite3"),
        "incumbent": incumbent,
        "candidate_count_visible": len(candidates),
        "recent_candidates": candidates,
        "authority": {
            "adjudication_authority": "deterministic_wg_rnn",
            "identity_authority": False,
            "truth_authority": False,
            "proof_authority": False,
            "pruning_authority": False,
            "promotion_authority": False,
            "release_authority": False,
            "self_model_write_authority": False,
            "self_kernel_write_authority": False,
        },
        "automatic_training": False,
        "automatic_promotion": False,
    }

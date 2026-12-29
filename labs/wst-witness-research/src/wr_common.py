"""Shared helpers for the WST witness-research lab stage-1 implementation.

Contract: local-witness-research-agent@v1.0 (sandbox-test-only).
Only Python stdlib is used anywhere in this package.
"""
from __future__ import annotations

import hashlib
import json
from datetime import datetime, timezone
from pathlib import Path

LAB_ROOT = Path(__file__).resolve().parent.parent
SCHEMA_DIR = LAB_ROOT / "contract-package" / "v1.0" / "schemas"


def utcnow_iso() -> str:
    """Current UTC time as an ISO-8601 string with a Z suffix."""
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as fh:
        for chunk in iter(lambda: fh.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def canonical_json(obj) -> str:
    """Deterministic JSON encoding used for record digests and store lines."""
    return json.dumps(obj, sort_keys=True, separators=(",", ":"), ensure_ascii=False)

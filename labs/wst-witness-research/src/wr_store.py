"""WR-M7 — append-only JSONL witness store.

Contract §4.6 / §12: candidates, rejected candidates, counterexamples,
execution receipts, verification receipts, source snapshots, review
decisions — and FAILURES — are stored as immutable records. Corrections
create superseding records; nothing is ever edited or deleted in place.

Each stream is one JSONL file under the store root. Every appended record
is wrapped in an envelope:

    {"seq": <int>, "recorded_at": <iso8601>, "record_sha256": <hex>,
     "record": {...}}

where ``record_sha256`` is the sha256 of the canonical JSON of the record
body alone. Appends are flushed and fsynced before returning.

Epistemic discipline (contract §2/§8): failure records carry a typed
``epistemic_status`` drawn from FAILURE_STATUSES. ``unknown`` is never
recorded as ``false``; ``not_found_in_snapshot`` is never recorded as
``does_not_exist``. The store refuses to write a failure record whose
status collapses those distinctions.
"""
from __future__ import annotations

import os
from pathlib import Path

from wr_common import canonical_json, sha256_bytes, utcnow_iso

STREAMS = ("goals", "snapshots", "candidates", "receipts", "guard_decisions", "failures")

# Typed failure statuses. Deliberately no bare boolean / no "false":
# a failure to find or verify something is unknown/inconclusive, not a
# disproof (contract §2, conformance N).
FAILURE_STATUSES = (
    "unknown",
    "inconclusive",
    "blocked",
    "rejected",
    "snapshot_unavailable",
    "not_found_in_snapshot",
    "runtime_unavailable",
)

FORBIDDEN_FAILURE_STATUSES = ("false", "does_not_exist", "disproved")


class WitnessStore:
    def __init__(self, root):
        self.root = Path(root)
        self.root.mkdir(parents=True, exist_ok=True)

    def _path(self, stream: str) -> Path:
        if stream not in STREAMS:
            raise ValueError(f"unknown store stream: {stream!r}")
        return self.root / f"{stream}.jsonl"

    def count(self, stream: str) -> int:
        path = self._path(stream)
        if not path.exists():
            return 0
        with open(path, "r", encoding="utf-8") as fh:
            return sum(1 for line in fh if line.strip())

    def read_all(self, stream: str) -> list:
        path = self._path(stream)
        if not path.exists():
            return []
        import json

        records = []
        with open(path, "r", encoding="utf-8") as fh:
            for line in fh:
                line = line.strip()
                if line:
                    records.append(json.loads(line))
        return records

    def append(self, stream: str, record: dict) -> dict:
        if stream == "failures":
            status = record.get("epistemic_status")
            if status in FORBIDDEN_FAILURE_STATUSES:
                raise ValueError(
                    f"failure status {status!r} collapses unknown into false; "
                    "use a typed status from FAILURE_STATUSES"
                )
            if status is not None and status not in FAILURE_STATUSES:
                raise ValueError(f"untyped failure status: {status!r}")
        envelope = {
            "seq": self.count(stream),
            "recorded_at": utcnow_iso(),
            "record_sha256": sha256_bytes(canonical_json(record).encode("utf-8")),
            "record": record,
        }
        line = canonical_json(envelope) + "\n"
        with open(self._path(stream), "a", encoding="utf-8") as fh:
            fh.write(line)
            fh.flush()
            os.fsync(fh.fileno())
        return envelope

    def append_failure(
        self,
        failure_kind: str,
        subject_id: str,
        detail: str,
        epistemic_status: str = "unknown",
        extra: dict | None = None,
    ) -> dict:
        """Append a typed failure record (conformance F: failures retained)."""
        record = {
            "record_kind": "failure",
            "failure_kind": failure_kind,
            "subject_id": subject_id,
            "detail": detail,
            "epistemic_status": epistemic_status,
            "recorded_at": utcnow_iso(),
        }
        if extra:
            record.update(extra)
        return self.append("failures", record)

from __future__ import annotations

import hashlib
import json
import os
import tempfile
import time
from pathlib import Path
from typing import Any


def _canonical(value: Any) -> bytes:
    return json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False, default=str).encode("utf-8")


def _shake(value: Any) -> str:
    return "shake256-512:" + hashlib.shake_256(_canonical(value)).hexdigest(64)



def prepared_witness_binding(receipt, *, precommit_witness_id, new_state_digest, state_receipt):
    """Validate a prepared receipt identity, never infer terminal authority."""
    if type(receipt) is not dict:
        raise RuntimeError("prepared_witness_shape")
    required = {"schema_version", "authority_id", "instance_id", "precommit_witness_id",
                "new_state_digest", "state_receipt", "committed_at_ns", "neural_self_authority",
                "postgres_commit_verified", "terminal_commit", "training_authority",
                "commit_witness_id", "commit_receipt"}
    if set(receipt) != required or receipt["schema_version"] != "xavi-memory-container-prepared-commit/v2":
        raise RuntimeError("prepared_witness_shape")
    if any(receipt[k] is not False for k in ("neural_self_authority", "postgres_commit_verified",
                                           "terminal_commit", "training_authority")):
        raise RuntimeError("prepared_witness_authority")
    if (receipt["precommit_witness_id"] != precommit_witness_id
            or receipt["new_state_digest"] != new_state_digest
            or receipt["state_receipt"] != state_receipt):
        raise RuntimeError("prepared_witness_context")
    body = {k: v for k, v in receipt.items() if k not in ("commit_witness_id", "commit_receipt")}
    if receipt["commit_witness_id"] != _shake(body):
        raise RuntimeError("prepared_witness_digest")
    return receipt["commit_witness_id"]

class ContainerWitnessAuthority:
    """Non-neural single-writer authority hosted inside the xavi-memory container.

    The memory model proposes state. This authority emits immutable precommit and
    commit receipts. PostgreSQL remains the CAS/ordered structured authority.
    """

    def __init__(self, root: str | Path) -> None:
        self.root = Path(root)
        self.precommit_dir = self.root / "authority" / "precommit"
        self.commit_dir = self.root / "authority" / "commit"
        self.precommit_dir.mkdir(parents=True, exist_ok=True)
        self.commit_dir.mkdir(parents=True, exist_ok=True)
        self.authority_id = os.environ.get("XAVI_MEMORY_AUTHORITY_ID", "xavi-memory-container-authority-v1")
        self.instance_id = os.environ.get("HOSTNAME", "xavi-memory")

    @staticmethod
    def _atomic_json(path: Path, payload: dict[str, Any]) -> None:
        path.parent.mkdir(parents=True, exist_ok=True)
        fd, tmp = tempfile.mkstemp(prefix=".receipt-", suffix=".json", dir=str(path.parent))
        try:
            with os.fdopen(fd, "wb") as handle:
                handle.write(_canonical(payload))
                handle.flush()
                os.fsync(handle.fileno())
            os.replace(tmp, path)
        finally:
            if os.path.exists(tmp):
                os.unlink(tmp)

    def context(
        self,
        *,
        operation: str,
        namespace: str,
        parent_state_digest: str,
        details: dict[str, Any],
        **_: Any,
    ) -> dict[str, Any]:
        body = {
            "schema_version": "xavi-memory-container-precommit/v1",
            "authority_id": self.authority_id,
            "instance_id": self.instance_id,
            "operation": str(operation),
            "namespace": str(namespace),
            "parent_state_digest": str(parent_state_digest),
            "details_digest": _shake(details),
            "created_at_ns": time.time_ns(),
            "neural_self_authority": False,
        }
        body["precommit_payload_digest"] = _shake(body)
        body["precommit_witness_id"] = body["precommit_payload_digest"]
        path = self.precommit_dir / (body["precommit_witness_id"].split(":", 1)[-1] + ".json")
        self._atomic_json(path, body)
        body["precommit_receipt"] = str(path)
        return body

    def commit(
        self,
        *,
        authority_context: dict[str, Any],
        new_state_digest: str,
        state_path: str,
        **_: Any,
    ) -> dict[str, Any]:
        witness_id = str(authority_context.get("precommit_witness_id") or "")
        if not witness_id:
            raise RuntimeError("missing precommit witness id")
        precommit_path = self.precommit_dir / (witness_id.split(":", 1)[-1] + ".json")
        if not precommit_path.is_file():
            raise RuntimeError("precommit witness receipt is missing")
        state_file = Path(state_path)
        if not state_file.is_file():
            raise RuntimeError("candidate state receipt is missing")
        receipt = {
            "schema_version": "xavi-memory-container-prepared-commit/v2",
            "postgres_commit_verified": False,
            "terminal_commit": False,
            "training_authority": False,
            "authority_id": self.authority_id,
            "instance_id": self.instance_id,
            "precommit_witness_id": witness_id,
            "new_state_digest": str(new_state_digest),
            "state_receipt": str(state_file),
            "committed_at_ns": time.time_ns(),
            "neural_self_authority": False,
        }
        receipt["commit_witness_id"] = _shake(receipt)
        path = self.commit_dir / (receipt["commit_witness_id"].split(":", 1)[-1] + ".json")
        self._atomic_json(path, receipt)
        receipt["commit_receipt"] = str(path)
        return receipt

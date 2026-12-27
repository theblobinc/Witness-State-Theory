from __future__ import annotations

import json
import hashlib
import os
import shutil
import tempfile
import time
from pathlib import Path
from typing import Any

from .learned_core import LearnedWGRNNCore
from .meta_objects import stable_digest

PROMOTION_SCHEMA = "xavi-memory-learning-promotion/v1"


class LearningPromotionAuthority:
    """Non-neural checkpoint promotion authority.

    Training code may propose a checkpoint. This policy layer alone can authorize an
    autonomous installation after independent holdout/provenance checks. The candidate
    model never promotes itself.
    """

    def __init__(
        self,
        *,
        data_dir: str | Path,
        incumbent_base: str | Path,
        state_dim: int,
        min_holdout_samples: int = 8,
        min_holdout_groups: int = 2,
        max_holdout_regression: float = 0.0,
        min_train_improvement: float = 0.0,
    ) -> None:
        self.data_dir = Path(data_dir)
        self.data_dir.mkdir(parents=True, exist_ok=True)
        self.incumbent_base = Path(incumbent_base)
        self.state_dim = int(state_dim)
        self.min_holdout_samples = max(1, int(min_holdout_samples))
        self.min_holdout_groups = max(1, int(min_holdout_groups))
        self.max_holdout_regression = max(0.0, float(max_holdout_regression))
        self.min_train_improvement = max(0.0, float(min_train_improvement))
        self.receipt_dir = self.data_dir / "promotion-receipts"
        self.rollback_dir = self.data_dir / "rollback"
        self.receipt_dir.mkdir(parents=True, exist_ok=True)
        self.rollback_dir.mkdir(parents=True, exist_ok=True)

    @classmethod
    def from_env(cls, *, data_dir: str | Path, incumbent_base: str | Path, state_dim: int) -> "LearningPromotionAuthority":
        return cls(
            data_dir=data_dir,
            incumbent_base=incumbent_base,
            state_dim=state_dim,
            min_holdout_samples=int(os.environ.get("XAVI_MEMORY_MIN_HOLDOUT_SAMPLES", "8")),
            min_holdout_groups=int(os.environ.get("XAVI_MEMORY_MIN_HOLDOUT_GROUPS", "2")),
            max_holdout_regression=float(os.environ.get("XAVI_MEMORY_MAX_HOLDOUT_REGRESSION", "0.0")),
            min_train_improvement=float(os.environ.get("XAVI_MEMORY_MIN_TRAIN_IMPROVEMENT", "0.0")),
        )

    @staticmethod
    def _mean_loss(section: dict[str, Any]) -> float | None:
        value = section.get("mean_loss")
        return None if value is None else float(value)

    def evaluate(self, candidate: dict[str, Any]) -> dict[str, Any]:
        reasons: list[str] = []
        if not bool(candidate.get("candidate_qualified_for_further_evaluation")):
            reasons.append("candidate-not-qualified")

        checkpoint = candidate.get("checkpoint") if isinstance(candidate.get("checkpoint"), dict) else {}
        checkpoint_file = Path(str(checkpoint.get("checkpoint") or ""))
        metadata_file = Path(str(checkpoint.get("metadata") or ""))
        if not checkpoint_file.is_file() or not metadata_file.is_file():
            reasons.append("checkpoint-files-missing")

        loaded_digest = str(checkpoint.get("checkpoint_digest") or "")
        if not loaded_digest:
            reasons.append("checkpoint-digest-missing")
        if checkpoint_file.is_file() and metadata_file.is_file():
            try:
                base = checkpoint_file.with_suffix("")
                loaded = LearnedWGRNNCore.load_checkpoint(
                    base,
                    expected_digest=loaded_digest or None,
                )
                if int(loaded.state_dim) != self.state_dim:
                    reasons.append("checkpoint-state-dimension-mismatch")
            except Exception as exc:
                reasons.append(f"checkpoint-load-failed:{type(exc).__name__}")

        train_before = self._mean_loss(dict(candidate.get("train_before") or {}))
        train_after = self._mean_loss(dict(candidate.get("train_after") or {}))
        if train_before is None or train_after is None:
            reasons.append("training-metrics-missing")
            train_improvement = 0.0
        else:
            train_improvement = (train_before - train_after) / max(abs(train_before), 1e-12)
            if train_improvement < self.min_train_improvement:
                reasons.append("training-improvement-below-policy")

        holdout_before_section = dict(candidate.get("holdout_before") or {})
        holdout_after_section = dict(candidate.get("holdout_after") or {})
        holdout_count = int(holdout_after_section.get("sample_count") or 0)
        holdout_before = self._mean_loss(holdout_before_section)
        holdout_after = self._mean_loss(holdout_after_section)
        if holdout_count < self.min_holdout_samples:
            reasons.append("insufficient-holdout-samples")
        if holdout_before is None or holdout_after is None:
            reasons.append("holdout-metrics-missing")
            holdout_change = 0.0
        else:
            holdout_change = (holdout_before - holdout_after) / max(abs(holdout_before), 1e-12)
            if holdout_after > holdout_before * (1.0 + self.max_holdout_regression):
                reasons.append("holdout-regressed")

        evidence = dict(candidate.get("evaluation_evidence") or {})
        holdout_groups = {
            str(value)
            for value in (evidence.get("holdout_groups") or [])
            if str(value)
        }
        holdout_provenance = {
            str(value)
            for value in (evidence.get("holdout_provenance_digests") or [])
            if str(value)
        }
        if len(holdout_groups) < self.min_holdout_groups:
            reasons.append("insufficient-independent-holdout-groups")
        if len(holdout_provenance) < self.min_holdout_groups:
            reasons.append("insufficient-independent-holdout-provenance")
        if not bool(evidence.get("holdout_is_separate_split")):
            reasons.append("holdout-not-separate")

        receipt = {
            "schema_version": PROMOTION_SCHEMA,
            "candidate_id": str(candidate.get("candidate_id") or ""),
            "candidate_checkpoint_digest": loaded_digest,
            "authorized": not reasons,
            "reasons": reasons,
            "policy": {
                "min_holdout_samples": self.min_holdout_samples,
                "min_holdout_groups": self.min_holdout_groups,
                "max_holdout_regression": self.max_holdout_regression,
                "min_train_improvement": self.min_train_improvement,
            },
            "metrics": {
                "train_improvement": train_improvement,
                "holdout_change": holdout_change,
                "holdout_sample_count": holdout_count,
                "holdout_group_count": len(holdout_groups),
                "holdout_provenance_count": len(holdout_provenance),
            },
            "model_self_authority": False,
            "candidate_self_promotion": False,
            "promotion_authority": "xavi-memory-non-neural-policy",
            "created_at_ms": int(time.time() * 1000),
        }
        receipt["receipt_digest"] = stable_digest(receipt)
        return receipt

    @staticmethod
    def _file_digest(path: Path) -> str:
        digest = hashlib.shake_256()
        with path.open("rb") as handle:
            for block in iter(lambda: handle.read(1024 * 1024), b""):
                digest.update(block)
        return "shake256-512:" + digest.hexdigest(64)

    @staticmethod
    def _fsync_directory(path: Path) -> None:
        flags = os.O_RDONLY | getattr(os, "O_DIRECTORY", 0)
        fd = os.open(path, flags)
        try:
            os.fsync(fd)
        finally:
            os.close(fd)

    @classmethod
    def _atomic_copy(cls, source: Path, target: Path, *, prefix: str) -> None:
        target.parent.mkdir(parents=True, exist_ok=True)
        fd, tmp_name = tempfile.mkstemp(prefix=prefix, suffix=target.suffix, dir=str(target.parent))
        os.close(fd)
        tmp = Path(tmp_name)
        try:
            shutil.copy2(source, tmp)
            sync_fd = os.open(tmp, os.O_RDONLY)
            try:
                os.fsync(sync_fd)
            finally:
                os.close(sync_fd)
            os.replace(tmp, target)
            cls._fsync_directory(target.parent)
        finally:
            if tmp.exists():
                tmp.unlink()

    @classmethod
    def _atomic_json_write(cls, path: Path, payload: dict[str, Any]) -> None:
        path.parent.mkdir(parents=True, exist_ok=True)
        fd, tmp_name = tempfile.mkstemp(prefix=".receipt-", suffix=".json", dir=str(path.parent))
        tmp = Path(tmp_name)
        handle = os.fdopen(fd, "w", encoding="utf-8")
        try:
            with handle:
                json.dump(payload, handle, sort_keys=True, separators=(",", ":"), default=str)
                handle.flush()
                os.fsync(handle.fileno())
            os.replace(tmp, path)
            cls._fsync_directory(path.parent)
        finally:
            if tmp.exists():
                tmp.unlink()

    @staticmethod
    def _validate_receipt_row(row: dict[str, Any], *, path: Path | None = None) -> dict[str, Any]:
        if bool(row.get("reverted")):
            digest_field = "reversion_digest"
        elif bool(row.get("promoted")):
            digest_field = "promotion_digest"
        else:
            raise RuntimeError("unrecognized learning authority receipt")
        claimed = str(row.get(digest_field) or "")
        if not claimed:
            raise RuntimeError(f"learning authority receipt missing {digest_field}")
        expected = stable_digest({key: value for key, value in row.items() if key not in {digest_field, "receipt_path"}})
        if claimed != expected:
            raise RuntimeError(f"learning authority receipt {digest_field} mismatch")
        if path is not None:
            expected_name = claimed.split(":", 1)[-1] + ".json"
            if path.name != expected_name:
                raise RuntimeError("learning authority receipt filename/digest mismatch")
        return row

    def promote(self, candidate: dict[str, Any], receipt: dict[str, Any]) -> dict[str, Any]:
        if not bool(receipt.get("authorized")):
            raise RuntimeError("candidate checkpoint is not authorized for promotion")
        if str(receipt.get("candidate_id") or "") != str(candidate.get("candidate_id") or ""):
            raise RuntimeError("promotion receipt candidate mismatch")

        checkpoint = dict(candidate.get("checkpoint") or {})
        source_npz = Path(str(checkpoint.get("checkpoint") or ""))
        source_json = Path(str(checkpoint.get("metadata") or ""))
        if not source_npz.is_file() or not source_json.is_file():
            raise RuntimeError("candidate checkpoint files are missing")

        expected_digest = str(checkpoint.get("checkpoint_digest") or "")
        if not expected_digest:
            raise RuntimeError("candidate checkpoint digest is missing")
        receipt_checkpoint_digest = str(receipt.get("candidate_checkpoint_digest") or "")
        if receipt_checkpoint_digest and receipt_checkpoint_digest != expected_digest:
            raise RuntimeError("promotion receipt checkpoint digest mismatch")
        base = source_npz.with_suffix("")
        candidate_core = LearnedWGRNNCore.load_checkpoint(
            base,
            expected_digest=expected_digest,
        )
        if int(candidate_core.state_dim) != self.state_dim:
            raise RuntimeError("candidate checkpoint state dimension mismatch")

        target_npz = self.incumbent_base.with_suffix(self.incumbent_base.suffix + ".npz")
        target_json = self.incumbent_base.with_suffix(self.incumbent_base.suffix + ".json")
        self.incumbent_base.parent.mkdir(parents=True, exist_ok=True)

        stamp = int(time.time() * 1000)
        rollback_base = self.rollback_dir / f"incumbent-{stamp}"
        rollback_npz = rollback_base.with_suffix(".npz")
        rollback_json = rollback_base.with_suffix(".json")
        if target_npz.exists() and target_json.exists():
            # Rollback evidence must be durable before the incumbent is replaced.
            self._atomic_copy(target_npz, rollback_npz, prefix=".rollback-")
            self._atomic_copy(target_json, rollback_json, prefix=".rollback-")
        elif not target_npz.exists() and not target_json.exists():
            # First promotion must be just as revertible as every later promotion.
            LearnedWGRNNCore(self.state_dim).save_checkpoint(rollback_base)
        else:
            raise RuntimeError("incumbent checkpoint is incomplete; refusing promotion")

        self._atomic_copy(source_npz, target_npz, prefix=".promotion-")
        self._atomic_copy(source_json, target_json, prefix=".promotion-")

        promotion = {
            **dict(receipt),
            "schema_version": PROMOTION_SCHEMA,
            "promoted": True,
            "promoted_at_ms": int(time.time() * 1000),
            "incumbent_checkpoint": str(target_npz),
            "incumbent_metadata": str(target_json),
            "installed_checkpoint_digest": self._file_digest(target_npz),
            "installed_metadata_digest": self._file_digest(target_json),
            "rollback_checkpoint": str(rollback_npz),
            "rollback_metadata": str(rollback_json),
            "rollback_checkpoint_digest": self._file_digest(rollback_npz),
            "rollback_metadata_digest": self._file_digest(rollback_json),
            "checkpoint_self_promotion": False,
            "promotion_authority": "xavi-memory-non-neural-policy",
        }
        promotion["promotion_digest"] = stable_digest(
            {key: value for key, value in promotion.items() if key != "promotion_digest"}
        )
        receipt_path = self.receipt_dir / (promotion["promotion_digest"].split(":", 1)[-1] + ".json")
        self._atomic_json_write(receipt_path, promotion)
        promotion["receipt_path"] = str(receipt_path)
        return promotion

    def validate_promotion_state(self, promotion: dict[str, Any]) -> dict[str, Any]:
        if not bool(promotion.get("promoted")):
            raise RuntimeError("promotion receipt is not active/promoted")
        self._validate_receipt_row(dict(promotion))
        target_npz = Path(str(promotion.get("incumbent_checkpoint") or ""))
        target_json = Path(str(promotion.get("incumbent_metadata") or ""))
        rollback_npz = Path(str(promotion.get("rollback_checkpoint") or ""))
        rollback_json = Path(str(promotion.get("rollback_metadata") or ""))
        for path in (target_npz, target_json, rollback_npz, rollback_json):
            if not path.is_file():
                raise RuntimeError(f"required promotion safety file is missing: {path}")
        checks = (
            (target_npz, "installed_checkpoint_digest", "incumbent checkpoint digest mismatch"),
            (target_json, "installed_metadata_digest", "incumbent metadata digest mismatch"),
            (rollback_npz, "rollback_checkpoint_digest", "rollback checkpoint digest mismatch"),
            (rollback_json, "rollback_metadata_digest", "rollback metadata digest mismatch"),
        )
        for path, field, message in checks:
            if self._file_digest(path) != str(promotion.get(field) or ""):
                raise RuntimeError(message)
        return {
            "status": "ok",
            "promotion_digest": str(promotion.get("promotion_digest") or ""),
            "installed_checkpoint_digest": str(promotion.get("installed_checkpoint_digest") or ""),
            "rollback_checkpoint_digest": str(promotion.get("rollback_checkpoint_digest") or ""),
            "promotion_authority": "xavi-memory-non-neural-policy",
        }

    def revert(self, promotion: dict[str, Any], *, reason: str, evidence: dict[str, Any] | None = None) -> dict[str, Any]:
        self.validate_promotion_state(promotion)
        target_npz = Path(str(promotion.get("incumbent_checkpoint") or ""))
        target_json = Path(str(promotion.get("incumbent_metadata") or ""))
        rollback_npz = Path(str(promotion.get("rollback_checkpoint") or ""))
        rollback_json = Path(str(promotion.get("rollback_metadata") or ""))

        rollback_core = LearnedWGRNNCore.load_checkpoint(rollback_npz.with_suffix(""))
        if int(rollback_core.state_dim) != self.state_dim:
            raise RuntimeError("rollback checkpoint state dimension mismatch")
        self._atomic_copy(rollback_npz, target_npz, prefix=".reversion-")
        self._atomic_copy(rollback_json, target_json, prefix=".reversion-")
        reversion = {
            "schema_version": "xavi-memory-learning-reversion/v1",
            "reverted": True,
            "reverted_at_ms": int(time.time() * 1000),
            "reverted_promotion_digest": str(promotion.get("promotion_digest") or ""),
            "reason": str(reason or "canary-regression"),
            "evidence": dict(evidence or {}),
            "restored_checkpoint_digest": self._file_digest(target_npz),
            "restored_metadata_digest": self._file_digest(target_json),
            "candidate_self_demotion": False,
            "demotion_authority": "xavi-memory-non-neural-policy",
        }
        reversion["reversion_digest"] = stable_digest(reversion)
        receipt_path = self.receipt_dir / (reversion["reversion_digest"].split(":", 1)[-1] + ".json")
        self._atomic_json_write(receipt_path, reversion)
        reversion["receipt_path"] = str(receipt_path)
        return reversion

    def latest_active_promotion(self) -> dict[str, Any] | None:
        promotions: list[dict[str, Any]] = []
        reverted: set[str] = set()
        for path in sorted(self.receipt_dir.glob("*.json")):
            try:
                row = json.loads(path.read_text())
            except Exception as exc:
                raise RuntimeError(f"invalid learning authority receipt JSON: {path.name}") from exc
            self._validate_receipt_row(row, path=path)
            if bool(row.get("reverted")):
                reverted.add(str(row.get("reverted_promotion_digest") or ""))
            elif bool(row.get("promoted")) and row.get("promotion_digest"):
                row["receipt_path"] = str(path)
                promotions.append(row)
        for promotion in sorted(promotions, key=lambda row: int(row.get("promoted_at_ms") or 0), reverse=True):
            if str(promotion.get("promotion_digest") or "") not in reverted:
                return promotion
        return None

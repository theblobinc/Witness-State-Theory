from __future__ import annotations

"""Witness-friendly continual distillation reservoir for the learned WG-RNN.

This is a candidate-training lane only.  It stores compact numeric modality
embeddings and expert teacher vectors with provenance, quality and specialty
metadata, then trains :class:`LearnedWGRNNCore` checkpoints without granting
those checkpoints runtime, identity, truth or promotion authority.
"""

import hashlib
import json
import sqlite3
import time
from dataclasses import dataclass
from pathlib import Path
from typing import Any, Iterable

import numpy as np

from .learned_core import DistillationSample, LearnedWGRNNCore

SCHEMA_VERSION = "wgrnn-continual-distillation/v1"


def _now_ms() -> int:
    return int(time.time() * 1000)


def _canonical(value: Any) -> bytes:
    return json.dumps(value, sort_keys=True, separators=(",", ":"), default=str).encode("utf-8")


def _digest(value: Any) -> str:
    return "shake256-512:" + hashlib.shake_256(_canonical(value)).hexdigest(64)


def _vector(values: Iterable[float], name: str) -> list[float]:
    arr = np.asarray(list(values), dtype=np.float64)
    if arr.ndim != 1 or arr.size == 0:
        raise ValueError(f"{name} must be a non-empty 1-D vector")
    if not np.all(np.isfinite(arr)):
        raise ValueError(f"{name} contains non-finite values")
    return [float(v) for v in arr]


@dataclass(frozen=True)
class ReservoirRecord:
    sample_id: str
    modality: str
    teacher_id: str
    specialty: str
    group_id: str
    evidence_weight: float
    outcome_score: float | None
    provenance_digest: str
    split: str


class DistillationReservoir:
    """SQLite replay reservoir with deterministic train/holdout separation."""

    def __init__(self, path: str | Path) -> None:
        self.path = Path(path)
        self.path.parent.mkdir(parents=True, exist_ok=True)
        self._init_db()

    def _connect(self) -> sqlite3.Connection:
        conn = sqlite3.connect(str(self.path), timeout=30)
        conn.row_factory = sqlite3.Row
        conn.execute("PRAGMA journal_mode=WAL")
        conn.execute("PRAGMA synchronous=NORMAL")
        return conn

    def _init_db(self) -> None:
        with self._connect() as conn:
            conn.executescript(
                """
                CREATE TABLE IF NOT EXISTS distillation_samples (
                    sample_id TEXT PRIMARY KEY,
                    modality TEXT NOT NULL,
                    input_json TEXT NOT NULL,
                    teacher_json TEXT NOT NULL,
                    teacher_id TEXT NOT NULL,
                    specialty TEXT NOT NULL,
                    group_id TEXT NOT NULL,
                    evidence_weight REAL NOT NULL,
                    outcome_score REAL,
                    provenance_digest TEXT NOT NULL,
                    source_kind TEXT NOT NULL,
                    split TEXT NOT NULL,
                    admitted_at_ms INTEGER NOT NULL,
                    consumed_count INTEGER NOT NULL DEFAULT 0,
                    last_consumed_at_ms INTEGER
                );
                CREATE INDEX IF NOT EXISTS idx_distill_split ON distillation_samples(split, admitted_at_ms);
                CREATE INDEX IF NOT EXISTS idx_distill_specialty ON distillation_samples(specialty, modality);
                """
            )
            # Older reservoirs used independence_group. CREATE TABLE IF NOT EXISTS does not
            # evolve an existing SQLite schema, so migrate it additively before creating the
            # new group-aware index. Existing rows keep their original evidence grouping.
            columns = {str(row[1]) for row in conn.execute("PRAGMA table_info(distillation_samples)")}
            self._legacy_independence_group = "independence_group" in columns
            if "group_id" not in columns:
                conn.execute("ALTER TABLE distillation_samples ADD COLUMN group_id TEXT")
            if "independence_group" in columns:
                conn.execute(
                    "UPDATE distillation_samples SET group_id=independence_group "
                    "WHERE group_id IS NULL OR group_id=''"
                )
            conn.execute("DROP INDEX IF EXISTS idx_distill_teacher")
            conn.execute(
                "CREATE INDEX IF NOT EXISTS idx_distill_teacher "
                "ON distillation_samples(teacher_id, group_id)"
            )
            conn.execute(
                "CREATE INDEX IF NOT EXISTS idx_distill_split_group "
                "ON distillation_samples(split, group_id, admitted_at_ms)"
            )
            conn.execute(
                "CREATE INDEX IF NOT EXISTS idx_distill_split_provenance "
                "ON distillation_samples(split, provenance_digest, admitted_at_ms)"
            )

    @staticmethod
    def split_for(split_key: str) -> str:
        # Stable 10% holdout by evidence group/provenance. Related evidence never crosses the split.
        value = int(hashlib.sha256(str(split_key).encode("utf-8")).hexdigest()[:8], 16)
        return "holdout" if value % 10 == 0 else "train"

    def admit(
        self,
        *,
        modality: str,
        input_vector: Iterable[float],
        teacher_vector: Iterable[float],
        teacher_id: str,
        specialty: str,
        provenance_digest: str,
        group_id: str = "",
        evidence_weight: float = 1.0,
        outcome_score: float | None = None,
        source_kind: str = "expert_observation",
    ) -> ReservoirRecord:
        modality = str(modality or "unknown").strip().lower() or "unknown"
        teacher_id = str(teacher_id or "unknown").strip() or "unknown"
        specialty = str(specialty or "general").strip().lower() or "general"
        provenance_digest = str(provenance_digest or "").strip()
        if not provenance_digest:
            raise ValueError("provenance_digest is required")
        input_values = _vector(input_vector, "input_vector")
        teacher_values = _vector(teacher_vector, "teacher_vector")
        weight = max(0.0, min(float(evidence_weight), 1.0))
        if outcome_score is not None:
            outcome_score = max(0.0, min(float(outcome_score), 1.0))
        split_key = str(group_id or provenance_digest)
        group_id = str(group_id or f"teacher:{teacher_id}")
        body = {
            "schema_version": SCHEMA_VERSION,
            "modality": modality,
            "input_digest": _digest(input_values),
            "teacher_digest": _digest(teacher_values),
            "teacher_id": teacher_id,
            "specialty": specialty,
            "group_id": group_id,
            "provenance_digest": provenance_digest,
            "source_kind": str(source_kind or "expert_observation"),
        }
        sample_id = _digest(body)
        split = self.split_for(split_key or sample_id)
        common_values = (
            sample_id,
            modality,
            json.dumps(input_values, separators=(",", ":")),
            json.dumps(teacher_values, separators=(",", ":")),
            teacher_id,
            specialty,
        )
        tail_values = (
            weight,
            outcome_score,
            provenance_digest,
            str(source_kind or "expert_observation"),
            split,
            _now_ms(),
        )
        with self._connect() as conn:
            if getattr(self, "_legacy_independence_group", False):
                conn.execute(
                    """
                    INSERT INTO distillation_samples (
                        sample_id, modality, input_json, teacher_json, teacher_id, specialty,
                        independence_group, group_id, evidence_weight, outcome_score,
                        provenance_digest, source_kind, split, admitted_at_ms
                    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                    ON CONFLICT(sample_id) DO UPDATE SET
                        group_id = excluded.group_id,
                        independence_group = excluded.independence_group,
                        evidence_weight = MAX(distillation_samples.evidence_weight, excluded.evidence_weight),
                        outcome_score = COALESCE(excluded.outcome_score, distillation_samples.outcome_score)
                    """,
                    (*common_values, group_id, group_id, *tail_values),
                )
            else:
                conn.execute(
                    """
                    INSERT INTO distillation_samples (
                        sample_id, modality, input_json, teacher_json, teacher_id,
                        specialty, group_id, evidence_weight, outcome_score,
                        provenance_digest, source_kind, split, admitted_at_ms
                    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                    ON CONFLICT(sample_id) DO UPDATE SET
                        evidence_weight = MAX(distillation_samples.evidence_weight, excluded.evidence_weight),
                        outcome_score = COALESCE(excluded.outcome_score, distillation_samples.outcome_score)
                    """,
                    (*common_values, group_id, *tail_values),
                )
        return ReservoirRecord(
            sample_id=sample_id,
            modality=modality,
            teacher_id=teacher_id,
            specialty=specialty,
            group_id=group_id,
            evidence_weight=weight,
            outcome_score=outcome_score,
            provenance_digest=provenance_digest,
            split=split,
        )

    @staticmethod
    def _effective_weight(row: sqlite3.Row) -> float:
        evidence = max(0.0, min(float(row["evidence_weight"]), 1.0))
        outcome = row["outcome_score"]
        if outcome is None:
            return evidence
        # Outcome cannot create trust ex nihilo; it scales witnessed evidence.
        return evidence * (0.25 + 0.75 * max(0.0, min(float(outcome), 1.0)))

    def _rows(
        self,
        split: str,
        limit: int,
        *,
        specialty: str | None = None,
        unconsumed_only: bool = False,
        admitted_after_ms: int | None = None,
    ) -> list[sqlite3.Row]:
        limit = max(1, min(int(limit), 100000))
        sql = "SELECT * FROM distillation_samples WHERE split = ?"
        params: list[Any] = [split]
        if specialty:
            sql += " AND specialty = ?"
            params.append(str(specialty).strip().lower())
        if admitted_after_ms is not None:
            sql += " AND admitted_at_ms > ?"
            params.append(max(0, int(admitted_after_ms)))
        if unconsumed_only:
            sql += " AND consumed_count = 0"
        sql += " ORDER BY consumed_count ASC, admitted_at_ms ASC, sample_id ASC LIMIT ?"
        params.append(limit)
        with self._connect() as conn:
            return list(conn.execute(sql, params).fetchall())

    def _representative_rows(
        self,
        split: str,
        limit: int,
        *,
        diversity_key: str,
        specialty: str | None = None,
        admitted_after_ms: int | None = None,
    ) -> list[sqlite3.Row]:
        limit = max(1, min(int(limit), 100000))
        if diversity_key == "group":
            partition = "COALESCE(NULLIF(group_id, ''), NULLIF(provenance_digest, ''), sample_id)"
        elif diversity_key == "provenance":
            partition = "COALESCE(NULLIF(provenance_digest, ''), sample_id)"
        else:
            raise ValueError("unsupported diversity key")
        filters = ["split = ?"]
        params: list[Any] = [str(split)]
        if specialty:
            filters.append("specialty = ?")
            params.append(str(specialty).strip().lower())
        if admitted_after_ms is not None:
            filters.append("admitted_at_ms > ?")
            params.append(max(0, int(admitted_after_ms)))
        where = " AND ".join(filters)
        sql = f"""
            WITH ranked AS (
                SELECT *, ROW_NUMBER() OVER (
                    PARTITION BY {partition}
                    ORDER BY consumed_count ASC, admitted_at_ms ASC, sample_id ASC
                ) AS _diversity_rank
                FROM distillation_samples
                WHERE {where}
            )
            SELECT * FROM ranked
            WHERE _diversity_rank = 1
            ORDER BY consumed_count ASC, admitted_at_ms ASC, sample_id ASC
            LIMIT ?
        """
        params.append(limit)
        with self._connect() as conn:
            return list(conn.execute(sql, params).fetchall())

    def diverse_holdout_rows(
        self,
        limit: int = 256,
        *,
        specialty: str | None = None,
        admitted_after_ms: int | None = None,
    ) -> list[sqlite3.Row]:
        limit = max(1, min(int(limit), 100000))
        group_rows = self._representative_rows(
            "holdout",
            limit,
            diversity_key="group",
            specialty=specialty,
            admitted_after_ms=admitted_after_ms,
        )
        provenance_rows = self._representative_rows(
            "holdout",
            limit,
            diversity_key="provenance",
            specialty=specialty,
            admitted_after_ms=admitted_after_ms,
        )
        selected: list[sqlite3.Row] = []
        seen: set[str] = set()
        for index in range(max(len(group_rows), len(provenance_rows))):
            for pool in (group_rows, provenance_rows):
                if index >= len(pool):
                    continue
                row = pool[index]
                sample_id = str(row["sample_id"])
                if sample_id in seen:
                    continue
                seen.add(sample_id)
                selected.append(row)
                if len(selected) >= limit:
                    return selected
        if len(selected) < limit:
            for row in self._rows(
                "holdout",
                limit,
                specialty=specialty,
                admitted_after_ms=admitted_after_ms,
            ):
                sample_id = str(row["sample_id"])
                if sample_id in seen:
                    continue
                seen.add(sample_id)
                selected.append(row)
                if len(selected) >= limit:
                    break
        return selected

    def training_samples(
        self,
        limit: int = 256,
        *,
        specialty: str | None = None,
        unconsumed_only: bool = False,
        admitted_after_ms: int | None = None,
    ) -> list[DistillationSample]:
        result: list[DistillationSample] = []
        for row in self._rows(
            "train",
            limit,
            specialty=specialty,
            unconsumed_only=unconsumed_only,
            admitted_after_ms=admitted_after_ms,
        ):
            result.append(DistillationSample.from_vectors(
                modality=row["modality"],
                input_vector=json.loads(row["input_json"]),
                teacher_vector=json.loads(row["teacher_json"]),
                teacher_id=row["teacher_id"],
                evidence_weight=self._effective_weight(row),
                provenance_digest=row["provenance_digest"],
            ))
        return result

    def holdout_samples(
        self,
        limit: int = 256,
        *,
        specialty: str | None = None,
        admitted_after_ms: int | None = None,
    ) -> list[DistillationSample]:
        result: list[DistillationSample] = []
        for row in self._rows(
            "holdout",
            limit,
            specialty=specialty,
            admitted_after_ms=admitted_after_ms,
        ):
            result.append(DistillationSample.from_vectors(
                modality=row["modality"],
                input_vector=json.loads(row["input_json"]),
                teacher_vector=json.loads(row["teacher_json"]),
                teacher_id=row["teacher_id"],
                evidence_weight=self._effective_weight(row),
                provenance_digest=row["provenance_digest"],
            ))
        return result
    def mark_consumed(self, sample_ids: Iterable[str]) -> None:
        ids = [str(value) for value in sample_ids if str(value)]
        if not ids:
            return
        now = _now_ms()
        with self._connect() as conn:
            conn.executemany(
                "UPDATE distillation_samples SET consumed_count = consumed_count + 1, last_consumed_at_ms = ? WHERE sample_id = ?",
                [(now, sample_id) for sample_id in ids],
            )

    def status(self) -> dict[str, Any]:
        with self._connect() as conn:
            total = int(conn.execute("SELECT COUNT(*) FROM distillation_samples").fetchone()[0])
            train = int(conn.execute("SELECT COUNT(*) FROM distillation_samples WHERE split='train'").fetchone()[0])
            holdout = int(conn.execute("SELECT COUNT(*) FROM distillation_samples WHERE split='holdout'").fetchone()[0])
            unconsumed_train = int(conn.execute(
                "SELECT COUNT(*) FROM distillation_samples WHERE split='train' AND consumed_count=0"
            ).fetchone()[0])
            specialties = {
                str(row[0]): int(row[1])
                for row in conn.execute("SELECT specialty, COUNT(*) FROM distillation_samples GROUP BY specialty ORDER BY specialty")
            }
        return {
            "schema_version": SCHEMA_VERSION,
            "path": str(self.path),
            "sample_count": total,
            "train_count": train,
            "unconsumed_train_count": unconsumed_train,
            "holdout_count": holdout,
            "specialties": specialties,
            "holdout_policy": "sha256(group_id or provenance_digest) mod 10 == 0",
            "promotion_authority": False,
        }


class ContinualDistillationRuntime:
    """Train and evaluate candidate learned-core checkpoints from the reservoir."""

    def __init__(
        self,
        *,
        data_dir: str | Path,
        state_dim: int = 256,
        seed: int = 7,
    ) -> None:
        self.data_dir = Path(data_dir)
        self.data_dir.mkdir(parents=True, exist_ok=True)
        self.reservoir = DistillationReservoir(self.data_dir / "reservoir.sqlite3")
        self.state_dim = max(4, int(state_dim))
        self.seed = int(seed)
        self.incumbent_base = self.data_dir / "incumbent"
        self.candidate_dir = self.data_dir / "candidates"
        self.candidate_dir.mkdir(parents=True, exist_ok=True)

    def _load_incumbent(self) -> LearnedWGRNNCore:
        if self.incumbent_base.with_suffix(self.incumbent_base.suffix + ".npz").exists():
            return LearnedWGRNNCore.load_checkpoint(self.incumbent_base)
        return LearnedWGRNNCore(self.state_dim, seed=self.seed)

    @staticmethod
    def _evaluate(core: LearnedWGRNNCore, samples: list[DistillationSample]) -> dict[str, Any]:
        if not samples:
            return {"sample_count": 0, "mean_loss": None, "max_loss": None}
        zero = np.zeros(core.state_dim, dtype=np.float64)
        losses = [core.loss(sample, prev_state=zero) for sample in samples]
        return {
            "sample_count": len(losses),
            "mean_loss": float(np.mean(losses)),
            "max_loss": float(np.max(losses)),
        }

    def evaluate_checkpoint_pair(
        self,
        *,
        candidate_base: str | Path,
        baseline_base: str | Path,
        holdout_limit: int = 256,
        admitted_after_ms: int | None = None,
    ) -> dict[str, Any]:
        rows = self.reservoir.diverse_holdout_rows(
            holdout_limit,
            admitted_after_ms=admitted_after_ms,
        )
        samples = [DistillationSample.from_vectors(
            modality=row["modality"],
            input_vector=json.loads(row["input_json"]),
            teacher_vector=json.loads(row["teacher_json"]),
            teacher_id=row["teacher_id"],
            evidence_weight=self.reservoir._effective_weight(row),
            provenance_digest=row["provenance_digest"],
        ) for row in rows]
        groups = {
            str(row["group_id"] or row["provenance_digest"] or row["sample_id"])
            for row in rows
        }
        provenances = {str(row["provenance_digest"] or row["sample_id"]) for row in rows}
        candidate = LearnedWGRNNCore.load_checkpoint(candidate_base)
        baseline = LearnedWGRNNCore.load_checkpoint(baseline_base)
        candidate_eval = self._evaluate(candidate, samples)
        baseline_eval = self._evaluate(baseline, samples)
        candidate_loss = candidate_eval.get("mean_loss")
        baseline_loss = baseline_eval.get("mean_loss")
        relative_regression = None
        if candidate_loss is not None and baseline_loss is not None:
            denom = max(abs(float(baseline_loss)), 1e-12)
            relative_regression = (float(candidate_loss) - float(baseline_loss)) / denom
        return {
            "sample_count": len(samples),
            "group_count": len(groups),
            "provenance_count": len(provenances),
            "selection_strategy": "interleaved-distinct-group-and-provenance-representatives",
            "selection_limit": max(1, min(int(holdout_limit), 100000)),
            "candidate": candidate_eval,
            "baseline": baseline_eval,
            "relative_regression": relative_regression,
            "admitted_after_ms": admitted_after_ms,
            "authority": False,
        }

    def train_candidate(
        self,
        *,
        batch_limit: int = 256,
        holdout_limit: int = 256,
        epochs: int = 1,
        learning_rate: float = 0.01,
        specialty: str | None = None,
    ) -> dict[str, Any]:
        train_rows = self.reservoir._rows("train", batch_limit, specialty=specialty, unconsumed_only=True)
        train_samples = [DistillationSample.from_vectors(
            modality=row["modality"],
            input_vector=json.loads(row["input_json"]),
            teacher_vector=json.loads(row["teacher_json"]),
            teacher_id=row["teacher_id"],
            evidence_weight=self.reservoir._effective_weight(row),
            provenance_digest=row["provenance_digest"],
        ) for row in train_rows]
        if not train_samples:
            raise ValueError("no train-split distillation samples are available")
        holdout_rows = self.reservoir._rows("holdout", holdout_limit, specialty=specialty)
        holdout = [DistillationSample.from_vectors(
            modality=row["modality"],
            input_vector=json.loads(row["input_json"]),
            teacher_vector=json.loads(row["teacher_json"]),
            teacher_id=row["teacher_id"],
            evidence_weight=self.reservoir._effective_weight(row),
            provenance_digest=row["provenance_digest"],
        ) for row in holdout_rows]
        core = self._load_incumbent()
        holdout_before = self._evaluate(core, holdout)
        train_before = self._evaluate(core, train_samples)
        training = core.train_samples(
            train_samples,
            epochs=epochs,
            learning_rate=learning_rate,
            reset_state_each_sample=True,
        )
        train_after = self._evaluate(core, train_samples)
        holdout_after = self._evaluate(core, holdout)

        stamp = _now_ms()
        candidate_id = _digest({
            "created_at_ms": stamp,
            "train_sample_ids": [str(row["sample_id"]) for row in train_rows],
            "specialty": specialty or "all",
            "train_steps": core.train_steps,
        })
        base = self.candidate_dir / candidate_id.replace(":", "_")
        checkpoint = core.save_checkpoint(base)
        self.reservoir.mark_consumed(str(row["sample_id"]) for row in train_rows)

        holdout_regressed = False
        if holdout_before["mean_loss"] is not None and holdout_after["mean_loss"] is not None:
            holdout_regressed = float(holdout_after["mean_loss"]) > float(holdout_before["mean_loss"]) * 1.02
        candidate_qualified = (
            float(train_after["mean_loss"]) <= float(train_before["mean_loss"])
            and not holdout_regressed
        )
        return {
            "schema_version": SCHEMA_VERSION,
            "candidate_id": candidate_id,
            "specialty": specialty or "all",
            "training": training,
            "train_before": train_before,
            "train_after": train_after,
            "holdout_before": holdout_before,
            "holdout_after": holdout_after,
            "holdout_regressed": holdout_regressed,
            "evaluation_evidence": {
                "train_groups": sorted({str(row["group_id"] or "") for row in train_rows if str(row["group_id"] or "")}),
                "holdout_groups": sorted({str(row["group_id"] or "") for row in holdout_rows if str(row["group_id"] or "")}),
                "train_provenance_digests": sorted({str(row["provenance_digest"] or "") for row in train_rows if str(row["provenance_digest"] or "")}),
                "holdout_provenance_digests": sorted({str(row["provenance_digest"] or "") for row in holdout_rows if str(row["provenance_digest"] or "")}),
                "holdout_is_separate_split": True,
            },
            "candidate_qualified_for_further_evaluation": candidate_qualified,
            "checkpoint": checkpoint,
            "automatic_promotion": False,
            "promotion_authority": False,
            "release_authority": False,
            "identity_authority": False,
            "truth_authority": False,
        }

    def status(self) -> dict[str, Any]:
        return {
            "schema_version": SCHEMA_VERSION,
            "state_dim": self.state_dim,
            "reservoir": self.reservoir.status(),
            "incumbent_exists": self.incumbent_base.with_suffix(self.incumbent_base.suffix + ".npz").exists(),
            "candidate_dir": str(self.candidate_dir),
            "automatic_promotion": False,
            "promotion_authority": False,
        }

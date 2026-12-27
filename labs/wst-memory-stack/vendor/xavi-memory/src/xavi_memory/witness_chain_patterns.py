from __future__ import annotations

import hashlib
import json
import sqlite3
import time
from pathlib import Path
from typing import Any, Iterable


SCHEMA_VERSION = "xavi-memory-witness-chain-pattern/v1"
INDEX_SCHEMA_VERSION = "xavi-memory-witness-chain-index/v1"
UNOBSERVED = "UNOBSERVED"


def _canonical(value: Any) -> str:
    return json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False, default=str)


def _digest(value: Any) -> str:
    return "shake256-512:" + hashlib.shake_256(_canonical(value).encode("utf-8")).hexdigest(64)


def _text(value: Any, default: str = UNOBSERVED) -> str:
    text = str(value if value is not None else "").strip().lower()
    return text if text else default.lower()


def _first(mapping: dict[str, Any], keys: Iterable[str], default: Any = None) -> Any:
    for key in keys:
        value = mapping.get(key)
        if value not in (None, "", [], {}):
            return value
    return default


def _optional_int(value: Any) -> int | None:
    if value in (None, ""):
        return None
    try:
        return int(value)
    except Exception:
        return None


def _semantic_role(step: dict[str, Any]) -> str:
    return _text(
        _first(
            step,
            (
                "semantic_role",
                "role_class",
                "abstract_class",
                "object_role",
                "subject_role",
                "object_class",
                "entity_class",
                "subject_class",
            ),
        )
    )


def _relation(step: dict[str, Any]) -> str:
    value = _first(
        step,
        (
            "relation_type",
            "transition_type",
            "event_type",
            "action",
            "relation",
            "predicate",
            "state_transition",
            "witness_kind",
            "kind",
            "type",
        ),
    )
    if isinstance(value, dict):
        value = _first(value, ("relation_type", "type", "name", "label"))
    return _text(value)


def normalise_witness_step(step: dict[str, Any], *, ordinal: int) -> dict[str, Any]:
    """Normalise one witnessed transition without turning absence into a numerical zero.

    Object/source identifiers are retained for provenance but intentionally omitted from the
    semantic token so structurally equivalent chains can match across unrelated media.
    Public sequence ordinals are bijective/one-origin: the first step is ordinal 1.
    """

    if not isinstance(step, dict):
        raise TypeError("witness step must be a mapping")
    if int(ordinal) < 1:
        raise ValueError("witness step ordinal must be one-origin")

    role = _semantic_role(step)
    relation = _relation(step)
    state_before = _text(_first(step, ("state_before", "before_state", "from_state", "previous_state")))
    state_after = _text(_first(step, ("state_after", "after_state", "to_state", "next_state", "state")))
    target_role = _text(
        _first(
            step,
            ("target_role", "object_target_role", "target_class", "object_target_class"),
        )
    )
    modality = _text(_first(step, ("modality", "media_type", "source_modality")), "cross-modal")
    stance = _text(_first(step, ("stance", "assessment")), "support")

    # Semantic structure, not instance identity, is the cheap matching substrate.
    semantic_token = "|".join((role, relation, target_role, f"{state_before}>{state_after}"))

    start_ms = _optional_int(_first(step, ("start_ms", "observed_at_ms", "time_ms", "t_start_ms")))
    end_ms = _optional_int(_first(step, ("end_ms", "time_end_ms", "t_end_ms")))
    if end_ms is None and start_ms is not None:
        end_ms = start_ms

    normalised = {
        "schema_version": SCHEMA_VERSION,
        "ordinal": int(ordinal),
        "semantic_token": semantic_token,
        "semantic_role": role,
        "relation_type": relation,
        "target_role": target_role,
        "state_before": state_before,
        "state_after": state_after,
        "modality": modality,
        "stance": stance,
        "start_ms": start_ms,
        "end_ms": end_ms,
        "observer_id": str(_first(step, ("observer_id", "witness_id"), "") or ""),
        "independence_group": str(_first(step, ("independence_group", "group_id", "observer_group"), "") or ""),
        "source_ref": str(_first(step, ("source_ref", "evidence_ref"), "") or ""),
        "source_digest": str(_first(step, ("source_digest", "evidence_digest"), "") or ""),
        "meta_object_id": str(_first(step, ("meta_object_id", "object_id", "subject_id"), "") or ""),
        "target_id": str(_first(step, ("target_id", "object_target_id"), "") or ""),
        "witness_digest": str(_first(step, ("witness_digest", "observation_digest"), "") or ""),
        "raw": dict(step),
    }
    normalised["step_digest"] = _digest({k: v for k, v in normalised.items() if k != "raw"})
    return normalised


def normalise_witness_chain(chain: dict[str, Any]) -> dict[str, Any]:
    if not isinstance(chain, dict):
        raise TypeError("witness chain must be a mapping")

    raw_steps = _first(chain, ("steps", "witnesses", "sequence", "events", "transitions"), [])
    if not isinstance(raw_steps, list) or not raw_steps:
        raise ValueError("witness chain requires at least one witnessed step")

    steps = [normalise_witness_step(step, ordinal=index) for index, step in enumerate(raw_steps, start=1) if isinstance(step, dict)]
    if not steps:
        raise ValueError("witness chain contains no mapping steps")

    source_ref = str(_first(chain, ("source_ref", "evidence_ref"), "") or "")
    source_digest = str(_first(chain, ("source_digest", "evidence_digest"), "") or "")
    independence_group = str(_first(chain, ("independence_group", "group_id", "observer_group"), "") or "")
    modality = _text(_first(chain, ("modality", "media_type")), "cross-modal")
    tokens = [step["semantic_token"] for step in steps]

    identity_payload = {
        "source_ref": source_ref,
        "source_digest": source_digest,
        "independence_group": independence_group,
        "modality": modality,
        "steps": [{k: v for k, v in step.items() if k != "raw"} for step in steps],
    }
    chain_digest = _digest(identity_payload)
    chain_id = str(chain.get("chain_id") or chain.get("witness_chain_id") or f"chain:{chain_digest}")

    return {
        "schema_version": SCHEMA_VERSION,
        "chain_id": chain_id,
        "chain_digest": chain_digest,
        "source_ref": source_ref,
        "source_digest": source_digest,
        "independence_group": independence_group,
        "modality": modality,
        "steps": steps,
        "pattern_tokens": tokens,
        "step_count": len(steps),
        "truth_authority": False,
        "memory_authority": False,
        "learning_authority": False,
        "promotion_authority": False,
    }


def _ngram_signature(tokens: list[str], start: int, length: int) -> str:
    return _digest({"n": int(length), "tokens": tokens[start : start + length]})


class WitnessChainPatternIndex:
    """Persistent cheap sequence index for witnessed meta-object/temporal patterns.

    This layer performs retrieval and proposes continuations. It never turns a match or
    prediction into truth, memory, training, or promotion authority. Predictions must be
    subsequently supported/refuted by new witnesses through the normal witness gate.
    """

    def __init__(self, path: str | Path, *, max_ngram: int = 8) -> None:
        self.path = Path(path).expanduser().resolve()
        self.path.parent.mkdir(parents=True, exist_ok=True)
        self.max_ngram = max(1, min(int(max_ngram), 32))
        self._init_db()

    def _connect(self) -> sqlite3.Connection:
        conn = sqlite3.connect(self.path)
        conn.row_factory = sqlite3.Row
        conn.execute("PRAGMA journal_mode=WAL")
        conn.execute("PRAGMA synchronous=NORMAL")
        conn.execute("PRAGMA foreign_keys=ON")
        return conn

    def _init_db(self) -> None:
        with self._connect() as conn:
            conn.executescript(
                """
                CREATE TABLE IF NOT EXISTS index_meta (
                    key TEXT PRIMARY KEY,
                    value TEXT NOT NULL
                );
                CREATE TABLE IF NOT EXISTS chains (
                    chain_id TEXT PRIMARY KEY,
                    chain_digest TEXT NOT NULL,
                    source_ref TEXT NOT NULL DEFAULT '',
                    source_digest TEXT NOT NULL DEFAULT '',
                    independence_group TEXT NOT NULL DEFAULT '',
                    modality TEXT NOT NULL DEFAULT 'cross-modal',
                    step_count INTEGER NOT NULL CHECK(step_count >= 1),
                    payload_json TEXT NOT NULL,
                    inserted_at_ms INTEGER NOT NULL
                );
                CREATE INDEX IF NOT EXISTS idx_wcp_chains_source ON chains(source_digest, source_ref);

                CREATE TABLE IF NOT EXISTS steps (
                    chain_id TEXT NOT NULL,
                    ordinal INTEGER NOT NULL CHECK(ordinal >= 1),
                    semantic_token TEXT NOT NULL,
                    start_ms INTEGER,
                    end_ms INTEGER,
                    step_digest TEXT NOT NULL,
                    payload_json TEXT NOT NULL,
                    PRIMARY KEY(chain_id, ordinal),
                    FOREIGN KEY(chain_id) REFERENCES chains(chain_id) ON DELETE CASCADE
                );
                CREATE INDEX IF NOT EXISTS idx_wcp_steps_token ON steps(semantic_token);

                CREATE TABLE IF NOT EXISTS ngrams (
                    signature TEXT NOT NULL,
                    n INTEGER NOT NULL CHECK(n >= 1),
                    chain_id TEXT NOT NULL,
                    start_ordinal INTEGER NOT NULL CHECK(start_ordinal >= 1),
                    end_ordinal INTEGER NOT NULL CHECK(end_ordinal >= start_ordinal),
                    next_token TEXT,
                    PRIMARY KEY(signature, chain_id, start_ordinal),
                    FOREIGN KEY(chain_id) REFERENCES chains(chain_id) ON DELETE CASCADE
                );
                CREATE INDEX IF NOT EXISTS idx_wcp_ngrams_signature ON ngrams(signature, n);
                CREATE INDEX IF NOT EXISTS idx_wcp_ngrams_next ON ngrams(next_token, n);
                """
            )
            columns = {str(row["name"]) for row in conn.execute("PRAGMA table_info(chains)")}
            if "independence_group" not in columns:
                conn.execute(
                    "ALTER TABLE chains ADD COLUMN independence_group TEXT NOT NULL DEFAULT ''"
                )
                columns.add("independence_group")

            # group_id was the historical name for source-independence grouping.
            # Preserve it for rollback compatibility while copying existing values
            # into the renamed field used by the current witness contract.
            if "group_id" in columns:
                conn.execute(
                    "UPDATE chains SET independence_group=group_id "
                    "WHERE independence_group='' AND group_id<>''"
                )

            conn.execute(
                "CREATE INDEX IF NOT EXISTS idx_wcp_chains_independence "
                "ON chains(independence_group)"
            )
            conn.execute(
                "INSERT INTO index_meta(key,value) VALUES('schema_version',?) "
                "ON CONFLICT(key) DO UPDATE SET value=excluded.value",
                (INDEX_SCHEMA_VERSION,),
            )

    def ingest_chain(self, chain: dict[str, Any]) -> dict[str, Any]:
        normalised = normalise_witness_chain(chain)
        chain_id = normalised["chain_id"]
        payload_json = _canonical(normalised)
        inserted = False

        with self._connect() as conn:
            existing = conn.execute("SELECT payload_json FROM chains WHERE chain_id=?", (chain_id,)).fetchone()
            if existing is not None:
                if str(existing["payload_json"]) != payload_json:
                    raise ValueError(f"immutable witness chain identifier reused with different payload: {chain_id}")
                return {"chain_id": chain_id, "inserted": False, "step_count": normalised["step_count"]}

            conn.execute(
                "INSERT INTO chains(chain_id,chain_digest,source_ref,source_digest,independence_group,modality,step_count,payload_json,inserted_at_ms) "
                "VALUES(?,?,?,?,?,?,?,?,?)",
                (
                    chain_id,
                    normalised["chain_digest"],
                    normalised["source_ref"],
                    normalised["source_digest"],
                    normalised["independence_group"],
                    normalised["modality"],
                    normalised["step_count"],
                    payload_json,
                    int(time.time() * 1000),
                ),
            )
            for step in normalised["steps"]:
                conn.execute(
                    "INSERT INTO steps(chain_id,ordinal,semantic_token,start_ms,end_ms,step_digest,payload_json) VALUES(?,?,?,?,?,?,?)",
                    (
                        chain_id,
                        step["ordinal"],
                        step["semantic_token"],
                        step["start_ms"],
                        step["end_ms"],
                        step["step_digest"],
                        _canonical(step),
                    ),
                )

            tokens = normalised["pattern_tokens"]
            for start in range(len(tokens)):
                for n in range(1, min(self.max_ngram, len(tokens) - start) + 1):
                    next_index = start + n
                    next_token = tokens[next_index] if next_index < len(tokens) else None
                    conn.execute(
                        "INSERT INTO ngrams(signature,n,chain_id,start_ordinal,end_ordinal,next_token) VALUES(?,?,?,?,?,?)",
                        (
                            _ngram_signature(tokens, start, n),
                            n,
                            chain_id,
                            start + 1,
                            start + n,
                            next_token,
                        ),
                    )
            inserted = True

        return {"chain_id": chain_id, "inserted": inserted, "step_count": normalised["step_count"]}

    def get_chain(self, chain_id: str) -> dict[str, Any] | None:
        with self._connect() as conn:
            row = conn.execute("SELECT payload_json FROM chains WHERE chain_id=?", (str(chain_id),)).fetchone()
        return json.loads(row["payload_json"]) if row else None

    def find_similar(
        self,
        chain: dict[str, Any],
        *,
        limit: int = 12,
        exclude_same_source: bool = True,
    ) -> list[dict[str, Any]]:
        query = normalise_witness_chain(chain)
        tokens = query["pattern_tokens"]
        weights_by_chain: dict[str, float] = {}
        matched_by_chain: dict[str, set[str]] = {}
        total_query_weight = 0.0

        signatures: list[tuple[str, int, float]] = []
        for start in range(len(tokens)):
            for n in range(1, min(self.max_ngram, len(tokens) - start) + 1):
                weight = float(n * n)
                signatures.append((_ngram_signature(tokens, start, n), n, weight))
                total_query_weight += weight

        if not signatures:
            return []

        with self._connect() as conn:
            for signature, _n, weight in signatures:
                rows = conn.execute(
                    "SELECT ng.chain_id,c.source_digest,c.source_ref,c.independence_group,c.modality "
                    "FROM ngrams ng JOIN chains c ON c.chain_id=ng.chain_id WHERE ng.signature=?",
                    (signature,),
                ).fetchall()
                for row in rows:
                    candidate_id = str(row["chain_id"])
                    if candidate_id == query["chain_id"]:
                        continue
                    if exclude_same_source and query["source_digest"] and str(row["source_digest"]) == query["source_digest"]:
                        continue
                    key = f"{signature}:{candidate_id}"
                    matched = matched_by_chain.setdefault(candidate_id, set())
                    if key in matched:
                        continue
                    matched.add(key)
                    weights_by_chain[candidate_id] = weights_by_chain.get(candidate_id, 0.0) + weight

            ranked = sorted(weights_by_chain.items(), key=lambda item: (-item[1], item[0]))[: max(1, int(limit))]
            out: list[dict[str, Any]] = []
            for chain_id, weight in ranked:
                row = conn.execute("SELECT payload_json FROM chains WHERE chain_id=?", (chain_id,)).fetchone()
                if row is None:
                    continue
                candidate = json.loads(row["payload_json"])
                out.append(
                    {
                        "schema_version": SCHEMA_VERSION,
                        "chain_id": chain_id,
                        "similarity": min(1.0, weight / max(total_query_weight, 1.0)),
                        "matched_weight": weight,
                        "source_ref": candidate.get("source_ref", ""),
                        "source_digest": candidate.get("source_digest", ""),
                        "independence_group": candidate.get("independence_group", ""),
                        "modality": candidate.get("modality", "cross-modal"),
                        "pattern_tokens": candidate.get("pattern_tokens", []),
                        "truth_authority": False,
                        "memory_authority": False,
                    }
                )
            return out

    def predict_next(
        self,
        chain: dict[str, Any],
        *,
        limit: int = 8,
        exclude_same_source: bool = True,
    ) -> list[dict[str, Any]]:
        query = normalise_witness_chain(chain)
        tokens = query["pattern_tokens"]
        if not tokens:
            return []

        support: dict[str, dict[str, Any]] = {}
        with self._connect() as conn:
            # Suffix-first matching makes prediction cheap: longer witnessed context dominates.
            for n in range(min(self.max_ngram, len(tokens)), 0, -1):
                signature = _ngram_signature(tokens, len(tokens) - n, n)
                rows = conn.execute(
                    "SELECT ng.next_token,ng.chain_id,c.source_ref,c.source_digest,c.independence_group,c.modality "
                    "FROM ngrams ng JOIN chains c ON c.chain_id=ng.chain_id "
                    "WHERE ng.signature=? AND ng.n=? AND ng.next_token IS NOT NULL",
                    (signature, n),
                ).fetchall()
                for row in rows:
                    source_digest = str(row["source_digest"] or "")
                    if exclude_same_source and query["source_digest"] and source_digest == query["source_digest"]:
                        continue
                    token = str(row["next_token"])
                    bucket = support.setdefault(
                        token,
                        {
                            "weight": 0.0,
                            "chain_ids": set(),
                            "source_digests": set(),
                            "independence_groups": set(),
                            "modalities": set(),
                            "longest_context": 0,
                        },
                    )
                    chain_id = str(row["chain_id"])
                    if chain_id in bucket["chain_ids"]:
                        continue
                    bucket["chain_ids"].add(chain_id)
                    if source_digest:
                        bucket["source_digests"].add(source_digest)
                    independence_group = str(row["independence_group"] or "")
                    if independence_group:
                        bucket["independence_groups"].add(independence_group)
                    bucket["modalities"].add(str(row["modality"] or "cross-modal"))
                    bucket["weight"] += float(n * n)
                    bucket["longest_context"] = max(int(bucket["longest_context"]), n)

        if not support:
            return []

        total_weight = sum(float(item["weight"]) for item in support.values()) or 1.0
        ranked = sorted(support.items(), key=lambda item: (-float(item[1]["weight"]), item[0]))[: max(1, int(limit))]
        predictions: list[dict[str, Any]] = []
        for token, item in ranked:
            evidence = {
                "query_chain_digest": query["chain_digest"],
                "predicted_semantic_token": token,
                "support_chain_ids": sorted(item["chain_ids"]),
                "support_source_digests": sorted(item["source_digests"]),
                "independence_groups": sorted(item["independence_groups"]),
                "modalities": sorted(item["modalities"]),
                "longest_context_steps": int(item["longest_context"]),
            }
            predictions.append(
                {
                    "schema_version": SCHEMA_VERSION,
                    "hypothesis_id": "hypothesis:" + _digest(evidence),
                    "epistemic_class": "pattern_prediction",
                    "predicted_semantic_token": token,
                    "score": float(item["weight"]) / total_weight,
                    "support_chain_count": len(item["chain_ids"]),
                    "independent_support_count": len(item["independence_groups"]),
                    **evidence,
                    "requires_future_witness": True,
                    "truth_authority": False,
                    "memory_authority": False,
                    "learning_authority": False,
                    "graph_authority": False,
                    "promotion_authority": False,
                }
            )
        return predictions

    def stats(self) -> dict[str, Any]:
        with self._connect() as conn:
            chains = int(conn.execute("SELECT COUNT(*) FROM chains").fetchone()[0])
            steps = int(conn.execute("SELECT COUNT(*) FROM steps").fetchone()[0])
            ngrams = int(conn.execute("SELECT COUNT(*) FROM ngrams").fetchone()[0])
        return {
            "schema_version": INDEX_SCHEMA_VERSION,
            "chains": chains,
            "steps": steps,
            "ngrams": ngrams,
            "one_origin_ordinals": True,
            "prediction_is_evidence_not_truth": True,
        }


def assess_pattern_hypothesis(hypothesis: dict[str, Any], observed_step: dict[str, Any]) -> dict[str, Any]:
    """Turn a later witnessed transition into support/refutation evidence for a prediction."""
    if not isinstance(hypothesis, dict) or hypothesis.get("epistemic_class") != "pattern_prediction":
        raise ValueError("pattern_prediction hypothesis is required")
    hypothesis_id = str(hypothesis.get("hypothesis_id") or "").strip()
    predicted = str(hypothesis.get("predicted_semantic_token") or "").strip()
    if not hypothesis_id or not predicted:
        raise ValueError("hypothesis_id and predicted_semantic_token are required")
    observed = normalise_witness_step(observed_step, ordinal=1)
    evidence = {
        "schema_version": "xavi-memory-pattern-hypothesis-assessment/v1",
        "hypothesis_id": hypothesis_id,
        "predicted_semantic_token": predicted,
        "observed_semantic_token": observed["semantic_token"],
        "stance": "support" if observed["semantic_token"] == predicted else "refute",
        "observed_step_digest": observed["step_digest"],
        "observed_witness_digest": observed.get("witness_digest", ""),
        "observer_id": observed.get("observer_id", ""),
        "independence_group": observed.get("independence_group", ""),
        "source_ref": observed.get("source_ref", ""),
        "source_digest": observed.get("source_digest", ""),
        "witness_gate_required": True,
        "assessment_is_evidence_not_truth": True,
        "truth_authority": False,
        "memory_authority": False,
        "learning_authority": False,
        "graph_authority": False,
        "promotion_authority": False,
    }
    evidence["assessment_digest"] = _digest(evidence)
    return evidence

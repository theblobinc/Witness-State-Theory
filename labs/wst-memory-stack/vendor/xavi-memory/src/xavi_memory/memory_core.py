from __future__ import annotations

import hashlib
import json
import math
import os
import re
import tempfile
import threading
import time
from functools import wraps
from pathlib import Path
from typing import Any, Callable, Iterable

import numpy as np

from .duo_math import (
    DUO_MATH_PROFILE,
    DUO_WITNESS_MODULUS,
    decompose_mod_count,
    ordinal_from_codec_count,
)

from .learned_core import DEFAULT_STATE_DIM, LearnedWGRNNCore
from .recurrent_backend import RecurrentBackend
from .meta_graph import build_information_graph
from .meta_ingest import normalise_record
from .storage import MemoryStorageConfig, PostgresMemoryStore, QdrantVectorStore
from .witness_gate import WitnessGate

SCHEMA_VERSION = "xavi-memory-state/v1"
GRAPH_ROOT_SCHEMA_VERSION = "xavi-memory-graph-root/v1"
RECORD_SCHEMA_VERSION = "xavi-memory-record/v1"
RUNTIME_STATE_DIGEST_SCHEME = "xavi-memory-jsonb-stable-shake256-512/v1"
RUNTIME_STATE_MIGRATION_SCHEMA = "xavi-memory-runtime-state-migration/v1"


def _canonical(value: Any) -> bytes:
    return json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False).encode("utf-8")


def shake_ref(value: Any) -> str:
    return "shake256-512:" + hashlib.shake_256(_canonical(value)).hexdigest(64)


def _storage_stable_json(value: Any) -> Any:
    """Canonical JSON-safe structure stable across PostgreSQL JSONB storage.

    PostgreSQL JSONB canonicalizes IEEE -0.0 as 0.0. Runtime-state digests must
    therefore normalize signed zero before hashing/persistence. Non-finite values
    fail closed because they are not portable JSON state.
    """
    if isinstance(value, dict):
        return {str(key): _storage_stable_json(item) for key, item in value.items()}
    if isinstance(value, (list, tuple)):
        return [_storage_stable_json(item) for item in value]
    if isinstance(value, (float, np.floating)):
        number = float(value)
        if not math.isfinite(number):
            raise ValueError("non-finite float is not storage-stable JSON")
        return 0.0 if number == 0.0 else number
    if isinstance(value, np.integer):
        return int(value)
    if value is None or isinstance(value, (str, int, bool)):
        return value
    raise TypeError(f"unsupported storage-stable JSON value: {type(value).__name__}")


PREDICTION_GAP_FOLLOW_UP_SCHEMA = "xavi-memory-prediction-gap-follow-up/v1"
PREDICTION_GAP_RESOLUTION_SCHEMA = "xavi-memory-prediction-gap-resolution/v1"


def prediction_gap_follow_up(
    prediction_gate: dict[str, Any],
    *,
    base_object_id: str = "",
) -> dict[str, Any]:
    """Receipted follow-up task for a prediction-gap (novelty) veto.

    The gap gate only ever produced a signal; nothing named the work that
    would close it. This follow-up is that named, receipted task: while it
    is open the training veto stands, and only
    :func:`resolve_prediction_gap_follow_up` can close it.
    """
    gate = prediction_gate if isinstance(prediction_gate, dict) else {}
    gap = bool(gate.get("evidence_gap_signal"))
    follow_up: dict[str, Any] = {
        "schema_version": PREDICTION_GAP_FOLLOW_UP_SCHEMA,
        "required": gap,
        "status": "open" if gap else "not_required",
        "task": "prediction_novelty_investigation" if gap else "",
        "base_object_id": str(base_object_id or ""),
        "novelty": gate.get("novelty"),
        "novelty_threshold": gate.get("novelty_threshold"),
        "resolved_count": gate.get("resolved_count"),
        "minimum_resolved_horizons": gate.get("minimum_resolved_horizons"),
        "blocks_candidate_training": gap,
        "authority": "investigation-signal-only",
    }
    if gap:
        follow_up["plan"] = {
            "question": "is the surprising observation a genuine regime "
            "change or a transient outlier?",
            "checks": [
                "replay the resolved horizons against the candidate",
                "seek independent corroborating evidence",
                "record outcome corroborated, refuted or inconclusive "
                "with the evidence relied on",
            ],
        }
    return follow_up


def resolve_prediction_gap_follow_up(
    prediction_gate: dict[str, Any],
    investigation: dict[str, Any] | None,
) -> dict[str, Any]:
    """Re-admission decision closing a prediction-gap follow-up.

    A candidate vetoed by the prediction-gap rule may be re-admitted for
    validation only when the named investigation has completed with a
    corroborated outcome backed by evidence. A refuted outcome keeps the
    veto (the investigation itself is the correction record); an
    inconclusive, incomplete or evidence-free outcome also keeps it.
    Every outcome is returned as a receipted decision dict.
    """
    gate = prediction_gate if isinstance(prediction_gate, dict) else {}
    if not bool(gate.get("evidence_gap_signal")):
        return {
            "schema_version": PREDICTION_GAP_RESOLUTION_SCHEMA,
            "status": "not_required",
            "investigation_id": "",
            "investigation_status": "",
            "outcome": "",
            "readmit_for_validation": False,
            "blocks_candidate_training": False,
        }
    inv = investigation if isinstance(investigation, dict) else {}
    result = inv.get("result") if isinstance(inv.get("result"), dict) else {}
    outcome = str(
        inv.get("outcome") or result.get("outcome") or result.get("verdict") or ""
    ).strip().lower()
    evidence = (
        inv.get("evidence")
        or result.get("evidence")
        or result.get("support")
        or inv.get("support")
    )
    has_evidence = bool(evidence)
    inv_status = str(inv.get("status") or "").strip().lower()
    if inv_status == "completed" and outcome == "corroborated" and has_evidence:
        status, readmit = "resolved_corroborated", True
    elif inv_status == "completed" and outcome == "refuted":
        status, readmit = "resolved_refuted", False
    elif inv_status == "completed":
        status, readmit = "resolved_inconclusive", False
    else:
        status, readmit = "pending", False
    return {
        "schema_version": PREDICTION_GAP_RESOLUTION_SCHEMA,
        "status": status,
        "investigation_id": str(inv.get("investigation_id") or ""),
        "investigation_status": inv_status,
        "outcome": outcome,
        "evidence_present": has_evidence,
        "readmit_for_validation": readmit,
        "blocks_candidate_training": not readmit,
    }


def _namespace(user_id: str | None, agent_id: str | None, thread_id: str | None) -> str:
    return "/".join((str(user_id or "system"), str(agent_id or "default-agent"), str(thread_id or "default-thread")))


def _serialized(method):
    @wraps(method)
    def wrapper(self, *args, **kwargs):
        with self._lock:
            return method(self, *args, **kwargs)
    return wrapper


def _text_vector(text: str, dim: int) -> list[float]:
    """Deterministic local feature vector used only when no upstream embedding is supplied."""
    dim = max(4, int(dim))
    out = np.zeros(dim, dtype=np.float64)
    encoded = str(text or "").encode("utf-8", errors="ignore")
    if not encoded:
        return [0.0] * dim
    for idx, byte in enumerate(encoded):
        digest = hashlib.shake_256(bytes((byte,)) + idx.to_bytes(8, "big")).digest(8)
        bucket = int.from_bytes(digest[:4], "big") % dim
        sign = 1.0 if digest[4] & 1 else -1.0
        out[bucket] += sign * (1.0 + (byte / 255.0))
    norm = float(np.linalg.norm(out))
    if norm > 1e-12:
        out /= norm
    return [float(v) for v in out]


_RETRIEVAL_VECTOR_VERSION = "hashed-lexical-v2"
_LEGACY_RETRIEVAL_VECTOR_VERSION = "hashed-lexical-v1"
_RETRIEVAL_TOKEN_RE = re.compile(r"[^\W_]+(?:['\u2019\-][^\W_]+)?", re.UNICODE)


def _legacy_retrieval_vector_v1(text: str, dim: int) -> list[float]:
    """Exact hashed-lexical-v1 projection retained only for rolling index migration."""
    dim = max(4, int(dim))
    out = np.zeros(dim, dtype=np.float64)
    tokens = [token.casefold() for token in _RETRIEVAL_TOKEN_RE.findall(str(text or ""))]
    if not tokens:
        return [0.0] * dim

    def add(feature: str, weight: float) -> None:
        digest = hashlib.shake_256(feature.encode("utf-8", errors="ignore")).digest(8)
        bucket = int.from_bytes(digest[:4], "big") % dim
        sign = 1.0 if digest[4] & 1 else -1.0
        out[bucket] += sign * float(weight)

    counts: dict[str, int] = {}
    for token in tokens[:4096]:
        counts[token] = min(counts.get(token, 0) + 1, 6)
    for token, count in counts.items():
        add("u:" + token, 1.0 + 0.20 * (count - 1))
        if len(token) >= 5:
            padded = "^" + token + "$"
            for index in range(min(len(padded) - 2, 48)):
                add("c3:" + padded[index:index + 3], 0.16)
    bounded = tokens[:2048]
    for index in range(len(bounded) - 1):
        add("b:" + bounded[index] + " " + bounded[index + 1], 1.30)
    for index in range(len(bounded) - 2):
        add("t:" + bounded[index] + " " + bounded[index + 1] + " " + bounded[index + 2], 0.72)
    norm = float(np.linalg.norm(out))
    if norm > 1e-12:
        out /= norm
    return [float(v) for v in out]


def _retrieval_vector(text: str, dim: int) -> list[float]:
    """Fast deterministic offline content-relevance vector for the rebuildable index.

    Kept deliberately separate from recurrent state. Normalized term and phrase features
    provide stable lexical relevance without mutating or depending on WG-RNN state.
    """
    dim = max(4, int(dim))
    out = np.zeros(dim, dtype=np.float64)
    tokens = [token.casefold() for token in _RETRIEVAL_TOKEN_RE.findall(str(text or ""))[:1536]]
    if not tokens:
        return [0.0] * dim

    def add(feature: str, weight: float) -> None:
        digest = hashlib.blake2b(feature.encode("utf-8", errors="ignore"), digest_size=8, person=b"xavi-ret-v2").digest()
        bucket = int.from_bytes(digest[:4], "big") % dim
        sign = 1.0 if digest[4] & 1 else -1.0
        out[bucket] += sign * float(weight)

    counts: dict[str, int] = {}
    for token in tokens:
        counts[token] = min(counts.get(token, 0) + 1, 6)
    for token, count in counts.items():
        add("u:" + token, 1.0 + 0.18 * (count - 1))
    for index in range(len(tokens) - 1):
        add("b:" + tokens[index] + " " + tokens[index + 1], 1.35)
    for index in range(len(tokens) - 2):
        add("t:" + tokens[index] + " " + tokens[index + 1] + " " + tokens[index + 2], 0.60)
    norm = float(np.linalg.norm(out))
    if norm > 1e-12:
        out /= norm
    return [float(v) for v in out]

def _record_retrieval_text(record: dict[str, Any], *, max_chars: int = 24000) -> str:
    """Build bounded searchable text from a governed record without serializing state arrays."""
    parts: list[str] = []
    used = 0

    def add(value: Any) -> None:
        nonlocal used
        if used >= max_chars or value in (None, ""):
            return
        text = str(value).strip()
        if not text or text.startswith("shake256-512:"):
            return
        text = re.sub(r"\s+", " ", text)
        if len(text) > 4000:
            text = text[:4000]
        room = max_chars - used
        if room <= 0:
            return
        text = text[:room]
        parts.append(text)
        used += len(text) + 1

    content = record.get("content") if isinstance(record.get("content"), dict) else {}
    for key in ("prompt", "response_text", "text", "message", "summary", "title"):
        add(content.get(key))

    provenance = record.get("provenance") if isinstance(record.get("provenance"), dict) else {}
    base = provenance.get("base_object") if isinstance(provenance.get("base_object"), dict) else {}
    for key in ("source_ref", "storage_ref", "mime_type", "modality"):
        add(base.get(key))
    nested_prov = provenance.get("provenance") if isinstance(provenance.get("provenance"), dict) else {}
    for key in ("source", "source_ref", "source_path", "source_uri", "observer_id", "source_kind"):
        add(nested_prov.get(key))

    graph = record.get("graph_fragment") if isinstance(record.get("graph_fragment"), dict) else {}
    preferred = ("label", "name", "title", "summary", "text", "value", "description", "caption", "transcript", "speech", "kind", "object_class", "entity_class", "source_ref")

    def walk(value: Any, depth: int = 0) -> None:
        if used >= max_chars or depth > 5:
            return
        if isinstance(value, str):
            add(value)
            return
        if isinstance(value, dict):
            for key in preferred:
                if key in value:
                    walk(value.get(key), depth + 1)
            for key in ("data", "payload", "metadata", "content"):
                nested = value.get(key)
                if isinstance(nested, (dict, list, tuple)):
                    walk(nested, depth + 1)
            return
        if isinstance(value, (list, tuple)):
            for item in value[:96]:
                walk(item, depth + 1)

    walk(graph.get("observations") or [])
    walk(graph.get("objects") or [])
    return "\n".join(parts)


_RETRIEVAL_STOPWORDS = frozenset({
    "a", "an", "and", "are", "as", "at", "be", "by", "for", "from", "in", "is", "it",
    "of", "on", "or", "that", "the", "this", "to", "was", "were", "with",
    "about", "can", "could", "did", "do", "does", "explain", "find", "give", "how",
    "know", "me", "please", "show", "tell", "us", "we", "what", "when", "where", "who",
    "why", "would", "you",
})
_RETRIEVAL_TEXT_PAYLOAD_MAX = 12000


def _retrieval_lexical_score(query: str, text: str) -> dict[str, float]:
    """Explainable exact lexical verification for hashed-vector candidates."""
    query_tokens = [token.casefold() for token in _RETRIEVAL_TOKEN_RE.findall(str(query or ""))[:64]]
    text_tokens = [token.casefold() for token in _RETRIEVAL_TOKEN_RE.findall(str(text or ""))[:4096]]
    if not query_tokens or not text_tokens:
        return {"token_coverage": 0.0, "bigram_coverage": 0.0, "trigram_coverage": 0.0, "phrase_match": 0.0, "lexical_score": 0.0}

    query_terms = [token for token in query_tokens if token not in _RETRIEVAL_STOPWORDS and len(token) > 1] or query_tokens
    text_terms = [token for token in text_tokens if token not in _RETRIEVAL_STOPWORDS and len(token) > 1] or text_tokens
    query_set = set(query_terms)
    text_set = set(text_terms)
    token_coverage = len(query_set & text_set) / max(1, len(query_set))

    query_bigrams = set(zip(query_terms, query_terms[1:]))
    text_bigrams = set(zip(text_terms, text_terms[1:]))
    bigram_coverage = (len(query_bigrams & text_bigrams) / len(query_bigrams)) if query_bigrams else token_coverage

    query_trigrams = set(zip(query_terms, query_terms[1:], query_terms[2:]))
    text_trigrams = set(zip(text_terms, text_terms[1:], text_terms[2:]))
    trigram_coverage = (len(query_trigrams & text_trigrams) / len(query_trigrams)) if query_trigrams else bigram_coverage

    phrase_match = 1.0 if len(query_terms) >= 2 and " ".join(query_terms) in " ".join(text_terms) else 0.0
    lexical_score = 0.68 * token_coverage + 0.22 * bigram_coverage + 0.10 * trigram_coverage + 0.08 * phrase_match
    lexical_score = max(0.0, min(float(lexical_score), 1.0))
    return {
        "token_coverage": float(token_coverage),
        "bigram_coverage": float(bigram_coverage),
        "trigram_coverage": float(trigram_coverage),
        "phrase_match": float(phrase_match),
        "lexical_score": lexical_score,
    }


def _lexical_verification_score(query: str, text: str) -> float:
    return float(_retrieval_lexical_score(query, text)["lexical_score"])


def _retrieval_has_minimum_evidence(query: str, lexical: dict[str, float]) -> bool:
    query_tokens = [token.casefold() for token in _RETRIEVAL_TOKEN_RE.findall(str(query or ""))[:64]]
    query_terms = [token for token in query_tokens if token not in _RETRIEVAL_STOPWORDS and len(token) > 1] or query_tokens
    unique_terms = set(query_terms)
    count = len(unique_terms)
    if count <= 0:
        return False
    token_coverage = max(0.0, min(float(lexical.get("token_coverage") or 0.0), 1.0))
    matched_terms = int(round(token_coverage * count))
    if count == 1:
        return matched_terms >= 1
    if count == 2:
        return matched_terms >= 2 or float(lexical.get("bigram_coverage") or 0.0) > 0.0 or float(lexical.get("phrase_match") or 0.0) > 0.0
    return matched_terms >= 2


class XaviMemoryAuthority:
    """Witness-gated learned recurrent memory authority.

    The neural state is active context, not long-term capacity. Long-term memory is
    a variable one-origin PostgreSQL record sequence with a rebuildable Qdrant index
    and graph fragments owned by this package.
    """

    def __init__(
        self,
        *,
        data_dir: str | Path,
        state_dim: int = DEFAULT_STATE_DIM,
        storage_config: MemoryStorageConfig | None = None,
        postgres_store: PostgresMemoryStore | None = None,
        vector_store: QdrantVectorStore | None = None,
        recurrent_backend: RecurrentBackend | None = None,
        seed: int = 7,
    ) -> None:
        self.data_dir = Path(data_dir)
        self.data_dir.mkdir(parents=True, exist_ok=True)
        self.state_dim = max(4, int(state_dim))
        self.loop_id = "xavi-memory-neural-authority-v1"
        self._lock = threading.RLock()
        self.core: RecurrentBackend = recurrent_backend or LearnedWGRNNCore(state_dim=self.state_dim, seed=seed)
        if int(self.core.state_dim) != self.state_dim:
            raise ValueError("recurrent backend state dimension does not match xavi-memory state_dim")
        self.witness_gate = WitnessGate(expected_state_dim=self.state_dim)
        config = storage_config or (None if postgres_store else MemoryStorageConfig.from_env())
        self.store = postgres_store or PostgresMemoryStore(config.postgres_dsn)  # type: ignore[union-attr]
        self.vector_store = vector_store or QdrantVectorStore(
            base_url=config.qdrant_url,  # type: ignore[union-attr]
            api_key=config.qdrant_api_key,  # type: ignore[union-attr]
            collection=config.qdrant_collection,  # type: ignore[union-attr]
            state_dim=self.state_dim,
        )
        self._authority_context_provider: Callable[..., dict[str, Any]] | None = None
        self._authority_commit_callback: Callable[..., dict[str, Any]] | None = None
        self._active_namespace = _namespace(None, None, None)
        self._load_namespace(self._active_namespace)

    def set_authority_context_provider(self, provider: Callable[..., dict[str, Any]]) -> None:
        self._authority_context_provider = provider

    def set_authority_commit_callback(self, callback: Callable[..., dict[str, Any]]) -> None:
        self._authority_commit_callback = callback

    def namespace_id(self, user_id: str | None = None, agent_id: str | None = None, thread_id: str | None = None) -> str:
        return _namespace(user_id, agent_id, thread_id)

    def _unity_state_payload(self, namespace: str) -> dict[str, Any]:
        # Numerical storage and legacy DB observation counts are codecs only.
        # DUO-MATH semantic ordinals never expose zero; unity is the origin.
        state = [0.0] * self.state_dim
        codec_observation_count = 0
        semantic_step = ordinal_from_codec_count(codec_observation_count)
        step_numeral = decompose_mod_count(semantic_step, DUO_WITNESS_MODULUS)
        return {
            "schema_version": SCHEMA_VERSION,
            "namespace": namespace,
            "state_dim": self.state_dim,
            "state_vector": state,
            "checkpoint_digest": "",
            "graph_root_digest": "",
            # Compatibility/storage field. Never expose as a DUO semantic value.
            "step_count": codec_observation_count,
            "step_ordinal": semantic_step,
            "step_label": step_numeral["numeral"],
            "step_numeral_profile": DUO_MATH_PROFILE,
            "step_numeral_modulus": DUO_WITNESS_MODULUS,
            "step_numeral": step_numeral,
            "state_digest": shake_ref({"schema_version": SCHEMA_VERSION, "namespace": namespace, "state_dim": self.state_dim, "state_vector": state, "step_count": codec_observation_count}),
        }

    def _runtime_migration_receipt_valid(
        self,
        *,
        record: dict[str, Any],
        legacy_digest: str,
        storage_digest: str,
    ) -> bool:
        memory_id = record.get("memory_id")
        if memory_id is None:
            return False
        root = (self.data_dir / "runtime-state-migrations").resolve()
        path = (root / f"{int(memory_id)}.json").resolve()
        if path.parent != root or not path.is_file():
            return False
        try:
            receipt = json.loads(path.read_text(encoding="utf-8"))
            if not isinstance(receipt, dict):
                return False
            unsigned = dict(receipt)
            receipt_digest = str(unsigned.pop("receipt_digest", ""))
            expected = {
                "schema_version": RUNTIME_STATE_MIGRATION_SCHEMA,
                "namespace": str(record.get("namespace") or ""),
                "memory_id": int(memory_id),
                "state_digest": str(record.get("state_digest") or ""),
                "checkpoint_digest": str(record.get("checkpoint_digest") or ""),
                "legacy_runtime_state_digest": str(legacy_digest),
                "storage_runtime_state_digest": str(storage_digest),
                "runtime_state_digest_scheme": RUNTIME_STATE_DIGEST_SCHEME,
                "normalization": "jsonb-signed-zero/v1",
                "proof_kind": "deterministic-pre-jsonb-reconstruction",
            }
            for key, value in expected.items():
                if receipt.get(key) != value:
                    return False
            return bool(receipt_digest) and receipt_digest == shake_ref(unsigned)
        except Exception:
            return False

    def _load_namespace(self, namespace: str) -> dict[str, Any]:
        row = self.store.load_state(namespace)
        if row is None:
            row = self._unity_state_payload(namespace)
        if str(row.get("schema_version") or SCHEMA_VERSION) != SCHEMA_VERSION:
            raise RuntimeError(f"unsupported Xavi Memory state schema: {row.get('schema_version')}")
        if int(row.get("state_dim") or self.state_dim) != self.state_dim:
            raise RuntimeError("stored Xavi Memory state dimension does not match configured state_dim")
        vector = np.asarray(row.get("state_vector") or [0.0] * self.state_dim, dtype=np.float64)
        if vector.shape != (self.state_dim,):
            raise RuntimeError("stored Xavi Memory state vector has invalid shape")
        codec_observation_count = int(row.get("step_count") or 0)
        restored_runtime = False
        latest_records = self.store.records(namespace=namespace, limit=1)
        if latest_records:
            latest = latest_records[0]
            content = latest.get("content") if isinstance(latest.get("content"), dict) else {}
            runtime_state = content.get("runtime_state") if isinstance(content.get("runtime_state"), dict) else None
            state_digest_matches = str(latest.get("state_digest") or "") == str(row.get("state_digest") or "")
            trust_only_carry = False
            if runtime_state is not None and not state_digest_matches:
                authoritative_digest = str(row.get("state_digest") or "")
                for last_commit in self.store.commit_tail(namespace=namespace, limit=16):
                    if str(last_commit.get("status") or "") != "committed":
                        continue
                    if str(last_commit.get("new_state_digest") or "") != authoritative_digest:
                        continue
                    trust_only_carry = str(last_commit.get("operation") or "") in {
                        "memory.promote",
                        "memory.reject",
                        "memory.quarantine",
                    }
                    break
            if runtime_state is not None and (state_digest_matches or trust_only_carry):
                runtime_state = _storage_stable_json(runtime_state)
                runtime_vector = np.asarray(runtime_state.get("h") or [], dtype=np.float64)
                if runtime_vector.shape != (self.state_dim,) or not np.allclose(runtime_vector, vector, rtol=0.0, atol=1e-12):
                    raise RuntimeError("stored recurrent runtime state does not match authoritative state vector")
                if int(runtime_state.get("observation_steps") or 0) != codec_observation_count:
                    raise RuntimeError("stored recurrent runtime step count does not match authoritative state")
                expected_runtime_digest = str(content.get("runtime_state_digest") or "")
                actual_runtime_digest = shake_ref(runtime_state)
                digest_scheme = str(content.get("runtime_state_digest_scheme") or "")
                if expected_runtime_digest and expected_runtime_digest != actual_runtime_digest:
                    legacy_ok = (
                        not digest_scheme
                        and self._runtime_migration_receipt_valid(
                            record=latest,
                            legacy_digest=expected_runtime_digest,
                            storage_digest=actual_runtime_digest,
                        )
                    )
                    if not legacy_ok:
                        raise RuntimeError("stored recurrent runtime state digest mismatch")
                elif digest_scheme and digest_scheme != RUNTIME_STATE_DIGEST_SCHEME:
                    raise RuntimeError(f"unsupported recurrent runtime digest scheme: {digest_scheme}")
                self.core.set_runtime_state(runtime_state)
                restored_runtime = True
        if not restored_runtime:
            self.core.reset_state()
            self.core.set_state(vector, observation_steps=codec_observation_count)
        self._active_namespace = namespace
        return row

    def current_state_digest(self, *, user_id: str | None = None, agent_id: str | None = None, thread_id: str | None = None) -> str:
        namespace = self.namespace_id(user_id, agent_id, thread_id)
        row = self.store.load_state(namespace)
        return str((row or self._unity_state_payload(namespace))["state_digest"])

    def _write_state_receipt(self, payload: dict[str, Any]) -> str:
        receipts = self.data_dir / "state-receipts"
        receipts.mkdir(parents=True, exist_ok=True)
        digest = str(payload["state_digest"]).split(":", 1)[-1]
        final_path = receipts / f"{digest}.json"
        fd, tmp = tempfile.mkstemp(prefix=".xavi-memory-", suffix=".json", dir=str(receipts))
        try:
            with os.fdopen(fd, "wb") as handle:
                handle.write(_canonical(payload))
                handle.flush()
                os.fsync(handle.fileno())
            os.replace(tmp, final_path)
            dir_fd = os.open(str(receipts), os.O_RDONLY)
            try:
                os.fsync(dir_fd)
            finally:
                os.close(dir_fd)
        finally:
            if os.path.exists(tmp):
                os.unlink(tmp)
        return str(final_path)

    def _checkpoint_digest(self) -> str:
        return str(self.core.parameter_digest())

    def _graph_fragment(self, *, prompt: str, response_text: str, metadata: dict[str, Any], namespace: str) -> dict[str, Any]:
        supplied = metadata.get("graph_fragment")
        if isinstance(supplied, dict) and supplied:
            return dict(supplied)
        record = {
            "kind": "memory_turn",
            "modality": str(metadata.get("modality") or "text"),
            "text": prompt,
            "response_text": response_text,
            "source_ref": str(metadata.get("source_ref") or f"xavi-memory:{namespace}"),
            "source_digest": str(metadata.get("source_digest") or shake_ref({"prompt": prompt, "response_text": response_text, "namespace": namespace})),
            "confidence": float(metadata.get("confidence") or metadata.get("evidence_quality") or 0.5),
            "created_at_ms": int(metadata.get("created_at_ms") or time.time() * 1000),
            "metadata": metadata,
        }
        try:
            return normalise_record(record, default_modality=str(record["modality"]), source_kind="xavi-memory", observer_id="xavi-memory-authority")
        except Exception:
            return build_information_graph(
                information_kind="memory_turn",
                text_fields={"prompt": prompt, "response": response_text},
                facets={"namespace": namespace},
                metadata=metadata,
            )

    @_serialized
    def step(
        self,
        *,
        prompt: str = "",
        response_text: str = "",
        requested_action: str | None = None,
        evidence_quality: float = 0.5,
        input_vector: Iterable[float] | None = None,
        modality: str = "text",
        metadata: dict[str, Any] | None = None,
        user_id: str | None = None,
        agent_id: str | None = None,
        thread_id: str | None = None,
        **_: Any,
    ) -> dict[str, Any]:
        namespace = self.namespace_id(user_id, agent_id, thread_id)
        meta = dict(metadata or {})
        admission_id = str(meta.get("admission_id") or "").strip()
        if admission_id:
            lookup = getattr(self.store, "record_by_admission_id", None)
            existing = lookup(namespace=namespace, admission_id=admission_id) if callable(lookup) else None
            if existing is not None:
                current = self._load_namespace(namespace)
                claim_contract = existing.get("claim_contract") if isinstance(existing.get("claim_contract"), dict) else {}
                retention_gate = claim_contract.get("retention_gate") if isinstance(claim_contract.get("retention_gate"), dict) else {}
                learning_gate = claim_contract.get("learning_gate") if isinstance(claim_contract.get("learning_gate"), dict) else {}
                content = existing.get("content") if isinstance(existing.get("content"), dict) else {}
                snapshot = self.snapshot(include_records=False, user_id=user_id, agent_id=agent_id, thread_id=thread_id)
                memory_id = int(existing["memory_id"])
                recover = getattr(self.store, "recover_observation_witness", None)
                recovered = recover(namespace=namespace, memory_id=memory_id,
                                    state_digest=str(existing.get("state_digest") or "")) if callable(recover) else None
                recovered_id = recovered["terminal_readback"]["commit_id"] if recovered is not None else None
                return {
                    "schema_version": SCHEMA_VERSION,
                    "namespace": namespace,
                    "memory_update": {
                        "memory_id": memory_id,
                        "commit_id": recovered_id,
                        "trust_status": str(existing.get("trust_status") or "candidate"),
                        "confidence": float(existing.get("confidence") or 0.0),
                        "state_digest": str(existing.get("state_digest") or ""),
                        "checkpoint_digest": str(existing.get("checkpoint_digest") or ""),
                        "graph_root_digest": str(current.get("graph_root_digest") or ""),
                        "gate_receipt_digest": str(claim_contract.get("gate_receipt_digest") or ""),
                        "runtime_state_digest": str(content.get("runtime_state_digest") or ""),
                        "runtime_state_digest_scheme": str(content.get("runtime_state_digest_scheme") or RUNTIME_STATE_DIGEST_SCHEME),
                        "promotion_eligible": bool(retention_gate.get("promotion_eligible")),
                        "candidate_training_eligible": bool(learning_gate.get("candidate_training_eligible")),
                        "idempotent": True,
                        "admission_id": admission_id,
                    },
                    "activation_vector": [float(v) for v in self.core.get_state()],
                    "gates": {
                        "retention": retention_gate,
                        "learning": learning_gate,
                        "idempotency": {
                            "schema_version": "xavi-memory-admission-idempotency/v1",
                            "admission_id": admission_id,
                            "replayed_existing_record": True,
                            "recurrent_transition_applied": False,
                        },
                    },
                    "snapshot": snapshot,
                    "ledger_entry": {
                        "schema_version": SCHEMA_VERSION,
                        "operation": "memory.step",
                        "namespace": namespace,
                        "memory_id": memory_id,
                        "commit_id": recovered_id,
                        **({"authority_commit": recovered} if recovered is not None else {}),
                        "state_digest": str(existing.get("state_digest") or ""),
                        "admission_id": admission_id,
                        "idempotent": True,
                    },
                }
        current = self._load_namespace(namespace)
        parent_digest = str(current["state_digest"])
        next_codec_observation_count = int(current.get("step_count") or 0) + 1
        next_step_ordinal = ordinal_from_codec_count(next_codec_observation_count)
        next_step_numeral = decompose_mod_count(next_step_ordinal, DUO_WITNESS_MODULUS)
        next_step_label = str(next_step_numeral["numeral"])
        raw_vector = list(input_vector) if input_vector is not None else _text_vector(f"{prompt}\n{response_text}", self.state_dim)
        observed = self.core.observe(raw_vector, modality=modality, update_state=False)
        new_state = [float(v) for v in observed["state"]]
        runtime_candidate = observed.get("runtime_candidate")
        if not isinstance(runtime_candidate, dict):
            raise RuntimeError("recurrent backend did not return a runtime candidate")
        runtime_candidate = _storage_stable_json(runtime_candidate)
        runtime_vector = np.asarray(runtime_candidate.get("h") or [], dtype=np.float64)
        if runtime_vector.shape != (self.state_dim,) or not np.allclose(runtime_vector, np.asarray(new_state), rtol=0.0, atol=1e-12):
            raise RuntimeError("recurrent runtime candidate does not match candidate state")
        runtime_candidate_digest = shake_ref(runtime_candidate)
        meta.setdefault("requested_action", requested_action)
        meta.setdefault("evidence_quality", float(evidence_quality))
        evidence = meta.get("evidence") if isinstance(meta.get("evidence"), dict) else {}
        provenance = meta.get("provenance") if isinstance(meta.get("provenance"), dict) else meta
        freshness = meta.get("freshness") if isinstance(meta.get("freshness"), dict) else {}
        dependencies = meta.get("dependencies") if isinstance(meta.get("dependencies"), (list, tuple)) else []
        learning = meta.get("learning") if isinstance(meta.get("learning"), dict) else {}

        state_gate = self.witness_gate.assess_candidate_state(
            new_state,
            step_numeral=next_step_numeral,
        )
        if not bool(state_gate.get("admissible")):
            reasons = ",".join(str(v) for v in state_gate.get("reasons") or ["unknown"])
            raise RuntimeError(f"Xavi Memory state gate rejected candidate: {reasons}")
        retention_gate = self.witness_gate.assess_retention(
            epistemic_status=str(meta.get("epistemic_status") or "observed"),
            evidence=evidence,
            provenance=provenance,
            freshness=freshness,
            dependencies=dependencies,
            addressable=bool(meta.get("addressable", True)),
        )
        prediction_receipt = observed.get("prediction") if isinstance(observed.get("prediction"), dict) else {}
        prediction_policy = meta.get("prediction_policy") if isinstance(meta.get("prediction_policy"), dict) else {}
        prediction_novelty_threshold = max(
            0.0,
            min(float(prediction_policy.get("novelty_threshold", 0.45)), 2.0),
        )
        prediction_min_resolved = max(
            1,
            min(int(prediction_policy.get("min_resolved_horizons", 2)), 32),
        )
        prediction_novelty = max(0.0, min(float(prediction_receipt.get("novelty") or 0.0), 2.0))
        prediction_resolved_count = max(0, int(prediction_receipt.get("resolved_count") or 0))
        prediction_novelty_gap = (
            prediction_resolved_count >= prediction_min_resolved
            and prediction_novelty >= prediction_novelty_threshold
        )
        prediction_gate = {
            "schema_version": "xavi-memory-prediction-gap/v1",
            "novelty": prediction_novelty,
            "novelty_threshold": prediction_novelty_threshold,
            "resolved_count": prediction_resolved_count,
            "minimum_resolved_horizons": prediction_min_resolved,
            "evidence_gap_signal": bool(prediction_novelty_gap),
            "blocks_candidate_training": bool(prediction_novelty_gap),
            "prediction_is_not_truth": True,
            "authority": "investigation-signal-only",
        }
        prediction_gate["follow_up"] = prediction_gap_follow_up(
            prediction_gate,
            base_object_id=admission_id or namespace,
        )
        requested_validation = bool(learning.get("validation_passed", False))
        synthetic_lineage = learning.get("synthetic_lineage")
        if not isinstance(synthetic_lineage, dict):
            synthetic_lineage = meta.get("synthetic_lineage") if isinstance(meta.get("synthetic_lineage"), dict) else None
        learner_architecture_family = str(
            learning.get("learner_architecture_family")
            or meta.get("learner_architecture_family")
            or ""
        )
        independent_architecture_validation = bool(
            learning.get("independent_architecture_validation", False)
            or meta.get("independent_architecture_validation", False)
        )
        learning_gate = self.witness_gate.learning_candidate(
            outcome_witnessed=bool(learning.get("outcome_witnessed", False)),
            temporal_credit_available=bool(learning.get("temporal_credit_available", False)),
            dependency_credit_available=bool(learning.get("dependency_credit_available", False)),
            validation_passed=bool(requested_validation and not prediction_novelty_gap),
            synthetic_lineage=synthetic_lineage,
            learner_architecture_family=learner_architecture_family,
            independent_architecture_validation=independent_architecture_validation,
        )
        learning_gate["prediction_novelty_gate"] = prediction_gate
        gate_receipts = {
            "state": state_gate,
            "retention": retention_gate,
            "prediction": prediction_gate,
            "learning": learning_gate,
        }
        gate_receipt_digest = shake_ref(gate_receipts)
        details = {
            "schema_version": SCHEMA_VERSION,
            "namespace": namespace,
            "requested_action": requested_action,
            "modality": modality,
            "evidence_quality": float(evidence_quality),
            "state_dim": self.state_dim,
            "runtime_candidate_digest": runtime_candidate_digest,
            "runtime_state_digest_scheme": RUNTIME_STATE_DIGEST_SCHEME,
            "prediction_receipt": observed.get("prediction") if isinstance(observed.get("prediction"), dict) else {},
            "representation_health": observed.get("representation_health") if isinstance(observed.get("representation_health"), dict) else {},
            "gate_receipt_digest": gate_receipt_digest,
            "gate_receipts": gate_receipts,
        }
        if self._authority_context_provider is None or self._authority_commit_callback is None:
            raise RuntimeError("Xavi Memory authority callbacks are required before mutation")
        authority_context = self._authority_context_provider(
            operation="memory.step",
            namespace=namespace,
            parent_state_digest=parent_digest,
            details=details,
        )
        checkpoint_digest = self._checkpoint_digest()
        graph_fragment = self._graph_fragment(prompt=prompt, response_text=response_text, metadata=meta, namespace=namespace)
        fragment_digest = str(graph_fragment.get("fragment_digest") or shake_ref(graph_fragment))
        graph_root_digest = shake_ref({
            "schema_version": GRAPH_ROOT_SCHEMA_VERSION,
            "parent_graph_root_digest": str(current.get("graph_root_digest") or ""),
            "fragment_digest": fragment_digest,
        })
        state_payload = {
            "schema_version": SCHEMA_VERSION,
            "namespace": namespace,
            "state_dim": self.state_dim,
            "state_vector": new_state,
            "checkpoint_digest": checkpoint_digest,
            "graph_root_digest": graph_root_digest,
            "step_count": next_codec_observation_count,
            "step_ordinal": next_step_ordinal,
            "step_label": next_step_label,
            "step_numeral_profile": DUO_MATH_PROFILE,
            "step_numeral_modulus": DUO_WITNESS_MODULUS,
            "step_numeral": next_step_numeral,
            "parent_state_digest": parent_digest,
            "runtime_candidate_digest": runtime_candidate_digest,
            "gate_receipt_digest": gate_receipt_digest,
            "precommit_witness_id": authority_context.get("precommit_witness_id"),
        }
        state_digest = shake_ref(state_payload)
        state_payload["state_digest"] = state_digest
        receipt_path = self._write_state_receipt(state_payload)
        pending_id = self.store.create_pending_commit(
            namespace=namespace,
            schema_version=SCHEMA_VERSION,
            operation="memory.step",
            parent_state_digest=parent_digest,
            new_state_digest=state_digest,
            checkpoint_digest=checkpoint_digest,
            graph_root_digest=graph_root_digest,
            authority_context=authority_context,
            payload={"details": details, "state_receipt": receipt_path},
        )
        try:
            lease_commit = self._authority_commit_callback(
                authority_context=authority_context,
                new_state_digest=state_digest,
                state_path=receipt_path,
            )
            prepared_v2 = (isinstance(lease_commit, dict)
                           and lease_commit.get("schema_version") ==
                           "xavi-memory-container-prepared-commit/v2")
            if prepared_v2:
                self.store.bind_prepared_witness(commit_id=pending_id, receipt=lease_commit)
            confidence = max(0.0, min(float(evidence_quality), 1.0))
            record = {
                "modality": modality,
                "trust_status": "candidate",
                "confidence": confidence,
                "content": {
                    "prompt": prompt,
                    "response_text": response_text,
                    "requested_action": requested_action,
                    "runtime_state": runtime_candidate,
                    "runtime_state_digest": runtime_candidate_digest,
                    "runtime_state_digest_scheme": RUNTIME_STATE_DIGEST_SCHEME,
                    "prediction_receipt": observed.get("prediction") if isinstance(observed.get("prediction"), dict) else {},
                    "representation_health": observed.get("representation_health") if isinstance(observed.get("representation_health"), dict) else {},
                },
                "vector": new_state,
                "graph_fragment": graph_fragment,
                "provenance": meta,
                "memory_tier": str(meta.get("memory_tier") or "recent"),
                "epistemic_status": str(retention_gate.get("epistemic_status") or "observed"),
                "evidence": evidence,
                "freshness": freshness,
                "dependencies": list(dependencies),
                "claim_contract": {
                    "gate_receipt_digest": gate_receipt_digest,
                    "retention_gate": retention_gate,
                    "learning_gate": learning_gate,
                },
                "health_receipt": state_gate,
                "witness_digest": str(authority_context.get("precommit_payload_digest") or ""),
            }
            memory_id = self.store.finalize_commit(
                commit_id=pending_id,
                namespace=namespace,
                schema_version=SCHEMA_VERSION,
                state_dim=self.state_dim,
                state_vector=new_state,
                state_digest=state_digest,
                checkpoint_digest=checkpoint_digest,
                graph_root_digest=graph_root_digest,
                step_count=next_codec_observation_count,
                record=record,
            )
            if prepared_v2:
                terminal = self.store.terminal_witness_readback(
                    commit_id=pending_id, namespace=namespace,
                    new_state_digest=state_digest, receipt=lease_commit)
                lease_commit = {"prepared_witness": lease_commit, "terminal_readback": terminal}
        except Exception as exc:
            self.store.mark_failed(pending_id, f"{type(exc).__name__}:{exc}")
            self._load_namespace(namespace)
            raise
        self.core.set_runtime_state(runtime_candidate)
        if not np.allclose(np.asarray(self.core.get_state(), dtype=np.float64), np.asarray(new_state, dtype=np.float64), rtol=0.0, atol=1e-12):
            raise RuntimeError("installed recurrent runtime state differs from committed state")
        if memory_id is not None:
            try:
                self.vector_store.upsert(
                    memory_id=memory_id,
                    vector=_retrieval_vector(_record_retrieval_text(record), self.state_dim),
                    payload={
                        "namespace": namespace,
                        "modality": modality,
                        "trust_status": "candidate",
                        "state_digest": state_digest,
                        "retrieval_vector_version": _RETRIEVAL_VECTOR_VERSION,
                        "retrieval_text": _record_retrieval_text(record, max_chars=_RETRIEVAL_TEXT_PAYLOAD_MAX),
                    },
                )
            except Exception:
                # Qdrant is explicitly rebuildable; PostgreSQL + witnessed state remain authoritative.
                pass
        snapshot = self.snapshot(include_records=False, user_id=user_id, agent_id=agent_id, thread_id=thread_id)
        update = {
            "schema_version": RECORD_SCHEMA_VERSION,
            "memory_id": memory_id,
            "commit_id": pending_id,
            "trust_status": "candidate",
            "confidence": max(0.0, min(float(evidence_quality), 1.0)),
            "state_digest": state_digest,
            "checkpoint_digest": checkpoint_digest,
            "graph_root_digest": graph_root_digest,
            "gate_receipt_digest": gate_receipt_digest,
            "runtime_state_digest": runtime_candidate_digest,
            "runtime_state_digest_scheme": RUNTIME_STATE_DIGEST_SCHEME,
            "prediction_receipt": prediction_receipt,
            "prediction_novelty": prediction_novelty,
            "prediction_resolved_count": prediction_resolved_count,
            "prediction_novelty_gap": bool(prediction_novelty_gap),
            "promotion_eligible": bool(retention_gate.get("promotion_eligible")),
            "candidate_training_eligible": bool(learning_gate.get("candidate_training_eligible")),
        }
        ledger_entry = {
            "schema_version": SCHEMA_VERSION,
            "commit_id": pending_id,
            "operation": "memory.step",
            "namespace": namespace,
            "parent_state_digest": parent_digest,
            "new_state_digest": state_digest,
            "memory_id": memory_id,
            "gate_receipt_digest": gate_receipt_digest,
            "runtime_state_digest": runtime_candidate_digest,
            "precommit_witness_id": authority_context.get("precommit_witness_id"),
            "authority_commit": lease_commit,
        }
        return {
            "schema_version": SCHEMA_VERSION,
            "namespace": namespace,
            "memory_update": update,
            "activation_vector": new_state,
            "gates": gate_receipts,
            "snapshot": snapshot,
            "ledger_entry": ledger_entry,
        }

    def snapshot(self, *, include_records: bool = False, user_id: str | None = None, agent_id: str | None = None, thread_id: str | None = None, **_: Any) -> dict[str, Any]:
        namespace = self.namespace_id(user_id, agent_id, thread_id)
        row = self.store.load_state(namespace) or self._unity_state_payload(namespace)
        snapshot_step_ordinal = ordinal_from_codec_count(int(row.get("step_count") or 0))
        snapshot_step_numeral = decompose_mod_count(snapshot_step_ordinal, DUO_WITNESS_MODULUS)
        out = {
            "schema_version": SCHEMA_VERSION,
            "namespace": namespace,
            "state_dim": int(row.get("state_dim") or self.state_dim),
            "state_digest": str(row.get("state_digest") or ""),
            "checkpoint_digest": str(row.get("checkpoint_digest") or ""),
            "graph_root_digest": str(row.get("graph_root_digest") or ""),
            "step_count": snapshot_step_ordinal,
            "step_ordinal": snapshot_step_ordinal,
            "step_label": snapshot_step_numeral["numeral"],
            "step_numeral_profile": DUO_MATH_PROFILE,
            "step_numeral_modulus": DUO_WITNESS_MODULUS,
            "step_numeral": snapshot_step_numeral,
            "memory_model": "variable_records",
            "authority": "witness-gated-neural",
            "recurrent_backend": dict(self.core.backend_profile),
            "recurrent_backend_authority": dict(self.core.authority_profile),
        }
        if include_records:
            out["records"] = self.store.records(namespace=namespace, limit=64)
        return out

    def inspect_records(self, *, trust_status: str | None = None, limit: int = 128, user_id: str | None = None, agent_id: str | None = None, thread_id: str | None = None) -> list[dict[str, Any]]:
        return self.store.records(namespace=self.namespace_id(user_id, agent_id, thread_id), trust_status=trust_status, limit=limit)

    def lookup_coordination_admission(self, *, admission_id: str) -> dict[str, Any]:
        """Read committed memory by exact bridge identity; absence is not a retry authorization."""
        if not isinstance(admission_id, str) or re.fullmatch(r"coordination:shake256-512:[0-9a-f]{128}", admission_id) is None:
            raise ValueError("invalid coordination admission identity")
        namespace = self.namespace_id("system", "coordination-bridge", "xavi-wg")
        row = self.store.coordination_admission_readback(namespace=namespace, admission_id=admission_id)
        if row is not None:
            provenance = row.get("provenance")
            if row.get("namespace") != namespace or not isinstance(provenance, dict) or provenance.get("admission_id") != admission_id:
                raise RuntimeError("coordination admission identity mismatch")
        return {"schema": "xavi-memory/coordination-admission-lookup/v1", "namespace": namespace,
                "admission_id": admission_id, "status": "Found" if row is not None else "AbsentAtRead",
                "record": row, "retry_authority": False}

    def retrieve(self, *, query: str, limit: int = 12, user_id: str | None = None, agent_id: str | None = None, thread_id: str | None = None, **_: Any) -> dict[str, Any]:
        namespace = self.namespace_id(user_id, agent_id, thread_id)
        # Retrieval is a read-only content-index operation. Recurrent state is not
        # loaded or mutated here; answer-time recall must not switch WG-RNN state.
        limit = max(1, min(int(limit), 100))
        candidate_limit = min(40, max(16, limit * 8))

        candidate_hits: list[dict[str, Any]] = []
        public_vector_hits: list[dict[str, Any]] = []
        for vector_version, query_vec in (
            (_RETRIEVAL_VECTOR_VERSION, _retrieval_vector(query, self.state_dim)),
            (_LEGACY_RETRIEVAL_VECTOR_VERSION, _legacy_retrieval_vector_v1(query, self.state_dim)),
        ):
            try:
                hits = self.vector_store.search(
                    vector=query_vec,
                    limit=candidate_limit,
                    namespace=namespace,
                    retrieval_vector_version=vector_version,
                )
            except Exception:
                continue
            for hit in hits:
                if not isinstance(hit, dict):
                    continue
                payload = hit.get("payload") if isinstance(hit.get("payload"), dict) else {}
                if str(payload.get("retrieval_vector_version") or "") != vector_version:
                    continue
                private_item = dict(hit)
                private_payload = dict(payload)
                private_item["_retrieval_text"] = str(private_payload.get("retrieval_text") or "")
                private_item["retrieval_vector_version"] = vector_version
                candidate_hits.append(private_item)

                public_item = dict(hit)
                public_payload = dict(payload)
                public_payload.pop("retrieval_text", None)
                public_item["payload"] = public_payload
                public_item["retrieval_vector_version"] = vector_version
                public_vector_hits.append(public_item)

        candidate_hits.sort(key=lambda item: float(item.get("score") or 0.0), reverse=True)
        public_vector_hits.sort(key=lambda item: float(item.get("score") or 0.0), reverse=True)

        def hydrate(memory_ids: Iterable[int]) -> dict[int, dict[str, Any]]:
            ids = list(dict.fromkeys(int(memory_id) for memory_id in memory_ids))
            if not ids:
                return {}
            if hasattr(self.store, "records_by_ids"):
                return self.store.records_by_ids(memory_ids=ids)
            rows: dict[int, dict[str, Any]] = {}
            for memory_id in ids:
                try:
                    rows[memory_id] = self.store.record(memory_id=memory_id)
                except (KeyError, TypeError, ValueError):
                    continue
            return rows

        missing_text_ids: list[int] = []
        for hit in candidate_hits:
            if hit.get("_retrieval_text"):
                continue
            try:
                missing_text_ids.append(int(hit.get("id")))
            except (TypeError, ValueError):
                continue
        fallback_hydrated = hydrate(missing_text_ids)

        ranked: list[dict[str, Any]] = []
        seen_ids: set[int] = set()
        for hit in candidate_hits:
            hit_payload = hit.get("payload") if isinstance(hit.get("payload"), dict) else {}
            vector_version = str(hit_payload.get("retrieval_vector_version") or "")
            if vector_version not in {_RETRIEVAL_VECTOR_VERSION, _LEGACY_RETRIEVAL_VECTOR_VERSION}:
                continue
            try:
                memory_id = int(hit.get("id"))
            except (TypeError, ValueError):
                continue
            if memory_id in seen_ids:
                continue
            retrieval_text = str(hit.get("_retrieval_text") or "")
            if not retrieval_text:
                record = fallback_hydrated.get(memory_id)
                if not isinstance(record, dict) or str(record.get("namespace") or "") != namespace:
                    continue
                retrieval_text = _record_retrieval_text(record, max_chars=_RETRIEVAL_TEXT_PAYLOAD_MAX)
            lexical = _retrieval_lexical_score(query, retrieval_text)
            if not _retrieval_has_minimum_evidence(query, lexical):
                continue
            try:
                vector_score = max(-1.0, min(float(hit.get("score") or 0.0), 1.0))
            except (TypeError, ValueError):
                vector_score = 0.0
            lexical_score = float(lexical.get("lexical_score") or 0.0)
            effective_score = min(1.0, 0.20 * max(0.0, vector_score) + 0.80 * lexical_score)
            ranked.append({
                "memory_id": memory_id,
                "score": effective_score,
                "effective_score": effective_score,
                "vector_score": vector_score,
                "retrieval_vector_version": vector_version,
                "retrieval_source": "vector",
                "retrieval_strategy": "hybrid-vector-lexical",
                **lexical,
            })
            seen_ids.add(memory_id)

        ranked.sort(
            key=lambda item: (
                float(item.get("effective_score") or 0.0),
                float(item.get("phrase_match") or 0.0),
                float(item.get("bigram_coverage") or 0.0),
                float(item.get("token_coverage") or 0.0),
                float(item.get("vector_score") or 0.0),
            ),
            reverse=True,
        )
        winners = ranked[:limit]
        winner_hydrated = dict(fallback_hydrated)
        missing_winner_ids = [int(item["memory_id"]) for item in winners if int(item["memory_id"]) not in winner_hydrated]
        winner_hydrated.update(hydrate(missing_winner_ids))

        results: list[dict[str, Any]] = []
        for ranked_item in winners:
            memory_id = int(ranked_item["memory_id"])
            record = winner_hydrated.get(memory_id)
            if not isinstance(record, dict) or str(record.get("namespace") or "") != namespace:
                continue
            item = dict(record)
            item.pop("vector", None)
            item.update(ranked_item)
            results.append(item)

        # Recent rows remain diagnostic only and are never used to fill relevance results.
        recent_records = []
        try:
            recent_records = self.store.records(namespace=namespace, limit=limit)
            recent_records = [dict(record) for record in recent_records if isinstance(record, dict)]
            for record in recent_records:
                record.pop("vector", None)
        except Exception:
            recent_records = []

        return {
            "schema_version": "xavi-memory-retrieval/v2",
            "namespace": namespace,
            "query": query,
            "results": results,
            "vector_hits": public_vector_hits,
            "recent_records": recent_records,
        }

    @_serialized
    def _set_trust(self, *, memory_id: int, trust_status: str, reason: str = "") -> dict[str, Any]:
        allowed = {"promoted", "rejected", "quarantined"}
        if trust_status not in allowed:
            raise ValueError(f"unsupported trust status: {trust_status}")
        if self._authority_context_provider is None or self._authority_commit_callback is None:
            raise RuntimeError("Xavi Memory authority callbacks are required before mutation")

        existing = self.store.record(memory_id=int(memory_id))
        namespace = str(existing["namespace"])
        current = self._load_namespace(namespace)
        previous_status = str(existing.get("trust_status") or "candidate")
        if previous_status == trust_status:
            return {
                "schema_version": RECORD_SCHEMA_VERSION,
                "memory": existing,
                "reason": str(reason),
                "idempotent": True,
            }

        operation = {
            "promoted": "memory.promote",
            "rejected": "memory.reject",
            "quarantined": "memory.quarantine",
        }[trust_status]
        parent_digest = str(current["state_digest"])
        details = {
            "schema_version": SCHEMA_VERSION,
            "namespace": namespace,
            "memory_id": int(memory_id),
            "previous_trust_status": previous_status,
            "trust_status": trust_status,
            "reason": str(reason),
        }
        authority_context = self._authority_context_provider(
            operation=operation,
            namespace=namespace,
            parent_state_digest=parent_digest,
            details=details,
        )
        state_vector = [float(v) for v in current.get("state_vector") or [0.0] * self.state_dim]
        runtime_state = self.core.get_runtime_state()
        runtime_state_digest = shake_ref(runtime_state)
        runtime_vector = np.asarray(runtime_state.get("h") or [], dtype=np.float64)
        if runtime_vector.shape != (self.state_dim,) or not np.allclose(runtime_vector, np.asarray(state_vector), rtol=0.0, atol=1e-12):
            raise RuntimeError("trust transition recurrent runtime state does not match authoritative state")
        checkpoint_digest = self._checkpoint_digest()
        graph_root_digest = str(current.get("graph_root_digest") or "")
        codec_observation_count = int(current.get("step_count") or 0)
        step_ordinal = ordinal_from_codec_count(codec_observation_count)
        step_numeral = decompose_mod_count(step_ordinal, DUO_WITNESS_MODULUS)
        state_payload = {
            "schema_version": SCHEMA_VERSION,
            "namespace": namespace,
            "state_dim": self.state_dim,
            "state_vector": state_vector,
            "checkpoint_digest": checkpoint_digest,
            "graph_root_digest": graph_root_digest,
            "step_count": codec_observation_count,
            "step_ordinal": step_ordinal,
            "step_label": step_numeral["numeral"],
            "step_numeral_profile": DUO_MATH_PROFILE,
            "step_numeral_modulus": DUO_WITNESS_MODULUS,
            "step_numeral": step_numeral,
            "parent_state_digest": parent_digest,
            "operation": operation,
            "memory_id": int(memory_id),
            "trust_status": trust_status,
            "reason": str(reason),
            "runtime_state_digest": runtime_state_digest,
            "precommit_witness_id": authority_context.get("precommit_witness_id"),
        }
        state_digest = shake_ref(state_payload)
        state_payload["state_digest"] = state_digest
        receipt_path = self._write_state_receipt(state_payload)
        pending_id = self.store.create_pending_commit(
            namespace=namespace,
            schema_version=SCHEMA_VERSION,
            operation=operation,
            parent_state_digest=parent_digest,
            new_state_digest=state_digest,
            checkpoint_digest=checkpoint_digest,
            graph_root_digest=graph_root_digest,
            authority_context=authority_context,
            payload={"details": details, "state_receipt": receipt_path},
        )
        try:
            lease_commit = self._authority_commit_callback(
                authority_context=authority_context,
                new_state_digest=state_digest,
                state_path=receipt_path,
            )
            prepared_v2 = (isinstance(lease_commit, dict)
                           and lease_commit.get("schema_version") ==
                           "xavi-memory-container-prepared-commit/v2")
            if prepared_v2:
                self.store.bind_prepared_witness(commit_id=pending_id, receipt=lease_commit)
            row = self.store.finalize_trust_commit(
                commit_id=pending_id,
                memory_id=int(memory_id),
                namespace=namespace,
                trust_status=trust_status,
                schema_version=SCHEMA_VERSION,
                state_dim=self.state_dim,
                state_vector=state_vector,
                state_digest=state_digest,
                checkpoint_digest=checkpoint_digest,
                graph_root_digest=graph_root_digest,
                step_count=codec_observation_count,
            )
            if prepared_v2:
                terminal = self.store.terminal_witness_readback(
                    commit_id=pending_id, namespace=namespace,
                    new_state_digest=state_digest, receipt=lease_commit)
                lease_commit = {"prepared_witness": lease_commit, "terminal_readback": terminal}
        except Exception as exc:
            self.store.mark_failed(pending_id, f"{type(exc).__name__}:{exc}")
            self._load_namespace(namespace)
            raise

        if self.core.runtime_state_digest() != runtime_state_digest:
            raise RuntimeError("trust-only transition mutated recurrent runtime state")
        try:
            self.vector_store.upsert(
                memory_id=int(memory_id),
                vector=_retrieval_vector(_record_retrieval_text(row), self.state_dim),
                payload={
                    "namespace": namespace,
                    "modality": str(row.get("modality") or "unknown"),
                    "trust_status": trust_status,
                    "state_digest": state_digest,
                    "retrieval_vector_version": _RETRIEVAL_VECTOR_VERSION,
                    "retrieval_text": _record_retrieval_text(row, max_chars=_RETRIEVAL_TEXT_PAYLOAD_MAX),
                },
            )
        except Exception:
            pass
        return {
            "schema_version": RECORD_SCHEMA_VERSION,
            "memory": row,
            "reason": str(reason),
            "state_digest": state_digest,
            "commit_id": pending_id,
            "authority_commit": lease_commit,
            "runtime_state_digest": runtime_state_digest,
            "idempotent": False,
        }

    def promote(self, *, memory_id: int, reason: str = "manual_promote", **_: Any) -> dict[str, Any]:
        result = self._set_trust(memory_id=memory_id, trust_status="promoted", reason=reason)
        result["ledger_entry"] = {"event": "memory.promote", "memory_id": int(memory_id), "reason": reason}
        return result

    def reject(self, *, memory_id: int, reason: str = "manual_reject", **_: Any) -> dict[str, Any]:
        result = self._set_trust(memory_id=memory_id, trust_status="rejected", reason=reason)
        result["ledger_entry"] = {"event": "memory.reject", "memory_id": int(memory_id), "reason": reason}
        return result

    def quarantine(self, *, memory_id: int, reason: str = "manual_quarantine", **_: Any) -> dict[str, Any]:
        result = self._set_trust(memory_id=memory_id, trust_status="quarantined", reason=reason)
        result["ledger_entry"] = {"event": "memory.quarantine", "memory_id": int(memory_id), "reason": reason}
        return result

    def ledger_tail(self, *, limit: int = 50, user_id: str | None = None, agent_id: str | None = None, thread_id: str | None = None, **_: Any) -> list[dict[str, Any]]:
        return self.store.commit_tail(namespace=self.namespace_id(user_id, agent_id, thread_id), limit=limit)

    def verify_replay(self, *, user_id: str | None = None, agent_id: str | None = None, thread_id: str | None = None, **_: Any) -> dict[str, Any]:
        namespace = self.namespace_id(user_id, agent_id, thread_id)
        commits = list(reversed(self.store.commit_tail(namespace=namespace, limit=500)))
        expected = None
        failures: list[dict[str, Any]] = []
        committed = [row for row in commits if row.get("status") == "committed"]
        receipts_root = (self.data_dir / "state-receipts").resolve()
        receipts_verified = 0
        runtime_records_verified = 0

        def fail(row: dict[str, Any] | None, reason: str, **details: Any) -> None:
            item: dict[str, Any] = {"reason": reason}
            if row is not None and row.get("commit_id") is not None:
                item["commit_id"] = row.get("commit_id")
            item.update(details)
            failures.append(item)

        for row in committed:
            parent_digest = str(row.get("parent_state_digest") or "")
            new_digest = str(row.get("new_state_digest") or "")
            if expected is not None and parent_digest != expected:
                fail(row, "parent_digest_mismatch", expected=expected, actual=parent_digest)
            expected = new_digest

            payload = row.get("payload") if isinstance(row.get("payload"), dict) else {}
            receipt_ref = str(payload.get("state_receipt") or "")
            receipt: dict[str, Any] | None = None
            if not receipt_ref:
                fail(row, "state_receipt_missing")
            else:
                try:
                    receipt_path = Path(receipt_ref).resolve()
                    if receipt_path.parent != receipts_root:
                        fail(row, "state_receipt_path_outside_authority")
                    elif not receipt_path.is_file():
                        fail(row, "state_receipt_missing_file")
                    else:
                        loaded = json.loads(receipt_path.read_text(encoding="utf-8"))
                        if not isinstance(loaded, dict):
                            fail(row, "state_receipt_invalid")
                        else:
                            receipt = loaded
                            receipt_digest = str(receipt.get("state_digest") or "")
                            if receipt_digest != new_digest:
                                fail(row, "state_receipt_new_state_digest_mismatch")
                            unsigned_receipt = dict(receipt)
                            unsigned_receipt.pop("state_digest", None)
                            recomputed = shake_ref(unsigned_receipt)
                            if recomputed != receipt_digest:
                                fail(row, "state_receipt_digest_mismatch")
                            if (
                                receipt_digest == new_digest
                                and recomputed == receipt_digest
                            ):
                                receipts_verified += 1
                except Exception as exc:
                    fail(row, "state_receipt_unreadable", error_type=type(exc).__name__)

            if str(row.get("operation") or "") != "memory.step":
                continue

            memory_id = row.get("memory_id")
            if memory_id is None:
                fail(row, "memory_record_missing_id")
                continue
            try:
                record = self.store.record(memory_id=int(memory_id))
            except Exception as exc:
                fail(row, "memory_record_missing", memory_id=memory_id, error_type=type(exc).__name__)
                continue

            if str(record.get("namespace") or "") != namespace:
                fail(row, "memory_record_namespace_mismatch", memory_id=memory_id)
            if str(record.get("state_digest") or "") != new_digest:
                fail(row, "memory_record_state_digest_mismatch", memory_id=memory_id)

            content = record.get("content") if isinstance(record.get("content"), dict) else {}
            runtime_state = content.get("runtime_state") if isinstance(content.get("runtime_state"), dict) else None
            runtime_digest = str(content.get("runtime_state_digest") or "")
            if runtime_state is None:
                fail(row, "runtime_state_missing", memory_id=memory_id)
                continue
            if not runtime_digest:
                fail(row, "runtime_state_digest_missing", memory_id=memory_id)
                continue

            runtime_state = _storage_stable_json(runtime_state)
            actual_runtime_digest = shake_ref(runtime_state)
            runtime_ok = True
            digest_scheme = str(content.get("runtime_state_digest_scheme") or "")
            if actual_runtime_digest != runtime_digest:
                legacy_ok = (
                    not digest_scheme
                    and self._runtime_migration_receipt_valid(
                        record=record,
                        legacy_digest=runtime_digest,
                        storage_digest=actual_runtime_digest,
                    )
                )
                if not legacy_ok:
                    fail(row, "runtime_state_digest_mismatch", memory_id=memory_id)
                    runtime_ok = False
            elif digest_scheme and digest_scheme != RUNTIME_STATE_DIGEST_SCHEME:
                fail(row, "runtime_state_digest_scheme_unsupported", memory_id=memory_id, scheme=digest_scheme)
                runtime_ok = False

            details = payload.get("details") if isinstance(payload.get("details"), dict) else {}
            commit_runtime_digest = str(details.get("runtime_candidate_digest") or "")
            if commit_runtime_digest != runtime_digest:
                fail(row, "runtime_commit_digest_mismatch", memory_id=memory_id)
                runtime_ok = False

            if receipt is None:
                runtime_ok = False
            else:
                receipt_runtime_digest = str(receipt.get("runtime_candidate_digest") or "")
                if receipt_runtime_digest != runtime_digest:
                    fail(row, "runtime_receipt_digest_mismatch", memory_id=memory_id)
                    runtime_ok = False

            runtime_vector = np.asarray(runtime_state.get("h") or [], dtype=np.float64)
            record_vector = np.asarray(record.get("vector") or [], dtype=np.float64)
            if runtime_vector.shape != (self.state_dim,):
                fail(row, "runtime_vector_shape_mismatch", memory_id=memory_id)
                runtime_ok = False
            elif record_vector.shape != (self.state_dim,) or not np.allclose(
                runtime_vector,
                record_vector,
                rtol=0.0,
                atol=1e-12,
            ):
                fail(row, "runtime_record_vector_mismatch", memory_id=memory_id)
                runtime_ok = False

            if receipt is not None:
                receipt_vector = np.asarray(receipt.get("state_vector") or [], dtype=np.float64)
                if runtime_vector.shape != receipt_vector.shape or not np.allclose(
                    runtime_vector,
                    receipt_vector,
                    rtol=0.0,
                    atol=1e-12,
                ):
                    fail(row, "runtime_receipt_vector_mismatch", memory_id=memory_id)
                    runtime_ok = False
                if int(runtime_state.get("observation_steps") or 0) != int(receipt.get("step_count") or 0):
                    fail(row, "runtime_step_count_mismatch", memory_id=memory_id)
                    runtime_ok = False

            if runtime_ok:
                runtime_records_verified += 1

        state = self.store.load_state(namespace)
        if state and expected and str(state.get("state_digest") or "") != expected:
            fail(None, "head_digest_mismatch", expected=expected, actual=state.get("state_digest"))

        latest_records = self.store.records(namespace=namespace, limit=1)
        if state and latest_records:
            latest = latest_records[0]
            content = latest.get("content") if isinstance(latest.get("content"), dict) else {}
            runtime_state = content.get("runtime_state") if isinstance(content.get("runtime_state"), dict) else None
            if runtime_state is None:
                fail(None, "head_runtime_state_missing")
            else:
                runtime_vector = np.asarray(runtime_state.get("h") or [], dtype=np.float64)
                state_vector = np.asarray(state.get("state_vector") or [], dtype=np.float64)
                if (
                    runtime_vector.shape != (self.state_dim,)
                    or state_vector.shape != (self.state_dim,)
                    or not np.allclose(runtime_vector, state_vector, rtol=0.0, atol=1e-12)
                ):
                    fail(None, "head_runtime_vector_mismatch")
                if int(runtime_state.get("observation_steps") or 0) != int(state.get("step_count") or 0):
                    fail(None, "head_runtime_step_count_mismatch")
                stored_runtime_digest = str(content.get("runtime_state_digest") or "")
                if not stored_runtime_digest or shake_ref(runtime_state) != stored_runtime_digest:
                    fail(None, "head_runtime_digest_mismatch")

        return {
            "schema_version": "xavi-memory-replay/v2",
            "namespace": namespace,
            "verified": not failures,
            "committed": len(committed),
            "receipts_verified": receipts_verified,
            "runtime_records_verified": runtime_records_verified,
            "hidden_runtime_verified": not any(
                str(item.get("reason") or "").startswith(("runtime_", "head_runtime_"))
                for item in failures
            ),
            "failures": failures,
        }

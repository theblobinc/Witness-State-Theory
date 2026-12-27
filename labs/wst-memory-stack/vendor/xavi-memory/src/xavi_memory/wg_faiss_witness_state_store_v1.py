# SPDX-License-Identifier: MIT
"""Immutable WG-FAISS witness-state candidate artifacts.

This publishes compressed witness-state records into the existing content-addressed
store. It does not mutate a live FAISS index or grant custody, truth, memory,
training, learning, execution, or production authority. Signed snapshot
construction remains the existing independent WG-FAISS workflow.
"""
from __future__ import annotations

import hashlib
import json
import re
from pathlib import Path
from typing import Any, Mapping

from .crypto_primitives import contract_canonical_bytes, framed_shake256_digest
from .wg_faiss_content_store_v1 import MAX_RECORD, _private_dir, _publish, _read
from .wg_faiss_v1 import _canon, commitment, ref_ok

SCHEMA = "xavi.wg.witness-state-record/v1"
ARTIFACT_SCHEMA = "xavi-memory/wg-faiss-witness-state-artifact/v1"
MAX_STATE_BYTES = 32 * 1024 * 1024
MAX_PAYLOAD_BYTES = MAX_STATE_BYTES + 8192
MAX_CHUNK_BYTES = 1_500_000
MAX_CHUNKS = 64
_SHA256 = re.compile(r"sha256:[0-9a-f]{64}\Z")
_SHAKE = re.compile(r"shake256-512:[0-9a-f]{128}\Z")
_META_KEYS = (
    "schema", "stream_id", "sequence", "kind", "parent_ref",
    "parent_record_ref", "base_ref", "state_ref", "chain_depth",
    "raw_bytes", "payload_raw_bytes", "payload_encoding",
    "payload_bytes", "payload_sha256", "dictionary_sha256",
)
_RECORD_KEYS = set(_META_KEYS) | {"record_ref", "payload"}
_METADATA_KEYS = {
    "schema", "index_id", "stream_id", "sequence", "state_ref",
    "record_ref", "parent_ref", "parent_record_ref", "kind",
    "chain_depth", "raw_bytes", "payload_bytes",
}


def _state_ref(state: Mapping[str, Any]) -> str:
    raw = contract_canonical_bytes(state)
    if not 1 <= len(raw) <= MAX_STATE_BYTES:
        raise ValueError("state_size")
    return "shake256-512:" + framed_shake256_digest("XAVI/WG-STATE/v1", [raw]).hex()


def _record_ref(record: Mapping[str, Any]) -> str:
    meta = {key: record[key] for key in _META_KEYS}
    payload = record["payload"]
    return "sha256:" + hashlib.sha256(
        b"XAVI/WG/STATE-RECORD/v1\x00" + contract_canonical_bytes(meta) + payload
    ).hexdigest()


def _validate_record(record: Mapping[str, Any], state: Mapping[str, Any]) -> None:
    if type(record) is not dict or set(record) != _RECORD_KEYS:
        raise ValueError("record_fields")
    if record["schema"] != SCHEMA or not isinstance(record["stream_id"], str):
        raise ValueError("record_schema")
    if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._:-]{0,127}", record["stream_id"]):
        raise ValueError("stream_id")
    if type(record["sequence"]) is not int or record["sequence"] < 0:
        raise ValueError("sequence")
    if record["kind"] not in ("checkpoint", "delta"):
        raise ValueError("record_kind")
    if type(record["chain_depth"]) is not int or record["chain_depth"] < 0:
        raise ValueError("chain_depth")
    if type(record["payload"]) is not bytes or len(record["payload"]) != record["payload_bytes"]:
        raise ValueError("payload_length")
    if not 1 <= len(record["payload"]) <= MAX_PAYLOAD_BYTES:
        raise ValueError("payload_budget")
    if hashlib.sha256(record["payload"]).hexdigest() != record["payload_sha256"]:
        raise ValueError("payload_hash")
    if record["payload_encoding"] not in ("raw", "xavi-wsc/v1"):
        raise ValueError("payload_encoding")
    if not 1 <= record["raw_bytes"] <= MAX_STATE_BYTES:
        raise ValueError("raw_state_size")
    if not 1 <= record["payload_raw_bytes"] <= MAX_STATE_BYTES:
        raise ValueError("payload_raw_size")
    if record["state_ref"] != _state_ref(state):
        raise ValueError("state_commitment")
    if not _SHAKE.fullmatch(record["state_ref"]):
        raise ValueError("state_ref")
    if record["record_ref"] != _record_ref(record) or not _SHA256.fullmatch(record["record_ref"]):
        raise ValueError("record_commitment")
    if record["sequence"] == 0:
        if record["parent_ref"] is not None or record["parent_record_ref"] is not None:
            raise ValueError("initial_parent")
    elif not _SHAKE.fullmatch(record["parent_ref"] or "") or not _SHA256.fullmatch(record["parent_record_ref"] or ""):
        raise ValueError("record_parent")
    if record["kind"] == "checkpoint":
        if record["base_ref"] is not None or record["chain_depth"] != 0 or record["dictionary_sha256"] is not None:
            raise ValueError("checkpoint_fields")
    else:
        if record["sequence"] == 0 or record["base_ref"] != record["parent_ref"] or record["chain_depth"] < 1:
            raise ValueError("delta_fields")
    if record["dictionary_sha256"] is not None:
        raise ValueError("dictionary_hash")


class WitnessStateArtifactStore:
    """Content-addressed, immutable witness-state record storage under a WG-FAISS scope."""

    def __init__(self, content_store: Any) -> None:
        if not hasattr(content_store, "path") or not hasattr(content_store, "scope_ref"):
            raise ValueError("wg_faiss_content_store_required")
        self.content_store = content_store
        self.scope_ref = content_store.scope_ref
        root = Path(content_store.path)
        _private_dir(root)
        self.path = root / "witness-state-artifacts"
        self.chunks = self.path / "chunks"
        self.manifests = self.path / "manifests"
        for directory in (self.path, self.chunks, self.manifests):
            directory.mkdir(mode=0o700, exist_ok=True)
            _private_dir(directory)

    def publish_candidate(
        self, metadata: Mapping[str, Any], state: Mapping[str, Any], record: Mapping[str, Any]
    ) -> str:
        if type(metadata) is not dict or set(metadata) != _METADATA_KEYS:
            raise ValueError("candidate_metadata_fields")
        _validate_record(record, state)
        for key in (
            "schema", "stream_id", "sequence", "state_ref", "record_ref",
            "parent_ref", "parent_record_ref", "kind", "chain_depth",
            "raw_bytes", "payload_bytes",
        ):
            if metadata[key] != record[key]:
                raise ValueError("candidate_record_mismatch")
        expected_index_id = hashlib.sha256(
            f"{record['stream_id']}\x00{record['sequence']}\x00{record['state_ref']}".encode("utf-8")
        ).hexdigest()
        if metadata["index_id"] != expected_index_id:
            raise ValueError("candidate_index_id")

        payload = record["payload"]
        chunk_refs = []
        for offset in range(0, len(payload), MAX_CHUNK_BYTES):
            chunk = payload[offset:offset + MAX_CHUNK_BYTES]
            chunk_ref = commitment("WITNESS-STATE-CHUNK", chunk)
            _publish(self.chunks / (chunk_ref.split(":")[1] + ".bin"), chunk)
            chunk_refs.append(chunk_ref)
        if not 1 <= len(chunk_refs) <= MAX_CHUNKS:
            raise ValueError("candidate_chunk_budget")

        manifest = {
            "schema": ARTIFACT_SCHEMA,
            "record_schema": record["schema"],
            "scope_ref": self.scope_ref,
            "index_id": metadata["index_id"],
            **{key: record[key] for key in _META_KEYS if key != "schema"},
            "record_ref": record["record_ref"],
            "chunk_refs": chunk_refs,
            "candidate_only": True,
            "source_custody_verified": False,
            "semantic_truth_verified": False,
            "memory_authority": False,
            "training_admission": False,
            "learning_authority": False,
            "execution_authority": False,
            "production_authority": False,
        }
        raw = _canon(manifest)
        artifact_ref = commitment("WITNESS-STATE-ARTIFACT", raw)
        _publish(self.manifests / (artifact_ref.split(":")[1] + ".json"), raw)
        return artifact_ref

    def fetch_record(self, artifact_ref: str) -> tuple[dict[str, Any], dict[str, Any]]:
        if not ref_ok(artifact_ref):
            raise ValueError("artifact_ref")
        raw = _read(self.manifests / (artifact_ref.split(":")[1] + ".json"))
        manifest = json.loads(raw)
        if _canon(manifest) != raw or commitment("WITNESS-STATE-ARTIFACT", raw) != artifact_ref:
            raise ValueError("artifact_manifest_integrity")
        if manifest.get("schema") != ARTIFACT_SCHEMA or manifest.get("scope_ref") != self.scope_ref:
            raise ValueError("artifact_scope")
        if manifest.get("candidate_only") is not True or any(
            manifest.get(key) is not False for key in (
                "source_custody_verified", "semantic_truth_verified", "memory_authority",
                "training_admission", "learning_authority", "execution_authority",
                "production_authority",
            )
        ):
            raise ValueError("candidate_authority_boundary")
        refs = manifest.get("chunk_refs")
        if type(refs) is not list or not 1 <= len(refs) <= MAX_CHUNKS or not all(ref_ok(x) for x in refs):
            raise ValueError("artifact_chunks")
        parts = []
        for ref in refs:
            chunk = _read(self.chunks / (ref.split(":")[1] + ".bin"))
            if commitment("WITNESS-STATE-CHUNK", chunk) != ref:
                raise ValueError("artifact_chunk_integrity")
            parts.append(chunk)
        payload = b"".join(parts)
        if len(payload) != manifest["payload_bytes"] or hashlib.sha256(payload).hexdigest() != manifest["payload_sha256"]:
            raise ValueError("artifact_payload_integrity")
        record = {"schema": manifest["record_schema"]}
        record.update({key: manifest[key] for key in _META_KEYS if key != "schema"})
        record["record_ref"] = manifest["record_ref"]
        record["payload"] = payload
        meta = {key: record[key] for key in _META_KEYS}
        expected_record_ref = "sha256:" + hashlib.sha256(
            b"XAVI/WG/STATE-RECORD/v1\x00" + contract_canonical_bytes(meta) + payload
        ).hexdigest()
        if expected_record_ref != record["record_ref"]:
            raise ValueError("artifact_record_commitment")
        return manifest, record

    def list_candidates(self) -> list[str]:
        refs = []
        for path in sorted(self.manifests.glob("*.json")):
            ref = "shake256-512:" + path.stem
            self.fetch_record(ref)
            refs.append(ref)
        return refs


class WGFaissWitnessStatePublisher:
    """Adapter for WitnessStateStore.flush_index; publishes candidates, not live index mutations."""

    def __init__(self, artifact_store: WitnessStateArtifactStore) -> None:
        self.artifact_store = artifact_store

    def publish_witness_state_candidate(
        self, metadata: Mapping[str, Any], state: Mapping[str, Any], record: Mapping[str, Any]
    ) -> str:
        return self.artifact_store.publish_candidate(metadata, state, record)

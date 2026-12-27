from __future__ import annotations

from pathlib import Path

import pytest

from xavi_memory.corpus import TrainingCorpus
from xavi_memory.meta_objects import stable_digest


class FakeCell:
    def __init__(self) -> None:
        self.calls: list[tuple[dict, dict]] = []

    def ingest(self, payload: dict, **namespace: object) -> dict:
        self.calls.append((payload, dict(namespace)))
        base = payload["base_object"]
        base_object_id = stable_digest(
            {
                "source_ref": base["source_ref"],
                "source_digest": base["source_digest"],
                "modality": base["modality"],
            }
        )
        memory_id = len(self.calls)
        return {
            "base_object": {"base_object_id": base_object_id},
            "learning_gate_receipt": {
                "candidate_training_eligible": False,
                "authority": "external-learning-gate-required",
            },
            "memory": {
                "memory_update": {
                    "memory_id": memory_id,
                    "state_digest": f"state:{memory_id}",
                }
            },
        }


def _corpus(tmp_path: Path, *, max_hash_bytes: int = 1024, external: tuple[Path, ...] = ()) -> tuple[TrainingCorpus, FakeCell, Path]:
    root = tmp_path / "training"
    root.mkdir()
    cell = FakeCell()
    corpus = TrainingCorpus(
        root=root,
        state_path=tmp_path / "corpus.sqlite3",
        cell=cell,
        canonical_root="/mnt/store/xavi-storage/wg-rnn/training",
        allowed_external_roots=external,
        max_hash_bytes=max_hash_bytes,
        run_observers=False,
        observer_limit=2,
    )
    return corpus, cell, root


def test_scan_is_bounded_resumable_and_classifies_modalities(tmp_path: Path):
    corpus, _, root = _corpus(tmp_path)
    (root / "a.txt").write_text("alpha", encoding="utf-8")
    (root / "b.mp3").write_bytes(b"not-real-audio")
    (root / "c.pdf").write_bytes(b"%PDF-test")

    first = corpus.scan(max_files=2)
    assert first["ok"] is True
    assert first["scanned"] == 2
    assert first["cursor"]
    assert len(corpus.sources(limit=10)) == 2

    second = corpus.scan(max_files=2)
    assert second["scanned"] == 1
    rows = corpus.sources(limit=10)
    assert len(rows) == 3
    modalities = {Path(row["relative_path"]).name: row["modality"] for row in rows}
    assert modalities == {"a.txt": "text", "b.mp3": "audio", "c.pdf": "document"}

    wrapped = corpus.scan(max_files=2)
    assert wrapped["wrapped"] is True
    assert wrapped["scanned"] == 0


def test_process_stream_hashes_small_files_and_deduplicates_content(tmp_path: Path):
    corpus, cell, root = _corpus(tmp_path, max_hash_bytes=1024)
    (root / "a.txt").write_text("same content", encoding="utf-8")
    (root / "b.txt").write_text("same content", encoding="utf-8")
    corpus.scan(max_files=10)

    result = corpus.process(limit=2)
    assert result["processed"] == 2
    statuses = [item["status"] for item in result["results"]]
    assert statuses == ["ingested", "duplicate"]
    assert len(cell.calls) == 1

    rows = corpus.sources(limit=10)
    by_status = {row["status"]: row for row in rows}
    assert by_status["ingested"]["digest_kind"] == "content-shake256-512"
    assert by_status["duplicate"]["duplicate_of"] == by_status["ingested"]["source_id"]
    payload = cell.calls[0][0]
    assert payload["run_observers"] is False
    assert payload["base_object"]["source_ref"].startswith("xavi-training://")
    assert payload["base_object"]["metadata"]["raw_source_truth_authority"] is False


def test_large_artifact_uses_explicit_reference_fingerprint(tmp_path: Path):
    corpus, cell, root = _corpus(tmp_path, max_hash_bytes=4)
    (root / "large.sqlite3").write_bytes(b"0123456789")
    corpus.scan(max_files=10)

    result = corpus.process(limit=1)
    assert result["results"][0]["status"] == "ingested"
    row = corpus.sources(limit=1)[0]
    assert row["digest_kind"] == "reference-metadata-fingerprint"
    assert row["content_digest"].startswith("reference-shake256-512:")
    payload = cell.calls[0][0]
    metadata = payload["base_object"]["metadata"]
    assert metadata["content_hash_complete"] is False
    assert metadata["raw_source_truth_authority"] is False


def test_external_sources_are_path_confined_and_can_be_registered(tmp_path: Path):
    external = tmp_path / "datalake"
    external.mkdir()
    corpus, cell, _ = _corpus(tmp_path, external=(external,))
    database = external / "lyrics.sqlite3"
    database.write_bytes(b"SQLite corpus")

    row = corpus.register_external(
        source_ref="xavi-dataset://lyrics/lrclib",
        storage_ref=str(database),
        modality="data",
        metadata={"dataset": "LRCLIB"},
    )
    assert row["is_external"] == 1
    assert row["status"] == "discovered"

    processed = corpus.process(limit=1)
    assert processed["results"][0]["status"] == "ingested"
    assert cell.calls[0][0]["base_object"]["source_ref"] == "xavi-dataset://lyrics/lrclib"

    with pytest.raises(ValueError, match="outside the allowed"):
        corpus.register_external(
            source_ref="xavi-dataset://escape",
            storage_ref="/etc/hosts",
        )

from __future__ import annotations

import json
import os
import stat
from pathlib import Path

from xavi_memory.learned_core import LearnedWGRNNCore
from xavi_memory.learning_authority import LearningPromotionAuthority


def _candidate(base: Path, *, candidate_id: str, seed: int) -> dict[str, object]:
    checkpoint = LearnedWGRNNCore(8, seed=seed).save_checkpoint(base)
    return {
        "candidate_id": candidate_id,
        "checkpoint": checkpoint,
    }


def _authorized_receipt(candidate: dict[str, object]) -> dict[str, object]:
    checkpoint = dict(candidate["checkpoint"])
    return {
        "authorized": True,
        "candidate_id": candidate["candidate_id"],
        "candidate_checkpoint_digest": checkpoint["checkpoint_digest"],
    }


def test_checkpoint_save_syncs_files_then_directory_and_cleans_temps(tmp_path, monkeypatch):
    events: list[tuple[str, str]] = []
    real_file = LearnedWGRNNCore._fsync_file
    real_dir = LearnedWGRNNCore._fsync_directory

    def sync_file(path: Path) -> None:
        events.append(("file", Path(path).name))
        real_file(path)

    def sync_dir(path: Path) -> None:
        events.append(("dir", str(Path(path))))
        real_dir(path)

    monkeypatch.setattr(LearnedWGRNNCore, "_fsync_file", staticmethod(sync_file))
    monkeypatch.setattr(LearnedWGRNNCore, "_fsync_directory", staticmethod(sync_dir))

    base = tmp_path / "core" / "learned"
    receipt = LearnedWGRNNCore(8, seed=71).save_checkpoint(base)

    assert events[:2] == [("file", "learned.tmp.npz"), ("file", "learned.tmp.json")]
    assert events[-1] == ("dir", str(base.parent))
    assert base.with_suffix(".npz").is_file()
    assert base.with_suffix(".json").is_file()
    assert not base.with_suffix(".tmp.npz").exists()
    assert not base.with_suffix(".tmp.json").exists()
    restored = LearnedWGRNNCore.load_checkpoint(
        base,
        expected_digest=str(receipt["checkpoint_digest"]),
    )
    assert restored.state_dim == 8


def test_authority_atomic_copy_and_receipt_sync_file_and_directory(tmp_path, monkeypatch):
    authority = LearningPromotionAuthority(
        data_dir=tmp_path / "authority",
        incumbent_base=tmp_path / "incumbent" / "learned",
        state_dim=8,
    )
    source = tmp_path / "source.bin"
    source.write_bytes(b"durable-copy")
    target = tmp_path / "target" / "installed.bin"
    receipt_path = tmp_path / "receipts" / "receipt.json"

    events: list[str] = []
    real_fsync = os.fsync

    def recording_fsync(fd: int) -> None:
        mode = os.fstat(fd).st_mode
        events.append("dir" if stat.S_ISDIR(mode) else "file")
        real_fsync(fd)

    monkeypatch.setattr("xavi_memory.learning_authority.os.fsync", recording_fsync)

    authority._atomic_copy(source, target, prefix=".copy-")
    authority._atomic_json_write(receipt_path, {"ok": True})

    assert target.read_bytes() == b"durable-copy"
    assert json.loads(receipt_path.read_text()) == {"ok": True}
    # Each durable publication must sync its file content and then parent directory.
    assert events == ["file", "dir", "file", "dir"]
    assert not list(target.parent.glob(".copy-*"))
    assert not list(receipt_path.parent.glob(".receipt-*"))


def test_second_promotion_durably_copies_rollback_before_incumbent_install(tmp_path, monkeypatch):
    authority = LearningPromotionAuthority(
        data_dir=tmp_path / "authority",
        incumbent_base=tmp_path / "incumbent" / "learned",
        state_dim=8,
    )
    first = _candidate(tmp_path / "candidate-1" / "learned", candidate_id="candidate:one", seed=73)
    authority.promote(first, _authorized_receipt(first))

    calls: list[tuple[str, str]] = []
    real_atomic_copy = LearningPromotionAuthority._atomic_copy.__func__

    def recording_copy(cls, source: Path, target: Path, *, prefix: str) -> None:
        calls.append((prefix, str(target)))
        real_atomic_copy(cls, source, target, prefix=prefix)

    monkeypatch.setattr(LearningPromotionAuthority, "_atomic_copy", classmethod(recording_copy))

    second = _candidate(tmp_path / "candidate-2" / "learned", candidate_id="candidate:two", seed=79)
    promotion = authority.promote(second, _authorized_receipt(second))

    assert len(calls) == 4
    assert calls[0][0] == ".rollback-"
    assert calls[1][0] == ".rollback-"
    assert calls[2][0] == ".promotion-"
    assert calls[3][0] == ".promotion-"
    assert Path(promotion["rollback_checkpoint"]).is_file()
    assert Path(promotion["rollback_metadata"]).is_file()
    authority.validate_promotion_state(promotion)

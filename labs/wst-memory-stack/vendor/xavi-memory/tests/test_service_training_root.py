from pathlib import Path

from xavi_memory.paths import resolve_training_root


def test_training_root_explicit_env_wins(monkeypatch):
    monkeypatch.setenv("XAVI_MEMORY_TRAINING_ROOT", "/custom/training")
    assert resolve_training_root() == "/custom/training"


def test_training_root_prefers_primary_mount(monkeypatch):
    monkeypatch.delenv("XAVI_MEMORY_TRAINING_ROOT", raising=False)
    real_is_dir = Path.is_dir

    def fake_is_dir(path):
        if str(path) == "/training":
            return True
        if str(path) == "/memory/datalake/xavi-storage/wg-rnn/training":
            return True
        return real_is_dir(path)

    monkeypatch.setattr(Path, "is_dir", fake_is_dir)
    assert resolve_training_root() == "/training"


def test_training_root_falls_back_to_datalake_mount(monkeypatch):
    monkeypatch.delenv("XAVI_MEMORY_TRAINING_ROOT", raising=False)
    real_is_dir = Path.is_dir

    def fake_is_dir(path):
        if str(path) == "/training":
            return False
        if str(path) == "/memory/datalake/xavi-storage/wg-rnn/training":
            return True
        return real_is_dir(path)

    monkeypatch.setattr(Path, "is_dir", fake_is_dir)
    assert resolve_training_root() == "/memory/datalake/xavi-storage/wg-rnn/training"


def test_training_root_fails_closed_to_primary_when_unavailable(monkeypatch):
    monkeypatch.delenv("XAVI_MEMORY_TRAINING_ROOT", raising=False)
    real_is_dir = Path.is_dir

    def fake_is_dir(path):
        if str(path) in {"/training", "/memory/datalake/xavi-storage/wg-rnn/training"}:
            return False
        return real_is_dir(path)

    monkeypatch.setattr(Path, "is_dir", fake_is_dir)
    assert resolve_training_root() == "/training"

import base64
import json
from pathlib import Path

import pytest

from xavi_memory.faculty import ObserverFaculty, ObserverProfile
from xavi_memory.memory_cell import BaseObjectArchive
from xavi_memory import observer_adapters


class FakeResponse:
    def __init__(self, payload, status_code=200):
        self._payload = payload
        self.status_code = status_code

    def raise_for_status(self):
        if self.status_code >= 400:
            raise RuntimeError(f"http-{self.status_code}")

    def json(self):
        return self._payload


class FakeClient:
    def __init__(self, responses, captured):
        self.responses = list(responses)
        self.captured = captured

    def __enter__(self):
        return self

    def __exit__(self, exc_type, exc, tb):
        return False

    def post(self, url, json=None):
        self.captured.append({"url": url, "json": json})
        if not self.responses:
            raise AssertionError("unexpected HTTP call")
        return self.responses.pop(0)


def _patch_client(monkeypatch, responses, captured):
    monkeypatch.setattr(
        observer_adapters.httpx,
        "Client",
        lambda timeout=None: FakeClient(responses, captured),
    )


def _preserved_text(tmp_path: Path, text="Evidence says the valve opened.", source_ref="source://alpha"):
    archive = BaseObjectArchive(tmp_path / "archive")
    return archive.preserve(
        {
            "modality": "text",
            "text": text,
            "source_ref": source_ref,
            "created_at_ms": 1234,
        }
    )


def test_profile_parses_protocol_and_options():
    profile = ObserverProfile.from_mapping(
        {
            "id": "rwkv-1",
            "endpoint": "http://10.77.0.3:18216/v1/",
            "protocol": "RWKV-OPENAI-CHAT",
            "options": {"max_tokens": 128},
            "modalities": ["text"],
            "tasks": ["observe"],
        }
    )
    assert profile.observer_id == "rwkv-1"
    assert profile.endpoint == "http://10.77.0.3:18216/v1"
    assert profile.protocol == "rwkv-openai-chat"
    assert profile.options["max_tokens"] == 128


def test_rwkv_completion_returns_compact_structured_observation(monkeypatch, tmp_path):
    captured = []
    _patch_client(
        monkeypatch,
        [FakeResponse({"choices": [{"text": '{"stance":"support","confidence":0.9,"value":"Pump is ON."}'}]})],
        captured,
    )
    base = _preserved_text(tmp_path)
    profile = ObserverProfile(
        observer_id="rwkv",
        endpoint="http://example/v1",
        protocol="rwkv-openai-completion",
        model="rwkv-test",
        options={"max_tokens": 64},
    )
    result = observer_adapters.observe_via_protocol(
        profile,
        base_object=base,
        task="observe",
        question="Is the pump ON?",
    )
    assert result["stance"] == "support"
    assert result["confidence"] == pytest.approx(0.9)
    assert result["value"] == "Pump is ON."
    assert captured[0]["url"] == "http://example/v1/completions"
    assert captured[0]["json"]["max_tokens"] == 64
    assert "Evidence says the valve opened." in captured[0]["json"]["prompt"]
    assert "confidence = 1.0 for direct explicit evidence" in captured[0]["json"]["prompt"]
    assert "Return ONLY JSON with keys stance, confidence, value." in captured[0]["json"]["prompt"]


def test_openai_chat_normalizes_strict_json_and_uses_preserved_blob(monkeypatch, tmp_path):
    captured = []
    _patch_client(
        monkeypatch,
        [FakeResponse({"choices": [{"message": {"content": '{"stance":"supported","confidence":0.91,"value":"Valve opened."}'}}]})],
        captured,
    )
    base = _preserved_text(tmp_path)
    profile = ObserverProfile(
        observer_id="rwkv",
        endpoint="http://example/v1",
        protocol="rwkv-openai-chat",
        model="rwkv-test",
    )
    result = observer_adapters.observe_via_protocol(
        profile,
        base_object=base,
        task="observe",
        question="Did the valve open?",
    )
    assert result["stance"] == "support"
    assert result["confidence"] == pytest.approx(0.91)
    assert result["value"] == "Valve opened."
    prompt = captured[0]["json"]["messages"][1]["content"]
    assert "Evidence says the valve opened." in prompt
    assert base["source_digest"] in prompt


def test_reasoning_prefixed_generation_extracts_final_observation(monkeypatch, tmp_path):
    captured = []
    prefixed = 'thinking about {"example":"not the answer"}...</think>{"stance":"support","confidence":0.77,"value":"final observation"}'
    _patch_client(
        monkeypatch,
        [FakeResponse({"choices": [{"message": {"content": prefixed}}]})],
        captured,
    )
    base = _preserved_text(tmp_path)
    profile = ObserverProfile(
        observer_id="rwkv",
        endpoint="http://example/v1",
        protocol="rwkv-openai-chat",
        model="rwkv",
    )
    result = observer_adapters.observe_via_protocol(
        profile,
        base_object=base,
        task="observe",
    )
    assert result["stance"] == "support"
    assert result["confidence"] == pytest.approx(0.77)
    assert result["value"] == "final observation"


def test_malformed_generation_fails_closed_to_uncertain(monkeypatch, tmp_path):
    captured = []
    _patch_client(
        monkeypatch,
        [FakeResponse({"choices": [{"message": {"content": "not-json model prose"}}]})],
        captured,
    )
    base = _preserved_text(tmp_path)
    profile = ObserverProfile(
        observer_id="qwen",
        endpoint="http://example/v1",
        protocol="openai-chat",
        model="qwen",
    )
    result = observer_adapters.observe_via_protocol(
        profile,
        base_object=base,
        task="observe",
    )
    assert result["stance"] == "uncertain"
    assert result["confidence"] == pytest.approx(0.35)
    assert result["value"] == "not-json model prose"


def test_embedding_observer_is_representation_not_truth_vote(monkeypatch, tmp_path):
    captured = []
    _patch_client(
        monkeypatch,
        [FakeResponse({"data": [{"embedding": [0.1, 0.2, 0.3]}]})],
        captured,
    )
    base = _preserved_text(tmp_path)
    profile = ObserverProfile(
        observer_id="bge",
        endpoint="http://example",
        protocol="openai-embeddings",
        model="bge",
    )
    result = observer_adapters.observe_via_protocol(
        profile,
        base_object=base,
        task="embed",
    )
    assert result["stance"] == "uncertain"
    assert result["epistemic_class"] == "machine_derived_representation"
    assert result["vector"] == [0.1, 0.2, 0.3]


def test_ollama_image_uses_exact_preserved_blob(monkeypatch, tmp_path):
    captured = []
    _patch_client(
        monkeypatch,
        [FakeResponse({"response": '{"stance":"uncertain","confidence":0.6,"value":"image observation"}'})],
        captured,
    )
    raw = b"fake-image-bytes"
    archive = BaseObjectArchive(tmp_path / "archive")
    base = archive.preserve(
        {
            "modality": "image",
            "content_b64": base64.b64encode(raw).decode("ascii"),
            "source_ref": "source://image",
            "mime_type": "image/jpeg",
        }
    )
    profile = ObserverProfile(
        observer_id="vision",
        endpoint="http://example",
        protocol="ollama-generate",
        model="vision-model",
    )
    result = observer_adapters.observe_via_protocol(
        profile,
        base_object=base,
        task="observe",
    )
    assert result["stance"] == "uncertain"
    assert base64.b64decode(captured[0]["json"]["images"][0]) == raw


def test_unsupported_protocol_fails_closed(tmp_path):
    base = _preserved_text(tmp_path)
    profile = ObserverProfile(
        observer_id="bad",
        endpoint="http://example",
        protocol="made-up-protocol",
    )
    with pytest.raises(ValueError, match="unsupported observer protocol"):
        observer_adapters.observe_via_protocol(
            profile,
            base_object=base,
            task="observe",
        )


def test_faculty_same_preserved_source_defaults_to_same_group_id(monkeypatch, tmp_path):
    base = _preserved_text(tmp_path)
    calls = []

    def fake_observe(profile, **kwargs):
        calls.append(profile.observer_id)
        return {"stance": "support", "confidence": 0.9, "value": profile.observer_id}

    monkeypatch.setattr("xavi_memory.faculty.observe_via_protocol", fake_observe)
    faculty = ObserverFaculty(
        [
            ObserverProfile(observer_id="a", endpoint="http://a", protocol="openai-chat"),
            ObserverProfile(observer_id="b", endpoint="http://b", protocol="openai-chat"),
        ]
    )
    a = faculty.observe(faculty.profiles["a"], base_object=base, task="observe")
    b = faculty.observe(faculty.profiles["b"], base_object=base, task="observe")
    expected = f"source:{base['source_digest']}"
    assert a["group_id"] == expected
    assert b["group_id"] == expected
    assert a["observer_kind"] == "model"
    assert "truth_authority" not in a
    assert "promotion_authority" not in a

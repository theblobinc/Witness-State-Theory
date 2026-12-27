from __future__ import annotations

import base64
import json
from pathlib import Path
from typing import Any

import httpx


ADAPTER_SCHEMA_VERSION = "xavi-memory-native-observer-adapter/v1"
MAX_TEXT_BYTES = 1_048_576
MAX_IMAGE_BYTES = 8_388_608


def _join(endpoint: str, suffix: str) -> str:
    return str(endpoint or "").rstrip("/") + "/" + str(suffix or "").lstrip("/")


def _clamp01(value: Any, default: float = 0.5) -> float:
    try:
        return max(0.0, min(float(value), 1.0))
    except Exception:
        return float(default)


def _normalise_stance(value: Any) -> str:
    stance = str(value or "uncertain").strip().lower()
    if stance in {"true", "support", "supported", "confirm", "confirmed", "yes"}:
        return "support"
    if stance in {"false", "refute", "refuted", "contradict", "contradicted", "no"}:
        return "refute"
    return "uncertain"


def _blob_bytes(base_object: dict[str, Any], *, limit: int) -> bytes:
    path = str(base_object.get("blob_path") or "").strip()
    if not path:
        return b""
    target = Path(path)
    if not target.is_file():
        return b""
    size = target.stat().st_size
    if size > int(limit):
        raise ValueError(f"preserved base-object blob exceeds adapter limit: {size} > {limit}")
    return target.read_bytes()


def _evidence_text(base_object: dict[str, Any]) -> str:
    raw = _blob_bytes(base_object, limit=MAX_TEXT_BYTES)
    if raw:
        return raw.decode("utf-8", errors="replace")
    return json.dumps(
        {
            "source_ref": base_object.get("source_ref"),
            "source_digest": base_object.get("source_digest"),
            "storage_ref": base_object.get("storage_ref"),
            "modality": base_object.get("modality"),
            "mime_type": base_object.get("mime_type"),
            "metadata": base_object.get("metadata") or {},
        },
        sort_keys=True,
        separators=(",", ":"),
        ensure_ascii=False,
        default=str,
    )


def _observer_prompt(
    *,
    base_object: dict[str, Any],
    task: str,
    question: str,
    context: dict[str, Any] | None,
) -> str:
    evidence = _evidence_text(base_object)
    context_text = json.dumps(
        dict(context or {}),
        sort_keys=True,
        separators=(",", ":"),
        ensure_ascii=False,
        default=str,
    )
    return (
        "You are an evidence observer inside a witness-gated memory system. "
        "You have no truth, retention, training, promotion, pruning, or release authority. "
        "Analyze only the supplied preserved evidence and question. "
        "Return exactly one JSON object with keys: stance, confidence, value. "
        "stance must be support, refute, or uncertain. confidence must be 0..1. "
        "value should concisely describe the observation and why the evidence supports that stance. "
        "If the evidence is insufficient, use stance=uncertain.\n"
        f"task={str(task or 'observe')}\n"
        f"question={str(question or '')}\n"
        f"source_ref={str(base_object.get('source_ref') or '')}\n"
        f"source_digest={str(base_object.get('source_digest') or '')}\n"
        f"modality={str(base_object.get('modality') or 'unknown')}\n"
        f"context={context_text[:16000]}\n"
        "evidence_begin\n"
        f"{evidence[:65536]}\n"
        "evidence_end"
    )


def _completion_prompt(
    *,
    base_object: dict[str, Any],
    task: str,
    question: str,
    context: dict[str, Any] | None,
) -> str:
    evidence = _evidence_text(base_object)
    context_text = json.dumps(
        dict(context or {}),
        sort_keys=True,
        separators=(",", ":"),
        ensure_ascii=False,
        default=str,
    )
    context_line = f"Context: {context_text[:4000]}\n" if context_text not in {"", "{}"} else ""
    return (
        f"Evidence: {evidence[:16384]}\n"
        f"Question: {str(question or '')}\n"
        f"{context_line}"
        "Return ONLY JSON with keys stance, confidence, value.\n"
        "stance = support, refute, or uncertain.\n"
        "confidence = 1.0 for direct explicit evidence, 0.5 for ambiguous evidence, 0.0 for no evidence.\n"
        "value = one short evidence-grounded reason.\n"
        "JSON:"
    )


def _json_from_text(text: str) -> dict[str, Any]:
    raw = str(text or "").strip()
    fence = chr(96) * 3
    if raw.startswith(fence):
        lines = raw.splitlines()
        if lines:
            lines = lines[1:]
        if lines and lines[-1].strip().startswith(fence):
            lines = lines[:-1]
        raw = "\n".join(lines).strip()

    decoder = json.JSONDecoder()
    candidates: list[dict[str, Any]] = []
    try:
        value = json.loads(raw)
        if isinstance(value, dict):
            candidates.append(value)
    except Exception:
        pass

    for offset, char in enumerate(raw):
        if char != "{":
            continue
        try:
            value, _ = decoder.raw_decode(raw[offset:])
        except Exception:
            continue
        if isinstance(value, dict):
            candidates.append(value)

    for value in reversed(candidates):
        keys = {str(k).lower() for k in value}
        if "stance" in keys or "assessment" in keys:
            return value
    if candidates:
        return candidates[-1]
    return {"stance": "uncertain", "confidence": 0.35, "value": raw}


def _normalise_generated(value: Any) -> dict[str, Any]:
    item = dict(value) if isinstance(value, dict) else {"value": value}
    item["stance"] = _normalise_stance(item.get("stance") or item.get("assessment"))
    item["confidence"] = _clamp01(item.get("confidence"), 0.5)
    item.setdefault("value", item.get("text") or item.get("response") or item["stance"])
    item.setdefault("epistemic_class", "machine_derived")
    item["adapter_schema_version"] = ADAPTER_SCHEMA_VERSION
    return item


def observe_via_protocol(
    profile: Any,
    *,
    base_object: dict[str, Any],
    task: str,
    question: str = "",
    context: dict[str, Any] | None = None,
) -> dict[str, Any]:
    protocol = str(getattr(profile, "protocol", "") or "xavi-observe-v1").strip().lower()
    options = dict(getattr(profile, "options", {}) or {})
    endpoint = str(getattr(profile, "endpoint", "") or "").rstrip("/")
    model = str(getattr(profile, "model", "") or "")
    timeout = float(getattr(profile, "timeout_seconds", 45.0) or 45.0)
    if not endpoint:
        raise ValueError("observer endpoint is required")

    with httpx.Client(timeout=timeout) as client:
        if protocol in {"xavi-observe-v1", "xavi-observe", "observe"}:
            payload = {
                "schema_version": "xavi-memory-observer-request/v1",
                "task": str(task or "observe"),
                "question": str(question or ""),
                "base_object": base_object,
                "context": dict(context or {}),
            }
            response = client.post(_join(endpoint, options.get("path", "observe")), json=payload)
            response.raise_for_status()
            result = response.json()
            if not isinstance(result, dict):
                raise RuntimeError("xavi observer returned a non-object response")
            return result

        if protocol in {"openai-completion", "openai-v1-completion", "rwkv-openai-completion"}:
            prompt = _completion_prompt(
                base_object=base_object,
                task=task,
                question=question,
                context=context,
            )
            payload: dict[str, Any] = {
                "model": model,
                "prompt": prompt,
                "temperature": float(options.get("temperature", 0.0)),
                "max_tokens": int(options.get("max_tokens", 96)),
            }
            stop = options.get("stop", ["\n\n"])
            if stop:
                payload["stop"] = stop
            response = client.post(_join(endpoint, options.get("path", "completions")), json=payload)
            response.raise_for_status()
            body = response.json()
            choices = body.get("choices") if isinstance(body, dict) else None
            if not choices:
                raise RuntimeError("OpenAI-compatible completion observer returned no choices")
            text = choices[0].get("text") if isinstance(choices[0], dict) else ""
            return _normalise_generated(_json_from_text(str(text or "")))

        if protocol in {"openai-chat", "openai-v1-chat", "rwkv-openai-chat"}:
            prompt = _observer_prompt(
                base_object=base_object,
                task=task,
                question=question,
                context=context,
            )
            payload: dict[str, Any] = {
                "model": model,
                "messages": [
                    {"role": "system", "content": "Return strict JSON only."},
                    {"role": "user", "content": prompt},
                ],
                "temperature": float(options.get("temperature", 0.0)),
                "max_tokens": int(options.get("max_tokens", 384)),
            }
            response = client.post(_join(endpoint, options.get("path", "chat/completions")), json=payload)
            response.raise_for_status()
            body = response.json()
            choices = body.get("choices") if isinstance(body, dict) else None
            if not choices:
                raise RuntimeError("OpenAI-compatible observer returned no choices")
            message = choices[0].get("message") if isinstance(choices[0], dict) else {}
            text = message.get("content") if isinstance(message, dict) else ""
            return _normalise_generated(_json_from_text(str(text or "")))

        if protocol in {"ollama-generate", "ollama"}:
            prompt = _observer_prompt(
                base_object=base_object,
                task=task,
                question=question,
                context=context,
            )
            payload: dict[str, Any] = {
                "model": model,
                "prompt": prompt,
                "stream": False,
                "format": "json",
                "options": {
                    "temperature": float(options.get("temperature", 0.0)),
                    "num_predict": int(options.get("num_predict", 384)),
                },
            }
            if str(base_object.get("modality") or "").lower() in {"image", "vision"}:
                raw = _blob_bytes(base_object, limit=int(options.get("image_max_bytes", MAX_IMAGE_BYTES)))
                if raw:
                    payload["images"] = [base64.b64encode(raw).decode("ascii")]
            response = client.post(_join(endpoint, options.get("path", "api/generate")), json=payload)
            response.raise_for_status()
            body = response.json()
            text = body.get("response") if isinstance(body, dict) else ""
            return _normalise_generated(_json_from_text(str(text or "")))

        if protocol in {"openai-embeddings", "openai-v1-embeddings"}:
            evidence = _evidence_text(base_object)
            payload: dict[str, Any] = {"input": evidence}
            if model:
                payload["model"] = model
            from .local_witness_embedding_v1 import local_embedding
            body = local_embedding(profile, evidence, timeout)
            if body is None:
                response = client.post(_join(endpoint, options.get("path", "v1/embeddings")), json=payload)
                response.raise_for_status()
                body = response.json()
            rows = body.get("data") if isinstance(body, dict) else None
            if not rows or not isinstance(rows[0], dict):
                raise RuntimeError("embedding observer returned no vector")
            vector = rows[0].get("embedding")
            if not isinstance(vector, list) or not vector:
                raise RuntimeError("embedding observer returned an invalid vector")
            return {
                "stance": "uncertain",
                "confidence": _clamp01(options.get("representation_confidence"), 0.65),
                "value": "semantic representation of preserved evidence",
                "vector": [float(v) for v in vector],
                "epistemic_class": "machine_derived_representation",
                "adapter_schema_version": ADAPTER_SCHEMA_VERSION,
            }

    raise ValueError(f"unsupported observer protocol: {protocol}")

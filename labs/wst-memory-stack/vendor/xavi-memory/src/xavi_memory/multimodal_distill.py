from __future__ import annotations

"""Bridge existing Xavi multimodal organs into WG-RNN distillation samples.

The bridge deliberately reuses already-qualified service/runtime outputs:

* text perceptual/semantic space: BGE/Stella through ``text_embedding.embed_texts``
* visual perceptual space: DINOv2 vectors emitted by media reconstruction
* audio perceptual space: CLAP vectors/centroids emitted by media reconstruction
* semantic teacher space: text embeddings of witnessed captions, transcripts,
  expert observations, or other provenance-linked descriptions

No raw image/audio model is embedded into the identity runtime and no expert
output is treated as truth or identity state merely because it is admitted to
the candidate-training reservoir.
"""

import hashlib
import json
from dataclasses import dataclass
from typing import Any, Callable, Iterable

import numpy as np

from .continual_distill import DistillationReservoir, ReservoirRecord

SCHEMA_VERSION = "wgrnn-multimodal-distillation-bridge/v1"


def _digest(value: Any) -> str:
    raw = json.dumps(value, sort_keys=True, separators=(",", ":"), default=str).encode("utf-8")
    return "shake256-512:" + hashlib.shake_256(raw).hexdigest(64)


def _finite_vector(values: Any) -> list[float] | None:
    if not isinstance(values, (list, tuple)) or not values:
        return None
    try:
        arr = np.asarray(values, dtype=np.float64)
    except Exception:
        return None
    if arr.ndim != 1 or arr.size < 2 or not np.all(np.isfinite(arr)):
        return None
    return [float(v) for v in arr]


def _mean_vectors(vectors: Iterable[list[float]]) -> list[float] | None:
    rows = [np.asarray(v, dtype=np.float64) for v in vectors if v]
    if not rows:
        return None
    dimensions = [row.size for row in rows]
    target = max(set(dimensions), key=dimensions.count)
    rows = [row for row in rows if row.size == target]
    if not rows:
        return None
    mean = np.mean(np.stack(rows, axis=0), axis=0)
    norm = float(np.linalg.norm(mean))
    if norm > 1e-12:
        mean = mean / norm
    return [float(v) for v in mean]


def _walk(value: Any, path: tuple[str, ...] = ()) -> Iterable[tuple[tuple[str, ...], Any]]:
    yield path, value
    if isinstance(value, dict):
        for key, child in value.items():
            yield from _walk(child, path + (str(key),))
    elif isinstance(value, list):
        for index, child in enumerate(value):
            yield from _walk(child, path + (str(index),))


def extract_visual_vector(media_result: dict[str, Any]) -> list[float] | None:
    """Extract/aggregate DINO-style visual embeddings from a reconstruction result.

    The parser is intentionally schema-tolerant because reconstruction results
    contain per-frame/per-anchor vectors in several historical layouts.
    """

    vectors: list[list[float]] = []
    for path, value in _walk(media_result):
        lower = "/".join(path).lower()
        leaf = path[-1].lower() if path else ""
        if "visual" not in lower and "image_embedding" not in lower and "frame_embedding" not in lower:
            continue
        if leaf in {"embedding", "vector", "centroid", "visual_embedding", "visual_embedding_centroid"}:
            vector = _finite_vector(value)
            if vector is not None:
                vectors.append(vector)
        elif leaf in {"embeddings", "vectors", "visual_embeddings"} and isinstance(value, list):
            for item in value:
                if isinstance(item, dict):
                    vector = _finite_vector(item.get("embedding") or item.get("vector"))
                else:
                    vector = _finite_vector(item)
                if vector is not None:
                    vectors.append(vector)
    return _mean_vectors(vectors)


def extract_audio_vector(media_result: dict[str, Any]) -> list[float] | None:
    """Extract/aggregate CLAP-style audio embeddings or motif centroids."""

    vectors: list[list[float]] = []
    for path, value in _walk(media_result):
        lower = "/".join(path).lower()
        leaf = path[-1].lower() if path else ""
        if "audio" not in lower and "clap" not in lower:
            continue
        if leaf in {"embedding", "vector", "centroid", "audio_embedding", "audio_embedding_centroid"}:
            vector = _finite_vector(value)
            if vector is not None:
                vectors.append(vector)
        elif leaf in {"embeddings", "vectors", "audio_embeddings"} and isinstance(value, list):
            for item in value:
                if isinstance(item, dict):
                    vector = _finite_vector(item.get("embedding") or item.get("vector"))
                else:
                    vector = _finite_vector(item)
                if vector is not None:
                    vectors.append(vector)
    return _mean_vectors(vectors)


def semantic_text_from_media_result(media_result: dict[str, Any], *, limit: int = 24000) -> str:
    """Collect bounded witnessed semantic text without inventing descriptions."""

    pieces: list[str] = []
    preferred_tokens = (
        "transcript", "caption", "description", "summary", "ocr", "text",
        "observation", "rationale", "scene", "labels", "title",
    )
    for path, value in _walk(media_result):
        if not isinstance(value, str):
            continue
        text = value.strip()
        if len(text) < 2:
            continue
        lower = "/".join(path).lower()
        if not any(token in lower for token in preferred_tokens):
            continue
        if text not in pieces:
            pieces.append(text)
        if sum(len(part) for part in pieces) >= limit:
            break
    joined = "\n".join(pieces)
    return joined[:limit]


def _embedding_vector(response: dict[str, Any]) -> tuple[list[float], str]:
    """Normalize current text_embedding response variants."""

    rows = response.get("embeddings")
    if isinstance(rows, list) and rows:
        row = rows[0]
        if isinstance(row, dict):
            vector = _finite_vector(row.get("embedding") or row.get("vector"))
        else:
            vector = _finite_vector(row)
        if vector is not None:
            route = response.get("route") if isinstance(response.get("route"), dict) else {}
            selected = route.get("selected") if isinstance(route.get("selected"), dict) else {}
            identity = str(selected.get("model") or selected.get("service") or "text-embedding")
            return vector, identity

    data = response.get("data")
    if isinstance(data, list) and data and isinstance(data[0], dict):
        vector = _finite_vector(data[0].get("embedding"))
        if vector is not None:
            return vector, str(response.get("model") or "text-embedding")

    # Current helper may expose a single convenience vector.
    vector = _finite_vector(response.get("embedding") or response.get("vector"))
    if vector is not None:
        selected = response.get("selected") if isinstance(response.get("selected"), dict) else {}
        return vector, str(selected.get("model") or selected.get("service") or "text-embedding")
    raise ValueError("text embedding response did not contain a usable vector")


@dataclass
class MultimodalDistillationBridge:
    service_registry: Any
    reservoir: DistillationReservoir
    embedder: Callable[..., dict[str, Any]] | None = None

    def _embed(
        self,
        text: str,
        *,
        quality: str,
        prefer_service: str | None = None,
    ) -> tuple[list[float], str, dict[str, Any]]:
        embedder = self.embedder
        if embedder is None:
            # Keep httpx/text service dependencies lazy so pure candidate-core tests
            # and offline analysis can import this module without the network stack.
            from .text_embedding import embed_texts as embedder
        response = embedder(
            self.service_registry,
            text,
            quality=quality,
            prefer_service=prefer_service,
            require_live_backend=True,
        )
        vector, identity = _embedding_vector(response)
        return vector, identity, response

    def admit_text(
        self,
        *,
        text: str,
        provenance_digest: str,
        specialty: str = "general",
        evidence_weight: float = 1.0,
        outcome_score: float | None = None,
        input_service: str = "embedding_bge",
        teacher_service: str = "embedding_stella",
    ) -> ReservoirRecord:
        content = str(text or "").strip()
        if not content:
            raise ValueError("text is required")
        perceptual, input_teacher, _ = self._embed(content, quality="default", prefer_service=input_service)
        semantic, semantic_teacher, _ = self._embed(content, quality="high_quality", prefer_service=teacher_service)
        return self.reservoir.admit(
            modality="text",
            input_vector=perceptual,
            teacher_vector=semantic,
            teacher_id=f"semantic:{semantic_teacher}",
            specialty=specialty,
            provenance_digest=provenance_digest,
            group_id=f"text-embedding:{semantic_teacher}",
            evidence_weight=evidence_weight,
            outcome_score=outcome_score,
            source_kind=f"paired_text_embeddings:{input_teacher}->{semantic_teacher}",
        )

    def admit_media_result(
        self,
        *,
        media_result: dict[str, Any],
        provenance_digest: str,
        semantic_text: str | None = None,
        specialty: str = "multimodal",
        evidence_weight: float = 0.8,
        outcome_score: float | None = None,
        teacher_service: str = "embedding_stella",
    ) -> dict[str, Any]:
        if not provenance_digest:
            raise ValueError("provenance_digest is required")
        text = str(semantic_text or semantic_text_from_media_result(media_result)).strip()
        if not text:
            raise ValueError("media result lacks witnessed semantic text for a teacher target")
        teacher_vector, teacher_identity, embedding_response = self._embed(
            text,
            quality="high_quality",
            prefer_service=teacher_service,
        )

        admitted: list[ReservoirRecord] = []
        visual = extract_visual_vector(media_result)
        if visual is not None:
            admitted.append(self.reservoir.admit(
                modality="vision",
                input_vector=visual,
                teacher_vector=teacher_vector,
                teacher_id=f"semantic:{teacher_identity}",
                specialty=specialty,
                provenance_digest=provenance_digest,
                group_id=f"semantic-teacher:{teacher_identity}",
                evidence_weight=evidence_weight,
                outcome_score=outcome_score,
                source_kind="media_reconstruction_visual_to_semantic",
            ))

        audio = extract_audio_vector(media_result)
        if audio is not None:
            admitted.append(self.reservoir.admit(
                modality="audio",
                input_vector=audio,
                teacher_vector=teacher_vector,
                teacher_id=f"semantic:{teacher_identity}",
                specialty=specialty,
                provenance_digest=provenance_digest,
                group_id=f"semantic-teacher:{teacher_identity}",
                evidence_weight=evidence_weight,
                outcome_score=outcome_score,
                source_kind="media_reconstruction_audio_to_semantic",
            ))

        return {
            "schema_version": SCHEMA_VERSION,
            "provenance_digest": provenance_digest,
            "semantic_text_digest": _digest(text),
            "semantic_teacher": teacher_identity,
            "teacher_response_digest": _digest(embedding_response),
            "visual_found": visual is not None,
            "audio_found": audio is not None,
            "admitted_count": len(admitted),
            "samples": [record.__dict__ for record in admitted],
            "authority": "candidate_training_only",
            "identity_authority": False,
            "truth_authority": False,
            "promotion_authority": False,
        }

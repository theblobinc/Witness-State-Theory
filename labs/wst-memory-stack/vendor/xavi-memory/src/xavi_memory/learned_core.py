from __future__ import annotations

import hashlib
import json
import math
import os
from dataclasses import dataclass
from pathlib import Path
from typing import Any, Iterable

import numpy as np

SCHEMA_VERSION = "wgrnn-learned-core/v2"
CHECKPOINT_SCHEMA = "wgrnn-learned-checkpoint/v2"
RUNTIME_SCHEMA = "wgrnn-runtime-state/v2"
DEFAULT_STATE_DIM = 256
DEFAULT_HORIZONS = (1, 2, 4, 8, 16)
EPS = 1e-9


def _seed_from_text(text: str) -> int:
    raw = hashlib.shake_256(str(text).encode("utf-8")).digest(8)
    return int.from_bytes(raw, "big", signed=False)


def _as_vector(values: Iterable[float], *, name: str) -> np.ndarray:
    arr = np.asarray(list(values), dtype=np.float64)
    if arr.ndim != 1 or arr.size == 0:
        raise ValueError(f"{name} must be a non-empty 1-D vector")
    if not np.all(np.isfinite(arr)):
        raise ValueError(f"{name} contains non-finite values")
    return arr


def _sigmoid(x: np.ndarray | float) -> np.ndarray:
    arr = np.asarray(x, dtype=np.float64)
    arr = np.clip(arr, -40.0, 40.0)
    return 1.0 / (1.0 + np.exp(-arr))


def _logit(value: float) -> float:
    value = max(1e-9, min(float(value), 1.0 - 1e-9))
    return math.log(value / (1.0 - value))


def _unit(values: np.ndarray) -> np.ndarray:
    norm = float(np.linalg.norm(values))
    return values.copy() if norm <= 1e-12 else values / norm


def _cosine_distance(a: np.ndarray, b: np.ndarray) -> float:
    na = float(np.linalg.norm(a))
    nb = float(np.linalg.norm(b))
    if na <= 1e-12 or nb <= 1e-12:
        return 1.0
    cosine = float(np.dot(a, b) / (na * nb))
    return max(0.0, min(2.0, 1.0 - max(-1.0, min(1.0, cosine))))


def _repeat_pairs(values: np.ndarray) -> np.ndarray:
    return np.repeat(np.asarray(values, dtype=np.float64), 2)


def _rotate_pairs(values: np.ndarray, cosine: np.ndarray, sine: np.ndarray) -> np.ndarray:
    pair = np.asarray(values, dtype=np.float64).reshape(-1, 2)
    a, b = pair[:, 0], pair[:, 1]
    return np.stack((cosine * a - sine * b, sine * a + cosine * b), axis=1).reshape(-1)


def _j_pairs(values: np.ndarray) -> np.ndarray:
    pair = np.asarray(values, dtype=np.float64).reshape(-1, 2)
    return np.stack((-pair[:, 1], pair[:, 0]), axis=1).reshape(-1)


def _half_lives(count: int, minimum: float, maximum: float) -> np.ndarray:
    count = max(1, int(count))
    minimum = max(1.0, float(minimum))
    maximum = max(minimum, float(maximum))
    if count == 1:
        return np.asarray([minimum], dtype=np.float64)
    return np.exp(np.linspace(math.log(minimum), math.log(maximum), count, dtype=np.float64))


def deterministic_projection(
    values: Iterable[float],
    output_dim: int,
    *,
    projection_key: str,
) -> np.ndarray:
    source = _as_vector(values, name="values")
    output_dim = max(4, int(output_dim))
    rng = np.random.default_rng(_seed_from_text(f"{projection_key}|{source.size}|{output_dim}"))
    scale = 1.0 / np.sqrt(float(output_dim))
    matrix = rng.normal(0.0, scale, size=(output_dim, source.size))
    return _unit(matrix @ _unit(source))


@dataclass(frozen=True)
class DistillationSample:
    modality: str
    input_vector: tuple[float, ...]
    teacher_vector: tuple[float, ...]
    teacher_id: str = "unknown"
    evidence_weight: float = 1.0
    provenance_digest: str = ""

    @classmethod
    def from_vectors(
        cls,
        *,
        modality: str,
        input_vector: Iterable[float],
        teacher_vector: Iterable[float],
        teacher_id: str = "unknown",
        evidence_weight: float = 1.0,
        provenance_digest: str = "",
    ) -> "DistillationSample":
        x = _as_vector(input_vector, name="input_vector")
        y = _as_vector(teacher_vector, name="teacher_vector")
        return cls(
            modality=str(modality or "unknown").strip().lower() or "unknown",
            input_vector=tuple(float(v) for v in x),
            teacher_vector=tuple(float(v) for v in y),
            teacher_id=str(teacher_id or "unknown"),
            evidence_weight=max(0.0, min(float(evidence_weight), 1.0)),
            provenance_digest=str(provenance_digest or ""),
        )


class ModalityAdapter:
    def __init__(self, modality: str, input_dim: int, latent_dim: int, *, seed: int) -> None:
        self.modality = str(modality)
        self.input_dim = max(1, int(input_dim))
        self.latent_dim = max(4, int(latent_dim))
        rng = np.random.default_rng(int(seed))
        scale = 1.0 / np.sqrt(float(self.input_dim))
        self.weight = rng.normal(0.0, scale, size=(self.latent_dim, self.input_dim))
        self.bias = np.zeros(self.latent_dim, dtype=np.float64)

    def forward(self, raw: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
        if raw.shape != (self.input_dim,):
            raise ValueError("adapter input dimension mismatch")
        pre = self.weight @ raw + self.bias
        return np.tanh(pre), pre


class AssociativeDeltaMemory:
    """Bounded fast associative memory.

    Runtime matrix is not a model parameter. Controller matrices are parameters,
    while the live matrix is transactionally committed with recurrent runtime state.
    """

    def __init__(self, state_dim: int, memory_dim: int, *, seed: int, half_life: float = 1024.0) -> None:
        self.state_dim = int(state_dim)
        self.memory_dim = max(4, int(memory_dim))
        rng = np.random.default_rng(int(seed))
        scale = 1.0 / np.sqrt(float(self.state_dim))
        self.W_key = rng.normal(0.0, scale, size=(self.memory_dim, self.state_dim))
        self.W_query = rng.normal(0.0, scale, size=(self.memory_dim, self.state_dim))
        self.W_value = rng.normal(0.0, scale, size=(self.memory_dim, self.state_dim))
        self.W_out = rng.normal(0.0, 1.0 / np.sqrt(float(self.memory_dim)), size=(self.state_dim, self.memory_dim))
        self.forget_logit = np.asarray([_logit(2.0 ** (-1.0 / max(float(half_life), 1.0)))], dtype=np.float64)
        self.rate_logit = np.asarray([_logit(0.4)], dtype=np.float64)
        self.matrix = np.zeros((self.memory_dim, self.memory_dim), dtype=np.float64)

    def read(self, state: np.ndarray, *, matrix: np.ndarray | None = None) -> np.ndarray:
        active = self.matrix if matrix is None else np.asarray(matrix, dtype=np.float64)
        query = _unit(self.W_query @ state)
        return self.W_out @ (active @ query)

    def next_matrix(self, state: np.ndarray, *, matrix: np.ndarray | None = None) -> np.ndarray:
        active = self.matrix if matrix is None else np.asarray(matrix, dtype=np.float64)
        key = _unit(self.W_key @ state)
        value = np.tanh(self.W_value @ state)
        forget = float(_sigmoid(self.forget_logit)[0])
        rate = 0.25 * float(_sigmoid(self.rate_logit)[0])
        decayed = forget * active
        error = value - decayed @ key
        updated = decayed + rate * np.outer(error, key)
        return np.clip(updated, -8.0, 8.0)

    def parameter_arrays(self) -> dict[str, np.ndarray]:
        return {
            "assoc_W_key": self.W_key,
            "assoc_W_query": self.W_query,
            "assoc_W_value": self.W_value,
            "assoc_W_out": self.W_out,
            "assoc_forget_logit": self.forget_logit,
            "assoc_rate_logit": self.rate_logit,
        }


class LearnedWGRNNCore:
    """Witness-compatible recurrent memory cell with structured temporal credit.

    The cell deliberately separates:
    - trainable parameters,
    - live recurrent/runtime state,
    - authority decisions.

    Dense gated state remains expressive. A paired multi-timescale rotational lane
    carries cheap structured eligibility traces. A bounded delta memory provides
    fast associative working memory. Multi-horizon latent predictions produce
    novelty/error receipts. None of these mechanisms can authorize truth, retention,
    training, checkpoint promotion, or release.
    """

    def __init__(
        self,
        state_dim: int = DEFAULT_STATE_DIM,
        *,
        seed: int = 7,
        min_half_life: float = 2.0,
        max_half_life: float = 4096.0,
        horizons: Iterable[int] = DEFAULT_HORIZONS,
        memory_dim: int | None = None,
        temporal_gain: float = 0.5,
        associative_gain: float = 0.25,
    ) -> None:
        self.state_dim = max(4, int(state_dim))
        if self.state_dim % 2:
            raise ValueError("state_dim must be even for paired rotational recurrence")
        self.seed = int(seed)
        self.min_half_life = float(min_half_life)
        self.max_half_life = float(max_half_life)
        self.horizons = tuple(sorted({max(1, int(v)) for v in horizons}))
        self.temporal_gain = float(temporal_gain)
        self.associative_gain = float(associative_gain)
        self.representation_capacity = 32

        rng = np.random.default_rng(self.seed)
        recurrent_scale = 1.0 / np.sqrt(float(self.state_dim))

        self.W_z = rng.normal(0.0, recurrent_scale, size=(self.state_dim, self.state_dim))
        self.U_z = rng.normal(0.0, recurrent_scale, size=(self.state_dim, self.state_dim))
        self.b_z = np.zeros(self.state_dim, dtype=np.float64)
        self.W_x = rng.normal(0.0, recurrent_scale, size=(self.state_dim, self.state_dim))
        self.U_h = rng.normal(0.0, recurrent_scale, size=(self.state_dim, self.state_dim))
        self.b_h = np.zeros(self.state_dim, dtype=np.float64)

        pair_count = self.state_dim // 2
        half = _half_lives(pair_count, self.min_half_life, self.max_half_life)
        self.decay_logits = np.asarray([_logit(2.0 ** (-1.0 / h)) for h in half], dtype=np.float64)
        canonical_periods = np.asarray([2, 3, 4, 5, 8, 12, 16, 24, 32, 48, 64, 96, 128, 256, 512, 2048], dtype=np.float64)
        periods = np.resize(canonical_periods, pair_count)
        self.phase = 2.0 * math.pi / periods
        self.write_scale = np.zeros(self.state_dim, dtype=np.float64)
        self.write_bias = np.zeros(self.state_dim, dtype=np.float64)
        self.phase_scale = np.zeros(pair_count, dtype=np.float64)
        self.phase_bias = np.zeros(pair_count, dtype=np.float64)

        self.predictors: dict[int, np.ndarray] = {}
        for horizon in self.horizons:
            noise = rng.normal(0.0, 0.02 / np.sqrt(float(self.state_dim)), size=(self.state_dim, self.state_dim))
            self.predictors[horizon] = np.eye(self.state_dim, dtype=np.float64) + noise

        assoc_dim = memory_dim or max(16, min(64, self.state_dim // 8))
        self.associative = AssociativeDeltaMemory(
            self.state_dim,
            assoc_dim,
            seed=_seed_from_text(f"{self.seed}|associative"),
        )
        self.adapters: dict[str, ModalityAdapter] = {}
        self.train_steps = 0
        self.observation_steps = 0
        self.reset_state()

    @property
    def authority_profile(self) -> dict[str, Any]:
        return {
            "schema_version": SCHEMA_VERSION,
            "mode": "transition-kernel-with-structured-traces",
            "adjudication_authority": "external_witness_gate",
            "identity_authority": False,
            "truth_authority": False,
            "proof_authority": False,
            "pruning_authority": False,
            "promotion_authority": False,
            "self_model_write_authority": False,
            "self_kernel_write_authority": False,
            "trace_credit_requires_external_learning_gate": True,
        }

    @property
    def backend_profile(self) -> dict[str, Any]:
        rho = _sigmoid(self.decay_logits)
        half = np.log(0.5) / np.log(np.clip(rho, 1e-12, 1.0 - 1e-12))
        return {
            "backend_kind": "xavi-wgrnn-multitimescale-v2",
            "state_dim": self.state_dim,
            "multimodal_adapter": True,
            "recurrent": True,
            "rwkv_compatible_contract": True,
            "structured_eligibility_traces": True,
            "trace_claim": "structured-approximation-not-full-rtrl",
            "multi_timescale": True,
            "rotational_state": True,
            "associative_delta_memory": True,
            "multi_horizon_prediction": True,
            "prediction_horizons": list(self.horizons),
            "half_life_min": float(np.min(half)),
            "half_life_median": float(np.median(half)),
            "half_life_max": float(np.max(half)),
            "runtime_state_is_parameter": False,
            "truth_authority": False,
            "promotion_authority": False,
        }

    def _adapter_key(self, modality: str, input_dim: int) -> str:
        return f"{str(modality or 'unknown').strip().lower()}:{int(input_dim)}"

    def adapter(self, modality: str, input_dim: int, *, persist: bool = False) -> ModalityAdapter:
        key = self._adapter_key(modality, input_dim)
        existing = self.adapters.get(key)
        if existing is not None:
            return existing
        adapter = ModalityAdapter(
            modality=str(modality or "unknown"),
            input_dim=input_dim,
            latent_dim=self.state_dim,
            seed=_seed_from_text(f"{self.seed}|adapter|{key}"),
        )
        if persist:
            self.adapters[key] = adapter
        return adapter

    def _temporal_dynamics(self, x: np.ndarray, temporal_state: np.ndarray) -> dict[str, np.ndarray]:
        rho = _sigmoid(self.decay_logits)
        pair_x = 0.5 * (x[0::2] + x[1::2])
        phase_control = self.phase_scale * pair_x + self.phase_bias
        theta = self.phase + math.pi * np.tanh(phase_control)
        cosine, sine = np.cos(theta), np.sin(theta)
        rotated = _rotate_pairs(temporal_state, cosine, sine)
        scale = np.sqrt(np.maximum(1.0 - rho * rho, EPS))
        gate = _sigmoid(self.write_scale * x + self.write_bias)
        temporal_next = _repeat_pairs(rho) * rotated + _repeat_pairs(scale) * gate * x
        return {
            "rho": rho,
            "pair_x": pair_x,
            "phase_control": phase_control,
            "theta": theta,
            "cosine": cosine,
            "sine": sine,
            "rotated": rotated,
            "scale": scale,
            "gate": gate,
            "temporal_next": temporal_next,
        }

    def _history(self, trace: np.ndarray, rho: np.ndarray, cosine: np.ndarray, sine: np.ndarray) -> np.ndarray:
        return _repeat_pairs(rho) * _rotate_pairs(trace, cosine, sine)

    def _next_eligibility(
        self,
        *,
        x: np.ndarray,
        temporal_state: np.ndarray,
        dynamics: dict[str, np.ndarray],
        eligibility: dict[str, np.ndarray],
    ) -> dict[str, np.ndarray]:
        rho = dynamics["rho"]
        cosine = dynamics["cosine"]
        sine = dynamics["sine"]
        scale = dynamics["scale"]
        gate = dynamics["gate"]
        rotated = dynamics["rotated"]
        phase_control = dynamics["phase_control"]
        pair_x = dynamics["pair_x"]

        dr = rho * (1.0 - rho)
        ds = -(rho * dr) / np.maximum(scale, EPS)
        decay_direct = _repeat_pairs(dr) * rotated + _repeat_pairs(ds) * gate * x

        phase_direct = _repeat_pairs(rho) * _rotate_pairs(_j_pairs(temporal_state), cosine, sine)
        gate_derivative = gate * (1.0 - gate)
        write_scale_direct = _repeat_pairs(scale) * gate_derivative * x * x
        write_bias_direct = _repeat_pairs(scale) * gate_derivative * x

        sech2 = 1.0 - np.tanh(phase_control) ** 2
        phase_scale_theta = math.pi * sech2 * pair_x
        phase_bias_theta = math.pi * sech2
        phase_scale_direct = _repeat_pairs(phase_scale_theta) * phase_direct
        phase_bias_direct = _repeat_pairs(phase_bias_theta) * phase_direct

        return {
            "decay": self._history(eligibility["decay"], rho, cosine, sine) + decay_direct,
            "phase": self._history(eligibility["phase"], rho, cosine, sine) + phase_direct,
            "write_scale": self._history(eligibility["write_scale"], rho, cosine, sine) + write_scale_direct,
            "write_bias": self._history(eligibility["write_bias"], rho, cosine, sine) + write_bias_direct,
            "phase_scale": self._history(eligibility["phase_scale"], rho, cosine, sine) + phase_scale_direct,
            "phase_bias": self._history(eligibility["phase_bias"], rho, cosine, sine) + phase_bias_direct,
        }

    def _prediction_receipt(
        self,
        *,
        new_state: np.ndarray,
        prediction_buffer: list[np.ndarray],
    ) -> tuple[list[np.ndarray], dict[str, Any]]:
        resolved: list[dict[str, Any]] = []
        for horizon in self.horizons:
            if len(prediction_buffer) < horizon:
                continue
            source = prediction_buffer[-horizon]
            prediction = self.predictors[horizon] @ source
            error = _cosine_distance(prediction, new_state)
            resolved.append({
                "horizon": horizon,
                "error": error,
                "prediction_norm": float(np.linalg.norm(prediction)),
            })
        updated = list(prediction_buffer) + [new_state.copy()]
        updated = updated[-(max(self.horizons) + 1):]
        errors = [float(item["error"]) for item in resolved]
        receipt = {
            "schema_version": "wgrnn-latent-prediction/v1",
            "resolved": resolved,
            "resolved_count": len(resolved),
            "novelty": float(np.mean(errors)) if errors else 0.0,
            "max_error": max(errors) if errors else 0.0,
            "prediction_is_not_truth": True,
            "investigation_signal_only": True,
        }
        return updated, receipt

    def _representation_receipt(self, buffer: list[np.ndarray], state: np.ndarray) -> tuple[list[np.ndarray], dict[str, Any]]:
        updated = (list(buffer) + [state.copy()])[-self.representation_capacity:]
        stack = np.stack(updated, axis=0)
        variance = np.var(stack, axis=0)
        collapse_fraction = float(np.mean(variance < 1e-4))
        return updated, {
            "schema_version": "wgrnn-representation-health/v1",
            "sample_count": len(updated),
            "mean_variance": float(np.mean(variance)),
            "minimum_variance": float(np.min(variance)),
            "collapse_fraction": collapse_fraction,
            "collapse_warning": bool(len(updated) >= 8 and collapse_fraction > 0.75),
        }

    def _forward(
        self,
        raw: np.ndarray,
        *,
        modality: str,
        runtime: dict[str, Any],
        persist_adapter: bool = False,
    ) -> dict[str, Any]:
        adapter = self.adapter(modality, raw.size, persist=persist_adapter)
        x, adapter_pre = adapter.forward(raw)
        prev_state = np.asarray(runtime["h"], dtype=np.float64)
        temporal_state = np.asarray(runtime["temporal_state"], dtype=np.float64)

        gate_pre = self.W_z @ x + self.U_z @ prev_state + self.b_z
        z = _sigmoid(gate_pre)
        candidate_pre = self.W_x @ x + self.U_h @ prev_state + self.b_h
        candidate = np.tanh(candidate_pre)
        dense_state = (1.0 - z) * prev_state + z * candidate

        temporal = self._temporal_dynamics(x, temporal_state)
        assoc_matrix = np.asarray(runtime["associative_matrix"], dtype=np.float64)
        assoc_read = self.associative.read(dense_state, matrix=assoc_matrix)
        pre_state = dense_state + self.temporal_gain * temporal["temporal_next"] + self.associative_gain * assoc_read
        new_state = np.tanh(pre_state)

        eligibility = {
            key: np.asarray(value, dtype=np.float64)
            for key, value in runtime["eligibility"].items()
        }
        next_eligibility = self._next_eligibility(
            x=x,
            temporal_state=temporal_state,
            dynamics=temporal,
            eligibility=eligibility,
        )
        next_assoc = self.associative.next_matrix(new_state, matrix=assoc_matrix)
        prediction_buffer = [np.asarray(v, dtype=np.float64) for v in runtime["prediction_buffer"]]
        next_prediction_buffer, prediction_receipt = self._prediction_receipt(
            new_state=new_state,
            prediction_buffer=prediction_buffer,
        )
        representation_buffer = [np.asarray(v, dtype=np.float64) for v in runtime["representation_buffer"]]
        next_representation_buffer, representation_receipt = self._representation_receipt(
            representation_buffer,
            new_state,
        )

        candidate_runtime = {
            "schema_version": RUNTIME_SCHEMA,
            "h": [float(v) for v in new_state],
            "temporal_state": [float(v) for v in temporal["temporal_next"]],
            "eligibility": {key: [float(v) for v in value] for key, value in next_eligibility.items()},
            "associative_matrix": [[float(v) for v in row] for row in next_assoc],
            "prediction_buffer": [[float(v) for v in row] for row in next_prediction_buffer],
            "representation_buffer": [[float(v) for v in row] for row in next_representation_buffer],
            "observation_steps": int(runtime.get("observation_steps") or 0) + 1,
            "last_prediction_receipt": prediction_receipt,
            "last_representation_receipt": representation_receipt,
        }

        return {
            "adapter": adapter,
            "raw": raw,
            "x": x,
            "adapter_pre": adapter_pre,
            "prev_state": prev_state,
            "gate_pre": gate_pre,
            "z": z,
            "candidate_pre": candidate_pre,
            "candidate": candidate,
            "dense_state": dense_state,
            "temporal": temporal,
            "assoc_read": assoc_read,
            "pre_state": pre_state,
            "new_state": new_state,
            "candidate_runtime": candidate_runtime,
            "prediction_receipt": prediction_receipt,
            "representation_receipt": representation_receipt,
        }

    def get_state(self) -> list[float]:
        return [float(value) for value in self.h]

    def set_state(self, state_vector: Iterable[float], *, observation_steps: int | None = None) -> None:
        vector = _as_vector(state_vector, name="state_vector")
        if vector.shape != (self.state_dim,):
            raise ValueError("state vector dimension mismatch")
        self.h = vector.copy()
        if observation_steps is not None:
            self.observation_steps = max(0, int(observation_steps))

    def get_runtime_state(self) -> dict[str, Any]:
        return {
            "schema_version": RUNTIME_SCHEMA,
            "h": [float(v) for v in self.h],
            "temporal_state": [float(v) for v in self.temporal_state],
            "eligibility": {
                "decay": [float(v) for v in self.decay_trace],
                "phase": [float(v) for v in self.phase_trace],
                "write_scale": [float(v) for v in self.write_scale_trace],
                "write_bias": [float(v) for v in self.write_bias_trace],
                "phase_scale": [float(v) for v in self.phase_scale_trace],
                "phase_bias": [float(v) for v in self.phase_bias_trace],
            },
            "associative_matrix": [[float(v) for v in row] for row in self.associative.matrix],
            "prediction_buffer": [[float(v) for v in row] for row in self.prediction_buffer],
            "representation_buffer": [[float(v) for v in row] for row in self.representation_buffer],
            "observation_steps": self.observation_steps,
            "last_prediction_receipt": dict(self.last_prediction_receipt),
            "last_representation_receipt": dict(self.last_representation_receipt),
        }

    def set_runtime_state(self, payload: dict[str, Any]) -> None:
        if not payload:
            self.reset_state()
            return
        if str(payload.get("schema_version") or "") != RUNTIME_SCHEMA:
            raise ValueError("unsupported recurrent runtime-state schema")
        h = _as_vector(payload.get("h") or [], name="runtime.h")
        temporal = _as_vector(payload.get("temporal_state") or [], name="runtime.temporal_state")
        if h.shape != (self.state_dim,) or temporal.shape != (self.state_dim,):
            raise ValueError("runtime recurrent state dimension mismatch")
        eligibility = payload.get("eligibility") if isinstance(payload.get("eligibility"), dict) else {}
        traces: dict[str, np.ndarray] = {}
        for key in ("decay", "phase", "write_scale", "write_bias", "phase_scale", "phase_bias"):
            value = _as_vector(eligibility.get(key) or [], name=f"runtime.eligibility.{key}")
            if value.shape != (self.state_dim,):
                raise ValueError(f"runtime eligibility trace {key} dimension mismatch")
            traces[key] = value
        matrix = np.asarray(payload.get("associative_matrix") or [], dtype=np.float64)
        if matrix.shape != (self.associative.memory_dim, self.associative.memory_dim):
            raise ValueError("runtime associative-memory matrix dimension mismatch")

        def _state_rows(name: str) -> list[np.ndarray]:
            rows: list[np.ndarray] = []
            for raw in payload.get(name) or []:
                row = _as_vector(raw, name=name)
                if row.shape != (self.state_dim,):
                    raise ValueError(f"runtime {name} state dimension mismatch")
                rows.append(row)
            return rows

        self.h = h.copy()
        self.temporal_state = temporal.copy()
        self.decay_trace = traces["decay"].copy()
        self.phase_trace = traces["phase"].copy()
        self.write_scale_trace = traces["write_scale"].copy()
        self.write_bias_trace = traces["write_bias"].copy()
        self.phase_scale_trace = traces["phase_scale"].copy()
        self.phase_bias_trace = traces["phase_bias"].copy()
        self.associative.matrix = matrix.copy()
        self.prediction_buffer = _state_rows("prediction_buffer")[-(max(self.horizons) + 1):]
        self.representation_buffer = _state_rows("representation_buffer")[-self.representation_capacity:]
        self.observation_steps = max(0, int(payload.get("observation_steps") or 0))
        self.last_prediction_receipt = dict(payload.get("last_prediction_receipt") or {})
        self.last_representation_receipt = dict(payload.get("last_representation_receipt") or {})

    def runtime_state_digest(self) -> str:
        raw = json.dumps(self.get_runtime_state(), sort_keys=True, separators=(",", ":")).encode("utf-8")
        return "shake256-512:" + hashlib.shake_256(raw).hexdigest(64)

    def reset_state(self) -> None:
        self.h = np.zeros(self.state_dim, dtype=np.float64)
        self.temporal_state = np.zeros(self.state_dim, dtype=np.float64)
        self.decay_trace = np.zeros(self.state_dim, dtype=np.float64)
        self.phase_trace = np.zeros(self.state_dim, dtype=np.float64)
        self.write_scale_trace = np.zeros(self.state_dim, dtype=np.float64)
        self.write_bias_trace = np.zeros(self.state_dim, dtype=np.float64)
        self.phase_scale_trace = np.zeros(self.state_dim, dtype=np.float64)
        self.phase_bias_trace = np.zeros(self.state_dim, dtype=np.float64)
        self.associative.matrix = np.zeros_like(self.associative.matrix)
        self.prediction_buffer: list[np.ndarray] = []
        self.representation_buffer: list[np.ndarray] = []
        self.last_prediction_receipt: dict[str, Any] = {}
        self.last_representation_receipt: dict[str, Any] = {}
        self.observation_steps = 0

    def observe(
        self,
        values: Iterable[float],
        *,
        modality: str,
        update_state: bool = True,
    ) -> dict[str, Any]:
        raw = _unit(_as_vector(values, name="values"))
        current_runtime = self.get_runtime_state()
        cache = self._forward(raw, modality=modality, runtime=current_runtime)
        candidate_runtime = cache["candidate_runtime"]
        if update_state:
            self.set_runtime_state(candidate_runtime)
        state = np.asarray(cache["new_state"], dtype=np.float64)
        traces = candidate_runtime["eligibility"]
        trace_values = np.concatenate([np.asarray(traces[key], dtype=np.float64) for key in sorted(traces)])
        rho = cache["temporal"]["rho"]
        half = np.log(0.5) / np.log(np.clip(rho, 1e-12, 1.0 - 1e-12))
        return {
            "schema_version": SCHEMA_VERSION,
            "modality": str(modality or "unknown").lower(),
            "state": [float(v) for v in state],
            "state_norm": float(np.linalg.norm(state)),
            "gate_mean": float(np.mean(np.asarray(cache["z"]))),
            "temporal_state_norm": float(np.linalg.norm(np.asarray(cache["temporal"]["temporal_next"]))),
            "eligibility_trace_rms": float(np.sqrt(np.mean(trace_values * trace_values))),
            "associative_memory_norm": float(np.linalg.norm(np.asarray(candidate_runtime["associative_matrix"]))),
            "half_life": {
                "min": float(np.min(half)),
                "median": float(np.median(half)),
                "max": float(np.max(half)),
            },
            "prediction": cache["prediction_receipt"],
            "representation_health": cache["representation_receipt"],
            "runtime_candidate": candidate_runtime,
            "runtime_candidate_digest": "shake256-512:" + hashlib.shake_256(
                json.dumps(candidate_runtime, sort_keys=True, separators=(",", ":")).encode("utf-8")
            ).hexdigest(64),
            "updated_state": bool(update_state),
            "observation_steps": int(candidate_runtime["observation_steps"]),
            **self.authority_profile,
        }

    def observe_representation_candidate(
        self, values, *, profile, max_dimension: int, max_projection_bytes: int,
    ) -> dict[str, Any]:
        """Observe an exact WG-ARP profile without granting state or training authority.

        A full profile separates equal-width encoders; existing legacy adapter
        keys and checkpoint formats remain unchanged. Caller limits are ceilings,
        not proof of an available resource lease or a verified source witness.
        """
        from dataclasses import asdict
        import struct
        from .wg_adaptive_representation_v1 import RepresentationProfile

        if type(profile) is not RepresentationProfile:
            raise ValueError("exact_representation_profile_required")
        if type(max_projection_bytes) is not int or max_projection_bytes < 1:
            raise ValueError("invalid_projection_budget")
        if type(max_dimension) is not int or not 1 <= profile.dimension <= max_dimension:
            raise ValueError("encoder_resource_dimension_ceiling")
        # Conservative estimate for the dense input projection and its bias.
        projection_bytes = 8 * self.state_dim * (profile.dimension + 1)
        if projection_bytes > max_projection_bytes:
            raise ValueError("projection_budget_exceeded")
        encoded = profile.canonical_vector(values, max_dimension=max_dimension)
        profile_data = asdict(profile)
        profile_bytes = json.dumps(profile_data, sort_keys=True, separators=(",", ":"),
                                   ensure_ascii=False, allow_nan=False).encode("utf-8")
        profile_ref = "shake256-512:" + hashlib.shake_256(
            b"XAVI/WG-ARP/RECURRENT-INPUT/v1\x00" + profile_bytes).hexdigest(64)
        adapter_mode = "arp-profile:" + profile_ref
        canonical_values = [item[0] for item in struct.iter_unpack("<f", encoded)]
        result = self.observe(canonical_values, modality=adapter_mode, update_state=False)
        return {**result, "modality": profile.modality,
                "representation_profile": profile_data, "representation_profile_ref": profile_ref,
                "representation_adapter_mode": adapter_mode,
                "vector_digest": "shake256-512:" + hashlib.shake_256(encoded).hexdigest(64),
                "projection_parameter_bytes": projection_bytes,
                "source_witness_verified": False, "execution_authorized": False,
                "training_authority": False, "production_authority": False,
                "truth_authority": False}

    def _teacher_target(self, sample: DistillationSample) -> np.ndarray:
        teacher = _as_vector(sample.teacher_vector, name="teacher_vector")
        if teacher.size == self.state_dim:
            return _unit(teacher)
        return deterministic_projection(
            teacher,
            self.state_dim,
            projection_key=f"teacher:{sample.teacher_id}",
        )

    def loss(self, sample: DistillationSample, *, prev_state: Iterable[float] | None = None) -> float:
        raw = _unit(_as_vector(sample.input_vector, name="input_vector"))
        runtime = self.get_runtime_state()
        if prev_state is not None:
            prev = _as_vector(prev_state, name="prev_state")
            if prev.shape != (self.state_dim,):
                raise ValueError("previous state dimension mismatch")
            runtime["h"] = [float(v) for v in prev]
            runtime["temporal_state"] = [float(v) for v in prev]
        cache = self._forward(raw, modality=sample.modality, runtime=runtime)
        target = self._teacher_target(sample)
        diff = np.asarray(cache["new_state"]) - target
        return float(np.mean(diff * diff))

    def _clip_gradients(self, gradients: list[np.ndarray], max_grad_norm: float) -> tuple[float, float]:
        total_norm = float(np.sqrt(sum(float(np.sum(g * g)) for g in gradients)))
        clip_scale = 1.0
        if max_grad_norm > 0.0 and total_norm > float(max_grad_norm):
            clip_scale = float(max_grad_norm) / max(total_norm, 1e-12)
        return total_norm, clip_scale

    def train_step(
        self,
        sample: DistillationSample,
        *,
        learning_rate: float = 0.01,
        prev_state: Iterable[float] | None = None,
        update_state: bool = False,
        max_grad_norm: float = 5.0,
    ) -> dict[str, Any]:
        """Candidate-training step.

        This is still a local/structured approximation. Dense recurrent gradients are
        one-step exact for the dense lane. Temporal-parameter gradients use the
        eligibility traces carried by the candidate runtime. It is intentionally not
        described as full RTRL.
        """
        lr = max(1e-6, min(float(learning_rate), 1.0))
        raw = _unit(_as_vector(sample.input_vector, name="input_vector"))
        runtime = self.get_runtime_state()
        if prev_state is not None:
            prev = _as_vector(prev_state, name="prev_state")
            if prev.shape != (self.state_dim,):
                raise ValueError("previous state dimension mismatch")
            runtime["h"] = [float(v) for v in prev]
            runtime["temporal_state"] = [float(v) for v in prev]
        target = self._teacher_target(sample)
        cache = self._forward(raw, modality=sample.modality, runtime=runtime, persist_adapter=True)
        adapter = cache["adapter"]
        assert isinstance(adapter, ModalityAdapter)
        x = np.asarray(cache["x"], dtype=np.float64)
        prev = np.asarray(cache["prev_state"], dtype=np.float64)
        z = np.asarray(cache["z"], dtype=np.float64)
        candidate = np.asarray(cache["candidate"], dtype=np.float64)
        state = np.asarray(cache["new_state"], dtype=np.float64)
        diff = state - target
        loss_before = float(np.mean(diff * diff))
        weight = max(0.0, min(float(sample.evidence_weight), 1.0))

        d_state = (2.0 / float(self.state_dim)) * diff * weight
        d_pre = d_state * (1.0 - state * state)

        d_z = d_pre * (candidate - prev)
        d_candidate = d_pre * z
        d_gate_pre = d_z * z * (1.0 - z)
        d_candidate_pre = d_candidate * (1.0 - candidate * candidate)

        grad_W_z = np.outer(d_gate_pre, x)
        grad_U_z = np.outer(d_gate_pre, prev)
        grad_b_z = d_gate_pre
        grad_W_x = np.outer(d_candidate_pre, x)
        grad_U_h = np.outer(d_candidate_pre, prev)
        grad_b_h = d_candidate_pre

        d_x = self.W_z.T @ d_gate_pre + self.W_x.T @ d_candidate_pre
        temporal = cache["temporal"]
        local_injection = _repeat_pairs(temporal["scale"]) * (
            temporal["gate"] + x * temporal["gate"] * (1.0 - temporal["gate"]) * self.write_scale
        )
        d_x += self.temporal_gain * d_pre * local_injection
        d_adapter_pre = d_x * (1.0 - x * x)
        grad_adapter_W = np.outer(d_adapter_pre, raw)
        grad_adapter_b = d_adapter_pre

        runtime_candidate = cache["candidate_runtime"]
        elig = {key: np.asarray(value, dtype=np.float64) for key, value in runtime_candidate["eligibility"].items()}
        pair_d = lambda trace: np.sum((self.temporal_gain * d_pre * trace).reshape(-1, 2), axis=1)
        grad_decay = pair_d(elig["decay"])
        grad_phase = pair_d(elig["phase"])
        grad_write_scale = self.temporal_gain * d_pre * elig["write_scale"]
        grad_write_bias = self.temporal_gain * d_pre * elig["write_bias"]
        grad_phase_scale = pair_d(elig["phase_scale"])
        grad_phase_bias = pair_d(elig["phase_bias"])

        gradients = [
            grad_W_z, grad_U_z, grad_b_z, grad_W_x, grad_U_h, grad_b_h,
            grad_adapter_W, grad_adapter_b, grad_decay, grad_phase,
            grad_write_scale, grad_write_bias, grad_phase_scale, grad_phase_bias,
        ]
        gradient_norm, clip_scale = self._clip_gradients(gradients, max_grad_norm)

        self.W_z -= lr * clip_scale * grad_W_z
        self.U_z -= lr * clip_scale * grad_U_z
        self.b_z -= lr * clip_scale * grad_b_z
        self.W_x -= lr * clip_scale * grad_W_x
        self.U_h -= lr * clip_scale * grad_U_h
        self.b_h -= lr * clip_scale * grad_b_h
        adapter.weight -= lr * clip_scale * grad_adapter_W
        adapter.bias -= lr * clip_scale * grad_adapter_b
        self.decay_logits -= lr * clip_scale * grad_decay
        self.phase -= lr * clip_scale * grad_phase
        self.write_scale -= lr * clip_scale * grad_write_scale
        self.write_bias -= lr * clip_scale * grad_write_bias
        self.phase_scale -= lr * clip_scale * grad_phase_scale
        self.phase_bias -= lr * clip_scale * grad_phase_bias

        cache_after = self._forward(raw, modality=sample.modality, runtime=runtime, persist_adapter=True)
        state_after = np.asarray(cache_after["new_state"], dtype=np.float64)
        loss_after = float(np.mean((state_after - target) ** 2))
        if update_state:
            self.set_runtime_state(cache_after["candidate_runtime"])

        self.train_steps += 1
        return {
            "schema_version": SCHEMA_VERSION,
            "train_step": self.train_steps,
            "modality": sample.modality,
            "teacher_id": sample.teacher_id,
            "provenance_digest": sample.provenance_digest,
            "evidence_weight": weight,
            "learning_rate": lr,
            "loss_before": loss_before,
            "loss_after": loss_after,
            "improved": loss_after <= loss_before + 1e-15,
            "gradient_norm": gradient_norm,
            "gradient_clip_scale": clip_scale,
            "structured_trace_gradient": True,
            "full_rtrl_claim": False,
            "updated_recurrent_state": bool(update_state),
            **self.authority_profile,
        }

    def apply_witnessed_trace_credit(
        self,
        *,
        teacher_vector: Iterable[float],
        learning_receipt: dict[str, Any],
        learning_rate: float = 0.005,
        max_grad_norm: float = 5.0,
    ) -> dict[str, Any]:
        """Apply delayed temporal credit to a candidate core only.

        Callers must pass the external learning-gate receipt. No neural field in this
        object can self-authorize this method.
        """
        if not bool(learning_receipt.get("candidate_training_eligible")):
            raise RuntimeError("trace credit requires candidate_training_eligible learning receipt")
        target = _as_vector(teacher_vector, name="teacher_vector")
        if target.size != self.state_dim:
            target = deterministic_projection(target, self.state_dim, projection_key="trace-credit-target")
        target = _unit(target)
        state = self.h.copy()
        error = state - target
        d_state = (2.0 / float(self.state_dim)) * error
        traces = {
            "decay": self.decay_trace,
            "phase": self.phase_trace,
            "write_scale": self.write_scale_trace,
            "write_bias": self.write_bias_trace,
            "phase_scale": self.phase_scale_trace,
            "phase_bias": self.phase_bias_trace,
        }
        pair_d = lambda trace: np.sum((self.temporal_gain * d_state * trace).reshape(-1, 2), axis=1)
        gradients = {
            "decay": pair_d(traces["decay"]),
            "phase": pair_d(traces["phase"]),
            "write_scale": self.temporal_gain * d_state * traces["write_scale"],
            "write_bias": self.temporal_gain * d_state * traces["write_bias"],
            "phase_scale": pair_d(traces["phase_scale"]),
            "phase_bias": pair_d(traces["phase_bias"]),
        }
        flat = list(gradients.values())
        gradient_norm, clip_scale = self._clip_gradients(flat, max_grad_norm)
        lr = max(1e-6, min(float(learning_rate), 1.0))
        self.decay_logits -= lr * clip_scale * gradients["decay"]
        self.phase -= lr * clip_scale * gradients["phase"]
        self.write_scale -= lr * clip_scale * gradients["write_scale"]
        self.write_bias -= lr * clip_scale * gradients["write_bias"]
        self.phase_scale -= lr * clip_scale * gradients["phase_scale"]
        self.phase_bias -= lr * clip_scale * gradients["phase_bias"]

        predictor_updates: list[dict[str, Any]] = []
        for horizon in self.horizons:
            if len(self.prediction_buffer) < horizon:
                continue
            source = self.prediction_buffer[-horizon]
            prediction = self.predictors[horizon] @ source
            pred_error = prediction - target
            gradient = np.outer((2.0 / self.state_dim) * pred_error, source)
            pred_norm, pred_clip = self._clip_gradients([gradient], max_grad_norm)
            self.predictors[horizon] -= lr * pred_clip * gradient
            predictor_updates.append({
                "horizon": horizon,
                "gradient_norm": pred_norm,
                "clip_scale": pred_clip,
            })

        self.train_steps += 1
        return {
            "schema_version": "wgrnn-witnessed-trace-credit/v1",
            "authorized_by_external_learning_gate": True,
            "learning_receipt_digest": str(learning_receipt.get("receipt_digest") or ""),
            "gradient_norm": gradient_norm,
            "gradient_clip_scale": clip_scale,
            "predictor_updates": predictor_updates,
            "structured_trace_approximation": True,
            "full_rtrl_claim": False,
            "live_runtime_authority": False,
            **self.authority_profile,
        }

    def train_samples(
        self,
        samples: Iterable[DistillationSample],
        *,
        epochs: int = 1,
        learning_rate: float = 0.01,
        reset_state_each_sample: bool = True,
    ) -> dict[str, Any]:
        rows = list(samples)
        if not rows:
            raise ValueError("at least one distillation sample is required")
        epochs = max(1, min(int(epochs), 10000))
        losses: list[float] = []
        for _ in range(epochs):
            if not reset_state_each_sample:
                self.reset_state()
            for sample in rows:
                if reset_state_each_sample:
                    self.reset_state()
                result = self.train_step(
                    sample,
                    learning_rate=learning_rate,
                    prev_state=None,
                    update_state=not reset_state_each_sample,
                )
                losses.append(float(result["loss_after"]))
        return {
            "schema_version": SCHEMA_VERSION,
            "epochs": epochs,
            "sample_count": len(rows),
            "optimization_steps": len(losses),
            "first_loss": losses[0],
            "final_loss": losses[-1],
            "minimum_loss": min(losses),
            "train_steps": self.train_steps,
            "structured_eligibility_training": True,
            **self.authority_profile,
        }

    def _parameter_arrays(self) -> dict[str, np.ndarray]:
        arrays: dict[str, np.ndarray] = {
            "W_z": self.W_z,
            "U_z": self.U_z,
            "b_z": self.b_z,
            "W_x": self.W_x,
            "U_h": self.U_h,
            "b_h": self.b_h,
            "decay_logits": self.decay_logits,
            "phase": self.phase,
            "write_scale": self.write_scale,
            "write_bias": self.write_bias,
            "phase_scale": self.phase_scale,
            "phase_bias": self.phase_bias,
            **self.associative.parameter_arrays(),
        }
        for horizon in self.horizons:
            arrays[f"predictor_h{horizon}"] = self.predictors[horizon]
        for index, key in enumerate(sorted(self.adapters)):
            adapter = self.adapters[key]
            arrays[f"adapter_{index}_weight"] = adapter.weight
            arrays[f"adapter_{index}_bias"] = adapter.bias
        return arrays

    def parameter_digest(self) -> str:
        digest = hashlib.shake_256()
        metadata = {
            "schema_version": SCHEMA_VERSION,
            "state_dim": self.state_dim,
            "seed": self.seed,
            "horizons": self.horizons,
            "min_half_life": self.min_half_life,
            "max_half_life": self.max_half_life,
            "memory_dim": self.associative.memory_dim,
        }
        digest.update(json.dumps(metadata, sort_keys=True, separators=(",", ":")).encode("utf-8"))
        for name, array in sorted(self._parameter_arrays().items()):
            digest.update(name.encode("utf-8"))
            digest.update(np.ascontiguousarray(array, dtype=np.float64).tobytes())
        return "shake256-512:" + digest.hexdigest(64)

    def checkpoint_metadata(self) -> dict[str, Any]:
        adapter_rows = []
        for index, key in enumerate(sorted(self.adapters)):
            adapter = self.adapters[key]
            adapter_rows.append({
                "index": index,
                "key": key,
                "modality": adapter.modality,
                "input_dim": adapter.input_dim,
                "latent_dim": adapter.latent_dim,
            })
        return {
            **self.authority_profile,
            "schema_version": CHECKPOINT_SCHEMA,
            "core_schema_version": SCHEMA_VERSION,
            "state_dim": self.state_dim,
            "seed": self.seed,
            "train_steps": self.train_steps,
            "horizons": list(self.horizons),
            "min_half_life": self.min_half_life,
            "max_half_life": self.max_half_life,
            "memory_dim": self.associative.memory_dim,
            "temporal_gain": self.temporal_gain,
            "associative_gain": self.associative_gain,
            "adapters": adapter_rows,
            "runtime_state_embedded": False,
        }

    @staticmethod
    def _checkpoint_digest(metadata_raw: bytes, arrays: dict[str, np.ndarray]) -> str:
        digest = hashlib.shake_256()
        digest.update(metadata_raw)
        for name in sorted(arrays):
            digest.update(name.encode("utf-8"))
            digest.update(np.ascontiguousarray(arrays[name]).tobytes())
        return "shake256-512:" + digest.hexdigest(64)

    @staticmethod
    def _fsync_directory(path: Path) -> None:
        flags = os.O_RDONLY | getattr(os, "O_DIRECTORY", 0)
        fd = os.open(path, flags)
        try:
            os.fsync(fd)
        finally:
            os.close(fd)

    @staticmethod
    def _fsync_file(path: Path) -> None:
        fd = os.open(path, os.O_RDONLY)
        try:
            os.fsync(fd)
        finally:
            os.close(fd)

    def save_checkpoint(self, path: str | Path) -> dict[str, Any]:
        target = Path(path)
        target.parent.mkdir(parents=True, exist_ok=True)
        arrays = self._parameter_arrays()
        metadata = self.checkpoint_metadata()
        metadata_raw = json.dumps(metadata, sort_keys=True, separators=(",", ":")).encode("utf-8")
        tmp_npz = target.with_suffix(target.suffix + ".tmp.npz")
        tmp_meta = target.with_suffix(target.suffix + ".tmp.json")
        final_npz = target.with_suffix(target.suffix + ".npz")
        final_meta = target.with_suffix(target.suffix + ".json")
        try:
            np.savez_compressed(tmp_npz, **arrays)
            tmp_meta.write_bytes(metadata_raw)
            # Persist file contents before exposing either name. The pair is not
            # a single-filesystem transaction, so readers still verify the
            # checkpoint digest and fail closed if a crash interrupts the pair.
            self._fsync_file(tmp_npz)
            self._fsync_file(tmp_meta)
            checkpoint_digest = self._checkpoint_digest(metadata_raw, arrays)
            os.replace(tmp_npz, final_npz)
            os.replace(tmp_meta, final_meta)
            self._fsync_directory(target.parent)
        finally:
            for tmp in (tmp_npz, tmp_meta):
                if tmp.exists():
                    tmp.unlink()
        return {
            **self.authority_profile,
            "schema_version": CHECKPOINT_SCHEMA,
            "checkpoint": str(final_npz),
            "metadata": str(final_meta),
            "checkpoint_digest": checkpoint_digest,
            "runtime_state_embedded": False,
        }

    @classmethod
    def load_checkpoint(
        cls,
        path: str | Path,
        *,
        expected_digest: str | None = None,
    ) -> "LearnedWGRNNCore":
        target = Path(path)
        npz_path = target.with_suffix(target.suffix + ".npz")
        meta_path = target.with_suffix(target.suffix + ".json")
        metadata_raw = meta_path.read_bytes()
        metadata = json.loads(metadata_raw)
        if metadata.get("schema_version") != CHECKPOINT_SCHEMA:
            raise ValueError("unsupported learned-core checkpoint schema")
        with np.load(npz_path, allow_pickle=False) as data:
            arrays = {name: np.asarray(data[name]).copy() for name in data.files}
        actual_digest = cls._checkpoint_digest(metadata_raw, arrays)
        if expected_digest is not None and str(expected_digest) != actual_digest:
            raise ValueError("learned-core checkpoint digest mismatch")

        core = cls(
            int(metadata["state_dim"]),
            seed=int(metadata.get("seed") or 7),
            min_half_life=float(metadata.get("min_half_life") or 2.0),
            max_half_life=float(metadata.get("max_half_life") or 4096.0),
            horizons=metadata.get("horizons") or DEFAULT_HORIZONS,
            memory_dim=int(metadata.get("memory_dim") or max(16, min(64, int(metadata["state_dim"]) // 8))),
            temporal_gain=float(metadata.get("temporal_gain") or 0.5),
            associative_gain=float(metadata.get("associative_gain") or 0.25),
        )
        for name in (
            "W_z", "U_z", "b_z", "W_x", "U_h", "b_h",
            "decay_logits", "phase", "write_scale", "write_bias", "phase_scale", "phase_bias",
        ):
            setattr(core, name, np.asarray(arrays[name], dtype=np.float64).copy())
        for name, target_array in (
            ("assoc_W_key", "W_key"),
            ("assoc_W_query", "W_query"),
            ("assoc_W_value", "W_value"),
            ("assoc_W_out", "W_out"),
            ("assoc_forget_logit", "forget_logit"),
            ("assoc_rate_logit", "rate_logit"),
        ):
            setattr(core.associative, target_array, np.asarray(arrays[name], dtype=np.float64).copy())
        for horizon in core.horizons:
            core.predictors[horizon] = np.asarray(arrays[f"predictor_h{horizon}"], dtype=np.float64).copy()
        for row in metadata.get("adapters") or []:
            index = int(row["index"])
            key = str(row["key"])
            adapter = ModalityAdapter(
                modality=str(row["modality"]),
                input_dim=int(row["input_dim"]),
                latent_dim=int(row["latent_dim"]),
                seed=_seed_from_text(f"{core.seed}|adapter|{key}"),
            )
            adapter.weight = np.asarray(arrays[f"adapter_{index}_weight"], dtype=np.float64).copy()
            adapter.bias = np.asarray(arrays[f"adapter_{index}_bias"], dtype=np.float64).copy()
            core.adapters[key] = adapter
        core.train_steps = max(0, int(metadata.get("train_steps") or 0))
        core.reset_state()
        return core

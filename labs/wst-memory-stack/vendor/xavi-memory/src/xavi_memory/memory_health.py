from __future__ import annotations

import math
from typing import Any, Iterable

import numpy as np

HEALTH_SCHEMA_VERSION = "xavi-memory-health/v1"


def state_health(values: Iterable[float], *, top_k: int = 8) -> dict[str, Any]:
    """Numerical concentration diagnostics for a recurrent state.

    These metrics are diagnostic only. They do not confer authority and do not
    silently mutate the live recurrent state.
    """
    vector = np.asarray([float(v) for v in values], dtype=np.float64)
    n = int(vector.size)
    if n < 1:
        return {
            "schema_version": HEALTH_SCHEMA_VERSION,
            "dimension": 0,
            "finite": True,
            "l2_norm": 0.0,
            "linf_norm": 0.0,
            "rms": 0.0,
            "top_k": 0,
            "top_energy_concentration": 0.0,
            "peak_rms_ratio": 0.0,
        }
    finite = bool(np.isfinite(vector).all())
    safe = np.nan_to_num(vector, nan=0.0, posinf=0.0, neginf=0.0)
    squares = safe * safe
    energy = float(np.sum(squares))
    l2 = float(math.sqrt(max(energy, 0.0)))
    linf = float(np.max(np.abs(safe)))
    rms = float(math.sqrt(energy / float(n))) if n else 0.0
    k = max(1, min(int(top_k), n))
    if energy > 1e-24:
        top_energy = float(np.partition(squares, n - k)[n - k :].sum())
        concentration = top_energy / energy
    else:
        concentration = 0.0
    peak_rms = linf / rms if rms > 1e-12 else 0.0
    return {
        "schema_version": HEALTH_SCHEMA_VERSION,
        "dimension": n,
        "finite": finite,
        "l2_norm": l2,
        "linf_norm": linf,
        "rms": rms,
        "top_k": k,
        "top_energy_concentration": float(concentration),
        "peak_rms_ratio": float(peak_rms),
    }


def radial_neutralize(values: Iterable[float], *, norm_bound: float) -> list[float]:
    """Softly bound an anchor vector while preserving its direction.

    Uses tau*tanh(||v||/tau)/||v||. This is intended for explicit anchor or
    health-transfer boundaries, never as an implicit per-operation clamp.
    """
    vector = np.asarray([float(v) for v in values], dtype=np.float64)
    tau = float(norm_bound)
    if tau <= 0.0:
        raise ValueError("norm_bound must be positive")
    norm = float(np.linalg.norm(vector))
    if norm <= 1e-12:
        return [float(v) for v in vector]
    scale = (tau * math.tanh(norm / tau)) / norm
    return [float(v) for v in (vector * scale)]

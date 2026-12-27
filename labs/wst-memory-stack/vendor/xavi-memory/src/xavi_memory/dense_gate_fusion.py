from __future__ import annotations

"""Exact stacked dense-gate evaluation for the learned WG-RNN core.

Two gate/candidate equations of the form
    a = W_a x + U_a h + b_a
    c = W_c x + U_c h + b_c
can share two stacked matvecs instead of four independent matvecs. The row-wise
equations are preserved, but BLAS may choose a different accumulation kernel for the
stacked matrices, so last-bit floating-point differences are possible. This helper
therefore remains a candidate optimization requiring witnessed parity/canary before
promotion and has no learning, truth, pruning, or promotion authority.
"""

from dataclasses import dataclass
from typing import Iterable, Sequence, Any

import numpy as np

PROFILE_ID = "xavi-learned-core-dense-gate-fusion/v1"


class DenseGateFusionError(ValueError):
    pass


def _matrix(value: Sequence[Sequence[float]] | np.ndarray, name: str) -> np.ndarray:
    a = np.asarray(value, dtype=np.float64)
    if a.ndim != 2 or min(a.shape, default=0) < 1 or not np.all(np.isfinite(a)):
        raise DenseGateFusionError(f"{name} must be a finite nonempty matrix")
    return a


def _vector(value: Iterable[float] | np.ndarray, expected: int, name: str) -> np.ndarray:
    a = np.asarray(value, dtype=np.float64)
    if a.ndim != 1 or a.shape[0] != expected or not np.all(np.isfinite(a)):
        raise DenseGateFusionError(f"{name} must be a finite vector of length {expected}")
    return a


@dataclass(frozen=True)
class FusedDenseGatePair:
    input_weight: np.ndarray
    recurrent_weight: np.ndarray
    bias: np.ndarray
    output_dim: int
    input_dim: int
    state_dim: int

    def forward(self, x: Iterable[float] | np.ndarray, h: Iterable[float] | np.ndarray) -> tuple[np.ndarray, np.ndarray]:
        xv = _vector(x, self.input_dim, "x")
        hv = _vector(h, self.state_dim, "h")
        joined = self.input_weight @ xv + self.recurrent_weight @ hv + self.bias
        return joined[: self.output_dim], joined[self.output_dim :]

    def metadata(self) -> dict[str, Any]:
        return {
            "profile_id": PROFILE_ID,
            "output_dim_per_branch": self.output_dim,
            "input_dim": self.input_dim,
            "state_dim": self.state_dim,
            "legacy_matvec_count": 4,
            "fused_matvec_count": 2,
            "equations_changed": False,
            "bitwise_equivalence_claimed": False,
            "floating_point_order_may_differ": True,
            "witnessed_parity_required_before_promotion": True,
            "parameter_authority": False,
            "truth_authority": False,
            "pruning_authority": False,
            "promotion_authority": False,
        }


def compile_gate_pair(
    W_first: Sequence[Sequence[float]] | np.ndarray,
    U_first: Sequence[Sequence[float]] | np.ndarray,
    b_first: Iterable[float] | np.ndarray,
    W_second: Sequence[Sequence[float]] | np.ndarray,
    U_second: Sequence[Sequence[float]] | np.ndarray,
    b_second: Iterable[float] | np.ndarray,
) -> FusedDenseGatePair:
    w1 = _matrix(W_first, "W_first")
    u1 = _matrix(U_first, "U_first")
    w2 = _matrix(W_second, "W_second")
    u2 = _matrix(U_second, "U_second")
    if w1.shape != w2.shape:
        raise DenseGateFusionError("input gate matrices must have identical shapes")
    if u1.shape != u2.shape:
        raise DenseGateFusionError("recurrent gate matrices must have identical shapes")
    out_dim, input_dim = map(int, w1.shape)
    u_out, state_dim = map(int, u1.shape)
    if u_out != out_dim:
        raise DenseGateFusionError("input and recurrent gate output dimensions must match")
    b1 = _vector(b_first, out_dim, "b_first")
    b2 = _vector(b_second, out_dim, "b_second")
    wi = np.vstack((w1, w2))
    wr = np.vstack((u1, u2))
    bias = np.concatenate((b1, b2))
    wi.flags.writeable = False
    wr.flags.writeable = False
    bias.flags.writeable = False
    return FusedDenseGatePair(wi, wr, bias, out_dim, input_dim, state_dim)

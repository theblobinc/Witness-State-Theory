from __future__ import annotations

from typing import Any, Iterable, Protocol, runtime_checkable


@runtime_checkable
class RecurrentBackend(Protocol):
    """Structural contract for a non-authoritative recurrent transition backend.

    The backend may carry recurrent state, structured eligibility traces, fast
    associative memory and prediction buffers. Those are runtime state, not model
    parameters and not authority. Xavi Memory installs a candidate runtime state only
    after its external witness/CAS/PostgreSQL commit succeeds.
    """

    state_dim: int
    observation_steps: int

    @property
    def authority_profile(self) -> dict[str, Any]: ...

    @property
    def backend_profile(self) -> dict[str, Any]: ...

    def observe(
        self,
        raw_vector: Iterable[float],
        *,
        modality: str,
        update_state: bool = True,
    ) -> dict[str, Any]: ...

    def get_state(self) -> list[float]: ...

    def reset_state(self) -> None: ...

    def set_state(
        self,
        state_vector: Iterable[float],
        *,
        observation_steps: int | None = None,
    ) -> None: ...

    def get_runtime_state(self) -> dict[str, Any]: ...

    def set_runtime_state(self, payload: dict[str, Any]) -> None: ...

    def runtime_state_digest(self) -> str: ...

    def parameter_digest(self) -> str: ...

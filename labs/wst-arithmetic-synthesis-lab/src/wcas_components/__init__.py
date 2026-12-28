# SPDX-License-Identifier: MIT
"""WCAS differential component library.

The reference implementation of the differential-amplifier component
family as mapped in campaign/DIFFERENTIAL_METHOD.md (the contract; this
package is the shared implementation the labs bind to -- shared
capabilities are shared services, never per-lab installs).

Components:
  core      -- WitnessedPair + TypedDelta differencing (the differential
               core; the fully-differential pair discipline).
  gates     -- ZeroDifferenceGate, ThresholdDifferenceGate,
               DiscrepancyAmplifyingGate (section 7 gate topology).
  schmitt   -- SchmittTransition (hysteresis state transitions).
  probe     -- CalibratedProbe (positive-control measurement).
  observer  -- NonDestructiveObserver (read-only receipt collection).
  isolation -- IsolationChannel (allowlisted cross-lab staging).
"""

from .core import (
    ABSENT,
    Mismatch,
    TypedDelta,
    TypedValue,
    WitnessedPair,
    difference,
    pair_difference,
    sha256_hex,
    tv,
    typed_match,
)
from .gates import (
    DiscrepancyAmplifyingGate,
    GateReceipt,
    ThresholdDifferenceGate,
    ZeroDifferenceGate,
)
from .isolation import IsolationChannel, IsolationError
from .observer import READ_ONLY_API, NonDestructiveObserver
from .probe import CalibratedProbe, ProbeReport
from .schmitt import SchmittTransition, Transition, single_threshold_flips

__version__ = "1.0.0"

__all__ = [
    "ABSENT",
    "Mismatch",
    "TypedDelta",
    "TypedValue",
    "WitnessedPair",
    "difference",
    "pair_difference",
    "sha256_hex",
    "tv",
    "typed_match",
    "DiscrepancyAmplifyingGate",
    "GateReceipt",
    "ThresholdDifferenceGate",
    "ZeroDifferenceGate",
    "IsolationChannel",
    "IsolationError",
    "READ_ONLY_API",
    "NonDestructiveObserver",
    "CalibratedProbe",
    "ProbeReport",
    "SchmittTransition",
    "Transition",
    "single_threshold_flips",
]

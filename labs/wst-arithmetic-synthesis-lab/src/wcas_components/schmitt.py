# SPDX-License-Identifier: MIT
"""SchmittTransition -- the component family's Schmitt trigger.

This is the one component with no counterpart in the stack's existing
practice: our state transitions (front-door trips, node states, verdicts)
used single thresholds, and single thresholds chatter -- the Dec 27, 2026
front-door record is the specimen, with trip and recovery declarations
flapping on successive samples. A Schmitt transition carries SEPARATE
enter/exit thresholds plus dwell counts (consecutive samples required in
the target zone), so boundary noise cannot flip a state. The oscillations
it suppresses are counted in its receipt: rejected chatter is recorded
data, not silence.

Thresholds are exact (int or Fraction); no float evidence is accepted, so
a transition record never depends on rounding.
"""
from dataclasses import dataclass
from fractions import Fraction


@dataclass(frozen=True)
class Transition:
    from_state: str
    to_state: str
    index: int
    evidence: object


def _exact(x):
    if isinstance(x, float):
        raise TypeError("evidence and thresholds must be exact (int or Fraction), not float")
    return Fraction(x)


def single_threshold_flips(samples, threshold):
    """The naive comparator baseline: number of output changes of the
    single-threshold signal (sample >= threshold) across the sequence,
    counting the first crossing from the initial low output."""
    t = _exact(threshold)
    flips = 0
    prev = False
    for x in samples:
        cur = _exact(x) >= t
        if cur != prev:
            flips += 1
            prev = cur
    return flips


class SchmittTransition:
    """Two-state machine with hysteresis.

    - Enter zone: evidence >= enter_threshold, sustained enter_dwell
      consecutive samples -> transition low_state -> high_state.
    - Exit zone: evidence <= exit_threshold, sustained exit_dwell
      consecutive samples -> transition high_state -> low_state.
    - Band samples (exit_threshold < x < enter_threshold) hold the state
      and reset both dwell runs.
    """

    def __init__(
        self,
        name,
        enter_threshold,
        exit_threshold,
        enter_dwell=1,
        exit_dwell=1,
        low_state="below",
        high_state="above",
    ):
        self.name = name
        self.enter_threshold = _exact(enter_threshold)
        self.exit_threshold = _exact(exit_threshold)
        if not self.exit_threshold < self.enter_threshold:
            raise ValueError("exit_threshold must be strictly below enter_threshold")
        if enter_dwell < 1 or exit_dwell < 1:
            raise ValueError("dwell counts must be >= 1")
        self.enter_dwell = enter_dwell
        self.exit_dwell = exit_dwell
        self.low_state = low_state
        self.high_state = high_state
        self.state = low_state
        self._enter_run = 0
        self._exit_run = 0
        self._index = 0
        self._transitions = []
        self._flip_indices = []

    def feed(self, evidence):
        """Feed one evidence sample. Returns a Transition when the active
        threshold discipline fires, else None."""
        x = _exact(evidence)
        i = self._index
        self._index += 1
        # Track the naive comparator (threshold = enter_threshold) so the
        # receipt can report how much chatter the hysteresis rejected.
        naive_high = x >= self.enter_threshold
        if self._index == 1:
            self._naive_prev = False
        if naive_high != self._naive_prev:
            self._flip_indices.append(i)
            self._naive_prev = naive_high
        if x >= self.enter_threshold:
            self._enter_run += 1
            self._exit_run = 0
        elif x <= self.exit_threshold:
            self._exit_run += 1
            self._enter_run = 0
        else:
            self._enter_run = 0
            self._exit_run = 0
        if self.state == self.low_state and self._enter_run >= self.enter_dwell:
            return self._fire(self.high_state, i, evidence)
        if self.state == self.high_state and self._exit_run >= self.exit_dwell:
            return self._fire(self.low_state, i, evidence)
        return None

    def _fire(self, to_state, index, evidence):
        t = Transition(self.state, to_state, index, evidence)
        self.state = to_state
        self._enter_run = 0
        self._exit_run = 0
        self._transitions.append(t)
        return t

    def receipt(self):
        """Transition record, including the chatter accounting: comparator
        flips observed vs transitions emitted; the difference is the
        suppressed oscillation count."""
        flips = len(self._flip_indices)
        emitted = len(self._transitions)
        return {
            "name": self.name,
            "state": self.state,
            "transitions": [
                {
                    "from": t.from_state,
                    "to": t.to_state,
                    "index": t.index,
                    "evidence": str(t.evidence),
                }
                for t in self._transitions
            ],
            "comparator_flips": flips,
            "transitions_emitted": emitted,
            "suppressed_oscillations": flips - emitted,
            "comparator_flip_indices": list(self._flip_indices),
        }

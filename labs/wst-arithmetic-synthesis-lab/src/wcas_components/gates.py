# SPDX-License-Identifier: MIT
"""Differential gates -- campaign/DIFFERENTIAL_METHOD.md section 7.

A differential gate's decision is a function of a pair's typed difference
alone; it is indifferent to the absolute values on either side except as the
difference records them. Three classes are implemented: (a) zero-difference,
(b) threshold-difference, (c) discrepancy-amplifying. Every evaluation logs
a GateReceipt carrying the inputs' ids, a delta summary, and the decision --
the records the CMRR-analogue accounting of section 2 is counted from.

Authorization gates are deliberately NOT modelled here: section 7 -- a
difference is a relation between artifacts, authority is not, and no pairing
of documents manufactures it.
"""
from dataclasses import dataclass

from .core import difference, sha256_hex, tv


@dataclass(frozen=True)
class GateReceipt:
    gate_class: str
    gate_id: str
    left_id: str
    right_id: str
    decision: str
    delta_summary: dict
    detail: dict

    def to_dict(self):
        return {
            "gate_class": self.gate_class,
            "gate_id": self.gate_id,
            "left_id": self.left_id,
            "right_id": self.right_id,
            "decision": self.decision,
            "delta_summary": self.delta_summary,
            "detail": self.detail,
        }


class ZeroDifferenceGate:
    """Pass iff the typed difference is empty. Instances in the topology:
    the sha-match landing gate (intended vs landed bytes) and the Lean
    modular equivalence gate (axiom audit diffed against the previous
    gate's receipts, diff exactly 0)."""

    gate_class = "zero-difference"

    def __init__(self, gate_id):
        self.gate_id = gate_id

    def evaluate(self, left_id, right_id, delta):
        decision = "pass" if delta.is_empty else "fail"
        return GateReceipt(
            self.gate_class,
            self.gate_id,
            left_id,
            right_id,
            decision,
            delta.summary(),
            {"probes": delta.probes()},
        )

    def evaluate_bytes(self, left_id, right_id, intended, landed):
        """The sha-match landing form: the pair is (sha256, length) typed
        records of the intended and the landed bytes."""
        left = {
            "sha256": tv("sha256", sha256_hex(intended)),
            "length": tv("int", len(intended)),
        }
        right = {
            "sha256": tv("sha256", sha256_hex(landed)),
            "length": tv("int", len(landed)),
        }
        return self.evaluate(left_id, right_id, difference(left, right))


class ThresholdDifferenceGate:
    """Pass iff a signed difference crosses a stated threshold AND a
    verifier predicate holds. Instance: the Prize collector gate -- a
    candidate ships iff it is strictly shorter than the incumbent
    (signed difference = incumbent - candidate > 0) and exactly verified.
    The decision is a function of the difference and the verdict, never of
    the candidate's absolute size; the incumbent is a moving ratchet.

    The component family's plain comparator is this gate with threshold 0
    and a boolean verifier -- it is not built separately (see README).
    """

    gate_class = "threshold-difference"

    def __init__(self, gate_id, threshold=0):
        self.gate_id = gate_id
        self.threshold = threshold

    def evaluate(self, left_id, right_id, signed_difference, payload, verifier):
        verified = bool(verifier(payload))
        crossed = signed_difference > self.threshold
        decision = "pass" if (crossed and verified) else "hold"
        summary = {
            "common": 0,
            "mismatches": 0 if decision == "pass" else 1,
            "kinds": {} if decision == "pass" else {"threshold-or-verifier": 1},
        }
        return GateReceipt(
            self.gate_class,
            self.gate_id,
            left_id,
            right_id,
            decision,
            summary,
            {
                "signed_difference": signed_difference,
                "threshold": self.threshold,
                "verified": verified,
            },
        )


class DiscrepancyAmplifyingGate:
    """A nonempty difference does not fail the work; it escalates it. Where
    two independent routes disagree, the gate passes NEITHER route: it emits
    the delta's cheapest probe and suspends both routes' claims until the
    discrepancy resolves to a named cause (the Collatz step79 form;
    DIFFERENTIAL_METHOD.md sections 4 and 7c). Agreement passes both routes
    and neither is re-run."""

    gate_class = "discrepancy-amplifying"

    def __init__(self, gate_id):
        self.gate_id = gate_id

    def evaluate(self, route_a_id, route_b_id, delta):
        if delta.is_empty:
            return GateReceipt(
                self.gate_class,
                self.gate_id,
                route_a_id,
                route_b_id,
                "agree",
                delta.summary(),
                {"suspended": [], "probe": None, "probes": []},
            )
        probes = delta.probes()
        return GateReceipt(
            self.gate_class,
            self.gate_id,
            route_a_id,
            route_b_id,
            "escalate",
            delta.summary(),
            {
                "suspended": [route_a_id, route_b_id],
                "probe": probes[0] if probes else None,
                "probes": probes,
            },
        )

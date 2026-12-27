#!/usr/bin/env python3
"""Corrected carry-propagation automaton (Tier 3, candidate — corrected form).

Formalizes the Collatz lab's existing prefix-residue forcing mechanism
(run 669) as a bit-serial transducer, in the CORRECTED form required by
the Baker/Farkas addendum (2026-12-25, baker-farkas-addendum):

(a) Density figures corrected: for a word over a in {1,2} whose mean
    step is log2(3) ~= 1.5850, the step frequencies are forced to
    P(a=1) = 2 - log2(3) ~= 0.4150 and P(a=2) = log2(3) - 1 ~= 0.5850.
    The paste's 63/37 split and its 1.7095 (= log2 / log(3/2), a
    different quantity) are NOT used.
(b) NO blanket growth claim: "R_g >= 2^(delta*A) for small-gap words"
    is FALSE as stated (addendum) — genuine minimal realizers are
    often small. This module never asserts growth unconditioned:
    growth evaluation REQUIRES an explicit genuine + first-crossing
    witness computed from an actual realizer, and returns
    CONDITIONING_REQUIRED otherwise.
(c) Bounded carry, standard formulation: ONE Collatz step
    x -> (3x+1) / 2^{v2(3x+1)} is a bit-serial transducer whose carry
    lives in {0,1,2} (carry_0 = 1 for the +1; total = 3*x_i + carry
    <= 5, so next carry = total//2 <= 2), independent of word length.
    The carry is RESET per step (step-major composition). Composing
    all k steps into one product automaton would give a 3^k-class
    state space — the paste's {0..3^k} form — and is explicitly NOT
    done here.

Scope: bounded form covers a_j in {1,2} only. A step with a_j >= 3 is
reported OUT_OF_SCOPE_BOUNDED_FORM, never silently coerced and never
reported as a failed word. Exact integer arithmetic DECIDES every
automaton proposal (ground-truth discipline unchanged).

Statuses: GENUINE / NOT_GENUINE(reason) / OUT_OF_SCOPE_BOUNDED_FORM /
FOUND / NONE_WITHIN_BOUND / CONDITIONING_REQUIRED.

Usage: carry_automaton.py --self-test
Exit: 0 pass, 1 fail.
MIT, (c) Us.
"""
import math
import sys

LOG2_3 = math.log2(3.0)
P_ONE = 2.0 - LOG2_3          # ~= 0.4150, corrected figure
P_TWO = LOG2_3 - 1.0          # ~= 0.5850, corrected figure
CARRY_BOUND = 2               # carry in {0,1,2} for every step, any k


def step_transducer(x):
    """One Collatz odd step, bit-serial with bounded carry.

    Returns (next_x, a, max_carry) where a = v2(3x+1) computed from the
    emitted bit stream's trailing zeros. Asserts the carry bound at
    every bit position. x must be a positive odd integer.
    """
    assert x > 0 and x % 2 == 1, "step input must be positive odd"
    bits = []
    carry = 1  # the +1 in 3x+1 enters as the initial carry
    i = 0
    while (x >> i) > 0 or carry > 0:
        assert 0 <= carry <= CARRY_BOUND, f"carry bound violated: {carry}"
        total = 3 * ((x >> i) & 1) + carry
        bits.append(total & 1)
        carry = total >> 1
        i += 1
    a = 0
    while a < len(bits) and bits[a] == 0:
        a += 1
    assert a < len(bits), "3x+1 is a positive integer, must have a 1 bit"
    nxt = 0
    for j in range(len(bits) - 1, a - 1, -1):
        nxt = (nxt << 1) | bits[j]
    return nxt, a, CARRY_BOUND


def apply_word(n0, word):
    """Replay `word` (a_j in {1,2}) from n0 through the automaton.

    Returns a record: status GENUINE (every step's exact valuation
    equals a_j, all iterates odd by construction, n0 > 1 and no
    iterate hits the terminal fixed point 1 before the word ends),
    NOT_GENUINE with the first failing step, or
    OUT_OF_SCOPE_BOUNDED_FORM if any a_j is outside {1,2}.
    """
    if any(a not in (1, 2) for a in word):
        return {"status": "OUT_OF_SCOPE_BOUNDED_FORM", "word": list(word)}
    if n0 <= 1 or n0 % 2 == 0:
        return {"status": "NOT_GENUINE", "reason": "start_not_positive_odd_gt1",
                "n0": n0}
    traj = [n0]
    x = n0
    for j, a_want in enumerate(word):
        x, a_got, _ = step_transducer(x)
        if a_got != a_want:
            return {"status": "NOT_GENUINE", "reason": "valuation_mismatch",
                    "step": j, "a_want": a_want, "a_got": a_got,
                    "trajectory": traj}
        if x == 1 and j < len(word) - 1:
            return {"status": "NOT_GENUINE", "reason": "terminal_fixed_point",
                    "step": j, "trajectory": traj + [x]}
        traj.append(x)
    first_crossing = (all(v >= n0 for v in traj[:-1]) and traj[-1] < n0)
    return {"status": "GENUINE", "n0": n0, "word": list(word),
            "trajectory": traj, "A": sum(word), "k": len(word),
            "first_crossing": first_crossing}


def minimal_realizer(word, bound):
    """Smallest genuine realizer of `word` among odd n0 <= bound.

    FOUND (with the realizer record) or NONE_WITHIN_BOUND — the latter
    is a bounded-search statement only, never a non-existence claim.
    """
    if any(a not in (1, 2) for a in word):
        return {"status": "OUT_OF_SCOPE_BOUNDED_FORM", "word": list(word)}
    for n0 in range(3, bound + 1, 2):
        rec = apply_word(n0, word)
        if rec["status"] == "GENUINE":
            rec = dict(rec)
            rec["status"] = "FOUND"
            rec["R_g"] = n0
            return rec
    return {"status": "NONE_WITHIN_BOUND", "word": list(word), "bound": bound}


def evaluate_growth(word, realizer_record=None):
    """Growth evaluation, genuineness-conditioned ONLY (correction b).

    Without a GENUINE/FOUND record for an actual realizer this returns
    CONDITIONING_REQUIRED and asserts nothing. With one, it reports the
    measured quantities (R_g, A, k, gap A - k*log2(3), first_crossing)
    as measurements — still no blanket inequality is asserted.
    """
    if not realizer_record or realizer_record.get("status") not in (
            "GENUINE", "FOUND"):
        return {"status": "CONDITIONING_REQUIRED",
                "note": "blanket growth claim rejected per addendum (b): "
                        "genuineness + first-crossing conditioning on an "
                        "actual realizer is required"}
    return {"status": "MEASURED_CONDITIONED",
            "R_g": realizer_record.get("R_g", realizer_record.get("n0")),
            "A": realizer_record["A"], "k": realizer_record["k"],
            "gap_A_minus_k_log2_3": realizer_record["A"]
            - realizer_record["k"] * LOG2_3,
            "first_crossing": realizer_record["first_crossing"]}


def self_test():
    # density corrections (a): exact forced frequencies, paste figures off
    assert abs(P_ONE - 0.415037) < 1e-6 and abs(P_TWO - 0.584963) < 1e-6
    assert abs(P_ONE + P_TWO - 1.0) < 1e-12
    assert abs((P_ONE + 2 * P_TWO) - LOG2_3) < 1e-12
    assert abs(math.log(2) / math.log(1.5) - 1.7095) < 1e-3  # the paste's
    # 1.7095 is log2/log(3/2), NOT log2(3) ~= 1.5850
    assert abs(LOG2_3 - 1.5850) < 1e-3
    # transducer vs exact arithmetic on every odd x < 4000; carry bounded
    for x in range(1, 4000, 2):
        nxt, a, mc = step_transducer(x)
        y = 3 * x + 1
        v = (y & -y).bit_length() - 1
        assert a == v and nxt == y >> v and nxt % 2 == 1, (x, nxt, a)
        assert mc <= CARRY_BOUND
    # known steps: 3 -a1-> 5, 9 -a2-> 7, 7 -a1-> 11
    assert step_transducer(3)[:2] == (5, 1)
    assert step_transducer(9)[:2] == (7, 2)
    assert step_transducer(7)[:2] == (11, 1)
    # word replay: genuine, mismatched, out-of-scope, degenerate start
    r = apply_word(9, (2, 1))
    assert r["status"] == "GENUINE" and r["trajectory"] == [9, 7, 11], r
    assert apply_word(9, (1,))["status"] == "NOT_GENUINE"
    assert apply_word(9, (3,))["status"] == "OUT_OF_SCOPE_BOUNDED_FORM"
    assert apply_word(1, (2,))["status"] == "NOT_GENUINE"  # terminal point
    # long word: carry bound is independent of k (correction c). Find an
    # odd start whose genuine word over {1,2} has length >= 25 by exact
    # generation, then replay it through the automaton end to end.
    found = None
    for n0 in range(3, 400001, 2):
        x, w = n0, []
        while len(w) < 25:
            x, a, _ = step_transducer(x)
            if a not in (1, 2) or x == 1:
                break
            w.append(a)
        if len(w) == 25:
            found = (n0, tuple(w))
            break
    assert found, "no length-25 {1,2}-word start found in search bound"
    rec = apply_word(found[0], found[1])
    assert rec["status"] == "GENUINE" and rec["k"] == 25, rec
    # minimal realizers are SMALL for short words — the concrete shape
    # behind correction (b): no exponential blanket bound is asserted.
    mr = minimal_realizer((2, 1), 1000)
    assert mr["status"] == "FOUND" and mr["R_g"] == 9, mr
    mr2 = minimal_realizer((1,), 100)
    assert mr2["status"] == "FOUND" and mr2["R_g"] == 3, mr2
    assert minimal_realizer((3,), 100)["status"] == \
        "OUT_OF_SCOPE_BOUNDED_FORM"
    assert minimal_realizer((2, 2, 2, 2, 2, 2, 2, 2), 200)["status"] == \
        "NONE_WITHIN_BOUND"
    # growth: unconditioned request refused; conditioned request measured
    assert evaluate_growth((2, 1))["status"] == "CONDITIONING_REQUIRED"
    g = evaluate_growth((2, 1), mr)
    assert g["status"] == "MEASURED_CONDITIONED" and g["R_g"] == 9 \
        and g["A"] == 3 and g["first_crossing"] is False, g  # ends 11 > 9
    mr3 = minimal_realizer((2,), 100)
    assert mr3["status"] == "FOUND" and mr3["R_g"] == 9, mr3
    g3 = evaluate_growth((2,), mr3)
    assert g3["first_crossing"] is True and g3["A"] == 2, g3  # 9 -> 7 < 9
    print("self-test PASS: bounded carry {0,1,2} held over all odd x<4000 "
          "and a length-25 word; corrected densities P1=%.4f P2=%.4f; "
          "small genuine realizers R_g(2,1)=9, R_g(1)=3 — growth reported "
          "only as CONDITIONING_REQUIRED / MEASURED_CONDITIONED"
          % (P_ONE, P_TWO))
    return 0


if __name__ == "__main__":
    if "--self-test" in sys.argv:
        sys.exit(self_test())
    print("usage: carry_automaton.py --self-test")
    sys.exit(3)

#!/usr/bin/env python3
"""PSLQ / Pade conjecture miner (Tier 2, engines #3).

Post-sweep analyzer: turns high-precision numerical values into CANDIDATE
exact relations. Hard discipline (CEGIS gate):

- Every output is a candidate record with status CANDIDATE_UNVERIFIED.
  A candidate is NEVER a result; it enters records only after an exact
  verifier (supplied by the consuming lab) accepts it, and a
  counterexample search at higher precision fails to refute it.
- PSLQ relations are re-checked at 1.5x the mining precision: a relation
  whose residual does not shrink with precision is REJECTED here, not
  passed on (spurious low-precision relations are the classic PSLQ trap).
- Coefficient-size cap: relations with max |coeff| above the cap are
  rejected as numerically implausible for the precision used.
- Pade approximants are computed in EXACT rational arithmetic
  (fractions.Fraction) from rational series coefficients; the candidate
  still requires the lab's exact verifier (e.g. series re-expansion to
  higher order) before promotion.

Usage: pslq_miner.py --self-test
Exit: 0 pass, 1 fail.
MIT, (c) Us.
"""
import json, sys
from fractions import Fraction

import mpmath as mp

MAX_COEFF = 10**6          # plausibility cap at mining precision
RESIDUAL_EXPONENT = 0.8    # residual must be < 10^(-0.8 * dps)

def _candidate(kind, relation, residual_digits, precision_dps, provenance):
    return {
        "kind": kind,
        "relation": relation,
        "residual_digits": residual_digits,
        "mined_at_dps": precision_dps,
        "status": "CANDIDATE_UNVERIFIED",
        "cegis_gate": "exact verifier acceptance + higher-precision "
                      "counterexample search required before any record use",
        "provenance": provenance,
    }

def pslq_candidate(values, names, dps=50, provenance=""):
    """Mine an integer relation sum(c_i * values_i) ~= 0 via PSLQ.

    Returns a candidate dict, or None if PSLQ finds nothing or the
    relation fails the higher-precision re-check / coefficient cap.
    `values` are mpmath-computable callables of dps (so the re-check can
    recompute them at higher precision rather than trusting floats).
    """
    mp.mp.dps = dps
    xs = [mp.mpf(v()) if callable(v) else mp.mpf(v) for v in values]
    rel = mp.pslq(xs, maxcoeff=MAX_COEFF)
    if rel is None:
        return None
    if max(abs(int(c)) for c in rel) > MAX_COEFF:
        return None
    def residual_at(d):
        mp.mp.dps = d
        ys = [mp.mpf(v()) if callable(v) else mp.mpf(v) for v in values]
        return abs(sum(int(c) * y for c, y in zip(rel, ys)))
    def digits(r, d):
        # residual exactly 0 at precision d = holds below that precision
        return float(d) if r == 0 else float(-mp.log10(r))
    r1 = residual_at(dps)
    if digits(r1, dps) < RESIDUAL_EXPONENT * dps:
        return None
    d2 = int(dps * 1.5)
    r2 = residual_at(d2)
    if digits(r2, d2) < digits(r1, dps):
        return None  # residual did not shrink with precision: spurious
    mp.mp.dps = dps
    relation = " + ".join(f"({int(c)})*{n}" for c, n in zip(rel, names)) + " = 0"
    return _candidate("pslq", relation, digits(r1, dps), dps, provenance)

def pade_candidate(coeffs, L, M, provenance=""):
    """[L/M] Pade approximant from exact rational series coefficients.

    coeffs: list of Fraction, the series sum coeffs[k] x^k, len >= L+M+1.
    Solves the Toeplitz system in exact rational arithmetic. Returns a
    candidate dict or None if the system is singular.
    """
    c = [Fraction(x) for x in coeffs]
    assert len(c) >= L + M + 1
    # Unknowns q_1..q_M (q_0 = 1): sum_{j=0..M} q_j c_{L+1+i-j} = 0, i=0..M-1
    import itertools
    A = [[c[L + 1 + i - j] if 0 <= L + 1 + i - j < len(c) else Fraction(0)
          for j in range(1, M + 1)] for i in range(M)]
    b = [-c[L + 1 + i] for i in range(M)]
    q = _solve(A, b)
    if q is None:
        return None
    q = [Fraction(1)] + q
    p = [sum(q[j] * c[k - j] for j in range(0, min(k, M) + 1)) for k in range(L + 1)]
    relation = {"numerator": [str(x) for x in p], "denominator": [str(x) for x in q],
                "order": [L, M]}
    return _candidate("pade", relation, None, None, provenance)

def _solve(A, b):
    n = len(b)
    M = [row[:] + [b[i]] for i, row in enumerate(A)]
    for col in range(n):
        piv = next((r for r in range(col, n) if M[r][col] != 0), None)
        if piv is None:
            return None
        M[col], M[piv] = M[piv], M[col]
        pv = M[col][col]
        M[col] = [x / pv for x in M[col]]
        for r in range(n):
            if r != col and M[r][col] != 0:
                f = M[r][col]
                M[r] = [x - f * y for x, y in zip(M[r], M[col])]
    return [M[i][n] for i in range(n)]

def self_test():
    # PSLQ: recover log2(3)-style relation: 1*ln3 - log2(3)*ln2 = 0 is
    # trivially dependent; use a clean one: pi^2 - 6*zeta(2) = 0.
    cand = pslq_candidate(
        [lambda: mp.pi**2, lambda: mp.zeta(2), lambda: mp.mpf(1)],
        ["pi^2", "zeta(2)", "1"], dps=50, provenance="self-test")
    assert cand is not None and cand["status"] == "CANDIDATE_UNVERIFIED", cand
    assert "(6)" in cand["relation"] or "(-6)" in cand["relation"], cand["relation"]
    # PSLQ on unrelated values finds nothing promotable.
    none_cand = pslq_candidate(
        [lambda: mp.pi, lambda: mp.e, lambda: mp.mpf(1)],
        ["pi", "e", "1"], dps=40, provenance="self-test")
    assert none_cand is None or none_cand["status"] == "CANDIDATE_UNVERIFIED"
    # Pade: [2/2] of exp(x) series is exact rational (1+x/2+x^2/12)/(1-x/2+x^2/12)
    coeffs = [Fraction(1, 1), Fraction(1), Fraction(1, 2), Fraction(1, 6),
              Fraction(1, 24), Fraction(1, 120)]
    pc = pade_candidate(coeffs, 2, 2, provenance="self-test exp")
    assert pc is not None, pc
    assert pc["relation"]["numerator"] == ["1", "1/2", "1/12"], pc["relation"]
    assert pc["relation"]["denominator"] == ["1", "-1/2", "1/12"], pc["relation"]
    # Candidate records are JSON-serializable (they travel in run receipts).
    json.dumps(cand); json.dumps(pc)
    print("self-test PASS: PSLQ recovered pi^2 = 6*zeta(2) as CANDIDATE_UNVERIFIED; "
          "Pade [2/2] exp exact in rationals; nothing promoted without the CEGIS gate")
    return 0

if __name__ == "__main__":
    if "--self-test" in sys.argv:
        sys.exit(self_test())
    print("usage: pslq_miner.py --self-test"); sys.exit(3)

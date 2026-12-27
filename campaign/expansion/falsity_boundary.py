#!/usr/bin/env python3
"""Falsity-boundary generators (Tier 3, cross-lab #2) — exact, verified families only.

The manuscript's pattern (WST Rev 58, Ch. 11 §11.6 and Ch. 8 §8.7):
a class family is sufficient up to an edge; the object just past the
edge is not underdetermined but FALSE for the class — a record stated
in the class's shape for it is a Class F error. This generator
synthesizes that minimal d+1 object for the families VERIFIED against
the Rev 58 manuscript and emits a Class F receipt candidate:

  tower_degree   mixed power towers (k+a)^d. Registered classes
                 verified in the manuscript: C_reg / C_shift / C_mix
                 (d=2), C_cubmix (3), C_quartmix (4), C_quintmix (5),
                 C_sextmix (6), C_septmix (7), C_octmix (8),
                 C_nonmix (9), C_decimix (10), C_undecimix (11),
                 C_dodecimix (12), C_tridecimix (13). Boundary object:
                 the single tower (k+1)^(d+1). Its zeta_O(0) = 1/2 - 1
                 = -1/2 at every degree (Hurwitz zeta_H(0,1) = -1/2),
                 so zeta_O(0) alone cannot see the boundary; its
                 det' = (2*pi)^((d+1)/2) / Gamma(1)^(d+1)
                 = (2*pi)^((d+1)/2). Separation is checked exactly
                 against the manuscript's registered grid: all 83
                 mixed configurations at degree d (multisets of 1-3
                 unit-weight components from shifts
                 {1, 1/2, 1/4, 3/4, 1/3, 2/3}), per-component
                 det' = (2*pi)^(d/2) / Gamma(a)^d, mixture = product.
  periodic_bath  periodic baths C_alt (k=2), C_per3..C_per13
                 (Ch. 8 §8.7 (ix)); the period-n theorem (§8.7 (xii))
                 generalizes it. Boundary object: the manuscript's
                 anchor tuple extended to length n+1 with pairwise
                 distinct values. Its cycle is computed in EXACT
                 rational arithmetic at theta=1/2, L=2
                 (Q = 5/8, c = 3/16) via X_0 = c * sum_k Q^(n-k) v_k
                 / (1 - Q^(n+1)) form of §8.7 (xii); pairwise-distinct
                 cycle entries and gcd(n, n+1) = 1 give the falsity
                 argument the manuscript states.

Discipline:
- Family names NOT in the verified table are rejected as
  UNVERIFIED_FAMILY — the paste's class names were unverified until
  this check; nothing is invented here. (Note: §11.6's parameterized
  class C_param absorbs every pure-power degree, so the tower
  boundary is a boundary of the INTEGRAL-DEGREE MIXED classes as
  registered, which is exactly how the manuscript states it; the
  receipt names that scope.)
- A receipt is emitted only when the separation/distinctness check
  actually passes in exact or stated-tolerance arithmetic; otherwise
  the status is NO_SEPARATION_FOUND, never a receipt.
- Receipts are candidates for the owning lab's suite adoption
  (gate = lab suite / exact verifier), not manuscript text.
- Caps return UNKNOWN_OVER_CAP, never a truncated receipt.

MIT, completely free (Hugh's standing rule).
"""
import json, math, sys
from fractions import Fraction
from itertools import combinations_with_replacement

TOWER_CLASSES = {2: "C_mix", 3: "C_cubmix", 4: "C_quartmix",
                 5: "C_quintmix", 6: "C_sextmix", 7: "C_septmix",
                 8: "C_octmix", 9: "C_nonmix", 10: "C_decimix",
                 11: "C_undecimix", 12: "C_dodecimix", 13: "C_tridecimix"}
GRID_SHIFTS = [Fraction(1), Fraction(1, 2), Fraction(1, 4),
               Fraction(3, 4), Fraction(1, 3), Fraction(2, 3)]
BATH_ANCHOR = [0, 4, 2, 6, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23]
MAX_DEGREE = 30
MAX_PERIOD = 64


def _grid_dets(d):
    """All 83 mixed degree-d determinants on the registered grid."""
    per = {a: (2 * math.pi) ** (d / 2) / math.gamma(float(a)) ** d
           for a in GRID_SHIFTS}
    dets = []
    for size in (1, 2, 3):
        for combo in combinations_with_replacement(GRID_SHIFTS, size):
            v = 1.0
            for a in combo:
                v *= per[a]
            dets.append(v)
    return dets


def tower_boundary(d):
    if not isinstance(d, int) or d < 2:
        return {"status": "INVALID_DEGREE", "degree": d}
    if d > MAX_DEGREE:
        return {"status": "UNKNOWN_OVER_CAP", "degree": d}
    if d not in TOWER_CLASSES:
        return {"status": "UNVERIFIED_FAMILY",
                "note": f"no manuscript-verified mixed class at degree {d}"}
    bdet = (2 * math.pi) ** ((d + 1) / 2)
    dets = _grid_dets(d)
    assert len(dets) == 83, len(dets)
    min_dist = min(abs(bdet - x) for x in dets)
    if min_dist <= 0:
        return {"status": "NO_SEPARATION_FOUND", "degree": d}
    return {"status": "CLASS_F_RECEIPT_CANDIDATE",
            "family": "tower_degree",
            "class_at_edge": TOWER_CLASSES[d], "degree": d,
            "boundary_object": f"(k+1)^{d + 1} single tower (a=1)",
            "zeta_O_0": "-1/2 (same as the integer degree-d tower; "
                        "zeta_O(0) alone does not see the boundary)",
            "boundary_det_prime": bdet,
            "grid_configurations_checked": len(dets),
            "min_distance_to_grid": min_dist,
            "verdict": "a record stating any mixed degree-%d shape for "
                       "it would be false, not underdetermined" % d,
            "scope": "integral-degree mixed classes as registered in "
                     "Rev 58 §11.6 (C_param separately absorbs all "
                     "pure-power degrees)",
            "gate": "lab suite adoption / exact verifier required "
                    "before record use"}


def bath_boundary(n):
    if not isinstance(n, int) or n < 2:
        return {"status": "INVALID_PERIOD", "period": n}
    if n > MAX_PERIOD:
        return {"status": "UNKNOWN_OVER_CAP", "period": n}
    if n + 1 > len(BATH_ANCHOR):
        return {"status": "UNKNOWN_OVER_CAP",
                "note": "anchor pattern exhausted"}
    tup = BATH_ANCHOR[:n + 1]
    if len(set(tup)) != n + 1:
        return {"status": "NO_SEPARATION_FOUND",
                "note": "anchor values not pairwise distinct"}
    Q, c = Fraction(5, 8), Fraction(3, 16)
    m = n + 1
    x0 = c * sum(Q ** (m - 1 - k) * tup[k] for k in range(m)) / (1 - Q ** m)
    cycle = [x0]
    for k in range(m - 1):
        cycle.append(Q * cycle[-1] + c * tup[k])
    # closing check: one more step returns to X_0 exactly
    assert Q * cycle[-1] + c * tup[-1] == x0
    if len(set(cycle)) != m:
        return {"status": "NO_SEPARATION_FOUND",
                "note": "boundary cycle entries not pairwise distinct"}
    cls = "C_alt" if n == 2 else f"C_per{n}"
    return {"status": "CLASS_F_RECEIPT_CANDIDATE",
            "family": "periodic_bath",
            "class_at_edge": cls, "period": n,
            "boundary_object": f"period-{m} bath, anchor tuple {tup}",
            "boundary_cycle_exact": [str(x) for x in cycle],
            "cycle_sum_check": str(sum(cycle)),
            "tuple_sum_half": str(Fraction(sum(tup), 2)),
            "verdict": f"a period-{n} record stated for it is false, "
                       f"not underdetermined (gcd({n},{m})=1; the "
                       f"step-{n} subsequence visits all {m} cycle "
                       "values)",
            "scope": "Rev 58 §8.7 (ix)/(xii); theta=1/2, L=2 anchor",
            "gate": "lab suite adoption / exact verifier required "
                    "before record use"}


def generate(spec):
    fam = spec.get("family")
    if fam == "tower_degree":
        return tower_boundary(spec.get("degree"))
    if fam == "periodic_bath":
        return bath_boundary(spec.get("period"))
    return {"status": "UNVERIFIED_FAMILY", "family": fam,
            "note": "only manuscript-verified families are generated"}


def _selftest():
    # 1. Tower d=13 (C_tridecimix edge): boundary det' = (2pi)^7 and
    #    min grid distance match Rev 58 Prop. 11.6af (386597.5331...,
    #    min distance 32030.37...).
    r = generate({"family": "tower_degree", "degree": 13})
    assert r["status"] == "CLASS_F_RECEIPT_CANDIDATE", r
    assert abs(r["boundary_det_prime"] - 386597.53315542938464) < 1e-4, r
    assert r["grid_configurations_checked"] == 83, r
    assert abs(r["min_distance_to_grid"] - 32030.37) < 1.0, r
    # 2. Tower d=2 (C_mix edge): cubic tower det' = (2pi)^(3/2),
    #    manuscript §11.6.50-era boundary distance > 0.4.
    r = generate({"family": "tower_degree", "degree": 2})
    assert r["status"] == "CLASS_F_RECEIPT_CANDIDATE", r
    assert abs(r["boundary_det_prime"] - (2 * math.pi) ** 1.5) < 1e-12, r
    assert r["min_distance_to_grid"] > 0.4, r
    # 3. Bath n=2 edge: period-3 anchor (0,4,2) cycle is exactly
    #    (48/43, 30/43, 51/43) per §8.7, sum = half the tuple sum.
    r = generate({"family": "periodic_bath", "period": 2})
    assert r["status"] == "CLASS_F_RECEIPT_CANDIDATE", r
    assert r["boundary_cycle_exact"] == ["48/43", "30/43", "51/43"], r
    assert r["cycle_sum_check"] == r["tuple_sum_half"] == "3", r
    # 4. Bath n=13 edge (C_per13): period-14 boundary, 14 distinct
    #    exact cycle entries.
    r = generate({"family": "periodic_bath", "period": 13})
    assert r["status"] == "CLASS_F_RECEIPT_CANDIDATE", r
    assert len(set(r["boundary_cycle_exact"])) == 14, r
    assert r["cycle_sum_check"] == r["tuple_sum_half"], r
    # 5. Unverified family / degree rejected, never invented.
    r = generate({"family": "tower_degree", "degree": 14})
    assert r["status"] == "UNVERIFIED_FAMILY", r
    r = generate({"family": "periodic_baths_plural"})
    assert r["status"] == "UNVERIFIED_FAMILY", r
    # 6. Caps are named, not truncated.
    r = generate({"family": "periodic_bath", "period": 10 ** 6})
    assert r["status"] == "UNKNOWN_OVER_CAP", r
    print("falsity_boundary self-test PASS (6/6)")
    return 0


if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "selftest":
        sys.exit(_selftest())
    data = json.load(sys.stdin)
    print(json.dumps(generate(data)))

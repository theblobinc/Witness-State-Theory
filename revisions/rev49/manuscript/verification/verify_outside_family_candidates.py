"""T33.7 (Rev 44): candidate ingredients outside all scanned/closed
families, for the racetrack supply form (Section 11.4.8) and the bath
physical supply form (Section 8.7(xiii)).

RACETRACK.  Section 11.4.7 scanned the families the book computes
exponents for; no family realises any target pair (2,0), (1,2),
(1,1), (1,0).  The candidates tested here are OUTSIDE those families:
monomials built from the scanned atoms by the group algebra --
products (nonnegative combinations) and ratios (Laurent combinations)
of the flux/brane, genus and charge-gas monomials.

- Products: NO nonnegative combination reaches phi9 exponent 1 or 2.
  In sevenths, 18a + 11b + (14g+4)c = 7 or 14 (a,b,c >= 0, g >= 0) has
  no solution: c = 0 leaves 18a + 11b in {7,14}, impossible since the
  values are 0, 11, 18, 22, ...; c = 1 leaves 14g + 18a + 11b in
  {3,10}, impossible for nonnegative terms each 0 or >= 11 (or a
  multiple of 14); c >= 2 with g = 0 leaves 18a + 11b in {14-4c} =
  {6,-2,...} for the 14 target and negative for 7; g >= 1, c >= 1
  already exceeds 14.  The suite verifies the case split and a bounded
  brute-force grid.
- Ratios: at total Laurent degree <= 3 over the atoms F1, F0, D8/O8,
  KK, winding (genus atoms excluded: their rho dependence is
  unspecified in the book, so no pair can be computed for them), the
  phi9 exponent 1 IS reachable -- in exactly ten combinations, with
  rho exponents {7/2, 3/2, -1/2, -5/2} -- never a target rho in
  {0,1,2}; phi9 exponent 2 is not reachable at degree <= 3 at all.
  Independently of exponents, a ratio of two potential terms is not
  an additive term of a potential, so no Laurent combination is a
  racetrack term in the first place: a supplying ingredient must be a
  genuinely new ADDITIVE term, not a group-algebra combination of the
  scanned atoms.

BATH.  Section 8.7(x) closed four routes (tower, counting, product
free energy, density).  The candidates tested here are three further
single-scalar functionals of (A_K, A_W), each outside those four:
the difference D1 = A_K - A_W, the reciprocal sum
R = 1/A_K + 1/A_W, and the extremal value M = max(A_K, A_W).
A scalar functional determines the ratio r = A_K/A_W only if each of
its fibres lies inside a single ray A_K = r A_W.  Each candidate
fails by an exact counterpair:
- D1: (2,8) and (4,10) both give -6, with r = 1/4 and 2/5.
- R:  (4,4) and (3,6) both give 1/2, with r = 1 and 1/2.
- M:  (8,2) and (8,8) both give 8, with r = 4 and 1.
The pair (trace, difference) DOES determine the unordered pair --
that is exactly the two-datum structure the extrapolated mode of
Section 8.7(xi) carries at model provenance.  A physical supply must
therefore deliver TWO independent sector-resolved data, not one
scalar functional: the sharpening of the bath gap recorded here.

No candidate survives on either side.  All supply flags remain false.
"""
import copy
from fractions import Fraction as F
from itertools import product as iproduct

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def main():
    # ---------- racetrack: atoms and targets ----------
    targets = {(F(2), F(0)), (F(1), F(2)), (F(1), F(1)), (F(1), F(0))}
    atoms = {  # name -> (phi9, rho); genus excluded (rho unspecified)
        "F1": (F(18, 7), F(-1)), "F0": (F(18, 7), F(1)),
        "D8": (F(11, 7), F(-1, 2)), "KK": (F(0), F(-2)),
        "WIND": (F(0), F(2)),
    }
    # products: Diophantine case split, in sevenths
    for target7 in (7, 14):
        for c in range(0, 6):
            for g in range(0, 6):
                rem = target7 - (14 * g + 4) * c
                sols = [(a, b) for a in range(0, 6) for b in range(0, 6)
                        if 18 * a + 11 * b == rem]
                check(not sols or rem < 0 or (14 * g + 4) * c > target7,
                      f"no product solution at target {target7}, c={c}, g={g}")
        # bounded brute force agrees: no solution anywhere in the grid
        grid = [(a, b, g, c) for a in range(5) for b in range(5)
                for g in range(5) for c in range(5)
                if 18 * a + 11 * b + (14 * g + 4) * c == target7]
        check(grid == [], f"product grid empty for phi numerator {target7}")
    # the case-split witnesses: the attainable small values of 18a+11b
    vals = sorted({18 * a + 11 * b for a in range(4) for b in range(4)})
    check(all(v not in (3, 6, 7, 10, 14) for v in vals if v <= 14),
          "18a+11b attains none of 3,6,7,10,14 at small values")
    check(18 * 0 + 11 * 1 == 11 and 11 - 7 == 4 and 14 - 11 == 3,
          "nearest product misses are exact")

    # ratios: Laurent combinations of total degree <= 3
    names = ["F1", "F0", "D8", "KK", "WIND"]
    phi1_rhos = set()
    phi2_count = 0
    target_hits = 0
    n_phi1 = 0
    for coeffs in iproduct(range(-2, 3), repeat=5):
        if all(c == 0 for c in coeffs):
            continue
        if sum(abs(c) for c in coeffs) > 3:
            continue
        phi = sum(c * atoms[n][0] for c, n in zip(coeffs, names))
        rho = sum(c * atoms[n][1] for c, n in zip(coeffs, names))
        if phi == 1:
            n_phi1 += 1
            phi1_rhos.add(rho)
        if phi == 2:
            phi2_count += 1
        if (phi, rho) in targets:
            target_hits += 1
    check(n_phi1 == 10, f"exactly ten degree<=3 Laurent combos reach phi=1 (got {n_phi1})")
    check(phi1_rhos == {F(7, 2), F(3, 2), F(-1, 2), F(-5, 2)},
          f"phi=1 Laurent rho set is exactly {{7/2,3/2,-1/2,-5/2}} (got {sorted(phi1_rhos)})")
    check(phi2_count == 0, "phi=2 unreachable at Laurent degree <= 3")
    check(target_hits == 0, "no Laurent combination at degree <= 3 realises a target pair")
    # the simplest ratio: F1 / D8 has phi exactly 1, rho exactly -1/2
    check(atoms["F1"][0] - atoms["D8"][0] == 1, "F1/D8 phi exponent is exactly 1")
    check(atoms["F1"][1] - atoms["D8"][1] == F(-1, 2), "F1/D8 rho exponent is exactly -1/2")
    check((F(1), F(-1, 2)) not in targets, "the F1/D8 pair is not a target pair")

    # ---------- bath: three single-scalar candidates ----------
    def ratio(p):
        return F(p[0], p[1])

    def diff(p):
        return F(p[0]) - F(p[1])

    def recip(p):
        return F(1, p[0]) + F(1, p[1])

    def extr(p):
        return F(max(p))

    for func, p, q, val in ((diff, (2, 8), (4, 10), F(-6)),
                            (recip, (4, 4), (3, 6), F(1, 2)),
                            (extr, (8, 2), (8, 8), F(8))):
        check(func(p) == val and func(q) == val,
              f"counterpair shares the candidate value {val}")
        check(ratio(p) != ratio(q),
              f"counterpair ratios differ: {ratio(p)} vs {ratio(q)}")
    # the fibre criterion on a grid: each candidate has a mixed fibre
    grid = [(a, b) for a in range(1, 13) for b in range(1, 13)]
    for func in (diff, recip, recip, extr):
        fibres = {}
        for p in grid:
            fibres.setdefault(func(p), set()).add(ratio(p))
        check(any(len(v) > 1 for v in fibres.values()),
              "candidate has a fibre meeting two distinct rays")
    # two data DO determine the pair: (trace, difference) recovery
    for p in grid:
        s = F(p[0]) + F(p[1])
        d = F(p[0]) - F(p[1])
        check((s + d) / 2 == p[0] and (s - d) / 2 == p[1],
              "trace+difference recover the pair exactly")
    # the product-16 family of Section 8.7(vi): difference separates it
    # but does not determine r off the family
    fam = [(2, 8), (4, 4), (8, 2), (1, 16), (16, 1)]
    check(len({diff(p) for p in fam}) == 5, "difference separates the family")
    check(len({ratio(p) for p in fam}) == 5, "family ratios are five distinct values")

    # ---------- record ----------
    rec = {
        "format": "wst-outside-family-candidates-v1",
        "status": "outside-family-candidates-tested-no-candidate-survives",
        "racetrack_product_reaches_target": False,
        "racetrack_laurent_reaches_target_at_degree_le_3": False,
        "bath_single_scalar_candidates_tested": ["difference", "reciprocal-sum", "extremal"],
        "bath_single_scalar_survives": False,
        "candidate_survives": False,
        "construction_attempt_triggered": False,
        "microscopic_provenance_supplied": False,
        "physical_bath_record_supplied": False,
        "physical_timescale_record_supplied": False,
        "stabilization_derived": False,
        "d_vacuum_derived": False,
        "missing_inputs": [
            "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
            "physical-bath-ratio-record",
            "physical-timescale-record",
        ],
    }

    def accepts(r):
        try:
            assert set(r.keys()) == set(rec.keys())
            assert r["format"] == "wst-outside-family-candidates-v1"
            assert r["status"] == rec["status"]
            assert r["racetrack_product_reaches_target"] is False
            assert r["racetrack_laurent_reaches_target_at_degree_le_3"] is False
            assert r["bath_single_scalar_candidates_tested"] == rec["bath_single_scalar_candidates_tested"]
            assert r["bath_single_scalar_survives"] is False
            assert r["candidate_survives"] is False
            assert r["construction_attempt_triggered"] is False
            assert r["microscopic_provenance_supplied"] is False
            assert r["physical_bath_record_supplied"] is False
            assert r["physical_timescale_record_supplied"] is False
            assert r["stabilization_derived"] is False
            assert r["d_vacuum_derived"] is False
            assert r["missing_inputs"] == rec["missing_inputs"]
            return True
        except Exception:
            return False

    check(accepts(rec), "honest outside-family record accepted")
    forged = []
    f = copy.deepcopy(rec); f["candidate_survives"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["racetrack_product_reaches_target"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["racetrack_laurent_reaches_target_at_degree_le_3"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["bath_single_scalar_survives"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["construction_attempt_triggered"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["microscopic_provenance_supplied"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["physical_bath_record_supplied"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["physical_timescale_record_supplied"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["stabilization_derived"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["d_vacuum_derived"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["missing_inputs"] = rec["missing_inputs"][:2]; forged.append(f)
    f = copy.deepcopy(rec); f["extra"] = 1; forged.append(f)
    n_rej = sum(0 if accepts(f) else 1 for f in forged)
    check(n_rej == len(forged), f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"CHECKS={CHECKS} FORGED_REJECTED={n_rej}")
    print("PASS verify_outside_family_candidates")


if __name__ == "__main__":
    main()

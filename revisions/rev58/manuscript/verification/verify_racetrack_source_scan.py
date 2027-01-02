"""T32.4 (Rev 43): the racetrack source scan.

Section 11.4.7.  The scoping study's first step for the racetrack
provenance: scan the candidate microscopic ingredient classes named in
the book for one whose Einstein-frame exponent pair in (phi9, rho)
realises one of Proposition 11.4d's four target pairs
(2,0), (1,2), (1,1), (1,0) (coefficients +1, +1, -2, -2).
A construction attempt against Proposition 11.4f's seven components
runs only if a candidate survives the scan.

SCANNED FAMILIES:
- book flux/brane sources (Section 11.4.1): F1 flux (18/7, -1),
  F0 Romans mass (18/7, +1), D8/O8 tension (11/7, -1/2).
- genus contributions (Section 10.6.1): phi9 exponent a_g = 2g + 4/7
  (g >= 0); the rho dependence is absorbed into an unspecified
  F_g(rho), so only the phi9 exponent is fixed by the family.
- charge-gas terms (Chapter 8): KK term 1/u (0, -2), winding term u
  (0, +2), with u = e^{2 rho}.
- the flat nonperturbative class (Section 11.4.2): terms
  e^{b phi9} A(rho) exp(-c / z^p) are not monomials z^a s^b at all
  (their phi9 log-derivative is nonconstant), so they realise no pair.

RESULT: every target phi9 exponent (1 or 2) is at distance >= 3/7 from
every scanned family's phi9 exponent; no pair is realised, all four
pairs have no candidate source, no candidate survives, and the
conditional construction attempt is not triggered.  No provenance is
supplied and no neglected term is controlled.
"""
import copy
from fractions import Fraction as F

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


TARGETS = [(F(2), F(0)), (F(1), F(2)), (F(1), F(1)), (F(1), F(0))]
TARGET_COEFFS = [F(1), F(1), F(-2), F(-2)]
FLUX_BRANE = [(F(18, 7), F(-1)), (F(18, 7), F(1)), (F(11, 7), F(-1, 2))]
GAS = [(F(0), F(-2)), (F(0), F(2))]


def main():
    check(len(TARGETS) == 4 and len(TARGET_COEFFS) == 4,
          "four target pairs with coefficients (+1,+1,-2,-2)")

    # No scanned pair family realises any target pair, exactly.
    for fam, name in ((FLUX_BRANE, "flux/brane"), (GAS, "charge-gas")):
        for pair in fam:
            for tgt in TARGETS:
                check(pair != tgt, f"{name} pair {pair} does not realise target {tgt}")

    # Genus family: a_g = 2g + 4/7 never equals 1 or 2 for integer g >= 0.
    for g in range(0, 51):
        a = 2 * g + F(4, 7)
        check(a not in (F(1), F(2)), f"genus phi exponent at g={g} is not 1 or 2")
    check(F(1) - F(4, 7) == F(3, 7) and (F(1) - F(4, 7)) / 2 == F(3, 14),
          "a_g = 1 would need g = 3/14, not an integer")
    check((F(2) - F(4, 7)) / 2 == F(5, 7),
          "a_g = 2 would need g = 5/7, not an integer")

    # Uniform phi-exponent gap: every target phi exponent is at distance
    # >= 3/7 from every scanned family's phi exponent.
    source_phis = [p for p, _ in FLUX_BRANE + GAS] + [2 * g + F(4, 7) for g in range(0, 51)]
    for tgt_phi in (F(1), F(2)):
        check(min(abs(tgt_phi - s) for s in source_phis) == F(3, 7),
              f"closest scanned phi exponent to {tgt_phi} is at distance exactly 3/7")
    check(abs(F(2) - F(11, 7)) == F(3, 7), "phi 2 is 3/7 from the D8/O8 exponent 11/7")
    check(abs(F(1) - F(4, 7)) == F(3, 7), "phi 1 is 3/7 from the genus-0 exponent 4/7")

    # The sole rho-exponent coincidences do not rescue any pair: the
    # winding gas term shares rho exponent 2 with target (1,2) but its
    # phi exponent is 0, off by exactly 1; the F0 term shares rho
    # exponent 1 with targets (1,1) but its phi exponent is off by 11/7.
    check(GAS[1][1] == TARGETS[1][1] and TARGETS[1][0] - GAS[1][0] == 1,
          "winding term matches rho of (1,2), misses phi by exactly 1")
    check(FLUX_BRANE[1][1] == TARGETS[2][1] and FLUX_BRANE[1][0] - TARGETS[2][0] == F(11, 7),
          "F0 term matches rho of (1,1), misses phi by exactly 11/7")

    # Flat nonperturbative class: not a monomial.  For E with b, A
    # constant, d/dphi9 log E = b + c p z^{-p}; at p = c = 1 this is
    # b + 1 at z = 1 and b + 1/2 at z = 2 -- nonconstant, while a
    # monomial z^a s^b has constant phi9 log-derivative a.
    check((F(0) + 1) - (F(0) + F(1, 2)) == F(1, 2),
          "flat-class phi log-derivative changes by exactly 1/2 between z=1 and z=2")

    # Sign obstruction, independent of exponents: the RR coefficients
    # obey C_i >= 0 (Section 11.4.1), so neither flux term can supply
    # the negative coefficients c3 = c4 = -2 at any exponent.
    check(all(c >= 0 for c in (F(1), F(1))) and TARGET_COEFFS[2] < 0 and TARGET_COEFFS[3] < 0,
          "negative target coefficients cannot come from the nonnegative RR terms")

    pairs_with_no_candidate = [[2, 0], [1, 2], [1, 1], [1, 0]]
    honest = {
        "format": "wst-racetrack-source-scan-v1",
        "status": "source-scan-complete-no-candidate-survives",
        "target_pairs": [[2, 0], [1, 2], [1, 1], [1, 0]],
        "target_coefficients": [1, 1, -2, -2],
        "families_scanned": ["book-flux-brane-11.4.1", "genus-10.6.1",
                             "charge-gas-chapter-8", "flat-nonperturbative-11.4.2"],
        "pairs_with_no_candidate_source": pairs_with_no_candidate,
        "candidate_survives": False,
        "construction_attempt_triggered": False,
        "microscopic_provenance_supplied": False,
        "neglected_terms_controlled": False,
        "stabilization_derived": False,
        "d_vacuum_derived": False,
        "missing_input": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    }

    def accepts(rec):
        return rec == honest

    check(accepts(copy.deepcopy(honest)), "honest record accepted")
    forged = []
    r = copy.deepcopy(honest); r["candidate_survives"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["construction_attempt_triggered"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["microscopic_provenance_supplied"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["neglected_terms_controlled"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["stabilization_derived"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["pairs_with_no_candidate_source"] = [[2, 0], [1, 2], [1, 1]]; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "candidate-found-construction-attempted"; forged.append(r)
    r = copy.deepcopy(honest); r["families_scanned"] = ["book-flux-brane-11.4.1"]; forged.append(r)
    r = copy.deepcopy(honest); r["target_coefficients"] = [1, 1, -2, -1]; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = True; forged.append(r)
    r = copy.deepcopy(honest); del r["missing_input"]; forged.append(r)
    for i, r in enumerate(forged):
        check(not accepts(r), f"forged record {i} rejected")
    check(len(forged) == 11, "11 forged variants")

    print(f"CHECKS={CHECKS} PASS verify_racetrack_source_scan")


if __name__ == "__main__":
    main()

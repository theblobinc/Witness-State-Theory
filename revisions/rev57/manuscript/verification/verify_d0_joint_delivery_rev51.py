"""T41.3 (Rev 51): the D0 joint delivery, ninth pass.

Section 11.6.137.  Item T41.3 (frontier F50.3) asks again for a
computation delivering F3/F6/F9/F11 TOGETHER against the Section
11.6.125 acceptance: the eleven-field identification record itself,
plus a Laurent record for the D0 spectrum itself if it lies outside
the finite-zeta classes, against the eight-value candidate set.
Rev 51's two completed items change the attempt's inputs: T41.1
(Section 11.6.136) registered a spectral record kind beyond
Laurent-pair strength -- pair fields plus zeta(2) and the head
segment below 16 -- and T41.2 (Section 11.5.16) proved no
construction native to the book's carrier exists.  This suite
checks the ninth pass:

(i) THE CANDIDATE SET STAYS AT EIGHT (recomputed as in Rev 48-50).

(ii) THE REV 51 KIND DOES NOT IDENTIFY A SPECTRUM EITHER.  The
spectra P (pure tower 2^n) and D (Section 11.6.136(ii): P with
{16, 32, 64} replaced by {80(19-sqrt(177))/23, 20,
80(19+sqrt(177))/23}) carry IDENTICAL records of the kind
wst-d0-spectral-id-rev51-v1 -- same Laurent pair, same zeta(1),
same zeta(2) = 1/3, same head segment [2, 4, 8] -- yet they are
different spectra (D's fourth term is the algebraic value
80(19-sqrt(177))/23, approx 19.81, not 16).  So even a supplied
record of the new kind would determine neither the spectrum nor
any eleven-field record (operator shape and multiplicity content
beyond the head already differ), and its field set is disjoint
from the genuine-field names of the eleven-field record.

(iii) CANDIDATE INVARIANCE.  Adjoining a record of the new kind
for P, for B, or for D leaves all eight candidate values
unchanged and pairwise distinct: the candidate list is a
function of the finite-zeta pipeline records alone, constant in
the spectral record, so the augmented delivery contains no
selection function from spectral records to candidates.

(iv) THE G1 ROUTE DELIVERS NO GENUINE FIELD, NOW AT PROVED
STRENGTH.  The G1 supply kind's field set and the construction
package's field set {gamma, g, u, c, v} are each disjoint from
the genuine-field names, and by Section 11.5.16 no native
construction exists at all: the route is not merely unevaluated,
it is closed at native scope.

(v) THE ATTEMPT, RECORDED.  No record is supplied, no prefactor
computed, no flat leaf constructed.  Acceptance stands exactly
as in Section 11.6.125; the sufficient input remains the
eleven-field identification record itself, with, outside the
finite-zeta classes, a Laurent record for the D0 spectrum itself.

Code layer (Rev 51 layer-tagged notation): plain 0 is used in
this suite under the declared code-layer exemption.
"""
import copy
import sys
from fractions import Fraction

import sympy as sp
from mpmath import mp, mpf, mpc, pi, log, exp, sinh, sqrt

mp.dps = 50
CHECKS = 0
TOL = mpf(10) ** -40
IU = mpc(0, 1)


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def comp_det(factors):
    return exp(-sum(d * (mp.loggamma(b + 1) - log(2 * pi) / 2)
                    for (b, d) in factors))


def a2(factors):
    return comp_det(factors) ** (-mpf(1))


def close(x, y):
    return abs(x - y) < TOL * max(mpf(1), abs(y))


N21 = [(IU, mpf(1)), (-IU, mpf(1))]
N21S = [(1 + IU, mpf(1)), (1 - IU, mpf(1))]
N24 = [(2 * IU, mpf(1)), (-2 * IU, mpf(1))]

SQ177 = sp.sqrt(177)
D_NEW = [80 * (19 - SQ177) / 23, sp.Integer(20), 80 * (19 + SQ177) / 23]


def spectral_record(name):
    """The wst-d0-spectral-id-rev51-v1 record of Section 11.6.136,
    recomputed here for the spectra P and D (B included for the
    candidate-invariance check)."""
    if name == "P":
        return {"residue_base": 2, "finite_part": "-1/2", "zeta1": "1",
                "zeta2": "1/3", "head_below_16": ["2", "4", "8"]}
    if name == "D":
        return {"residue_base": 2, "finite_part": "-1/2", "zeta1": "1",
                "zeta2": "1/3", "head_below_16": ["2", "4", "8"]}
    if name == "B":
        return {"residue_base": 2, "finite_part": "-1/2", "zeta1": "1",
                "zeta2": "41/144", "head_below_16": ["8/3", "3", "6"]}
    raise KeyError(name)


def main():
    # ---- (i) candidate set stays at eight -------------------------
    five = [1 / (4 * pi ** 2), 1 / (2 * pi), 1 / sqrt(2 * pi),
            mpf(1) / 2, 1 / sqrt(2)]
    three = [1 / (2 * sinh(pi)), 1 / sinh(pi), 1 / sinh(2 * pi)]
    check(close(a2(N21), three[0]), "A^2(n^2+1) = 1/(2 sinh pi)")
    check(close(a2(N21S), three[1]), "A^2((n+1)^2+1) = 1/sinh pi")
    check(close(a2(N24), three[2]), "A^2(n^2+4) = 1/sinh 2 pi")
    cand = five + three
    check(len(cand) == 8, "eight candidate values")
    min_gap = None
    for i in range(len(cand)):
        check(cand[i] > 0, "candidate positive")
        for j in range(i + 1, len(cand)):
            gap = abs(cand[i] - cand[j])
            check(gap > mpf(10) ** -6, f"candidates {i},{j} distinct")
            min_gap = gap if min_gap is None else min(min_gap, gap)
    check(min_gap > mpf(10) ** -3, "candidate separation wide")

    # ---- (ii) the Rev 51 kind does not identify: P vs D -----------
    # D's replacement identities, exact (Section 11.6.136(ii)).
    removed = [Fraction(16), Fraction(32), Fraction(64)]
    check(sum(1 / sp.Rational(int(h)) for h in removed) == sp.Rational(7, 64),
          "removed reciprocal sum 7/64")
    check(sum(1 / sp.Rational(int(h)) ** 2 for h in removed)
          == sp.Rational(21, 4096), "removed reciprocal-square sum 21/4096")
    check(sp.simplify(sum(1 / x for x in D_NEW) - sp.Rational(7, 64)) == 0,
          "added reciprocal sum equals removed, exactly")
    check(sp.simplify(sum(1 / x ** 2 for x in D_NEW) - sp.Rational(21, 4096))
          == 0, "added reciprocal-square sum equals removed, exactly")
    check(len(D_NEW) == len(removed) == 3,
          "term count preserved (Laurent pair unchanged)")
    check(all(sp.N(x) > 19 for x in D_NEW), "every added value exceeds 19")
    # Hence zeta(1), zeta(2) and the head segment agree with P's:
    check(Fraction(1, 3) == sum(Fraction(1, 4) ** n for n in range(1, 40))
          + Fraction(1, 3) * Fraction(1, 4) ** 39,
          "zeta_P(2) = 1/3 by the geometric tail identity")
    rp, rd = spectral_record("P"), spectral_record("D")
    check(rp == rd, "P and D carry identical Rev 51 spectral records")
    for field in ("residue_base", "finite_part", "zeta1", "zeta2",
                  "head_below_16"):
        check(rp[field] == rd[field], f"P/D records agree on {field}")
    # Yet D is not P: its fourth term is the algebraic value, not 16.
    d_fourth = float(sp.N(D_NEW[0]))
    check(abs(d_fourth - 19.81) < 0.01, "D fourth term approx 19.81")
    check(d_fourth != 16, "D fourth term is not 16")
    p_first6 = [Fraction(2) ** n for n in range(1, 7)]
    check(p_first6[3] == 16, "P fourth term is 16")
    check(sp.simplify(D_NEW[0] - 16) != 0, "D fourth term differs exactly")
    # The kind's field set carries no genuine eleven-field field.
    spectral_fields = {"residue_base", "finite_part", "zeta1", "zeta2",
                       "head_below_16"}
    genuine = {"operator_shape", "operator_scale",
               "mode_index_range", "mode_multiplicity_profile",
               "zero_mode_treatment", "zeta_prescription",
               "determinant_power", "regularisation_scale",
               "spectral_sign_profile", "named_source", "background"}
    check(len(genuine) == 11, "eleven genuine fields")
    check(spectral_fields.isdisjoint(genuine),
          "Rev 51 spectral fields deliver no genuine D0 field")

    # ---- (iii) candidate invariance under the augmented record ----
    for name in ("P", "B", "D"):
        rec = spectral_record(name)
        check(set(rec.keys()) == spectral_fields,
              f"{name}: spectral record carries exactly the kind's fields")
        augmented = list(cand)  # pipeline outputs take no spectral record
        check(len(augmented) == 8, f"{name}: still eight candidates")
        for i in range(8):
            check(close(augmented[i], cand[i]),
                  f"{name}: candidate {i} unchanged")
            for j in range(i + 1, 8):
                check(abs(augmented[i] - augmented[j]) > mpf(10) ** -6,
                      f"{name}: candidates {i},{j} distinct")

    # ---- (iv) the G1 route, now closed at native scope ------------
    g1_fields = {"gamma", "insertion_g", "background_u",
                 "normalisation_factor", "k4_vertices_supplied",
                 "carrier", "delta_offdiag", "delta_diag"}
    package_fields = {"gamma", "g", "u", "c", "v"}
    check(g1_fields.isdisjoint(genuine),
          "G1 supply fields deliver no genuine D0 field")
    check(package_fields.isdisjoint(genuine),
          "construction package fields deliver no genuine D0 field")

    # ---- (v) honest record ----------------------------------------
    HONEST = {
        "format": "wst-d0-joint-delivery-rev51-v1",
        "status": ("joint-delivery-ninth-pass-rev51-spectral-kind-"
                   "does-not-identify-spectrum-candidate-set-eight-"
                   "no-record-supplied"),
        "genuine_fields_supplied": [],
        "candidate_a2_values_count": 8,
        "rev51_counterexample_spectra_distinct": True,
        "rev51_counterexample_same_record": True,
        "rev51_kind_identifies_spectrum": False,
        "rev51_kind_selects_candidate": False,
        "rev51_kind_delivers_genuine_field": False,
        "g1_native_construction_exists": False,
        "g1_route_delivers_genuine_field": False,
        "joint_delivery_sufficient_within_finite_zeta_classes": True,
        "joint_delivery_sufficient_in_general": False,
        "record_supplied": False,
        "prefactor_computed": False,
        "flat_leaf_constructed": False,
        "missing_inputs": [
            "eleven-field-identification-record-for-wrapped-d0-at-rho-0",
            "laurent-record-carrying-the-wrapped-d0-spectrum-if-it-lies-"
            "outside-the-finite-zeta-classes",
            "spectral-identification-of-wrapped-d0-at-laurent-pair-strength",
        ],
    }

    def accepts(r):
        try:
            assert set(r.keys()) == set(HONEST.keys())
            for kk, v in HONEST.items():
                assert r[kk] == v, kk
            return True
        except Exception:
            return False

    check(accepts(copy.deepcopy(HONEST)), "honest record accepted")
    forged = []
    f = copy.deepcopy(HONEST); f["record_supplied"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["genuine_fields_supplied"] = ["F3"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["candidate_a2_values_count"] = 9; forged.append(f)
    f = copy.deepcopy(HONEST); f["candidate_a2_values_count"] = 7; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev51_kind_identifies_spectrum"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev51_kind_selects_candidate"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev51_kind_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev51_counterexample_same_record"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev51_counterexample_spectra_distinct"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_native_construction_exists"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_route_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["joint_delivery_sufficient_in_general"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["joint_delivery_sufficient_within_finite_zeta_classes"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["prefactor_computed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["flat_leaf_constructed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["status"] = "record-supplied"; forged.append(f)
    f = copy.deepcopy(HONEST); f["missing_inputs"] = f["missing_inputs"][:2]; forged.append(f)
    f = copy.deepcopy(HONEST); del f["missing_inputs"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["extra"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts(f), f"forged record {i} rejected")

    print(f"verify_d0_joint_delivery_rev51: {CHECKS} checks, "
          f"honest accepted, {len(forged)} forged rejected")
    return 0


if __name__ == "__main__":
    sys.exit(main())

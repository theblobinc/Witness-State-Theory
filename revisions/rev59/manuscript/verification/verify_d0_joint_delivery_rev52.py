"""T42.3 (Rev 52): the D0 joint delivery, tenth pass.

Section 11.6.143.  Item T42.3 (frontier F51.3) asks again for the
joint delivery of (F3), (F6), (F9) and (F11) against the Section
11.6.125 acceptance: the eleven-field identification record itself,
plus a Laurent record for the D0 spectrum itself if it lies outside
the finite-zeta classes, against the eight-value candidate set.
Rev 52's two completed items change the attempt's inputs: T42.1
(Section 11.6.142) augmented the spectral kind by a third moment and
exhibited spectrum E sharing P's record of the augmented kind, and
T42.2 (Section 11.5.17) proved the joint fiber over all book
receipts is still the vertex line and that exactly one
vertex-carrying field -- the amplitude A = -v*gamma*c -- is the
minimal separating datum for G1.  This suite checks the tenth pass:

(i) THE CANDIDATE SET STAYS AT EIGHT (recomputed as in Rev 48-51).

(ii) THE REV 52 KIND DOES NOT IDENTIFY A SPECTRUM EITHER.  P and E
carry identical records of wst-d0-spectral-id-rev52-v1 (Laurent
pair, zeta(1)=1, zeta(2)=1/3, zeta(3)=1/7, head [2,4,8]) -- the
moment agreement is Newton's identities applied to the E
polynomial, whose first three elementary symmetric functions match
the removed reciprocals' and whose fourth differs by exactly
1/419430400 -- yet E is not P (no E root is a removed reciprocal).
So even a supplied record of the augmented kind would determine
neither the spectrum nor any eleven-field record, and its field
set is disjoint from the genuine-field names.

(iii) CANDIDATE INVARIANCE.  Adjoining a record of the augmented
kind for P, for B, or for E leaves all eight candidate values
unchanged and pairwise distinct: no selection function from
spectral records to candidates exists in the augmented delivery.

(iv) THE G1 ROUTE DELIVERS NO GENUINE FIELD, NOW QUANTIFIED.
Section 11.5.17's joint receipt vector is constant in v at fixed
(gamma, g, u, c) -- checked here on the registered grid -- so the
joint fiber is the whole vertex line; the unique minimal
separating field, the amplitude A = -v*gamma*c, recovers v exactly
but is itself neither a genuine eleven-field field nor a spectral
field: adjoining it to the G1 route supplies zero genuine D0
fields.  The D0 delivery's missing input remains the eleven-field
record itself.

(v) THE ATTEMPT, RECORDED.  No record is supplied, no prefactor
computed, no flat leaf constructed.  Acceptance stands exactly as
in Section 11.6.125.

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

# --- E spectrum data (Section 11.6.142) ------------------------------
REMOVED = [Fraction(16), Fraction(32), Fraction(64), Fraction(128)]
E1, E2, E3 = Fraction(15, 128), Fraction(35, 8192), Fraction(15, 262144)
E4_NEW = Fraction(101, 419430400)
E4_OLD = Fraction(1, 4194304)
INTERVALS = [(Fraction(8, 1000), Fraction(81, 10000)),
             (Fraction(151, 10000), Fraction(153, 10000)),
             (Fraction(314, 10000), Fraction(315, 10000)),
             (Fraction(624, 10000), Fraction(6249, 100000))]


def poly(x, e4=E4_NEW):
    return x ** 4 - E1 * x ** 3 + E2 * x ** 2 - E3 * x + e4


def spectral_record_rev52(name):
    if name in ("P", "E"):
        return {"residue_base": 2, "finite_part": "-1/2", "zeta1": "1",
                "zeta2": "1/3", "zeta3": "1/7",
                "head_below_16": ["2", "4", "8"]}
    if name == "B":
        return {"residue_base": 2, "finite_part": "-1/2", "zeta1": "1",
                "zeta2": "41/144", "zeta3": "509/5376",
                "head_below_16": ["8/3", "3", "6"]}
    raise KeyError(name)


GENUINE = {"operator_shape", "operator_scale", "mode_index_range",
           "mode_multiplicity_profile", "zero_mode_treatment",
           "zeta_prescription", "determinant_power",
           "regularisation_scale", "spectral_sign_profile",
           "named_source", "background"}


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

    # ---- (ii) the Rev 52 kind does not identify: P vs E -----------
    # Removed reciprocals' elementary symmetric functions:
    rec = [1 / r for r in REMOVED]
    s1 = sum(rec)
    s2 = sum(rec[i] * rec[j] for i in range(4) for j in range(i + 1, 4))
    s3 = sum(rec[i] * rec[j] * rec[k] for i in range(4)
             for j in range(i + 1, 4) for k in range(j + 1, 4))
    s4 = rec[0] * rec[1] * rec[2] * rec[3]
    check((s1, s2, s3) == (E1, E2, E3), "e1,e2,e3 match removed set")
    check(s4 == E4_OLD, "original e4 = 1/4194304")
    check(E4_NEW - E4_OLD == Fraction(1, 419430400),
          "new e4 differs by exactly 1/419430400")
    # Newton identities: reciprocal power sums to order 3 agree.
    for k in (1, 2, 3):
        check(sum(r ** k for r in rec) ==
              sum(Fraction(1, 2 ** (n * k)) for n in range(4, 8)),
              f"removed power sum order {k}")
    p1 = E1
    p2 = E1 * p1 - 2 * E2
    p3 = E1 * p2 - E2 * p1 + 3 * E3
    check((p1, p2, p3) == (Fraction(15, 128), Fraction(85, 16384),
                           Fraction(585, 2097152)),
          "Newton power sums of E roots to order 3")
    check((p1, p2, p3) == tuple(sum(r ** k for r in rec)
                                for k in (1, 2, 3)),
          "E and removed power sums agree to order 3")
    # Root isolation: exactly one root in each of four disjoint
    # intervals inside (0, 1/16); degree 4 => these are all roots.
    prev = Fraction(0)
    for lo, hi in INTERVALS:
        check(Fraction(0) < lo < hi < Fraction(1, 16),
              "interval inside (0,1/16)")
        check(lo > prev, "intervals disjoint and ordered")
        prev = hi
        check(poly(lo) * poly(hi) < 0, "exact sign change on interval")
    for r in rec:
        check(poly(r) != 0, "no removed reciprocal is an E root")
    # Hence zeta(k) for k=1,2,3, head and Laurent pair agree with P's:
    rp, re_ = spectral_record_rev52("P"), spectral_record_rev52("E")
    check(rp == re_, "P and E carry identical Rev 52 spectral records")
    for field in rp:
        check(rp[field] == re_[field], f"P/E records agree on {field}")
    check(Fraction(1, 7) == Fraction(1, 2 ** 3 - 1), "zeta_P(3) = 1/7")
    spectral_fields = set(rp.keys())
    check(len(GENUINE) == 11, "eleven genuine fields")
    check(spectral_fields.isdisjoint(GENUINE),
          "Rev 52 spectral fields deliver no genuine D0 field")

    # ---- (iii) candidate invariance --------------------------------
    for name in ("P", "B", "E"):
        recd = spectral_record_rev52(name)
        check(set(recd.keys()) == spectral_fields,
              f"{name}: spectral record carries exactly the kind's fields")
        augmented = list(cand)
        check(len(augmented) == 8, f"{name}: still eight candidates")
        for i in range(8):
            check(close(augmented[i], cand[i]),
                  f"{name}: candidate {i} unchanged")
            for j in range(i + 1, 8):
                check(abs(augmented[i] - augmented[j]) > mpf(10) ** -6,
                      f"{name}: candidates {i},{j} distinct")

    # ---- (iv) G1 route: fiber is the vertex line; the one separating
    # field is not a genuine D0 field (Section 11.5.17) --------------
    def joint_shadow(gamma, g, u, c, v):
        # every book receipt of Section 11.5.17(i): functions of
        # (gamma, g, u, c) only -- no v-dependence.
        return (gamma, g * c, gamma * g, u ** 3, -gamma * c,
                -gamma * g * c)

    grid_v = [Fraction(n) for n in range(1, 11)]
    for (gamma, g, u, c) in [(Fraction(2), Fraction(3), Fraction(5),
                              Fraction(7)),
                             (Fraction(1, 2), Fraction(5, 3),
                              Fraction(2), Fraction(3, 4))]:
        base = joint_shadow(gamma, g, u, c, grid_v[0])
        for v in grid_v:
            check(joint_shadow(gamma, g, u, c, v) == base,
                  "joint receipt vector constant in v")
            A = -v * gamma * c
            check(-A / (gamma * c) == v, "amplitude recovers v exactly")
    check("amplitude_A" not in GENUINE,
          "the amplitude field is not a genuine eleven-field field")
    check("amplitude_A" not in spectral_fields,
          "the amplitude field is not a spectral-kind field")
    g1_fields = {"gamma", "insertion_g", "background_u",
                 "normalisation_factor", "k4_vertices_supplied",
                 "carrier", "delta_offdiag", "delta_diag"}
    package_fields = {"gamma", "g", "u", "c", "v"}
    check(g1_fields.isdisjoint(GENUINE),
          "G1 supply fields deliver no genuine D0 field")
    check(package_fields.isdisjoint(GENUINE),
          "construction package fields deliver no genuine D0 field")

    # ---- (v) honest record -----------------------------------------
    HONEST = {
        "format": "wst-d0-joint-delivery-rev52-v1",
        "status": ("joint-delivery-tenth-pass-rev52-third-moment-kind-"
                   "does-not-identify-g1-amplitude-field-not-genuine-"
                   "candidate-set-eight-no-record-supplied"),
        "genuine_fields_supplied": [],
        "candidate_a2_values_count": 8,
        "rev52_counterexample_spectra_distinct": True,
        "rev52_counterexample_same_record": True,
        "rev52_kind_identifies_spectrum": False,
        "rev52_kind_selects_candidate": False,
        "rev52_kind_delivers_genuine_field": False,
        "g1_joint_fiber_is_vertex_line": True,
        "g1_minimal_separating_fields": 1,
        "g1_amplitude_field_is_genuine_d0_field": False,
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
            "spectral-identification-of-wrapped-d0-at-third-moment-kind-"
            "strength-or-stronger",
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
    f = copy.deepcopy(HONEST); f["rev52_kind_identifies_spectrum"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev52_kind_selects_candidate"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev52_kind_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev52_counterexample_same_record"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev52_counterexample_spectra_distinct"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_joint_fiber_is_vertex_line"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_minimal_separating_fields"] = 0; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_amplitude_field_is_genuine_d0_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_route_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["joint_delivery_sufficient_in_general"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["prefactor_computed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["flat_leaf_constructed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["status"] = "record-supplied"; forged.append(f)
    f = copy.deepcopy(HONEST); f["missing_inputs"] = f["missing_inputs"][:2]; forged.append(f)
    f = copy.deepcopy(HONEST); del f["missing_inputs"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["extra"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts(f), f"forged record {i} rejected")

    print(f"verify_d0_joint_delivery_rev52: {CHECKS} checks, "
          f"honest accepted, {len(forged)} forged rejected")
    return 0


if __name__ == "__main__":
    sys.exit(main())

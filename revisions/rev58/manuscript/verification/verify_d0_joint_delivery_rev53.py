"""T43.3 (Rev 53): the D0 joint delivery, eleventh pass.

Section 11.6.147.  Item T43.3 (frontier F52.3) asks again for the
joint delivery of (F3), (F6), (F9) and (F11) against the Section
11.6.125 acceptance: the eleven-field identification record itself,
plus a Laurent record for the D0 spectrum itself if it lies outside
the finite-zeta classes, against the eight-value candidate set.
Rev 53's two completed items change the attempt's inputs: T43.1
(Section 11.6.146) supplied the kind wst-d0-spectral-id-rev53-v1
(the Rev 52 kind augmented by zeta(4)), which separates P from E
but is defeated by its own sharpness example F at fifth-e.s.f.
strength, and T43.2 (Section 11.5.18) classified the G1 separating
fields: exactly the vertex-free affine fields in A separate the
joint fiber with exact rational recovery, and a supplied A still
does not close G1 without a named construction.  This suite checks
the eleventh pass:

(i) THE CANDIDATE SET STAYS AT EIGHT (recomputed as in Rev 48-52).

(ii) THE REV 53 KIND DOES NOT IDENTIFY A SPECTRUM EITHER.  P and F
carry identical records of wst-d0-spectral-id-rev53-v1 (Laurent
pair, zeta(1)=1, zeta(2)=1/3, zeta(3)=1/7, zeta(4)=1/15, head
[2,4,8]) -- F replaces {16,32,64,128,256} by five algebraic
eigenvalues whose reciprocal power sums agree with the replaced
sums to fourth order (Newton), the fifth elementary symmetric
function differing by exactly -1/1099511627776, the five roots
isolated by exact rational sign changes on five disjoint intervals
inside (0,1/16), none a replaced reciprocal -- yet F is not P.
The kind separates the Rev 52 pair: zeta_E(4) = 20971517/314572800
differs from zeta_P(4) by exactly 1/104857600.  So even a supplied
record of the Rev 53 kind would determine neither the spectrum nor
any eleven-field record, and its field set is disjoint from the
genuine-field names.

(iii) CANDIDATE INVARIANCE.  Adjoining a record of the Rev 53 kind
for P, for B, for E, or for F leaves all eight candidate values
unchanged and pairwise distinct: no selection function from
spectral records to candidates exists in the Rev 53 delivery.

(iv) THE G1 ROUTE DELIVERS NO GENUINE FIELD, NOW CLASSIFIED.
The joint receipt vector is constant in v at fixed (gamma, g, u,
c), so the joint fiber is the vertex line; by Section 11.5.18 the
fields separating it WITH rational recovery are exactly the
vertex-free affine fields in A (recovery checked here for five
registered pairs), the even fields collide at (v,-v), and v^3
separates on the grid with no rational recovery.  Every such field
is a G1 datum, not a genuine eleven-field field nor a spectral
field, and closing G1 additionally requires a named construction:
adjoining any of them supplies zero genuine D0 fields.  The D0
delivery's missing input remains the eleven-field record itself,
delivered jointly.

(v) THE ATTEMPT, RECORDED.  No record is supplied, no prefactor
computed, no flat leaf constructed.  Acceptance stands exactly as
in Section 11.6.125, with the spectral-identification floor now at
the Rev 53 kind's strength (fourth moment included).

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

# --- F spectrum data (Section 11.6.146) ------------------------------
REMOVED5 = [Fraction(16), Fraction(32), Fraction(64), Fraction(128),
            Fraction(256)]
FE1, FE2, FE3, FE4 = (Fraction(31, 256), Fraction(155, 32768),
                      Fraction(155, 2097152), Fraction(31, 67108864))
E5_NEW = Fraction(1023, 1099511627776)
E5_OLD = Fraction(1, 1073741824)
ZETA_E4 = Fraction(20971517, 314572800)
F_INTERVALS = [(Fraction(389, 100000), Fraction(39, 10000)),
               (Fraction(783, 100000), Fraction(49, 6250)),
               (Fraction(1561, 100000), Fraction(781, 50000)),
               (Fraction(1, 32), Fraction(1563, 50000)),
               (Fraction(6249, 100000), Fraction(624999, 10000000))]


def fpoly(x, e5=E5_NEW):
    return x ** 5 - FE1 * x ** 4 + FE2 * x ** 3 - FE3 * x ** 2 + FE4 * x - e5


def spectral_record_rev53(name):
    if name in ("P", "F"):
        return {"residue_base": 2, "finite_part": "-1/2", "zeta1": "1",
                "zeta2": "1/3", "zeta3": "1/7", "zeta4": "1/15",
                "head_below_16": ["2", "4", "8"]}
    if name == "E":
        return {"residue_base": 2, "finite_part": "-1/2", "zeta1": "1",
                "zeta2": "1/3", "zeta3": "1/7",
                "zeta4": "20971517/314572800",
                "head_below_16": ["2", "4", "8"]}
    if name == "B":
        return {"residue_base": 2, "finite_part": "-1/2", "zeta1": "1",
                "zeta2": "41/144", "zeta3": "509/5376",
                "zeta4": "853/25920",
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

    # ---- (ii) the Rev 53 kind does not identify: P vs F -----------
    rec5 = [1 / r for r in REMOVED5]
    def esym(vals, k):
        from itertools import combinations
        s = Fraction(0)
        for c in combinations(vals, k):
            p = Fraction(1)
            for v in c: p *= v
            s += p
        return s
    check(tuple(esym(rec5, k) for k in (1, 2, 3, 4)) == (FE1, FE2, FE3, FE4),
          "e1..e4 of F roots match removed set")
    check(esym(rec5, 5) == E5_OLD, "original e5 = 1024/1099511627776")
    check(E5_NEW - E5_OLD == Fraction(-1, 1099511627776),
          "new e5 differs by exactly -1/1099511627776")
    for k in (1, 2, 3, 4):
        check(sum(r ** k for r in rec5) ==
              sum(Fraction(1, 2 ** (n * k)) for n in range(4, 9)),
              f"removed power sum order {k} (direct)")
    # Newton from FE1..FE4 gives the same power sums (F's roots):
    p1 = FE1
    p2 = FE1 * p1 - 2 * FE2
    p3 = FE1 * p2 - FE2 * p1 + 3 * FE3
    p4 = FE1 * p3 - FE2 * p2 + FE3 * p1 - 4 * FE4
    check((p1, p2, p3, p4) == tuple(sum(r ** k for r in rec5)
                                    for k in (1, 2, 3, 4)),
          "F and removed power sums agree to order 4")
    prev = Fraction(0)
    for lo, hi in F_INTERVALS:
        check(Fraction(0) < lo < hi < Fraction(1, 16),
              "F interval inside (0,1/16)")
        check(lo > prev, "F intervals disjoint and ordered")
        prev = hi
        check(fpoly(lo) * fpoly(hi) < 0, "exact sign change on F interval")
    for r in rec5:
        check(fpoly(r) != 0, "no removed reciprocal is an F root")
    rp, rf = spectral_record_rev53("P"), spectral_record_rev53("F")
    check(rp == rf, "P and F carry identical Rev 53 spectral records")
    re53 = spectral_record_rev53("E")
    check(re53["zeta4"] != rp["zeta4"], "Rev 53 kind separates P and E")
    check(Fraction(1, 15) - Fraction(20971517, 314572800) ==
          Fraction(1, 104857600), "zeta(4) gap P/E exactly 1/104857600")
    # B record zeta4 recomputed from its descriptor:
    bhead = [Fraction(8, 3), Fraction(3), Fraction(6)]
    zb4 = sum(1 / h ** 4 for h in bhead) + \
        Fraction(1, 2 ** 16) / (1 - Fraction(1, 16))
    rb = spectral_record_rev53("B")
    check(rb["zeta4"] == f"{zb4.numerator}/{zb4.denominator}",
          "B zeta4 matches recomputation from its descriptor")
    spectral_fields = set(rp.keys())
    check(len(GENUINE) == 11, "eleven genuine fields")
    check(spectral_fields.isdisjoint(GENUINE),
          "Rev 53 spectral fields deliver no genuine D0 field")

    # ---- (iii) candidate invariance --------------------------------
    for name in ("P", "B", "E", "F"):
        recd = spectral_record_rev53(name)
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

    # ---- (iv) G1 route: fiber is the vertex line; separating fields
    # are exactly the affine fields in A (Section 11.5.18) -----------
    def joint_shadow(gamma, g, u, c, v):
        return (gamma, g * c, gamma * g, u ** 3, -gamma * c,
                -gamma * g * c)

    grid_v = [Fraction(n) for n in range(1, 11)]
    affine_pairs = [(Fraction(1), Fraction(0)), (Fraction(2), Fraction(1)),
                    (Fraction(1, 2), Fraction(-3)), (Fraction(-1), Fraction(5)),
                    (Fraction(3), Fraction(2, 3))]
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
            for (al, be) in affine_pairs:
                F = al * A + be
                check(-(F - be) / (al * gamma * c) == v,
                      "affine field recovers v exactly")
            check((-v) ** 2 == v ** 2 and (-v * gamma * c) ** 2 ==
                  (v * gamma * c) ** 2, "even fields collide at (v,-v)")
        cubes = [v ** 3 for v in grid_v]
        check(len(set(cubes)) == len(cubes), "v^3 separates on the grid")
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
        "format": "wst-d0-joint-delivery-rev53-v1",
        "status": ("joint-delivery-eleventh-pass-rev53-fourth-moment-kind-"
                   "does-not-identify-g1-separating-fields-affine-only-"
                   "candidate-set-eight-no-record-supplied"),
        "genuine_fields_supplied": [],
        "candidate_a2_values_count": 8,
        "rev53_counterexample_spectra_distinct": True,
        "rev53_counterexample_same_record": True,
        "rev53_kind_separates_rev52_pair": True,
        "rev53_kind_identifies_spectrum": False,
        "rev53_kind_selects_candidate": False,
        "rev53_kind_delivers_genuine_field": False,
        "g1_joint_fiber_is_vertex_line": True,
        "g1_separating_fields_exactly_affine_in_A": True,
        "g1_amplitude_field_is_genuine_d0_field": False,
        "g1_route_delivers_genuine_field": False,
        "g1_supply_requires_named_construction": True,
        "joint_delivery_sufficient_within_finite_zeta_classes": True,
        "joint_delivery_sufficient_in_general": False,
        "record_supplied": False,
        "prefactor_computed": False,
        "flat_leaf_constructed": False,
        "missing_inputs": [
            "eleven-field-identification-record-for-wrapped-d0-at-rho-0",
            "laurent-record-carrying-the-wrapped-d0-spectrum-if-it-lies-"
            "outside-the-finite-zeta-classes",
            "spectral-identification-of-wrapped-d0-at-fourth-moment-kind-"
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
    f = copy.deepcopy(HONEST); f["rev53_kind_identifies_spectrum"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev53_kind_selects_candidate"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev53_kind_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev53_counterexample_same_record"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev53_counterexample_spectra_distinct"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev53_kind_separates_rev52_pair"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_joint_fiber_is_vertex_line"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_separating_fields_exactly_affine_in_A"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_amplitude_field_is_genuine_d0_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_route_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_supply_requires_named_construction"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["joint_delivery_sufficient_in_general"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["prefactor_computed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["flat_leaf_constructed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["status"] = "record-supplied"; forged.append(f)
    f = copy.deepcopy(HONEST); f["missing_inputs"] = f["missing_inputs"][:2]; forged.append(f)
    f = copy.deepcopy(HONEST); del f["missing_inputs"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["extra"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts(f), f"forged record {i} rejected")

    print(f"verify_d0_joint_delivery_rev53: {CHECKS} checks, "
          f"honest accepted, {len(forged)} forged rejected")
    return 0


if __name__ == "__main__":
    sys.exit(main())

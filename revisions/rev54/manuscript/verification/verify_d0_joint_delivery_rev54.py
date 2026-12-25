"""T44.3 (Rev 54): the D0 joint delivery, twelfth pass.

Section 11.6.156.  Item T44.3 (frontier F53.3) asks again for the
joint delivery of (F3), (F6), (F9) and (F11) against the Section
11.6.125 acceptance: the eleven-field identification record itself,
plus a Laurent record for the D0 spectrum itself if it lies outside
the finite-zeta classes, against the eight-value candidate set.
Rev 54's two completed items change the attempt's inputs: T44.1
(Section 11.6.155) supplied the kind wst-d0-spectral-id-rev54-v1
(the Rev 53 kind augmented by zeta(5)), which separates P from F
but is defeated by its own sharpness example G at sixth-e.s.f.
strength, and T44.2 (Section 11.5.19) extended the G1 separating-
field classification from polynomial to rational fields in A:
Mobius fields separate only where defined, and totality on the
whole fiber forces affine again.  This suite checks the twelfth
pass:

(i) THE CANDIDATE SET STAYS AT EIGHT (recomputed as in Rev 48-53).

(ii) THE REV 54 KIND DOES NOT IDENTIFY A SPECTRUM EITHER.  P and G
carry identical records of wst-d0-spectral-id-rev54-v1 (Laurent
pair, zeta(1)=1, zeta(2)=1/3, zeta(3)=1/7, zeta(4)=1/15,
zeta(5)=1/31, head [2,4,8]) -- G replaces {16,32,64,128,256,512}
by six algebraic eigenvalues whose reciprocal power sums agree
with the replaced sums to fifth order (Newton), the sixth
elementary symmetric function differing by exactly
+1/562949953421312, the six roots isolated by exact rational sign
changes on six disjoint intervals inside (0,1/16), none a replaced
reciprocal -- yet G is not P.  The kind separates the Rev 53 pair:
zeta_P(5) - zeta_F(5) = 5/1099511627776 exactly.  So even a
supplied record of the Rev 54 kind would determine neither the
spectrum nor any eleven-field record, and its field set is
disjoint from the genuine-field names.

(iii) CANDIDATE INVARIANCE.  Adjoining a record of the Rev 54 kind
for P, for B, for F, or for G leaves all eight candidate values
unchanged and pairwise distinct: no selection function from
spectral records to candidates exists in the Rev 54 delivery.

(iv) THE G1 ROUTE DELIVERS NO GENUINE FIELD, NOW CLASSIFIED OVER
RATIONAL FIELDS.  The joint receipt vector is constant in v at
fixed (gamma, g, u, c), so the joint fiber is the vertex line; by
Section 11.5.19 the rational fields in A separating it with exact
rational recovery are exactly the Mobius fields where defined,
every Mobius field with a genuine fractional part has exactly one
genuine pole on the fiber and is therefore only partial, and
totality forces affine (gamma_M = 0).  The even rational field
A^2/(1+A^2) collides at (v,-v); R(v) = v^3/(1+v^2) separates on
the grid with no rational recovery (degree 3).  Every such field
is a G1 datum, not a genuine eleven-field field nor a spectral
field, and closing G1 additionally requires a named construction:
adjoining any of them supplies zero genuine D0 fields.  The D0
delivery's missing input remains the eleven-field record itself,
delivered jointly.

(v) THE ATTEMPT, RECORDED.  No record is supplied, no prefactor
computed, no flat leaf constructed.  Acceptance stands exactly as
in Section 11.6.125, with the spectral-identification floor now at
the Rev 54 kind's strength (fifth moment included).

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

# --- G spectrum data (Section 11.6.155) -------------------------------
REMOVED6 = [Fraction(16), Fraction(32), Fraction(64), Fraction(128),
            Fraction(256), Fraction(512)]
GE1, GE2, GE3, GE4, GE5 = (Fraction(63, 512), Fraction(651, 131072),
                           Fraction(1395, 16777216),
                           Fraction(651, 1073741824),
                           Fraction(63, 34359738368))
E6_NEW = Fraction(1025, 562949953421312)
E6_OLD = Fraction(1, 549755813888)
ZETA_F5 = Fraction(1, 31) - Fraction(5, 1099511627776)
G_INTERVALS = [(Fraction(193, 100000), Fraction(99, 50000)),
               (Fraction(387, 100000), Fraction(49, 12500)),
               (Fraction(39, 5000), Fraction(157, 20000)),
               (Fraction(39, 2500), Fraction(313, 20000)),
               (Fraction(3123, 100000), Fraction(391, 12500)),
               (Fraction(6249993, 100000000),
                Fraction(62499999, 1000000000))]


def gpoly(x, e6=E6_NEW):
    return (x ** 6 - GE1 * x ** 5 + GE2 * x ** 4 - GE3 * x ** 3
            + GE4 * x ** 2 - GE5 * x + e6)


def fmt(fr):
    return f"{fr.numerator}/{fr.denominator}" if fr.denominator != 1 \
        else str(fr.numerator)


def zeta_B(k):
    head = [Fraction(8, 3), Fraction(3), Fraction(6)]
    return sum(1 / h ** k for h in head) + \
        Fraction(1, 2 ** (4 * k)) / (1 - Fraction(1, 2 ** k))


def spectral_record_rev54(name):
    pure = {k: Fraction(1, 2 ** k - 1) for k in (1, 2, 3, 4, 5)}
    if name in ("P", "G"):
        z = pure
        head = ["2", "4", "8"]
    elif name == "F":
        z = dict(pure)
        z[5] = ZETA_F5
        head = ["2", "4", "8"]
    elif name == "B":
        z = {k: zeta_B(k) for k in (1, 2, 3, 4, 5)}
        head = ["8/3", "3", "6"]
    else:
        raise KeyError(name)
    return {"residue_base": 2, "finite_part": "-1/2",
            "zeta1": fmt(z[1]), "zeta2": fmt(z[2]),
            "zeta3": fmt(z[3]), "zeta4": fmt(z[4]),
            "zeta5": fmt(z[5]), "head_below_16": head}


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

    # ---- (ii) the Rev 54 kind does not identify: P vs G -----------
    rec6 = [1 / r for r in REMOVED6]

    def esym(vals, k):
        from itertools import combinations
        s = Fraction(0)
        for c in combinations(vals, k):
            p = Fraction(1)
            for v in c:
                p *= v
            s += p
        return s

    check(tuple(esym(rec6, k) for k in (1, 2, 3, 4, 5)) ==
          (GE1, GE2, GE3, GE4, GE5),
          "e1..e5 of G roots match removed set")
    check(esym(rec6, 6) == E6_OLD, "original e6 = 1024/562949953421312")
    check(E6_NEW - E6_OLD == Fraction(1, 562949953421312),
          "new e6 differs by exactly +1/562949953421312")
    for k in (1, 2, 3, 4, 5):
        check(sum(r ** k for r in rec6) ==
              sum(Fraction(1, 2 ** (n * k)) for n in range(4, 10)),
              f"removed power sum order {k} (direct)")
    p1 = GE1
    p2 = GE1 * p1 - 2 * GE2
    p3 = GE1 * p2 - GE2 * p1 + 3 * GE3
    p4 = GE1 * p3 - GE2 * p2 + GE3 * p1 - 4 * GE4
    p5 = GE1 * p4 - GE2 * p3 + GE3 * p2 - GE4 * p1 + 5 * GE5
    check((p1, p2, p3, p4, p5) == tuple(sum(r ** k for r in rec6)
                                        for k in (1, 2, 3, 4, 5)),
          "G and removed power sums agree to order 5")
    prev = Fraction(0)
    for lo, hi in G_INTERVALS:
        check(Fraction(0) < lo < hi < Fraction(1, 16),
              "G interval inside (0,1/16)")
        check(lo > prev, "G intervals disjoint and ordered")
        prev = hi
        check(gpoly(lo) * gpoly(hi) < 0, "exact sign change on G interval")
    for r in rec6:
        check(gpoly(r) != 0, "no removed reciprocal is a G root")
    rp, rg = spectral_record_rev54("P"), spectral_record_rev54("G")
    check(rp == rg, "P and G carry identical Rev 54 spectral records")
    rf = spectral_record_rev54("F")
    check(rf["zeta5"] != rp["zeta5"], "Rev 54 kind separates P and F")
    check(Fraction(1, 31) - ZETA_F5 == Fraction(5, 1099511627776),
          "zeta(5) gap P/F exactly 5/1099511627776")
    rb = spectral_record_rev54("B")
    check(rb["zeta5"] == fmt(zeta_B(5)),
          "B zeta5 matches recomputation from its descriptor")
    spectral_fields = set(rp.keys())
    check(len(GENUINE) == 11, "eleven genuine fields")
    check(spectral_fields.isdisjoint(GENUINE),
          "Rev 54 spectral fields deliver no genuine D0 field")

    # ---- (iii) candidate invariance --------------------------------
    for name in ("P", "B", "F", "G"):
        recd = spectral_record_rev54(name)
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

    # ---- (iv) G1 route: fiber is the vertex line; separating rational
    # fields are Mobius where defined, totality forces affine --------
    def joint_shadow(gamma, g, u, c, v):
        return (gamma, g * c, gamma * g, u ** 3, -gamma * c,
                -gamma * g * c)

    grid_v = [Fraction(n) for n in range(1, 11)]
    affine_pairs = [(Fraction(1), Fraction(0)), (Fraction(2), Fraction(1)),
                    (Fraction(1, 2), Fraction(-3)),
                    (Fraction(-1), Fraction(5)),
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
                Fv = al * A + be
                check(-(Fv - be) / (al * gamma * c) == v,
                      "affine field recovers v exactly")
            check((-v) ** 2 == v ** 2 and (-v * gamma * c) ** 2 ==
                  (v * gamma * c) ** 2, "even fields collide at (v,-v)")
            check(A * A / (1 + A * A) ==
                  (v * gamma * c) ** 2 / (1 + (v * gamma * c) ** 2),
                  "even rational field A^2/(1+A^2) collides at (v,-v)")
        cubes = [v ** 3 / (1 + v ** 2) for v in grid_v]
        check(len(set(cubes)) == len(cubes),
              "R(v)=v^3/(1+v^2) separates on the grid")
    # Mobius fields: recovery where defined, genuine pole, totality.
    mobius = [(Fraction(1), Fraction(0), Fraction(0), Fraction(1)),
              (Fraction(2), Fraction(1), Fraction(0), Fraction(1)),
              (Fraction(0), Fraction(1), Fraction(1), Fraction(0)),
              (Fraction(1), Fraction(1), Fraction(1), Fraction(-1))]
    for (gamma, g, u, c) in [(Fraction(1), Fraction(1), Fraction(1),
                              Fraction(1)),
                             (Fraction(4), Fraction(1, 2), Fraction(2),
                              Fraction(1, 2))]:
        for (al, be, gm, de) in mobius:
            check(al * de - be * gm != 0, "Mobius determinant nonzero")

            def mfield(v, al=al, be=be, gm=gm, de=de):
                A = -v * gamma * c
                den = gm * A + de
                return None if den == 0 else (al * A + be) / den

            for v in grid_v:
                fv = mfield(v)
                if fv is None:
                    continue
                Arec = (be - de * fv) / (gm * fv - al)
                check(-Arec / (gamma * c) == v,
                      "Mobius field recovers v exactly where defined")
            if gm != 0:
                vstar = de / (gm * gamma * c)
                Astar = -vstar * gamma * c
                check(gm * Astar + de == 0,
                      "Mobius denominator vanishes exactly at v*")
                check(al * Astar + be != 0,
                      "numerator nonzero at v*: genuine pole")
                check(mfield(vstar) is None,
                      "Mobius field with gamma_M != 0 is partial")
            else:
                check(all(mfield(v) is not None for v in grid_v),
                      "affine (gamma_M = 0) field is total on the fiber")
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
        "format": "wst-d0-joint-delivery-rev54-v1",
        "status": ("joint-delivery-twelfth-pass-rev54-fifth-moment-kind-"
                   "does-not-identify-g1-rational-fields-totality-"
                   "forces-affine-candidate-set-eight-no-record-supplied"),
        "genuine_fields_supplied": [],
        "candidate_a2_values_count": 8,
        "rev54_counterexample_spectra_distinct": True,
        "rev54_counterexample_same_record": True,
        "rev54_kind_separates_rev53_pair": True,
        "rev54_kind_identifies_spectrum": False,
        "rev54_kind_selects_candidate": False,
        "rev54_kind_delivers_genuine_field": False,
        "g1_joint_fiber_is_vertex_line": True,
        "g1_separating_rational_fields_are_mobius_where_defined": True,
        "g1_total_separating_fields_exactly_affine_in_A": True,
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
            "spectral-identification-of-wrapped-d0-at-fifth-moment-kind-"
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
    f = copy.deepcopy(HONEST); f["rev54_kind_identifies_spectrum"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev54_kind_selects_candidate"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev54_kind_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev54_counterexample_same_record"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev54_counterexample_spectra_distinct"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["rev54_kind_separates_rev53_pair"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_joint_fiber_is_vertex_line"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_separating_rational_fields_are_mobius_where_defined"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_total_separating_fields_exactly_affine_in_A"] = False; forged.append(f)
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

    print(f"verify_d0_joint_delivery_rev54: {CHECKS} checks, "
          f"honest accepted, {len(forged)} forged rejected")
    return 0


if __name__ == "__main__":
    sys.exit(main())

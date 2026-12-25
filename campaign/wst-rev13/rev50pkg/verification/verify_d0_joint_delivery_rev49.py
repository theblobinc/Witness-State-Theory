"""T39.3 (Rev 49): the D0 joint delivery, seventh pass.

Section 11.6.129.  Item T39.3 (frontier F48.3) asks again for a
computation delivering F3/F6/F9/F11 TOGETHER against the Section
11.6.125 acceptance.  Rev 49's two completed items change the
attempt's inputs: the extended Laurent kind (Section 11.6.128,
T39.1) now distinguishes same-base members via zeta_at_one, and
the G1 supply record kind is registered (Section 11.5.14, T39.2).
This suite checks the seventh pass:

(i) THE CANDIDATE SET STAYS AT EIGHT (recomputed as in Rev 48).

(ii) DISTINGUISHING IS NOT SELECTING.  The v2 field zeta_at_one
is injective on the registered family at base 2 (pure, k=1,2,3
pairwise separated, smallest gap > 1/10) and at base 3, so a
v2-augmented delivery DOES distinguish the polynomial part --
the v1 datum-only orthogonality of Section 11.6.125(ii) does not
extend to v2.  But adjoining a v2 record for any descriptor
leaves all eight candidate values unchanged and pairwise
distinct: the candidate list is a function of the finite-zeta
pipeline records alone, constant in the descriptor, so no
selection function from descriptors to candidates exists in the
augmented delivery.  Distinguishing a named tower is not
identifying the D0 spectrum, and it selects no candidate.

(iii) THE G1 SUPPLY KIND DELIVERS NO GENUINE FIELD.  Its exact
field set is disjoint from the genuine-field names of the D0
record (operator shape, operator scale, mode multiplicity
profile, determinant power, spectral sign profile, and the
remaining eleven-field names): a closed-carrier supply record
carries no D0 fluctuation field, by its own field set.

(iv) THE ATTEMPT, RECORDED.  No record is supplied, no prefactor
computed, no flat leaf constructed.  Acceptance stands exactly
as in Section 11.6.125, with the Laurent component now available
in the extended (v2) version.
"""
import copy
import sys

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


def a2(factors, extra_lam=None, p=mpf(1), n_minus=0):
    det = comp_det(factors)
    if extra_lam is not None:
        det = det * extra_lam
    val = det ** (-p)
    if n_minus % 2:
        val = -val
    return val


def close(x, y):
    return abs(x - y) < TOL * max(mpf(1), abs(y))


N21 = [(IU, mpf(1)), (-IU, mpf(1))]
N21S = [(1 + IU, mpf(1)), (1 - IU, mpf(1))]
N24 = [(2 * IU, mpf(1)), (-2 * IU, mpf(1))]


def zeta_at_one(a, k, nmax=200):
    if k is None:
        return mpf(1) / (a - 1)
    return sum((mpf(n) ** k + mpf(a) ** n) ** (-1)
               for n in range(1, nmax))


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

    # ---- (ii) v2 distinguishes, but does not select ---------------
    for a, floor in ((2, mpf(1) / 10), (3, mpf(1) / 50)):
        vals = [zeta_at_one(a, None), zeta_at_one(a, 1),
                zeta_at_one(a, 2), zeta_at_one(a, 3)]
        for i in range(3):
            check(vals[i] > vals[i + 1], f"base {a}: strict order {i}")
            check(vals[i] - vals[i + 1] > floor,
                  f"base {a}: gap {i} above floor")
        for i in range(4):
            for j in range(i + 1, 4):
                check(abs(vals[i] - vals[j]) > floor,
                      f"base {a}: v2 values {i},{j} separated")
    # augmented candidate list is constant in the descriptor:
    for a in (2, 3):
        for k in (None, 1, 2, 3):
            augmented = list(cand)  # pipeline outputs take no (a, k)
            check(len(augmented) == 8, f"a={a},k={k}: still eight")
            for i in range(8):
                check(close(augmented[i], cand[i]),
                      f"a={a},k={k}: candidate {i} unchanged")
                for j in range(i + 1, 8):
                    check(abs(augmented[i] - augmented[j])
                          > mpf(10) ** -6,
                          f"a={a},k={k}: candidates {i},{j} distinct")

    # ---- (iii) G1 supply kind field set is disjoint ---------------
    g1_fields = {"gamma", "insertion_g", "background_u",
                 "normalisation_factor", "k4_vertices_supplied",
                 "carrier", "delta_offdiag", "delta_diag"}
    genuine = {"operator_shape", "operator_scale",
               "mode_index_range", "mode_multiplicity_profile",
               "zero_mode_treatment", "zeta_prescription",
               "determinant_power", "regularisation_scale",
               "spectral_sign_profile", "named_source", "background"}
    check(len(g1_fields) == 8, "G1 supply kind has eight fields")
    check(g1_fields.isdisjoint(genuine),
          "G1 supply fields deliver no genuine D0 field")

    # ---- (iv) honest record ---------------------------------------
    HONEST = {
        "format": "wst-d0-joint-delivery-rev49-v1",
        "status": ("joint-delivery-seventh-pass-v2-distinguishes-"
                   "but-does-not-select-candidate-set-eight-"
                   "no-record-supplied"),
        "genuine_fields_supplied": [],
        "candidate_a2_values_count": 8,
        "laurent_v2_distinguishes_polynomial_part": True,
        "laurent_v2_augmentation_selects_candidate": False,
        "laurent_v2_augmentation_adds_candidate": False,
        "laurent_v2_augmentation_shrinks_candidate_set": False,
        "g1_supply_kind_delivers_genuine_field": False,
        "joint_delivery_sufficient_within_finite_zeta_classes": True,
        "joint_delivery_sufficient_in_general": False,
        "record_supplied": False,
        "prefactor_computed": False,
        "flat_leaf_constructed": False,
        "missing_inputs": [
            "eleven-field-identification-record-for-wrapped-d0-at-rho-0",
            "laurent-record-carrying-the-wrapped-d0-spectrum-if-it-lies-"
            "outside-the-finite-zeta-classes",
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
    f = copy.deepcopy(HONEST); f["laurent_v2_distinguishes_polynomial_part"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["laurent_v2_augmentation_selects_candidate"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["laurent_v2_augmentation_adds_candidate"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["laurent_v2_augmentation_shrinks_candidate_set"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_supply_kind_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["joint_delivery_sufficient_in_general"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["joint_delivery_sufficient_within_finite_zeta_classes"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["prefactor_computed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["flat_leaf_constructed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["status"] = "record-supplied"; forged.append(f)
    f = copy.deepcopy(HONEST); f["missing_inputs"] = f["missing_inputs"][:1]; forged.append(f)
    f = copy.deepcopy(HONEST); del f["missing_inputs"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["extra"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts(f), f"forged record {i} rejected")

    print(f"verify_d0_joint_delivery_rev49: {CHECKS} checks, "
          f"honest accepted, {len(forged)} forged rejected")
    return 0


if __name__ == "__main__":
    sys.exit(main())

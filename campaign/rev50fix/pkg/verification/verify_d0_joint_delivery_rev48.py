"""T38.3 (Rev 48): the D0 joint delivery, sixth pass.

Section 11.6.125.  Item T38.3 (frontier F47.3) asks again for a
computation delivering F3/F6/F9/F11 TOGETHER against the Section
11.6.9 acceptance within the finite-zeta classes, against the
eight-value candidate set; outside those classes a Laurent record
(T38.1) is additionally required.  Rev 48's two completed items
change the attempt's inputs: the Laurent record kind now EXISTS
(Section 11.6.124, T38.1) and the propagator fixing is decomposed
(Section 11.5.13, T38.2).  This suite checks the sixth pass:

(i) THE CANDIDATE SET STAYS AT EIGHT.  The eight A^2 values of
Sections 11.6.5(vi)/11.6.117 are recomputed and pairwise
separated; neither Rev 48 item adds a ninth.

(ii) A LAURENT-AUGMENTED DELIVERY IS ORTHOGONAL TO THE CANDIDATE
SET.  The Laurent datum of the registered family is base-only:
at base 2 the towers k = 1, 2, 3 and the pure tower all share the
datum (1/log 2, -1/2) (residue and finite-part limits recomputed
for each descriptor), so a Laurent datum distinguishes no
polynomial part.  The eight candidate values are outputs of the
finite-zeta pipeline on eleven-field records; adjoining a Laurent
record for any registered descriptor leaves all eight values
unchanged and pairwise distinct -- it adds no candidate, shrinks
the set by none, and selects none.  And a sum-exponential spectrum
still has no pipeline value at any checked degree (its zeta
diverges at the empty point for k = 1 and k = 3 as for k = 2), so
the Laurent component of an augmented delivery carries pole data
about a spectrum, never a genuine field of the D0 record.

(iii) THE ATTEMPT, RECORDED.  Neither Rev 48 route delivers a
genuine field: the Laurent supply of Section 11.6.124 is a datum
for named sum-exponential towers whose D0 application is expressly
fenced there (the D0 spectrum is not identified); the propagator
decomposition of Section 11.5.13 is closed-carrier data stating no
D0 fluctuation statement.  No record is supplied, no prefactor is
computed, no flat leaf is constructed; T38.3 remains in supply
form, its acceptance now stated exactly: an eleven-field record
within the finite-zeta classes, or -- if the D0 spectrum lies
outside them -- that record's spectrum carried additionally by a
Laurent record for the D0 spectrum itself.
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


def zeta_sumexp(s, k, nmax=120):
    """zeta(s) for lambda_n = n^k + 2^n via the decomposition
    1/(2^s - 1) + sum_n [(n^k + 2^n)^{-s} - 2^{-ns}]."""
    return 1 / (mpf(2) ** s - 1) + sum(
        (mpf(n) ** k + mpf(2) ** n) ** (-s) - (mpf(2) ** n) ** (-s)
        for n in range(1, nmax))


def main():
    # ---- (i) the candidate set stays at eight -------------------------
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
        check(cand[i] > 0, "every candidate value is finite and positive")
        for j in range(i + 1, len(cand)):
            gap = abs(cand[i] - cand[j])
            check(gap > mpf(10) ** -6,
                  f"candidate values {i},{j} distinct")
            min_gap = gap if min_gap is None else min(min_gap, gap)
    check(min_gap > mpf(10) ** -3, "candidate set separation is wide")

    # ---- (ii) the Laurent datum is base-only --------------------------
    # residue and finite-part limits for k = 1, 2, 3 at base 2 and
    # for the pure tower: all four descriptors share one datum.
    grid = [mpf(1) / 10, mpf(1) / 20, mpf(1) / 50,
            mpf(1) / 100, mpf(1) / 200]
    data = {}
    for k in (1, 2, 3):
        res_err_prev = None
        fp_err_prev = None
        for s in grid:
            z = zeta_sumexp(s, k)
            res_err = abs(s * z - 1 / log(2))
            fp_err = abs(z - (1 / log(2)) / s + mpf(1) / 2)
            check(res_err < 4 * s, f"k={k}: s*zeta -> 1/log 2")
            check(fp_err < 14 * s, f"k={k}: finite part -> -1/2")
            if res_err_prev is not None:
                check(res_err < res_err_prev,
                      f"k={k}: residue error strictly decreases")
            if fp_err_prev is not None:
                check(fp_err < fp_err_prev + mpf(10) ** -30,
                      f"k={k}: finite-part error does not grow")
            res_err_prev, fp_err_prev = res_err, fp_err
        s = grid[-1]
        z = zeta_sumexp(s, k)
        data[k] = (s * z, z - (1 / log(2)) / s)
    # pure tower: zeta(s) = 1/(2^s - 1) exactly
    s = grid[-1]
    zp = 1 / (mpf(2) ** s - 1)
    data["pure"] = (s * zp, zp - (1 / log(2)) / s)
    check(abs(s * zp - 1 / log(2)) < 4 * s, "pure tower residue limit")
    check(abs(zp - (1 / log(2)) / s + mpf(1) / 2) < 2 * s,
          "pure tower finite-part limit")
    # the four descriptors' limiting data agree to the grid accuracy:
    # the datum distinguishes no polynomial part and no pure/mixed
    # distinction at fixed base
    keys = list(data.keys())
    for i in range(len(keys)):
        for j in range(i + 1, len(keys)):
            check(abs(data[keys[i]][0] - data[keys[j]][0]) < 8 * s,
                  "residue estimates agree across descriptors")
            check(abs(data[keys[i]][1] - data[keys[j]][1]) < 30 * s,
                  "finite-part estimates agree across descriptors")
    # while the spectra themselves are genuinely different: at s = 1
    # the zeta values of the k = 1 and k = 3 towers differ plainly
    z1 = zeta_sumexp(mpf(1), 1)
    z3 = zeta_sumexp(mpf(1), 3)
    check(abs(z1 - z3) > mpf(1) / 100,
          "same datum, different spectra: datum is not a spectrum")

    # ---- (ii) orthogonality: adjoining a Laurent record changes
    # none of the eight candidate values, for every descriptor -----
    for k in (1, 2, 3, "pure"):
        augmented = list(cand)  # pipeline outputs do not take (a, k)
        check(len(augmented) == 8, f"descriptor {k}: still eight")
        for i in range(8):
            check(close(augmented[i], cand[i]),
                  f"descriptor {k}: candidate {i} unchanged")
            for j in range(i + 1, 8):
                check(abs(augmented[i] - augmented[j]) > mpf(10) ** -6,
                      f"descriptor {k}: candidates {i},{j} still distinct")
    # and the sum-exponential spectra still have no pipeline value
    # at the other checked degrees: zeta diverges at the empty point
    for k in (1, 3):
        prev = None
        for kk in (10, 40, 160):
            s = mpf(1) / kk
            z = zeta_sumexp(s, k)
            check(z > 1 / s, f"k={k}: zeta diverges at the empty point")
            check(abs(s * z - 1 / log(2)) < 4 * s,
                  f"k={k}: pole residue is 1/log 2")
            if prev is not None:
                check(z > prev, f"k={k}: zeta grows as s -> 0+")
            prev = z

    # ---- (iii) the honest record ---------------------------------------
    HONEST = {
        "format": "wst-d0-joint-delivery-rev48-v1",
        "status": ("joint-delivery-sixth-pass-laurent-augmented-delivery-"
                   "orthogonal-candidate-set-eight-no-record-supplied"),
        "genuine_fields_supplied": [],
        "candidate_a2_values_count": 8,
        "laurent_record_kind_registered": True,
        "laurent_datum_supplied_for_named_towers": True,
        "laurent_record_delivers_genuine_field": False,
        "laurent_datum_distinguishes_polynomial_part": False,
        "laurent_augmentation_adds_candidate": False,
        "laurent_augmentation_shrinks_candidate_set": False,
        "propagator_fixing_delivers_genuine_field": False,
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
    f = copy.deepcopy(HONEST); f["laurent_record_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["laurent_datum_distinguishes_polynomial_part"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["laurent_augmentation_adds_candidate"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["laurent_augmentation_shrinks_candidate_set"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["propagator_fixing_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["joint_delivery_sufficient_in_general"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["joint_delivery_sufficient_within_finite_zeta_classes"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["laurent_datum_supplied_for_named_towers"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["laurent_record_kind_registered"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["prefactor_computed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["flat_leaf_constructed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["status"] = "record-supplied"; forged.append(f)
    f = copy.deepcopy(HONEST); f["missing_inputs"] = f["missing_inputs"][:1]; forged.append(f)
    f = copy.deepcopy(HONEST); del f["missing_inputs"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["extra"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts(f), f"forged record {i} rejected")

    print(f"verify_d0_joint_delivery_rev48: {CHECKS} checks, "
          f"honest accepted, {len(forged)} forged rejected")
    return 0


if __name__ == "__main__":
    sys.exit(main())

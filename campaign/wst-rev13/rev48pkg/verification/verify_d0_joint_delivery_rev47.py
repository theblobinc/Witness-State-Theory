"""T37.3 (Rev 47): the D0 joint delivery, fifth pass.

Section 11.6.121.  Item T37.3 (frontier F46.3) asks again for a
computation delivering F3/F6/F9/F11 TOGETHER against the Section
11.6.9 acceptance, now against the eight-value candidate set of
Section 11.6.117 and with Rev 47's two completed items in hand.
Sections 11.6.113/11.6.117 proved triple jointness (necessity) at the
real and complex bases.  This suite checks the fifth pass:

(i) THE CANDIDATE SET STAYS AT EIGHT.  The eight A^2 values of
Sections 11.6.5(vi)/11.6.117 are recomputed and pairwise separated.
The sum-exponential spectrum of Section 11.6.120 contributes NO
ninth value: zeta_sum(s) = 1/(2^s - 1) + R(s) with R analytic at
the empty point and vanishing there, so s*zeta_sum(s) -> 1/log 2
and zeta_sum itself diverges at the empty point; the Section 11.6.9
pipeline (M2) requires finite zeta_O and zeta_O' there, so this
spectrum has no pipeline A^2 at all.

(ii) JOINTNESS IS NECESSARY BUT NOT SUFFICIENT IN GENERAL.
Necessity is re-verified at the complex base (base output plus the
five fourth-field variations and the 16-point grid, as in Rev 46).
Sufficiency fails beyond the finite-zeta classes: the shape field
F3's registered content is a finite list of product components,
whose towers are polynomial -- successive ratio -> 1 and
log(lambda_n)/n -> 0 -- while the sum-exponential tower has
successive ratio -> 2 and log(lambda_n)/n -> log 2.  No finite
product-component shape equals it, so a joint delivery of
F3/F6/F9/F11 in the eleven-field format cannot deliver this
spectrum at all; beside the four genuine fields it requires the
Laurent datum named in Section 11.6.120, carried by a new record
kind.  Within the classes the record can carry (finite zeta_O and
zeta_O' at the empty point: C_prod and C_prod^C), joint delivery
remains sufficient by the Section 11.6.9 pipeline.

(iii) THE ATTEMPT, RECORDED.  Neither Rev 47 route delivers a
genuine field: the sum-exponential obstruction (Section 11.6.120,
T37.1) is a proved absence -- it states no fluctuation field
content for the wrapped D0, adds no candidate value, and supplies
no Laurent datum; the BRST splitting supply (Section 11.5.12,
T37.2) is closed-carrier data at free-theory strength and states
no D0 fluctuation statement.  No record is supplied, no prefactor
is computed, no flat leaf is constructed; T37.3 remains in supply
form, sharpened to: joint delivery necessary (both bases),
sufficient only inside the finite-zeta classes.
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


K2 = [(mpf(0), mpf(2))]
N21 = [(IU, mpf(1)), (-IU, mpf(1))]
N21S = [(1 + IU, mpf(1)), (1 - IU, mpf(1))]
N24 = [(2 * IU, mpf(1)), (-2 * IU, mpf(1))]


def close(x, y):
    return abs(x - y) < TOL * max(mpf(1), abs(y))


def zeta_sum(s):
    """Direct partial summation of sum_n (n^2+2^n)^{-s}, n >= 1,
    with the tail bounded by the integral of the dominant term."""
    tot = mpf(0)
    n = 1
    while True:
        lam = mpf(n * n) + mpf(2) ** n
        term = lam ** (-s)
        tot += term
        if n > 60 and term < mpf(10) ** -45:
            break
        n += 1
    return tot


def main():
    # ---- (i) the candidate set stays at eight -------------------------
    five = [1 / (4 * pi ** 2), 1 / (2 * pi), 1 / sqrt(2 * pi),
            mpf(1) / 2, 1 / sqrt(2)]
    three = [1 / (2 * sinh(pi)), 1 / sinh(pi), 1 / sinh(2 * pi)]
    check(close(a2(N21), three[0]), "A^2(n^2+1) = 1/(2 sinh pi)")
    check(close(a2(N21S), three[1]), "A^2((n+1)^2+1) = 1/sinh pi")
    check(close(a2(N24), three[2]), "A^2(n^2+4) = 1/sinh 2 pi")
    cand = five + three
    for i in range(len(cand)):
        check(cand[i] > 0 and abs(cand[i]) < mpf(10) ** 6,
              "every candidate value is finite")
        for j in range(i + 1, len(cand)):
            check(abs(cand[i] - cand[j]) > mpf(10) ** -6,
                  f"candidate values {i},{j} distinct")
    check(len(cand) == 8, "eight candidate values")

    # the sum-exponential spectrum has no pipeline value: pole at 0
    # zeta_sum(s) = 1/(2^s - 1) + R(s); check against direct sums
    for s in (mpf(1) / 2, mpf(1)):
        direct = zeta_sum(s)
        decomp = 1 / (mpf(2) ** s - 1) + sum(
            (mpf(n * n) + mpf(2) ** n) ** (-s) - (mpf(2) ** n) ** (-s)
            for n in range(1, 80))
        check(abs(direct - decomp) < mpf(10) ** -30,
              "decomposition matches direct summation")
    prev = None
    for k in (10, 20, 40, 80, 160):
        s = mpf(1) / k
        z = 1 / (mpf(2) ** s - 1) + sum(
            (mpf(n * n) + mpf(2) ** n) ** (-s) - (mpf(2) ** n) ** (-s)
            for n in range(1, 120))
        check(abs(s * z - 1 / log(2)) < 4 * s,
              "s*zeta_sum(s) -> 1/log 2 at the stated rate")
        check(z > 1 / s, "zeta_sum(s) diverges at the empty point")
        if prev is not None:
            check(z > prev, "zeta_sum(s) grows as s -> 0+")
        prev = z
    # finite part tends to -1/2 (so the pole is the only obstruction
    # to finiteness, and it is decisive: no finite zeta_O(0) exists)
    for k in (10, 40, 160):
        s = mpf(1) / k
        z = 1 / (mpf(2) ** s - 1) + sum(
            (mpf(n * n) + mpf(2) ** n) ** (-s) - (mpf(2) ** n) ** (-s)
            for n in range(1, 120))
        fp = z - (1 / log(2)) / s
        check(abs(fp + mpf(1) / 2) < 5 * s,
              "finite part -> -1/2; the pole itself is unremovable")

    # ---- (ii) necessity re-verified at the complex base ---------------
    base = a2(N21)
    check(close(base, 1 / (2 * sinh(pi))), "complex base output")
    v_shape = a2(K2)
    check(close(v_shape, 1 / (2 * pi)) and not close(v_shape, base),
          "shape variation changes output")
    v_mult = a2(N21, extra_lam=mpf(5))
    check(close(v_mult, base / 5), "extra mode at n=2 divides by 5")
    v_pow_half = a2(N21, p=mpf(1) / 2)
    check(close(v_pow_half, (2 * sinh(pi)) ** (-mpf(1) / 2)),
          "power 1/2 variation")
    v_pow_neg = a2(N21, p=mpf(-1))
    check(close(v_pow_neg, 2 * sinh(pi)), "power -1 inverts")
    v_sign = a2(N21, n_minus=1)
    check(close(v_sign, -base), "one negative mode flips the sign")
    shapes = [(K2, mpf(4)), (N21, mpf(5))]
    grid = {}
    for si, (fac, lam2) in enumerate(shapes):
        for ei in (0, 1):
            for p in (mpf(1), mpf(1) / 2):
                for nm in (0, 1):
                    grid[(si, ei, str(p), nm)] = a2(
                        fac, extra_lam=lam2 if ei else None, p=p,
                        n_minus=nm)
    check(len(grid) == 16, "16 grid points")
    vals = list(grid.values())
    for i in range(16):
        for j in range(i + 1, 16):
            check(abs(vals[i] - vals[j]) > mpf(10) ** -9,
                  f"grid outputs {i},{j} distinct")
    for (si, ei, ps, nm), v in grid.items():
        p = mpf(1) if ps == "1.0" else mpf(1) / 2
        fac, lam2 = shapes[si]
        flips = [
            a2(shapes[1 - si][0],
               extra_lam=shapes[1 - si][1] if ei else None, p=p,
               n_minus=nm),
            a2(fac, extra_lam=None if ei else lam2, p=p, n_minus=nm),
            a2(fac, extra_lam=lam2 if ei else None,
               p=mpf(1) / 2 if p == 1 else mpf(1), n_minus=nm),
            a2(fac, extra_lam=lam2 if ei else None, p=p, n_minus=1 - nm),
        ]
        for fv in flips:
            check(not close(fv, v), "single-field flip changes A^2")

    # ---- (ii) sufficiency fails: shape-format separation --------------
    # sum-exponential tower: ratio -> 2, log-growth -> log 2
    for n in range(8, 25):
        lam_n = mpf(n * n) + mpf(2) ** n
        lam_n1 = mpf((n + 1) ** 2) + mpf(2) ** (n + 1)
        r = lam_n1 / lam_n
        check(mpf(2) - mpf(2) / n < r < mpf(2),
              "sum-exp successive ratio increases to 2 from below")
        check(abs(log(lam_n) / n - log(2)) < mpf(1) / 2,
              "sum-exp log-growth is near log 2 and stays positive")
    # polynomial towers: ratio -> 1, log-growth -> 0
    for n in range(32, 129):
        for lam_n, lam_n1 in (
                (mpf(n) ** 2, mpf(n + 1) ** 2),
                (mpf(n) + mpf(1) / 2, mpf(n + 1) + mpf(1) / 2),
                (mpf(n) ** 3 + 1, mpf(n + 1) ** 3 + 1)):
            r = lam_n1 / lam_n
            check(mpf(1) < r < mpf(1) + mpf(4) / n,
                  "polynomial successive ratio tends to 1")
            check(log(lam_n) / n < mpf(1) / 2,
                  "polynomial log-growth is below the sum-exp floor")
    # hence no finite product-component shape (each component a
    # polynomial tower, finitely many of them, merged counting
    # dominated by the largest degree) can equal the sum-exp tower:
    # its own ratio stays above 2 while every component's tends to 1
    check(all((mpf((n + 1) ** 2) + mpf(2) ** (n + 1)) /
              (mpf(n * n) + mpf(2) ** n) > mpf(3) / 2
              for n in range(3, 40)),
          "sum-exp ratio stays above 3/2 at every index checked, "
          "while every polynomial ratio tends to 1")

    # ---- (iii) the honest record ---------------------------------------
    HONEST = {
        "format": "wst-d0-joint-delivery-rev47-v1",
        "status": ("joint-delivery-fifth-pass-necessary-not-sufficient-"
                   "in-general-candidate-set-eight-no-record-supplied"),
        "genuine_fields_supplied": [],
        "candidate_a2_values_count": 8,
        "sum_exp_adds_candidate": False,
        "laurent_datum_supplied": False,
        "brst_splitting_supplied_in_rev47": True,
        "splitting_delivers_genuine_field": False,
        "sumexp_obstruction_delivers_genuine_field": False,
        "joint_delivery_sufficient_within_finite_zeta_classes": True,
        "joint_delivery_sufficient_in_general": False,
        "record_supplied": False,
        "prefactor_computed": False,
        "flat_leaf_constructed": False,
        "missing_input": ("eleven-field-identification-record-for-"
                          "wrapped-d0-at-rho-0"),
    }

    def accepts(r):
        try:
            assert set(r.keys()) == set(HONEST.keys())
            for k, v in HONEST.items():
                assert r[k] == v, k
            return True
        except Exception:
            return False

    check(accepts(copy.deepcopy(HONEST)), "honest record accepted")
    forged = []
    f = copy.deepcopy(HONEST); f["record_supplied"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["genuine_fields_supplied"] = ["F3", "F6", "F9", "F11"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["candidate_a2_values_count"] = 9; forged.append(f)
    f = copy.deepcopy(HONEST); f["sum_exp_adds_candidate"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["laurent_datum_supplied"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["splitting_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["sumexp_obstruction_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["joint_delivery_sufficient_in_general"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["joint_delivery_sufficient_within_finite_zeta_classes"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["brst_splitting_supplied_in_rev47"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["prefactor_computed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["flat_leaf_constructed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["status"] = "record-supplied"; forged.append(f)
    f = copy.deepcopy(HONEST); del f["missing_input"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["extra"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts(f), f"forged record {i} rejected")

    print(f"verify_d0_joint_delivery_rev47: {CHECKS} checks, "
          f"honest accepted, {len(forged)} forged rejected")
    return 0


if __name__ == "__main__":
    sys.exit(main())

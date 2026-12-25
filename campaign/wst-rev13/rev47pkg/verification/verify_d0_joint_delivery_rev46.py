"""T36.3 (Rev 46): the D0 joint delivery, fourth pass.

Section 11.6.117.  Item T36.3 (frontier F45.3) asks for a computation
delivering F3/F6/F9/F11 TOGETHER against the Section 11.6.9 acceptance;
Section 11.6.113 proved triple jointness at the real base record.  This
suite checks the fourth pass:

(i) THE CANDIDATE SET GREW.  The complex product class of Section
11.6.116 (T36.1) makes three further towers statable in the record:
n^2 + 1 (det' = 2 sinh pi), (n+1)^2 + 1 (det' = sinh pi) and
n^2 + 4 (det' = sinh 2 pi).  Their A^2 values 1/(2 sinh pi),
1/sinh pi, 1/sinh(2 pi) are pairwise distinct and distinct from the
five candidate values of Section 11.6.5(vi): the candidate set a
selection would have to choose from now carries EIGHT pairwise
distinct A^2 values, and the book's D0 data still select none.

(ii) TRIPLE JOINTNESS AT THE COMPLEX BASE.  At the base record
(n^2 + 1 tower, base multiplicity profile, p = 1, N_- = 0, output
A^2 = 1/(2 sinh pi)), fixing any three genuine fields and varying
the fourth changes the output by a stated exact factor: shape
n^2 + 1 -> n^2 gives 1/(2 pi); one extra mode at n = 2 (eigenvalue
5) divides by 5; the power p = 1/2 gives (2 sinh pi)^(-1/2) and
p = -1 gives 2 sinh pi; one negative mode flips the sign.  On the
16-point grid shape in {n^2, n^2 + 1} x multiplicity in {base, +1
mode at n = 2} x power in {1, 1/2} x sign in {N_- = 0, 1}, every
single-field variation at every fixed setting of the other three
changes A^2, and the 16 outputs are pairwise distinct.

(iii) THE ATTEMPT, RECORDED.  The two routes new in Rev 46 deliver
no genuine field: the complex class (T36.1) is typing only -- it
enlarges the candidate set of part (i) and selects no member; the
GSO supply of Section 11.5.11 (T36.2) supplies a closed Type II
carrier input at worldsheet strength and states no fluctuation
field content, statistics weight or sign profile for the wrapped
D0.  No record is supplied, no prefactor is computed, no flat leaf
is constructed; T36.3 remains in supply form.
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
    """det' of one unit-weight component via the Section 11.6.116
    fields formula: exp(-sum_l d_l (logGamma(b_l + 1) - log(2pi)/2))."""
    return exp(-sum(d * (mp.loggamma(b + 1) - log(2 * pi) / 2)
                    for (b, d) in factors))


def a2(factors, extra_lam=None, p=mpf(1), n_minus=0):
    """The Section 11.6.9 pipeline output A^2 for one component."""
    det = comp_det(factors)
    if extra_lam is not None:
        det = det * extra_lam
    val = det ** (-p)
    if n_minus % 2:
        val = -val
    return val


K2 = [(mpf(0), mpf(2))]                 # the n^2 tower
N21 = [(IU, mpf(1)), (-IU, mpf(1))]     # the n^2 + 1 tower
N21S = [(1 + IU, mpf(1)), (1 - IU, mpf(1))]  # the (n+1)^2 + 1 tower
N24 = [(2 * IU, mpf(1)), (-2 * IU, mpf(1))]  # the n^2 + 4 tower


def close(x, y):
    return abs(x - y) < TOL * max(mpf(1), abs(y))


def main():
    # ---- (i) the enlarged candidate set -------------------------------
    check(close(comp_det(N21), 2 * sinh(pi)), "det'(n^2+1) = 2 sinh pi")
    check(close(comp_det(N21S), sinh(pi)), "det'((n+1)^2+1) = sinh pi")
    check(close(comp_det(N24), sinh(2 * pi)), "det'(n^2+4) = sinh 2 pi")
    check(close(comp_det(K2), 2 * pi), "det'(n^2) = 2 pi")
    five = [1 / (4 * pi ** 2), 1 / (2 * pi), 1 / sqrt(2 * pi),
            mpf(1) / 2, 1 / sqrt(2)]
    three = [1 / (2 * sinh(pi)), 1 / sinh(pi), 1 / sinh(2 * pi)]
    check(close(a2(N21), three[0]), "A^2(n^2+1) = 1/(2 sinh pi)")
    check(close(a2(N21S), three[1]), "A^2((n+1)^2+1) = 1/sinh pi")
    check(close(a2(N24), three[2]), "A^2(n^2+4) = 1/sinh 2 pi")
    cand = five + three
    for i in range(len(cand)):
        for j in range(i + 1, len(cand)):
            check(abs(cand[i] - cand[j]) > mpf(10) ** -6,
                  f"candidate values {i},{j} distinct")
    check(len(cand) == 8, "eight candidate values")

    # ---- (ii) triple jointness at the complex base --------------------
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
    for v in (v_shape, v_mult, v_pow_half, v_pow_neg, v_sign):
        check(not close(v, base), "every fourth-field variation differs")

    # grid independence: 16 points, every flip changes A^2, all distinct
    shapes = [(K2, mpf(4)), (N21, mpf(5))]  # (factors, eigenvalue at n=2)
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

    # ---- (iii) the honest record --------------------------------------
    HONEST = {
        "format": "wst-d0-joint-delivery-rev46-v1",
        "status": ("joint-delivery-fourth-pass-complex-base-triple-"
                   "jointness-candidate-set-eight-no-record-supplied"),
        "genuine_fields_supplied": [],
        "candidate_a2_values_count": 8,
        "gso_input_supplied_in_rev46": True,
        "gso_delivers_genuine_field": False,
        "complex_class_delivers_genuine_field": False,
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
    f = copy.deepcopy(HONEST); f["genuine_fields_supplied"] = ["F3"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["genuine_fields_supplied"] = ["F3", "F6", "F9"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["gso_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["complex_class_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["candidate_a2_values_count"] = 5; forged.append(f)
    f = copy.deepcopy(HONEST); f["candidate_a2_values_count"] = 6; forged.append(f)
    f = copy.deepcopy(HONEST); f["prefactor_computed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["flat_leaf_constructed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["gso_input_supplied_in_rev46"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["status"] = "record-supplied"; forged.append(f)
    f = copy.deepcopy(HONEST); del f["missing_input"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["extra"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts(f), f"forged record {i} rejected")

    print(f"verify_d0_joint_delivery_rev46: {CHECKS} checks, "
          f"honest accepted, {len(forged)} forged rejected")
    return 0


if __name__ == "__main__":
    sys.exit(main())

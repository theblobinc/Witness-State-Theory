"""T35.3 (Rev 45): the D0 joint delivery, attempted as one computation.

Section 11.6.113.  Item T35.3 (frontier F44.3) asks for a computation
delivering the four genuine-work fields F3 (operator shape), F6 (mode
multiplicity profile), F9 (determinant power) and F11 (spectral sign
profile) TOGETHER against the Section 11.6.9 acceptance.  This suite
checks the third-pass attempt:

(i) TRIPLE JOINTNESS: Section 11.6.20(iii) showed a delivery of the
pair (F3, F6) does not determine the output.  Here every THREE-field
delivery is shown insufficient: at the base record (k^2 tower, base
multiplicity profile, p = 1, N_- = 0, output 1/(2 pi)), fixing any
three genuine fields and varying the fourth changes A^2 by a stated
exact factor (shape k vs k^2; one extra mode at k = 2 quarters; power
p = -1 inverts; one negative mode flips the sign).

(ii) INDEPENDENCE ON A GRID: on the 16-point grid shape in {k, k^2} x
multiplicity in {base, +1 mode at n = 2} x power in {1, 1/2} x sign in
{N_- = 0, 1}, varying any single field at any fixed setting of the
other three changes A^2.  The 16 outputs take only 14 distinct
values: the k^2 tower at p = 1/2 and the linear tower at p = 1 agree
exactly (with and without the extra mode), so the output is a
collapse of the joint record, not a substitute for it.

(iii) THE ATTEMPT, RECORDED: two routes are new in this pass -- the
product-class statement of Section 11.6.112 (T35.1: typing only; the
class is larger, the book's data still select no member) and the Sen
G1 conversion of Section 11.5.10 (T35.2: converts closed Type II
carrier steps K2/K3 at finite strength and proves K1/K5/K6 impossible
from Sen's stated data; it states no fluctuation field content for
the wrapped D0 in the book's circle theory).  Beside the four routes
closed in Sections 11.6.16/11.6.20, no route delivers any genuine
field, singly or jointly.  No record is supplied, no prefactor is
computed, no flat leaf is constructed; T35.3 remains in supply form.
"""
import copy

from mpmath import mp, mpf, log, pi, gamma, sqrt

mp.dps = 50
CHECKS = 0
TOL = mpf(10) ** -40


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def evaluate(components, deltas=(), s=mpf(1), mu=mpf(1), p=mpf(1), n_minus=0):
    """The Section 11.6.9 pipeline on one-component records.

    components: (degree, shift a, weight) with lambda_n = (n + a - 1)^d
    in the Section 11.6.18 anchors (zeta(0) = 1/2 - a per unit weight).
    deltas: (unscaled eigenvalue, Delta m) multiplicity perturbations,
    per Proposition 11.6dy(iii): det' gains lambda^Delta, zeta(0)
    gains Delta.
    """
    M0 = sum(w * (mpf(1) / 2 - a) for d, a, w in components)
    M0 += sum(dm for _, dm in deltas)
    Mp0 = sum(w * d * (log(gamma(a)) - log(2 * pi) / 2) for d, a, w in components)
    Mp0 -= sum(dm * log(lam) for lam, dm in deltas)
    zp0 = -log(s) * M0 + Mp0
    det_mu = mu ** (-2 * M0) * mp.e ** (-zp0)
    if n_minus % 2:
        det_mu = -det_mu
    return det_mu ** (-p), M0


K2 = [(2, mpf(1), 1)]    # the k^2 tower
LIN = [(1, mpf(1), 1)]   # the linear tower k


def a2(shape, extra_mode, p, n_minus):
    deltas = ()
    if extra_mode:
        lam2 = mpf(4) if shape is K2 else mpf(2)  # eigenvalue at n = 2
        deltas = ((lam2, 1),)
    val, _ = evaluate(shape, deltas=deltas, p=p, n_minus=n_minus)
    return val


def main():
    base, _ = evaluate(K2)
    check(abs(base - 1 / (2 * pi)) < TOL, "base record output 1/(2 pi)")

    # (i) triple jointness: each three-field delivery leaves the
    # fourth field's variation visible in the output, exactly.
    lin, _ = evaluate(LIN)
    check(abs(lin - 1 / sqrt(2 * pi)) < TOL, "missing F3: linear tower value")
    check(abs(lin - base) > mpf("0.05"), "missing F3 leaves output undetermined")
    extra = a2(K2, True, mpf(1), 0)
    check(abs(extra - 1 / (8 * pi)) < TOL, "missing F6: extra mode quarters A^2")
    pinv = a2(K2, False, mpf(-1), 0)
    check(abs(pinv - 2 * pi) < TOL, "missing F9: p = -1 inverts A^2")
    phalf = a2(K2, False, mpf(1) / 2, 0)
    check(abs(phalf - 1 / sqrt(2 * pi)) < TOL, "missing F9: p = 1/2 value")
    neg = a2(K2, False, mpf(1), 1)
    check(abs(neg + base) < TOL, "missing F11: one negative mode flips the sign")

    # (ii) independence on the 16-point grid
    grid = {}
    for si, shape in enumerate((K2, LIN)):
        for extra_mode in (False, True):
            for p in (mpf(1), mpf(1) / 2):
                for n_minus in (0, 1):
                    grid[(si, extra_mode, str(p), n_minus)] = a2(
                        shape, extra_mode, p, n_minus)
    check(len(grid) == 16, "16 grid points")
    for (si, em, ps, nm), val in grid.items():
        shape = (K2, LIN)[si]
        p = mpf(1) if ps == "1.0" else mpf(1) / 2
        other_shape = (K2, LIN)[1 - si]
        check(abs(a2(other_shape, em, p, nm) - val) > mpf("0.001"),
              f"F3 varies output at {(si, em, ps, nm)}")
        check(abs(a2(shape, not em, p, nm) - val) > mpf("0.001"),
              f"F6 varies output at {(si, em, ps, nm)}")
        other_p = mpf(1) / 2 if p == 1 else mpf(1)
        check(abs(a2(shape, em, other_p, nm) - val) > mpf("0.001"),
              f"F9 varies output at {(si, em, ps, nm)}")
        check(abs(a2(shape, em, p, 1 - nm) - val) > mpf("0.001"),
              f"F11 varies output at {(si, em, ps, nm)}")
    distinct = []
    for val in grid.values():
        if all(abs(val - seen) > mpf("0.001") for seen in distinct):
            distinct.append(val)
    check(len(distinct) == 14, "16 joint records give exactly 14 distinct outputs")
    # the two collapse pairs, exactly
    check(abs(grid[(0, False, "0.5", 0)] - grid[(1, False, "1.0", 0)]) < TOL,
          "collapse pair: k^2 at p=1/2 equals linear at p=1")
    check(abs(grid[(0, True, "0.5", 0)] - grid[(1, True, "1.0", 0)]) < TOL,
          "collapse pair with extra mode: k^2 at p=1/2 equals linear at p=1")

    # (iii) the product class (T35.1) enlarges the candidate set the
    # book's data must select from: the sum tower is now statable, with
    # det' = 2 pi exactly, beside the five candidates of 11.6.5(vi).
    sum_det = mp.e ** (-(log(gamma(1)) + log(gamma(2)) - log(2 * pi)))
    check(abs(sum_det - 2 * pi) < TOL, "sum tower det' = 2 pi in C_prod")
    cand_vals = [1 / (4 * pi ** 2), 1 / (2 * pi), 1 / sqrt(2 * pi),
                 mpf(1) / 2, 1 / sqrt(2), 2 * pi]
    for i in range(len(cand_vals)):
        for j in range(i + 1, len(cand_vals)):
            check(abs(cand_vals[i] - cand_vals[j]) > mpf("0.05"),
                  f"enlarged candidate set separated at {i},{j}")

    # JOINT DELIVERY record discipline
    rec = {
        "format": "wst-d0-joint-delivery-v1",
        "status": "joint-delivery-attempted-triple-jointness-proved-no-record-supplied",
        "genuine_fields": ["operator-shape", "mode-multiplicity-profile",
                           "determinant-power", "spectral-sign-profile"],
        "routes_considered": ["book-data-selection-rule",
                              "annulus-partition-function-route",
                              "boundary-state-normalisation-ingredient",
                              "gaussian-statistics-shortcut",
                              "product-class-statement",
                              "sen-g1-conversion"],
        "genuine_fields_supplied": [],
        "record_supplied": False,
        "prefactor_computed": False,
        "flat_leaf_constructed": False,
        "missing_input": "eleven-field-identification-record-for-wrapped-d0-at-rho-0",
    }

    def accepts(r):
        try:
            assert set(r.keys()) == set(rec.keys())
            assert r["format"] == "wst-d0-joint-delivery-v1"
            assert r["status"] == rec["status"]
            assert r["genuine_fields"] == rec["genuine_fields"]
            assert r["routes_considered"] == rec["routes_considered"]
            assert r["genuine_fields_supplied"] == []
            assert r["record_supplied"] is False
            assert r["prefactor_computed"] is False
            assert r["flat_leaf_constructed"] is False
            assert r["missing_input"] == rec["missing_input"]
            return True
        except Exception:
            return False

    check(accepts(rec), "honest joint-delivery record accepted")
    forged = []
    f = copy.deepcopy(rec); f["record_supplied"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["prefactor_computed"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["flat_leaf_constructed"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["genuine_fields_supplied"] = ["operator-shape", "mode-multiplicity-profile", "determinant-power"]; forged.append(f)
    f = copy.deepcopy(rec); f["genuine_fields_supplied"] = rec["genuine_fields"]; forged.append(f)
    f = copy.deepcopy(rec); f["genuine_fields"] = rec["genuine_fields"][:3]; forged.append(f)
    f = copy.deepcopy(rec); f["routes_considered"] = rec["routes_considered"][:4]; forged.append(f)
    f = copy.deepcopy(rec); f["status"] = "record-supplied"; forged.append(f)
    f = copy.deepcopy(rec); f["missing_input"] = None; forged.append(f)
    f = copy.deepcopy(rec); f["extra"] = 1; forged.append(f)
    n_rej = sum(0 if accepts(f) else 1 for f in forged)
    check(n_rej == len(forged), f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"CHECKS={CHECKS} FORGED_REJECTED={n_rej}")
    print("PASS verify_d0_joint_delivery")


if __name__ == "__main__":
    main()

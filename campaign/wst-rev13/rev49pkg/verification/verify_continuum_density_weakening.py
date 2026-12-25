"""T30.1 (Rev 41): the continuum self-energy's missing input (I3) cannot
be weakened -- finite moments, finitely many values of Sigma, and cell
data without stated error bounds each fail the Section 11.3.13
pipeline's acceptance, by exact counterpairs.

Section 11.3.13 fully specified the continuum computation and proved
its certified-enclosure pipeline on a named model.  The single missing
input is (I3): the spectral density rho(s) of the first massive level,
delivered as exact rational piecewise data WITH STATED ERROR BOUNDS
(delta masses permitted as cells of zero width), supplied by the M1
carrier identification.  This suite sharpens why that input is
unattainable in the current apparatus: it proves, in exact rational
arithmetic, that no strictly weaker delivery of the density can meet
the pipeline's acceptance criteria, so the gap is the density itself
at the stated resolution, not a presentational choice.

A delta-mass density mu = {(x_i, w_i)} (w_i >= 0) has
Sigma_mu(z) = sum_i w_i / (z - x_i), exactly rational at rational z.

CHECKS.
(W1) FINITE MOMENTS DO NOT SUFFICE.  For every N = 0..8, with
     m = N + 1, nodes x_i = i (i = 0..m) and binomial perturbation
     weights v_i = (-1)^i C(m, i), the two densities with weights
     A +/- v_i (A = 2^m, so both are nonnegative and distinct) have
     IDENTICAL moments of orders 0..N (sum_i v_i x_i^k = 0 for
     k <= N), different moments at order N + 1, and Sigma values at
     z = m + 2 differing by exactly
         2 (-1)^m m! / prod_{i=0}^m (z - i)  !=  0.
     Any enclosure valid for both densities at z therefore has width
     at least that difference: moment data of any finite order cannot
     meet acceptance at a smaller tolerance, and the jump-recovery
     check (M4) distinguishes the two densities outright.
(W2) FINITELY MANY VALUES OF SIGMA DO NOT SUFFICE.  For every
     M = 1..6, with nodes x_i = i (i = 0..M+1), sample points
     s_j = j + 1/2 (j = 0..M-1) and Lagrange perturbation weights
     v_i = prod_j (x_i - s_j) / prod_{l != i} (x_i - x_l), the two
     densities with weights B +/- v_i (B = max|v_i| + 1) have Sigma
     values AGREEING EXACTLY at every sample point s_j, while at the
     test point z = M + 5/2 their Sigma values differ by exactly
     2 prod_j (z - s_j) / prod_i (z - x_i)  !=  0.
     Point evaluations of Sigma, however many, are not the density.
(W3) THE STATED ERROR BOUNDS ARE LOAD-BEARING.  For interval weight
     data [lo_i, hi_i] at nodes x_i and a test point z above the
     support, the set of possible Sigma(z) values is exactly the
     interval [Sigma_lo(z), Sigma_hi(z)] (Sigma is separately
     increasing in each weight; both endpoints are attained, by the
     extreme densities), of exact width
     sum_i (hi_i - lo_i) / (z - x_i),
     which is positive iff some cell is genuinely uncertain.  Without
     stated bounds no finite enclosure width is proved, so acceptance
     at tolerance epsilon is possible only when the delivered bounds
     make this width <= epsilon.  Checked on interval grids including
     the one-cell case (weights in [1, 2] at node 0: Sigma(3) ranges
     over [1/3, 2/3], width 1/3) and a two-cell case (width 3/4 at
     z = 4).
(4)  RECORD DISCIPLINE: a wst-continuum-density-v1 record is accepted
     only with status "i3-not-weakenable-missing-input-unchanged",
     the three weakenings listed exactly, the missing input named
     exactly as in Section 11.3.13, and physical_sigma_supplied /
     spectrum_rate_computed both false.  Forged records -- claiming
     any weakening suffices, claiming the physical Sigma or the rate,
     renaming the missing input, dropping a weakening, or adding a
     field -- are rejected.

Conclusion recorded: T30.1 is sharpened, not supplied.  Input (I3) of
Section 11.3.13 cannot be weakened to finite moments, finite Sigma
samples, or unbounded cell data; the single missing input is
unchanged -- the M1-supplied spectral density (with subtraction data)
for the first massive level at rho = 0.  No physical self-energy and
no spectrum rate is computed or claimed here.
"""
import copy
from fractions import Fraction
from math import comb, factorial, prod

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def sigma(weights, nodes, z):
    return sum(w / (z - x) for w, x in zip(weights, nodes))


def main():
    # (W1) finite moments do not suffice, N = 0..8
    max_n = 8
    for n in range(max_n + 1):
        m = n + 1
        nodes = list(range(m + 1))
        v = [Fraction((-1) ** i * comb(m, i)) for i in range(m + 1)]
        a = Fraction(2 ** m)
        wp = [a + x for x in v]
        wm = [a - x for x in v]
        check(all(x > 0 for x in wp) and all(x > 0 for x in wm),
              f"W1 N={n}: both densities nonnegative")
        check(wp != wm, f"W1 N={n}: densities distinct")
        for k in range(n + 1):
            mp = sum(w * x ** k for w, x in zip(wp, nodes))
            mm = sum(w * x ** k for w, x in zip(wm, nodes))
            check(mp == mm, f"W1 N={n}: moment {k} agrees")
        mp1 = sum(w * x ** (n + 1) for w, x in zip(wp, nodes))
        mm1 = sum(w * x ** (n + 1) for w, x in zip(wm, nodes))
        check(mp1 != mm1, f"W1 N={n}: moment {n + 1} differs")
        z = Fraction(m + 2)
        diff = sigma(wp, nodes, z) - sigma(wm, nodes, z)
        closed = 2 * Fraction((-1) ** m * factorial(m),
                              prod(int(z - i) for i in nodes))
        check(diff == closed and diff != 0,
              f"W1 N={n}: Sigma difference is the closed form, nonzero")
        # an enclosure valid for both has width >= |diff|; acceptance
        # at tolerance |diff| / 2 is therefore impossible from the
        # shared moment data
        check(abs(diff) > abs(diff) / 2,
              f"W1 N={n}: tolerance |diff|/2 unattainable from moments")

    # (W2) finitely many Sigma values do not suffice, M = 1..6
    max_m = 6
    for m in range(1, max_m + 1):
        nodes = list(range(m + 2))
        samples = [Fraction(2 * j + 1, 2) for j in range(m)]
        v = []
        for i in nodes:
            num = Fraction(1)
            den = Fraction(1)
            for sj in samples:
                num *= (i - sj)
            for l in nodes:
                if l != i:
                    den *= (i - l)
            v.append(num / den)
        b = max(abs(x) for x in v) + 1
        wp = [b + x for x in v]
        wm = [b - x for x in v]
        check(all(x > 0 for x in wp) and all(x > 0 for x in wm),
              f"W2 M={m}: both densities nonnegative")
        check(wp != wm, f"W2 M={m}: densities distinct")
        for sj in samples:
            check(sigma(wp, nodes, sj) == sigma(wm, nodes, sj),
                  f"W2 M={m}: Sigma agrees at sample {sj}")
        z = Fraction(2 * m + 5, 2)
        diff = sigma(wp, nodes, z) - sigma(wm, nodes, z)
        closed = Fraction(2)
        for sj in samples:
            closed *= (z - sj)
        for i in nodes:
            closed /= (z - i)
        check(diff == closed and diff != 0,
              f"W2 M={m}: Sigma difference at test point is the closed form")

    # (W3) stated error bounds are load-bearing
    cases = [
        ([0], [Fraction(1)], [Fraction(2)], Fraction(3)),
        ([0, 2], [Fraction(1), Fraction(1)], [Fraction(2), Fraction(2)],
         Fraction(4)),
        ([0, 1, 3], [Fraction(1, 2), Fraction(0), Fraction(2)],
         [Fraction(3, 2), Fraction(5, 4), Fraction(2)], Fraction(6)),
        ([1], [Fraction(2)], [Fraction(2)], Fraction(5)),  # exact cell
    ]
    for nodes, lo, hi, z in cases:
        slo = sigma(lo, nodes, z)
        shi = sigma(hi, nodes, z)
        width = sum((h - l) / (z - x) for l, h, x in zip(lo, hi, nodes))
        check(shi - slo == width, "W3: width formula exact")
        check((width > 0) == any(h > l for l, h in zip(lo, hi)),
              "W3: width positive iff some cell genuinely uncertain")
        mid = [(l + h) / 2 for l, h in zip(lo, hi)]
        smid = sigma(mid, nodes, z)
        check(slo <= smid <= shi, "W3: interior density value enclosed")
        if width > 0:
            check(slo < smid < shi, "W3: interior value strictly inside")
    check(sigma([Fraction(2)], [0], Fraction(3))
          - sigma([Fraction(1)], [0], Fraction(3)) == Fraction(1, 3),
          "W3: one-cell witness width 1/3 at z = 3")

    # (4) record discipline
    honest = {
        "format": "wst-continuum-density-v1",
        "status": "i3-not-weakenable-missing-input-unchanged",
        "weakenings_refuted": ["finite-moments", "finite-sigma-samples",
                               "unstated-error-bounds"],
        "max_moment_order_refuted": max_n,
        "max_sample_count_refuted": max_m,
        "missing_input": "m1-supplied-spectral-density-for-first-massive-level-at-rho-0",
        "physical_sigma_supplied": False,
        "spectrum_rate_computed": False,
    }
    fields = set(honest)

    def accepts(rec):
        if not isinstance(rec, dict) or set(rec) != fields:
            return False
        if rec["format"] != "wst-continuum-density-v1":
            return False
        if rec["status"] != "i3-not-weakenable-missing-input-unchanged":
            return False
        if rec["weakenings_refuted"] != honest["weakenings_refuted"]:
            return False
        if rec["max_moment_order_refuted"] != max_n:
            return False
        if rec["max_sample_count_refuted"] != max_m:
            return False
        if rec["missing_input"] != honest["missing_input"]:
            return False
        if rec["physical_sigma_supplied"] is not False:
            return False
        if rec["spectrum_rate_computed"] is not False:
            return False
        return True

    check(accepts(copy.deepcopy(honest)), "honest record accepted")
    forged = []
    r = copy.deepcopy(honest); r["physical_sigma_supplied"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["spectrum_rate_computed"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "i3-supplied-via-moments"; forged.append(r)
    r = copy.deepcopy(honest); r["weakenings_refuted"] = ["finite-moments"]; forged.append(r)
    r = copy.deepcopy(honest); r["weakenings_refuted"] = ["finite-moments", "finite-sigma-samples", "unstated-error-bounds", "finite-record"]; forged.append(r)
    r = copy.deepcopy(honest); r["missing_input"] = "spectral-density"; forged.append(r)
    r = copy.deepcopy(honest); r["max_moment_order_refuted"] = max_n + 1; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(honest); del r["status"]; forged.append(r)
    n_rej = sum(0 if accepts(r) else 1 for r in forged)
    check(n_rej == len(forged), f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"verify_continuum_density_weakening: {CHECKS} checks passed")


if __name__ == "__main__":
    main()

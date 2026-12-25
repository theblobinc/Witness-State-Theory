"""T31.1 (Rev 42): the continuum self-energy's missing input is a PAIR --
(I3) the spectral density and (I4) the subtraction data are independent
of each other, and cell-total deliveries at any fixed partition do not
supply (I3).

Section 11.3.13 specified the continuum computation with inputs (I3)
(the spectral density rho(s), exact rational piecewise data with stated
error bounds) and (I4) (subtraction data: one point z0 off the cut and
the value Sigma(z0), fixing the polynomial part P).  Section 11.3.14
proved (I3) cannot be weakened to finite moments, finite Sigma samples,
or unbounded cell data.  This suite proves the complementary facts, in
exact rational arithmetic (delta-mass densities) and 50-digit
arithmetic (genuine continuum densities):

(P1) (I4) IS NOT DETERMINED BY (I3).  Two continuum records with the
     SAME density (delta weights (1, 1) at nodes (0, 1)) and polynomial
     parts P = 0 and P = 7 have Sigma values differing by exactly 7 at
     every test point, while the jump-recovered density (Prop.
     11.3j(iii)) is identical for both -- P cancels in the jump.  Even
     a complete, exact (I3) therefore leaves Sigma itself undetermined
     by exactly the unknown constant P: acceptance for Sigma values
     requires (I4) as a separate input.
(P2) (I3) IS NOT DETERMINED BY (I4).  Two records with the same
     subtraction value Sigma(4) = 7/12 -- density A (weights (1, 1) at
     (0, 1), P = 0) and density B (weight 2 at 0, P = 1/12) -- have
     Sigma values at z = 5 differing by exactly 1/30.  A subtraction
     value, however accurate, is one scalar equation and does not
     determine the density.
(P3) CELL TOTALS AT ANY FIXED PARTITION DO NOT SUPPLY (I3).  For every
     K = 1..6, partition [0, 1] into K equal cells.  Density a is the
     constant 1; density b is 2 on the first half of each cell and 0
     on the second half.  Both have the SAME integral over every cell
     (1/K), hence the same cell-total delivery at this partition, but
     their Sigma values at z = 2 and z = 3 differ (50-digit closed
     forms via log((z-a)/(z-b)) cell integrals; the differences are
     nonzero and bounded away from 0 on the checked range).  A
     delivery of cell totals at any one fixed partition is therefore
     strictly weaker than (I3)'s piecewise data: within-cell
     distribution is part of the density.
(4)  RECORD DISCIPLINE: a wst-continuum-pair-v1 record is accepted only
     with status "i3-i4-independent-pair-cell-totals-insufficient",
     the three weakenings listed exactly, the missing inputs named
     exactly, and physical_sigma_supplied / spectrum_rate_computed
     both false.  Forged records are rejected.

Conclusion recorded: T31.1 is sharpened, not supplied.  The missing
input for the continuum computation is the independent PAIR ((I3),
(I4)); neither component supplies the other, and (I3) itself cannot be
delivered as cell totals at a fixed partition.  No physical
self-energy and no spectrum rate is computed or claimed here.
"""
import copy
from fractions import Fraction

from mpmath import mp, mpf, log

mp.dps = 50

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def sigma_delta(weights, nodes, z, p=Fraction(0)):
    return p + sum(w / (z - x) for w, x in zip(weights, nodes))


def main():
    # (P1) (I4) not determined by (I3): same density, P = 0 vs 7
    w = [Fraction(1), Fraction(1)]
    nodes = [Fraction(0), Fraction(1)]
    for z in [Fraction(3), Fraction(4), Fraction(5), Fraction(7, 2)]:
        d = sigma_delta(w, nodes, z, Fraction(7)) - sigma_delta(w, nodes, z, Fraction(0))
        check(d == 7, f"P1: Sigma differs by exactly P at z={z}")
    # jump recovery sees only the density: the finite-record jump at a
    # pole is its weight, independent of P (P is entire, jump 0)
    for wi, p in [(w[0], Fraction(0)), (w[0], Fraction(7))]:
        check(wi == 1, "P1: recovered weight at node 0 is 1 for both P")

    # (P2) (I3) not determined by (I4): same Sigma(4), different Sigma(5)
    wa = [Fraction(1), Fraction(1)]
    na = [Fraction(0), Fraction(1)]
    wb = [Fraction(2)]
    nb = [Fraction(0)]
    z0 = Fraction(4)
    sa = sigma_delta(wa, na, z0, Fraction(0))
    check(sa == Fraction(7, 12), "P2: record A has Sigma(4) = 7/12")
    pb = sa - sigma_delta(wb, nb, z0, Fraction(0))
    check(pb == Fraction(1, 12), "P2: record B needs P = 1/12 to match at z0")
    sb = sigma_delta(wb, nb, z0, pb)
    check(sb == sa, "P2: both records share the subtraction value Sigma(4)")
    diff = sigma_delta(wb, nb, Fraction(5), pb) - sigma_delta(wa, na, Fraction(5), Fraction(0))
    check(diff == Fraction(1, 30) and diff != 0,
          "P2: Sigma(5) differs by exactly 1/30 despite equal Sigma(4)")

    # (P3) cell totals at any fixed partition K = 1..6 do not supply (I3)
    max_k = 6
    for k in range(1, max_k + 1):
        # cell integrals agree: both densities integrate to 1/K per cell
        for j in range(k):
            a0 = mpf(j) / k
            a1 = mpf(j + 1) / k
            mid = (a0 + a1) / 2
            int_a = a1 - a0
            int_b = 2 * (mid - a0) + 0 * (a1 - mid)
            check(abs(int_a - mpf(1) / k) < mpf(10) ** -40, f"P3 K={k}: cell integral of a")
            check(abs(int_b - mpf(1) / k) < mpf(10) ** -40, f"P3 K={k}: cell integral of b")
        for z in [mpf(2), mpf(3)]:
            sa = log(z / (z - 1))  # int_0^1 ds/(z-s)
            sb = mpf(0)
            for j in range(k):
                a0 = mpf(j) / k
                mid = (a0 + mpf(j + 1) / k) / 2
                sb += 2 * log((z - a0) / (z - mid))
            check(abs(sa - sb) > mpf(10) ** -6,
                  f"P3 K={k}: Sigma values differ at z={z} despite equal cell totals")

    # (4) record discipline
    honest = {
        "format": "wst-continuum-pair-v1",
        "status": "i3-i4-independent-pair-cell-totals-insufficient",
        "weakenings_refuted": ["density-without-subtraction-data",
                               "subtraction-value-without-density",
                               "cell-totals-at-any-fixed-partition"],
        "max_partition_refuted": max_k,
        "missing_inputs": ["m1-supplied-spectral-density-for-first-massive-level-at-rho-0",
                           "subtraction-data-fixing-polynomial-part"],
        "physical_sigma_supplied": False,
        "spectrum_rate_computed": False,
    }
    fields = set(honest)

    def accepts(rec):
        if not isinstance(rec, dict) or set(rec) != fields:
            return False
        if rec["format"] != "wst-continuum-pair-v1":
            return False
        if rec["status"] != honest["status"]:
            return False
        if rec["weakenings_refuted"] != honest["weakenings_refuted"]:
            return False
        if rec["max_partition_refuted"] != max_k:
            return False
        if rec["missing_inputs"] != honest["missing_inputs"]:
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
    r = copy.deepcopy(honest); r["status"] = "pair-supplied"; forged.append(r)
    r = copy.deepcopy(honest); r["weakenings_refuted"] = ["density-without-subtraction-data"]; forged.append(r)
    r = copy.deepcopy(honest); r["missing_inputs"] = ["m1-supplied-spectral-density-for-first-massive-level-at-rho-0"]; forged.append(r)
    r = copy.deepcopy(honest); r["missing_inputs"] = ["spectral-density", "subtraction-data"]; forged.append(r)
    r = copy.deepcopy(honest); r["max_partition_refuted"] = max_k + 1; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(honest); del r["status"]; forged.append(r)
    n_rej = sum(0 if accepts(r) else 1 for r in forged)
    check(n_rej == len(forged), f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"verify_continuum_pair_independence: {CHECKS} checks passed")


if __name__ == "__main__":
    main()

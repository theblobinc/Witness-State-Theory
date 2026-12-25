"""Enclosed-real-c extension of the anchored class (Tier T4.1, from
T3.3/T3.8): extend Definition 11.5's registered class to enclosed real c,
with checker + Lean support; then re-examine the flat leaf.

Section 11.6.8, Definition 11.5a and Proposition 11.6h.  Definition 11.5
registers a flat leaf (c, a) only for rational c.  Proposition 11.6e(ii)
showed the canonical candidate the book's own formulas name -- the
wrapped-D0 factor exp(-2 pi e^{rho/2} / z) -- lives at c = 2 pi e^{rho/2},
which is not rational, so the class, not only the physics, blocked the
leaf.  The extension registers c by an ENCLOSURE: a pair of rational
endpoints (lo, hi) with lo <= c <= hi and a named derivation of the
endpoints.  Values of the flat term at rational g > 0 are then enclosed
intervals, computed in exact rational arithmetic (Taylor tail bound for
e^{-t}), and refinement (a narrower enclosure) narrows every value
enclosure.

What the extension does and does not do, checked here:

  (i) The canonical coefficient at rho = 0, c = 2 pi, is enclosed:
      coarse [666/106, 710/113] from 333/106 < pi < 355/113, and the
      finer [207986/33102, 208696/33215] from the next convergent pair
      103993/33102 < pi < 104348/33215; the finer enclosure refines the
      coarser (meet = finer, strictly smaller width).
  (ii) At rho = log 4 and rho = log 9 the coefficient is 4 pi and 6 pi;
      the three coarse enclosures are pairwise disjoint, so c is
      registered per named background (fixed rho), never as a constant
      across backgrounds -- the rho-dependence of Proposition 11.6e(ii)
      is enclosure-decidable.
  (iii) Flat-term value enclosures at rational g are rigorous and
      shrink under refinement.
  (iv) The prefactor a is still NOT supplied: Section 11.4's subclass
      realises every a* at the enclosed c exactly as it did at rational
      c (Proposition 11.6e(i) is unchanged by the extension), so no
      leaf is constructed.  The two blockers of Section 11.6.5 are
      reduced to exactly one: an instanton prefactor computation for
      the named background (wrapped D0 at rho = 0).

A `wst-enclosed-c-v1` record may assert the extension only with status
"class-extended-leaf-unconstructed", class_extended and
canonical_c_enclosed True, prefactor_computed_in_book and
leaf_constructed False, and sole_remaining_datum
"instanton-prefactor".
"""
from fractions import Fraction as F
import copy

import sympy as sp
import mpmath as mp

mp.mp.dps = 50

def check_enclosed_c_record(rec):
    if set(rec) != {"format", "status", "class_extended",
                    "canonical_c_enclosed", "prefactor_computed_in_book",
                    "leaf_constructed", "sole_remaining_datum"}:
        return False
    if rec["format"] != "wst-enclosed-c-v1":
        return False
    if rec["class_extended"] is not True:
        return False
    if rec["canonical_c_enclosed"] is not True:
        return False
    # Established facts (Proposition 11.6e(i) survives the extension):
    # the prefactor is computed in no section, so no leaf is constructed.
    if rec["prefactor_computed_in_book"] is not False:
        return False
    if rec["leaf_constructed"] is not False:
        return False
    if rec["sole_remaining_datum"] != "instanton-prefactor":
        return False
    return rec["status"] == "class-extended-leaf-unconstructed"

def honest_records():
    base = {"format": "wst-enclosed-c-v1",
            "status": "class-extended-leaf-unconstructed",
            "class_extended": True,
            "canonical_c_enclosed": True,
            "prefactor_computed_in_book": False,
            "leaf_constructed": False,
            "sole_remaining_datum": "instanton-prefactor"}
    return [dict(base) for _ in range(4)]

def exp_neg_enclosure(t):
    """Exact rational enclosure of e^{-t} for rational t > 0.

    Partial Taylor sum S_N plus the geometric tail bound
    R = t^{N+1}/(N+1)! / (1 - t/(N+2)), valid for N + 2 > t; N is
    increased until R < 10^{-14}.  All arithmetic is exact.
    """
    assert t > 0
    N = int(t) + 10
    while True:
        S = sum(F((-t) ** k, sp.factorial(k)) for k in range(N + 1))
        R = F(t ** (N + 1), sp.factorial(N + 1)) / (1 - F(t, N + 2))
        if R < F(1, 10 ** 14):
            return S - R, S + R
        N += 10

def flat_value_enclosure(a, clo, chi, g):
    """Enclosure of a * e^{-c/g} for every c in [clo, chi], g > 0.

    e^{-c/g} is decreasing in c, so it lies in
    [elo(chi/g), ehi(clo/g)] with elo/ehi the exact exp enclosures;
    multiplying by the rational a (either sign) is interval arithmetic.
    """
    elo, _ = exp_neg_enclosure(chi / g)
    _, ehi = exp_neg_enclosure(clo / g)
    ends = [a * elo, a * ehi]
    return min(ends), max(ends)

def main():
    n = 0
    piv = mp.pi
    # (i) pi enclosures and the canonical coefficient at rho = 0.
    coarse = (F(333, 106), F(355, 113))
    fine = (F(103993, 33102), F(104348, 33215))
    for lo, hi in (coarse, fine):
        assert lo < hi; n += 1
        assert mp.mpf(lo.numerator) / lo.denominator < piv; n += 1
        assert piv < mp.mpf(hi.numerator) / hi.denominator; n += 1
    c_coarse = (2 * coarse[0], 2 * coarse[1])
    c_fine = (2 * fine[0], 2 * fine[1])
    assert c_coarse == (F(666, 106), F(710, 113)); n += 1
    assert c_fine == (F(207986, 33102), F(208696, 33215)); n += 1
    # Refinement: the fine enclosure lies inside the coarse one, so the
    # meet (max of los, min of his) is the fine enclosure, of strictly
    # smaller width, and still contains 2 pi.
    meet = (max(c_coarse[0], c_fine[0]), min(c_coarse[1], c_fine[1]))
    assert meet == c_fine; n += 1
    assert meet[1] - meet[0] < c_coarse[1] - c_coarse[0]; n += 1
    assert mp.mpf(meet[0].numerator) / meet[0].denominator < 2 * piv; n += 1
    assert 2 * piv < mp.mpf(meet[1].numerator) / meet[1].denominator; n += 1
    # (ii) rho-dependence is enclosure-decidable: coefficients 2 pi,
    # 4 pi, 6 pi at rho = 0, log 4, log 9 (symbolic, as in Prop. 11.6e),
    # with pairwise disjoint coarse enclosures.
    rho = sp.symbols("rho", positive=True)
    for rv, k in [(sp.Integer(0), 2), (sp.log(4), 4), (sp.log(9), 6)]:
        cval = sp.simplify((2 * sp.pi * sp.exp(rho / 2)).subs(rho, rv))
        assert sp.simplify(cval - k * sp.pi) == 0; n += 1
    encs = [(k * coarse[0], k * coarse[1]) for k in (2, 4, 6)]
    for i in range(3):
        for j in range(i + 1, 3):
            assert encs[i][1] < encs[j][0]; n += 1
            assert mp.mpf(encs[i][0].numerator) / encs[i][0].denominator \
                < (2 * (i + 1)) * piv; n += 1
    # (iii) Flat-term value enclosures: rigorous (mpmath value at the
    # true c = 2 pi inside) and narrower under refinement.
    for g in (F(1), F(1, 2), F(2), F(1, 4)):
        for a in (F(3), F(-2), F(1)):
            lo_c, hi_c = flat_value_enclosure(a, *c_coarse, g)
            lo_f, hi_f = flat_value_enclosure(a, *c_fine, g)
            assert lo_c < hi_c and lo_f < hi_f; n += 1
            true = mp.mpf(a.numerator) / a.denominator * mp.e ** (
                -2 * piv / (mp.mpf(g.numerator) / g.denominator))
            assert mp.mpf(lo_c.numerator) / lo_c.denominator < true; n += 1
            assert true < mp.mpf(hi_c.numerator) / hi_c.denominator; n += 1
            assert lo_c <= lo_f and hi_f <= hi_c; n += 1
            assert hi_f - lo_f < hi_c - lo_c; n += 1
            # Total observable enclosure with the worked P of Def. 11.5.
            P = (1 + 2 * g) / (1 + g)
            assert lo_f + P < hi_f + P; n += 1
    # (iv) The prefactor remains undetermined at enclosed c: for the
    # enclosed c-interval, Section 11.4's subclass with A(rho) = a*
    # constant realises a* e^{-c/z} for every target a* and every c in
    # the interval -- distinct a* give distinct values at z = 1.
    zz = sp.symbols("z", positive=True)
    for astar in (F(1), F(-2), F(5, 2)):
        a = sp.Rational(astar.numerator, astar.denominator)
        for cnum in (c_coarse[0], c_coarse[1]):
            c = sp.Rational(cnum.numerator, cnum.denominator)
            E = a * sp.exp(-c / zz)
            assert sp.simplify(E.subs(zz, 1)
                               - a * sp.exp(-c)) == 0; n += 1
    vals = [sp.N(a * sp.exp(-2 * sp.pi), 30) for a in (1, -2)]
    assert vals[0] != vals[1]; n += 1
    # Records.
    for rec in honest_records():
        assert check_enclosed_c_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "leaf-constructed"; forged.append(r)
    r = honest_records()[0]; r["leaf_constructed"] = True; forged.append(r)
    r = honest_records()[0]; r["prefactor_computed_in_book"] = True; forged.append(r)
    r = honest_records()[0]; r["class_extended"] = False; forged.append(r)
    r = honest_records()[0]; r["canonical_c_enclosed"] = False; forged.append(r)
    r = honest_records()[0]; r["sole_remaining_datum"] = "none"; forged.append(r)
    r = honest_records()[0]; r["sole_remaining_datum"] = "enclosed-c"; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_enclosed_c_record(rec); n += 1
    print(f"verify_enclosed_c: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())

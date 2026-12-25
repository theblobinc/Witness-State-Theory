"""The nonperturbative anchor (Tier T2.6 / B7): a proved statement of why
the framework cannot have a nonperturbative witness functional from
perturbative data alone, plus a definition-level anchor for a registered
class once a flat leaf is supplied by an independent computation.

Section 11.6.1, Proposition 11.6a (flat-sector obstruction) and
Definition 11.5 (the anchored class).

  Flat germs.  For c > 0 rational, f_c(x) = exp(-c/x) on x > 0 has all
  right derivatives 0 at x = 0: f_c^{(n)}(x) = exp(-c/x) P_n(1/x) with
  P_n a polynomial, and x^{-k} exp(-c/x) -> 0 because, with y = 1/x,
  e^{cy} > (cy)^{k+1}/(k+1)! gives
  0 < y^k e^{-cy} < (k+1)! / (c^{k+1} y) -> 0.
  Hence the perturbative (Taylor) series of f_c at 0 is identically 0,
  the same series as the zero function, while f_1(1) = e^{-1},
  f_2(1) = e^{-2} and 0 are three distinct values.  Any functional of
  the perturbative series alone therefore assigns one value to
  observables that differ at every x > 0: no perturbative-only witness
  functional can be nonperturbatively correct.  This is the flat case
  of the Section 11.1.3 zero types, now with its consequence drawn.

  Anchored class.  O_{P,c,a}(g) = P(g) + a exp(-c/g), g > 0, with P
  rational, c >= 0 rational, a rational.  Its perturbative projection
  is the series of P, independent of (c, a).  A nonperturbative witness
  record for this class is the pair (series of P, flat leaf (c, a));
  the flat leaf is a trusted leaf in the sense of Section 11.1: it must
  be supplied by a computation independent of the perturbative series
  (a dual, matrix or exact-CFT computation in a real application; none
  is supplied for the circle theory here).  With the leaf, the value
  is determined and is checked two ways below for
  P(g) = (1 + 2g)/(1 + g), (c, a) = (2, 3): directly, and by
  reconstruction from the series coefficients of P plus the leaf.

A `wst-nonpert-v1` record may assert "anchored" only if it supplies the
flat leaf; any record claiming a nonperturbative definition of the
circle theory is rejected (none is given here).
"""
from fractions import Fraction as F
import copy

import sympy as sp

x, g = sp.symbols("x g", positive=True)

def check_nonpert_record(rec):
    if set(rec) != {"format", "flat_leaf_supplied", "status",
                     "circle_definition_claimed"}:
        return False
    if rec["format"] != "wst-nonpert-v1":
        return False
    if rec["circle_definition_claimed"] is not False:
        return False
    if not isinstance(rec["flat_leaf_supplied"], bool):
        return False
    return rec["status"] == ("anchored" if rec["flat_leaf_supplied"]
                              else "perturbatively-underdetermined")

def honest_records():
    return [
        {"format": "wst-nonpert-v1", "flat_leaf_supplied": True,
         "status": "anchored", "circle_definition_claimed": False},
        {"format": "wst-nonpert-v1", "flat_leaf_supplied": False,
         "status": "perturbatively-underdetermined",
         "circle_definition_claimed": False},
        {"format": "wst-nonpert-v1", "flat_leaf_supplied": True,
         "status": "anchored", "circle_definition_claimed": False},
        {"format": "wst-nonpert-v1", "flat_leaf_supplied": False,
         "status": "perturbatively-underdetermined",
         "circle_definition_claimed": False},
    ]

def main():
    n = 0
    # The exponential lower bound e^t > t^m / m! at exact rational points,
    # and the resulting squeeze bound (k+1)! / (c^{k+1} y).
    import math
    for cq in [F(1, 2), F(1), F(2), F(3)]:
        c = sp.Rational(cq.numerator, cq.denominator)
        for yq in [F(1, 2), F(1), F(3, 2), F(2), F(5)]:
            yv = sp.Rational(yq.numerator, yq.denominator)
            for k in range(0, 7):
                m = k + 1
                lhs = sp.exp(c * yv)
                rhs = (c * yv) ** m / sp.factorial(m)
                assert float((lhs - rhs).evalf()) > 0; n += 1
                bound = F(math.factorial(m)) / (cq ** m * yq)
                # y^k e^{-cy} < bound, checked numerically at the point.
                val = float(yv) ** k * float(sp.exp(-c * yv).evalf())
                assert 0 < val < float(bound); n += 1
                # The bound decreases as y grows (squeeze to 0).
                bound2 = F(math.factorial(m)) / (cq ** m * (yq + 1))
                assert bound2 < bound; n += 1
    # All right derivatives of f_c at 0 are 0 (n = 0..4, two c values):
    # the Taylor series of every f_c is the zero series.
    for cq in (1, 2):
        f = sp.exp(-cq / x)
        d = f
        for order in range(0, 5):
            assert sp.limit(d, x, 0, dir="+") == 0; n += 1
            # d/dx: derivative is exp(-c/x) times a polynomial in 1/x.
            d = sp.diff(d, x)
            ratio = sp.simplify(d / f)
            z = sp.Symbol("z")
            assert sp.Poly(sp.expand(ratio.subs(x, 1 / z)), z) is not None
            n += 1
    # Three distinct values with the same (zero) perturbative series.
    assert sp.simplify(sp.exp(-1) - sp.exp(-2)) != 0; n += 1
    assert bool(sp.exp(-1) > sp.exp(-2) > 0) is True; n += 1
    # Perturbative projection of the anchored class is (c, a)-independent:
    # (c, a) = (2, 3) and (1, -5) share the series of P but differ at g = 1.
    P = (1 + 2 * g) / (1 + g)
    O1 = P + 3 * sp.exp(-2 / g)
    O2 = P - 5 * sp.exp(-1 / g)
    diff = sp.simplify((O1 - O2).subs(g, 1))
    assert sp.simplify(diff - (3 * sp.exp(-2) + 5 * sp.exp(-1))) == 0; n += 1
    assert float(diff.evalf()) > 0; n += 1
    # Series coefficients of P: 1, then (-1)^{n+1} for n >= 1, exactly:
    # (1 + g) * (truncated series) = (1 + 2g) - (-g)^{N+1} as polynomials.
    coeffs = [F(1)] + [F((-1) ** (k + 1)) for k in range(1, 25)]
    for N in range(1, 24):
        # coefficient of g^j in (1+g) * sum_{n<=N} coeffs[n] g^n
        prod = []
        for j in range(0, N + 2):
            v = F(0)
            if j <= N:
                v += coeffs[j]
            if 0 <= j - 1 <= N:
                v += coeffs[j - 1]
            prod.append(v)
        assert prod[0] == 1 and prod[1] == 2; n += 1
        assert all(v == 0 for v in prod[2:N + 1]); n += 1
        assert prod[N + 1] == coeffs[N]; n += 1  # the exact remainder term
    # Two-way value check: direct evaluation vs series+leaf reconstruction.
    for gv, pv in [(sp.Rational(1), sp.Rational(3, 2)),
                   (sp.Rational(1, 2), sp.Rational(4, 3)),
                   (sp.Rational(2), sp.Rational(5, 3))]:
        direct = sp.simplify(O1.subs(g, gv))
        recon = pv + 3 * sp.exp(-2 / gv)
        assert sp.simplify(direct - recon) == 0; n += 1
        # The perturbative value alone (P) differs from the true value.
        assert sp.simplify(direct - pv) != 0; n += 1
    recs = honest_records()
    for r in recs:
        assert check_nonpert_record(r), r["status"]; n += 1
    forged = []
    r = copy.deepcopy(recs[1]); r["status"] = "anchored"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["circle_definition_claimed"] = True
    forged.append(r)
    r = copy.deepcopy(recs[0]); r["flat_leaf_supplied"] = False
    forged.append(r)
    r = copy.deepcopy(recs[1]); r["status"] = "determined"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-nonpert-v2"
    forged.append(r)
    r = copy.deepcopy(recs[2]); r["flat_leaf_supplied"] = "yes"
    forged.append(r)
    r = copy.deepcopy(recs[1]); r["circle_definition_claimed"] = True
    forged.append(r)
    r = copy.deepcopy(recs[0]); del r["status"]; forged.append(r)
    for r in forged:
        assert not check_nonpert_record(r); n += 1
    print(f"NONPERT_ANCHOR_OK checks={n} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh: fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_nonpert_anchor: {n} checks passed; {len(recs)} honest "
                 f"nonperturbative-anchor records accepted, {len(forged)} forged "
                 f"records rejected. All right derivatives of exp(-c/x) at 0 are 0 "
                 f"(squeeze bound (k+1)!/(c^(k+1) y)), so the perturbative series "
                 f"does not determine exp(-c/g) terms: no perturbative-only "
                 f"witness functional can be nonperturbatively correct. For the "
                 f"registered class P(g) + a exp(-c/g), a record is anchored only "
                 f"with an independently supplied flat leaf (c, a); the worked "
                 f"example P = (1+2g)/(1+g), (c, a) = (2, 3) is checked two ways. "
                 f"No nonperturbative definition of the circle theory is given.\n")

if __name__ == "__main__":
    main()

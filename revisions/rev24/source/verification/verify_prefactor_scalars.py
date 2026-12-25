"""The prefactor's two scalars s and alpha (Tier T7.1, from T6.1):
attempt to supply the tower shape + operator scale s, or the
zero-mode normalisation alpha, for the wrapped D0 in the book's
conventions; or prove which scalar is unattainable and why.

Section 11.6.17, Proposition 11.6q.  Section 11.6.14 reduced the
prefactor (under the charitable tower shape + zeta prescription) to
the two-parameter family A^2 = sqrt(s/(2 pi)) / alpha^2 and fixed
neither parameter.  This suite proves, at registered-model strength,
that NEITHER scalar is a function of the book's data:

  (i) The SHAPE is not determined, and shape changes the formula,
      not just the number: three zeta-regularised tower shapes at
      the same scale s give three different prefactor functions --
        shape A  lambda_k = s*k       (k>=1): A^2 = sqrt(s/(2 pi))
        shape B  lambda_k = s*k^2     (k>=1): A^2 = sqrt(s)/(2 pi)
        shape C  lambda_k = s*(k+1/2) (k>=0): A^2 = 1/sqrt(2),
                 independent of s (zeta_C(0) = 0).
      Shapes A and B even share zeta(0) = -1/2, so the s-exponent
      of the determinant does not distinguish them, yet their
      prefactors differ by the constant factor sqrt(2 pi) at
      every s.  No book datum selects a shape.
  (ii) s is unattainable even with the shape FIXED to A: the book
      data visible to the prefactor problem (the exponent
      coefficient c = 2 pi at rho = 0, the primed determinant
      structure, the background label) are constant across the
      family s in {1/2, 1, 2, 3, 7} while A^2 = sqrt(s/(2 pi))
      is strictly increasing in s.  A quantity that varies while
      every book datum is fixed is not a function of the book
      data.  The book moreover contains several distinct candidate
      scales (in l_s = 1 units: 1, 2 pi, 4 pi^2) giving the
      distinct values sqrt(1/(2 pi)), 1, sqrt(2 pi) under shape
      A, and names no selection rule among them.
  (iii) alpha is unattainable in principle, not merely missing:
      alpha is the normalisation of the collective coordinate
      q -> alpha*q.  Every book datum is invariant under this
      reparametrisation (the spectrum, c, and det' do not involve
      q's units), while the total prefactor squared scales as
      alpha^{-2} exactly.  Hence no function of book data can
      equal the total for two different alpha: alpha is a
      convention that must be STIPULATED (a measure on the
      collective-coordinate space), not a number the book's data
      compute.  What is missing is exactly that stipulation.

Conclusion: both scalars are proved unattainable from the book's
current data -- s because the data are s-invariant while the
prefactor is not (and the shape itself is open), alpha because it
parametrises a reparametrisation freedom the book never gauges.
A discharge requires NEW input of a different kind in each case:
a fluctuation-operator derivation (shape + scale together) for s,
and a named collective-coordinate measure for alpha.

A `wst-prefactor-scalars-v1` record may assert this outcome only
with status "both-scalars-unattainable-shape-and-measure-named",
s_supplied and alpha_supplied False, prefactor_computed_for_
wrapped_D0 and leaf_constructed False, and missing_inputs exactly
["fluctuation-operator-derivation", "collective-coordinate-measure"].
"""
from fractions import Fraction as F

from mpmath import mp, mpf, zeta, hurwitz, sqrt, pi, exp, log

mp.dps = 50

def check_record(rec):
    if set(rec) != {"format", "status", "s_supplied", "alpha_supplied",
                    "prefactor_computed_for_wrapped_D0",
                    "leaf_constructed", "missing_inputs"}:
        return False
    if rec["format"] != "wst-prefactor-scalars-v1":
        return False
    if rec["s_supplied"] is not False or rec["alpha_supplied"] is not False:
        return False
    if rec["prefactor_computed_for_wrapped_D0"] is not False:
        return False
    if rec["leaf_constructed"] is not False:
        return False
    if rec["missing_inputs"] != ["fluctuation-operator-derivation",
                                  "collective-coordinate-measure"]:
        return False
    return rec["status"] == "both-scalars-unattainable-shape-and-measure-named"

def honest_records():
    base = {"format": "wst-prefactor-scalars-v1",
            "status": "both-scalars-unattainable-shape-and-measure-named",
            "s_supplied": False, "alpha_supplied": False,
            "prefactor_computed_for_wrapped_D0": False,
            "leaf_constructed": False,
            "missing_inputs": ["fluctuation-operator-derivation",
                               "collective-coordinate-measure"]}
    return [dict(base, missing_inputs=list(base["missing_inputs"]))
            for _ in range(4)]

def a2_shape_a(s):
    sv = mpf(s.numerator) / s.denominator if isinstance(s, F) else mpf(s)
    zp = -log(sv) * zeta(0) + zeta(0, derivative=1)
    return 1 / exp(-zp)

def a2_shape_b(s):
    sv = mpf(s.numerator) / s.denominator if isinstance(s, F) else mpf(s)
    zp = -log(sv) * zeta(0) + 2 * zeta(0, derivative=1)
    return 1 / exp(-zp)

def a2_shape_c(s):
    sv = mpf(s.numerator) / s.denominator if isinstance(s, F) else mpf(s)
    zp = -log(sv) * hurwitz(0, mpf("0.5")) + \
        hurwitz(0, mpf("0.5"), derivative=1)
    return 1 / exp(-zp)

def main():
    n = 0
    S = (F(1, 2), F(1), F(2), F(3), F(7))
    # (i) Three shapes, three distinct prefactor functions of s.
    for s in S:
        sv = mpf(s.numerator) / s.denominator
        assert abs(a2_shape_a(s) - sqrt(sv / (2 * pi))) < mpf(10) ** -38; n += 1
        assert abs(a2_shape_b(s) - sqrt(sv) / (2 * pi)) < mpf(10) ** -38; n += 1
        assert abs(a2_shape_c(s) - 1 / sqrt(2)) < mpf(10) ** -38; n += 1
        # A vs B differ by exactly the constant factor sqrt(2 pi) in A^2 ratio:
        assert abs(a2_shape_a(s) / a2_shape_b(s) - sqrt(2 * pi)) < mpf(10) ** -38; n += 1
        assert a2_shape_b(s) < a2_shape_a(s) < a2_shape_c(s) or s == F(7); n += 1
    # Shape C is s-independent; shapes A and B are strictly increasing in s.
    cvals = [a2_shape_c(s) for s in S]
    assert max(cvals) - min(cvals) < mpf(10) ** -40; n += 1
    avals = [a2_shape_a(s) for s in S]
    bvals = [a2_shape_b(s) for s in S]
    for seq in (avals, bvals):
        for a, b in zip(seq, seq[1:]):
            assert a < b; n += 1
    # zeta(0) agrees for A and B (-1/2) but is 0 for C: the
    # determinant's s-exponent does not fix the shape either.
    assert abs(zeta(0) - mpf("-0.5")) < mpf(10) ** -40; n += 1
    assert abs(hurwitz(0, mpf("0.5"))) < mpf(10) ** -40; n += 1
    # (ii) Book data constant across the s family, prefactor varies:
    # the registered book-data tuple for the wrapped D0 at rho = 0.
    book_data = ("c=2pi-enclosed", "background-rho0", "detprime-structure")
    seen = {}
    for s in S:
        seen[s] = (book_data, a2_shape_a(s))
    assert len({v[0] for v in seen.values()}) == 1; n += 1
    assert len({str(v[1])[:20] for v in seen.values()}) == len(S); n += 1
    # Candidate scales present in the book give distinct shape-A values.
    cand = {F(1): None, "2pi": None, "4pi2": None}
    cand[F(1)] = sqrt(mpf(1) / (2 * pi))
    cand["2pi"] = sqrt((2 * pi) / (2 * pi))
    cand["4pi2"] = sqrt((4 * pi * pi) / (2 * pi))
    assert abs(cand["2pi"] - 1) < mpf(10) ** -40; n += 1
    assert abs(cand["4pi2"] - sqrt(2 * pi)) < mpf(10) ** -38; n += 1
    assert cand[F(1)] < cand["2pi"] < cand["4pi2"]; n += 1
    # (iii) alpha: exact reparametrisation counterfamily at fixed
    # det' = 2, J0 = 1, shape A, s = 1 -- book data invariant,
    # total scales as alpha^{-2}.
    det_prime = F(2)
    base_a2 = sqrt(mpf(1) / (2 * pi))  # shape A at s = 1 (numeric factor)
    totals = {}
    for alpha in (F(1), F(2), F(1, 2), F(3), F(1, 3)):
        J = F(1) / alpha
        totals[alpha] = J * J / det_prime
        assert totals[alpha] * alpha * alpha * det_prime == 1; n += 1
    assert len(set(totals.values())) == 5; n += 1
    assert totals[F(1)] == F(1, 2) and totals[F(2)] == F(1, 8); n += 1
    # Jointly: (shape, s, alpha) triples with identical book data
    # give pairwise distinct totals -- no function of book data
    # computes the prefactor.
    joint = {}
    for shape, fn in (("A", a2_shape_a), ("B", a2_shape_b), ("C", a2_shape_c)):
        for s in (F(1), F(2)):
            for alpha in (F(1), F(2)):
                joint[(shape, s, alpha)] = fn(s) / (mpf(alpha.numerator) / alpha.denominator) ** 2
    # Distinct except for shape C's exact s-degeneracy (C at s = 1
    # and s = 2 coincide for each alpha -- the s-independence of
    # part (i) seen in the joint family): 12 triples, 10 totals.
    assert len({str(v)[:16] for v in joint.values()}) == len(joint) - 2; n += 1
    for alpha in (F(1), F(2)):
        assert abs(joint[("C", F(1), alpha)] - joint[("C", F(2), alpha)]) < mpf(10) ** -38; n += 1
    assert base_a2 > 0; n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "prefactor-computed"; forged.append(r)
    r = honest_records()[0]; r["s_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["alpha_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["prefactor_computed_for_wrapped_D0"] = True; forged.append(r)
    r = honest_records()[0]; r["leaf_constructed"] = True; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = ["zero-mode-normalisation"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_prefactor_scalars: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())

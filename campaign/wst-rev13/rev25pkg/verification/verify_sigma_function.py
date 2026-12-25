"""Sigma as a function in a common basis (Tier T6.2, from T5.2):
attempt to define Sigma for the first massive level as a function in
a common basis, or sharpen what the definition requires.

Section 11.3.7, Proposition 11.3e.  Sections 11.3.5-11.3.6 showed no
finite moment list determines Re Sigma.  This suite registers the
definition attempt in the finite dispersion model and checks:

  (i) DEFINITION (finite model): Sigma_mu(z) = sum_i w_i/(z - x_i)
      is a genuine function of the distribution mu, not a list of
      scalars.  The map mu -> Sigma_mu is a bijection onto its
      image: the poles of Sigma_mu are exactly the support nodes
      with w_i != 0, and each weight is recovered as the residue
      w_j = lim_{z->x_j} (z - x_j) Sigma_mu(z) (checked exactly by
      rational-function algebra).  A witness record for Sigma in
      this model is therefore exactly (support, weights) -- the
      function and the distribution are the same datum.
  (ii) FINITE EVALUATIONS DO NOT DETERMINE THE FUNCTION either:
      the evaluation map at m points has rank m and nullity N - m
      on N nodes (Cauchy matrix, checked for N = 3..7).  Worked
      pair: v = (10/3, -4, 1, 0) on nodes (0,1,2,3) has
      Sigma_v(4) = Sigma_v(5) = 0 yet Sigma_v(6) = 1/180 != 0;
      mu = (100,100,100,100) and mu + v are both positive, agree
      as functions at z = 4 and z = 5, and differ at z = 6 by
      exactly 1/180.  "Sample Sigma at finitely many points" is
      closed as a strategy, parallel to the moment hierarchy.
  (iii) COMMON BASIS IS A REAL REQUIREMENT (matrix form): the
      matrix function M(z) = A/z + B/(z-2) with A = diag(1,2),
      B = [[0,b],[b,0]] has diagonal entries independent of b --
      the two channel scalar functions are identical for b = 1
      and b = 2 -- while its eigenvalues at z = 3 are
      1/2 +- sqrt(37)/6 (b = 1) versus 1/2 +- sqrt(145)/6
      (b = 2).  Channel-diagonal scalar functions, even as full
      functions, do not determine the joint matrix function;
      R4's common basis must fix the off-diagonal residues too.
  (iv) For the actual level the book supplies none of the record's
      components: no support, no weights/residues, no basis --
      inventory facts, recorded as such.

Conclusion recorded: Sigma IS definable as a function in the finite
model, and its witness record is exactly (support, weights, basis);
finite evaluations of the function do not determine it; and no
component of that record is supplied for the first massive level.

A `wst-sigma-function-v1` record may assert this outcome only with
status "function-defined-in-model-record-components-absent",
sigma_defined_as_function_in_finite_model True,
finite_evaluations_determine_function and
book_supplies_support_weights_basis and spectrum_rate_computed
all False, and missing_record_components exactly
["support", "weights-residues", "common-basis"].
"""
from fractions import Fraction as F

import sympy as sp

def check_record(rec):
    if set(rec) != {"format", "status",
                    "sigma_defined_as_function_in_finite_model",
                    "finite_evaluations_determine_function",
                    "book_supplies_support_weights_basis",
                    "spectrum_rate_computed",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-function-v1":
        return False
    if rec["sigma_defined_as_function_in_finite_model"] is not True:
        return False
    if rec["finite_evaluations_determine_function"] is not False:
        return False
    if rec["book_supplies_support_weights_basis"] is not False:
        return False
    if rec["spectrum_rate_computed"] is not False:
        return False
    if rec["missing_record_components"] != ["support",
                                             "weights-residues",
                                             "common-basis"]:
        return False
    return rec["status"] == \
        "function-defined-in-model-record-components-absent"

def honest_records():
    base = {"format": "wst-sigma-function-v1",
            "status": "function-defined-in-model-record-components-absent",
            "sigma_defined_as_function_in_finite_model": True,
            "finite_evaluations_determine_function": False,
            "book_supplies_support_weights_basis": False,
            "spectrum_rate_computed": False,
            "missing_record_components": ["support", "weights-residues",
                                          "common-basis"]}
    return [dict(base,
                 missing_record_components=list(
                     base["missing_record_components"]))
            for _ in range(4)]

def sigma(w, x, z):
    return sum(wi / (z - xi) for wi, xi in zip(w, x))

def main():
    n = 0
    z = sp.symbols("z")
    # (i) Residue recovery / bijection on test distributions.
    tests = [([F(1, 2), F(0), F(1, 2), F(0)], [0, 1, 2, 3]),
             ([F(1), F(2), F(3)], [0, 2, 5]),
             ([F(5, 12), F(1, 4), F(1, 4), F(1, 12)], [0, 1, 2, 3]),
             ([F(7), F(0), F(0), F(1, 3), F(2)], [-2, 0, 1, 3, 4])]
    for w, x in tests:
        expr = sum(sp.Rational(wi.numerator, wi.denominator) / (z - xi)
                   for wi, xi in zip(w, x))
        for j, xj in enumerate(x):
            res = sp.limit((z - xj) * expr, z, xj)
            assert res == sp.Rational(w[j].numerator, w[j].denominator)
            n += 1
        # Sigma values at off-support points match the exact formula.
        for zz in (F(11), F(-7, 2)):
            val = sp.Rational(sigma(w, x, zz).numerator,
                              sigma(w, x, zz).denominator)
            assert expr.subs(z, sp.Rational(zz.numerator,
                                            zz.denominator)) == val
            n += 1
    # Distinct distributions give distinct functions (values differ
    # somewhere): the (11.3c) pair differs at z = 4 by 1/48.
    x4 = [0, 1, 2, 3]
    mu1 = [F(1, 2), F(0), F(1, 2), F(0)]
    mu2 = [F(5, 12), F(1, 4), F(1, 4), F(1, 12)]
    assert sigma(mu2, x4, F(4)) - sigma(mu1, x4, F(4)) == F(1, 48); n += 1
    # (ii) Evaluation rank / nullity, and the worked pair.
    for N in range(3, 8):
        xx = list(range(N))
        for m in range(1, N):
            zz = list(range(N, N + m))
            C = sp.Matrix([[sp.Rational(1, zv - xi) for xi in xx]
                           for zv in zz])
            assert C.rank() == m; n += 1
            assert len(C.nullspace()) == N - m; n += 1
    v = [F(10, 3), F(-4), F(1), F(0)]
    assert sigma(v, x4, F(4)) == 0; n += 1
    assert sigma(v, x4, F(5)) == 0; n += 1
    assert sigma(v, x4, F(6)) == F(1, 180); n += 1
    assert sigma(v, x4, F(7)) == F(1, 105); n += 1
    mu = [F(100)] * 4
    mup = [a + b for a, b in zip(mu, v)]
    assert all(t > 0 for t in mup); n += 1
    assert sigma(mup, x4, F(4)) == sigma(mu, x4, F(4)); n += 1
    assert sigma(mup, x4, F(5)) == sigma(mu, x4, F(5)); n += 1
    assert sigma(mup, x4, F(6)) - sigma(mu, x4, F(6)) == F(1, 180); n += 1
    # (iii) Matrix form: diagonal functions identical, eigenvalues not.
    def M(b, zz):
        A = sp.Matrix([[1, 0], [0, 2]])
        B = sp.Matrix([[0, b], [b, 0]])
        return A / zz + B / (zz - 2)
    for zz in (3, 4, 5):
        m1, m2 = M(1, zz), M(2, zz)
        assert m1[0, 0] == m2[0, 0] and m1[1, 1] == m2[1, 1]; n += 1
        assert m1[0, 1] != m2[0, 1]; n += 1
        assert set(m1.eigenvals()) != set(m2.eigenvals()); n += 1
    ev1 = sorted(sp.nsimplify(e) for e in M(1, 3).eigenvals())
    assert set(M(1, 3).eigenvals()) == {
        sp.Rational(1, 2) - sp.sqrt(37) / 6,
        sp.Rational(1, 2) + sp.sqrt(37) / 6}; n += 1
    assert set(M(2, 3).eigenvals()) == {
        sp.Rational(1, 2) - sp.sqrt(145) / 6,
        sp.Rational(1, 2) + sp.sqrt(145) / 6}; n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "spectrum-rate-computed"; forged.append(r)
    r = honest_records()[0]; r["spectrum_rate_computed"] = True; forged.append(r)
    r = honest_records()[0]; r["finite_evaluations_determine_function"] = True; forged.append(r)
    r = honest_records()[0]; r["book_supplies_support_weights_basis"] = True; forged.append(r)
    r = honest_records()[0]; r["sigma_defined_as_function_in_finite_model"] = False; forged.append(r)
    r = honest_records()[0]; r["missing_record_components"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["support", "weights-residues"]; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["common-basis", "support",
                                       "weights-residues"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_sigma_function: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())

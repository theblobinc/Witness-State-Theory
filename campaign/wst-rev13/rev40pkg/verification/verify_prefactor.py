"""The instanton prefactor for the wrapped D0 at rho = 0 (Tier T5.1,
from T4.1): attempt the one-loop determinant / prefactor computation
that Section 11.6.8 left as the sole remaining datum of the flat leaf,
or prove it is not computable in the book's current apparatus and name
the missing inputs exactly.

Section 11.6.11, Proposition 11.6k.  The prefactor a of the wrapped-D0
flat term a * exp(-c/z) at rho = 0 (c = 2 pi enclosed, Section 11.6.8)
is, by the standard saddle anatomy the book itself states in Chapter 1,
a one-loop fluctuation determinant around the instanton (times a
collective-coordinate Jacobian when the fluctuation operator has zero
modes).  This suite registers the finite determinant model -- a finite
positive spectrum (lambda_1, ..., lambda_N), prefactor squared
A^2 = 1 / prod lambda_k -- and checks:

  (i) Computability substep CLOSED in the finite model: when the full
      finite spectrum is supplied, A^2 is an exact rational; uniform
      scaling lambda -> t*lambda sends A^2 -> t^{-N} A^2 exactly.
  (ii) Moment data do NOT determine the prefactor: the spectra
      (1,1,4,4) and (1,2,2,5) have the same mode count (4), the same
      trace (10) and the same second spectral moment (34), yet their
      products are 16 and 20, so A^2 = 1/16 vs 1/20, differing by
      exactly 1/80.  No scalar of moment type the book computes for
      the wrapped D0 (it computes none for its fluctuation operator)
      can fix a.
  (iii) Zero modes are a separate datum: a spectrum containing 0 has
      determinant 0, so the naive prefactor is undefined; the primed
      determinant det' (zero mode omitted) of (0,1,2) is 2, but the
      total prefactor squared J^2 / det' still varies with the
      collective-coordinate Jacobian J (J = 1 vs 2 gives 1/2 vs 2) at
      fixed spectrum -- det' alone does not determine a.
  (iv) Truncation is not a prescription: for the model tower
      lambda_k = k, the truncated prefactor squared is 1/N! for
      N = 1..12, strictly decreasing with ratio 1/(N+1) -- no finite
      truncation is the infinite determinant, and the book names no
      regularisation prescription (zeta or otherwise) for the wrapped
      D0's fluctuation operator, no spectrum for it, and no Jacobian.

Conclusion recorded: the prefactor is NOT computable in the book's
current apparatus.  The missing inputs are named exactly:
(P1) the fluctuation spectrum (equivalently the fluctuation operator)
around the wrapped D0 at rho = 0 in the book's conventions;
(P2) the zero-mode / collective-coordinate treatment, including its
Jacobian; (P3) a regularisation prescription for the infinite
determinant, matched to the book's conventions.  No flat leaf is
constructed and no prefactor value is claimed.

A `wst-prefactor-v1` record may assert this outcome only with status
"prefactor-not-computable-in-current-apparatus",
finite_model_computable True, prefactor_computed_for_wrapped_D0 and
leaf_constructed False, and missing_inputs exactly
["fluctuation-spectrum", "zero-mode-jacobian",
"regularisation-prescription"].
"""
from fractions import Fraction as F
import math

def check_prefactor_record(rec):
    if set(rec) != {"format", "status", "finite_model_computable",
                    "prefactor_computed_for_wrapped_D0",
                    "leaf_constructed", "missing_inputs"}:
        return False
    if rec["format"] != "wst-prefactor-v1":
        return False
    if rec["finite_model_computable"] is not True:
        return False
    # Established facts: no spectrum, Jacobian or prescription for the
    # wrapped D0 is computed or named in the book, so no prefactor and
    # no leaf.
    if rec["prefactor_computed_for_wrapped_D0"] is not False:
        return False
    if rec["leaf_constructed"] is not False:
        return False
    if rec["missing_inputs"] != ["fluctuation-spectrum",
                                  "zero-mode-jacobian",
                                  "regularisation-prescription"]:
        return False
    return rec["status"] == "prefactor-not-computable-in-current-apparatus"

def honest_records():
    base = {"format": "wst-prefactor-v1",
            "status": "prefactor-not-computable-in-current-apparatus",
            "finite_model_computable": True,
            "prefactor_computed_for_wrapped_D0": False,
            "leaf_constructed": False,
            "missing_inputs": ["fluctuation-spectrum",
                               "zero-mode-jacobian",
                               "regularisation-prescription"]}
    return [dict(base, missing_inputs=list(base["missing_inputs"]))
            for _ in range(4)]

def prod(spectrum):
    p = F(1)
    for lam in spectrum:
        p *= lam
    return p

def prefactor_sq(spectrum):
    """A^2 = 1 / prod lambda_k for a finite positive spectrum."""
    assert all(lam > 0 for lam in spectrum)
    return F(1) / prod(spectrum)

def main():
    n = 0
    # (i) Finite-model computability and scaling.
    for spec in [(F(1), F(2), F(3)), (F(1), F(1), F(4), F(4)),
                 (F(2), F(1, 2), F(5)), (F(3),)]:
        a2 = prefactor_sq(spec)
        assert a2 * prod(spec) == 1; n += 1
        for t in (F(2), F(1, 3), F(5, 2)):
            scaled = tuple(t * lam for lam in spec)
            assert prefactor_sq(scaled) == a2 / t ** len(spec); n += 1
    assert prefactor_sq((F(1), F(2), F(3))) == F(1, 6); n += 1
    # (ii) Moment-matched counterpair: same count, trace and second
    # moment; different determinant, hence different prefactor.
    s1 = (F(1), F(1), F(4), F(4))
    s2 = (F(1), F(2), F(2), F(5))
    for mom in (1, 2):
        assert sum(lam ** mom for lam in s1) == \
            sum(lam ** mom for lam in s2); n += 1
    assert len(s1) == len(s2) == 4; n += 1
    assert sum(s1) == 10 and sum(x * x for x in s1) == 34; n += 1
    assert prod(s1) == 16 and prod(s2) == 20; n += 1
    assert prefactor_sq(s1) == F(1, 16); n += 1
    assert prefactor_sq(s2) == F(1, 20); n += 1
    assert prefactor_sq(s1) - prefactor_sq(s2) == F(1, 80); n += 1
    # The third moments DO differ (130 vs 142): the counterpair is a
    # statement about the first two moments, recorded exactly.
    assert sum(lam ** 3 for lam in s1) == 130; n += 1
    assert sum(lam ** 3 for lam in s2) == 142; n += 1
    # On a grid: the product is never a function of (count, trace,
    # second moment) alone -- the counterpair is the witness, and
    # varying one eigenvalue at fixed trace changes the product.
    base = [F(1), F(2), F(3), F(4)]
    for delta in (F(1, 2), F(-1, 2), F(1, 4)):
        moved = [base[0] + delta, base[1] - delta, base[2], base[3]]
        assert sum(moved) == sum(base); n += 1
        assert prod(moved) != prod(base); n += 1
    # (iii) Zero mode: naive determinant vanishes; det' and the
    # Jacobian are independent data.
    zspec = (F(0), F(1), F(2))
    assert prod(zspec) == 0; n += 1
    det_prime = prod(tuple(lam for lam in zspec if lam != 0))
    assert det_prime == 2; n += 1
    totals = {}
    for J in (F(1), F(2), F(1, 2), F(3)):
        totals[J] = J * J / det_prime
        assert totals[J] * det_prime == J * J; n += 1
    assert totals[F(1)] == F(1, 2) and totals[F(2)] == 2; n += 1
    assert len(set(totals.values())) == 4; n += 1
    # (iv) Truncation of the tower lambda_k = k: A_N^2 = 1/N!,
    # strictly decreasing, ratio 1/(N+1); no truncation is stable.
    prev = None
    for N in range(1, 13):
        a2 = prefactor_sq(tuple(F(k) for k in range(1, N + 1)))
        assert a2 == F(1, math.factorial(N)); n += 1
        if prev is not None:
            assert a2 < prev; n += 1
            assert a2 / prev == F(1, N); n += 1
        prev = a2
    # Records.
    for rec in honest_records():
        assert check_prefactor_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "prefactor-computed"; forged.append(r)
    r = honest_records()[0]; r["prefactor_computed_for_wrapped_D0"] = True; forged.append(r)
    r = honest_records()[0]; r["leaf_constructed"] = True; forged.append(r)
    r = honest_records()[0]; r["finite_model_computable"] = False; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = ["fluctuation-spectrum"]; forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = ["regularisation-prescription",
                            "zero-mode-jacobian",
                            "fluctuation-spectrum"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_prefactor_record(rec); n += 1
    print(f"verify_prefactor: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())

"""The prefactor's missing inputs P1-P3, second pass (Tier T6.1, from
T5.1): attempt to supply P1 (fluctuation spectrum), P2 (zero-mode
Jacobian) or P3 (regularisation prescription) for the wrapped D0 at
rho = 0 in the book's conventions, or sharpen which input is
unattainable and why.

Section 11.6.14, Proposition 11.6n.  Section 11.6.11 named three
missing inputs.  This suite registers the tower model lambda_k = s*k
(the simplest spectrum shape with the factorial truncations of
Section 11.6.11(iv)) and checks:

  (i) P3 supplied CONDITIONALLY for the tower: zeta regularisation is
      a complete prescription for the tower -- zeta_A(t) = zeta_R(t)
      at s = 1, det_zeta = exp(-zeta_R'(0)) = sqrt(2 pi), so
      A_zeta^2 = 1/sqrt(2 pi) = 0.3989422804...  This differs from
      every truncation 1/N! and from their limit 0: the prescription
      changes the answer, so adopting it is a choice the book does
      not make for the wrapped D0.
  (ii) P1 reduced but NOT supplied: under the tower shape and the
      zeta prescription, scaling lambda_k -> s*lambda_k gives
      det_zeta(sA) = sqrt(2 pi) * s^{-1/2} (since zeta_A(0) = -1/2),
      hence A^2 = sqrt(s / (2 pi)).  The whole spectrum thereby
      reduces to ONE scalar s -- but the book supplies no s for the
      wrapped D0's fluctuation operator: its tension formula supplies
      the exponent coefficient c = 2 pi, and varying s at fixed c
      varies A^2, so the exponent datum is not the operator scale.
      The tower shape itself is also unverified for the D0.
  (iii) P2 reduced but NOT supplied: at fixed primed determinant
      det' = 2 (Section 11.6.11(iii)), rescaling the collective
      coordinate q -> alpha*q sends J -> J/alpha and the total
      prefactor squared J^2/det' -> alpha^{-2} J^2/det' exactly.
      A Jacobian is therefore a number only relative to a zero-mode
      normalisation; the book names none for the wrapped D0.
  (iv) Jointly: even granting the tower shape AND the zeta
      prescription (the strongest charitable assumptions), the
      prefactor squared is the two-parameter family
      sqrt(s/(2 pi)) / alpha^2, and the book fixes neither parameter.

Conclusion recorded: P3 is suppliable as a named convention (zeta) but
is not the book's; P1 sharpens to (tower shape, operator scale s);
P2 sharpens to a zero-mode normalisation alpha.  No prefactor for
the wrapped D0 is computed and no flat leaf is constructed.

A `wst-prefactor-inputs-v1` record may assert this outcome only with
status "inputs-sharpened-p3-conditional-two-scalars-remain",
p3_supplied_conditionally True, prefactor_computed_for_wrapped_D0
and leaf_constructed False, and missing_inputs exactly
["tower-shape-and-operator-scale", "zero-mode-normalisation"].
"""
from fractions import Fraction as F
import math

from mpmath import mp, mpf, zeta, sqrt, pi, exp, log

mp.dps = 50

def check_record(rec):
    if set(rec) != {"format", "status", "p3_supplied_conditionally",
                    "prefactor_computed_for_wrapped_D0",
                    "leaf_constructed", "missing_inputs"}:
        return False
    if rec["format"] != "wst-prefactor-inputs-v1":
        return False
    if rec["p3_supplied_conditionally"] is not True:
        return False
    if rec["prefactor_computed_for_wrapped_D0"] is not False:
        return False
    if rec["leaf_constructed"] is not False:
        return False
    if rec["missing_inputs"] != ["tower-shape-and-operator-scale",
                                  "zero-mode-normalisation"]:
        return False
    return rec["status"] == \
        "inputs-sharpened-p3-conditional-two-scalars-remain"

def honest_records():
    base = {"format": "wst-prefactor-inputs-v1",
            "status": "inputs-sharpened-p3-conditional-two-scalars-remain",
            "p3_supplied_conditionally": True,
            "prefactor_computed_for_wrapped_D0": False,
            "leaf_constructed": False,
            "missing_inputs": ["tower-shape-and-operator-scale",
                               "zero-mode-normalisation"]}
    return [dict(base, missing_inputs=list(base["missing_inputs"]))
            for _ in range(4)]

def zeta_det(s):
    """det_zeta of the tower lambda_k = s*k via
    zeta_{sA}(t) = s^{-t} zeta_R(t), differentiated at t = 0."""
    zp0 = zeta(0, derivative=1)
    d = -log(mpf(s)) * zeta(0) + zp0
    return exp(-d)

def main():
    n = 0
    # (i) Zeta prescription for the tower at s = 1.
    det1 = zeta_det(1)
    assert abs(det1 - sqrt(2 * pi)) < mpf(10) ** -40; n += 1
    a2_zeta = 1 / det1
    assert abs(a2_zeta - 1 / sqrt(2 * pi)) < mpf(10) ** -40; n += 1
    assert mpf("0.3989") < a2_zeta < mpf("0.3990"); n += 1
    # Distinct from every truncation 1/N! (N = 1..12) and from 0.
    for N in range(1, 13):
        trunc = F(1, math.factorial(N))
        assert abs(a2_zeta - mpf(trunc.numerator) / trunc.denominator) \
            > mpf("0.01"); n += 1
    assert a2_zeta > mpf("0.39"); n += 1
    # (ii) Scaling law: A^2 = sqrt(s / (2 pi)) for rational s > 0.
    for s in (F(1, 2), F(1), F(2), F(3), F(5, 2), F(7)):
        det_s = zeta_det(mpf(s.numerator) / s.denominator)
        expect = sqrt(2 * pi) * (mpf(s.numerator) / s.denominator) \
            ** mpf("-0.5")
        assert abs(det_s - expect) < mpf(10) ** -38; n += 1
        a2 = 1 / det_s
        expect_a2 = sqrt((mpf(s.numerator) / s.denominator) / (2 * pi))
        assert abs(a2 - expect_a2) < mpf(10) ** -38; n += 1
    # Distinct scales give distinct prefactors at fixed c = 2 pi:
    vals = [1 / zeta_det(mpf(k)) for k in (1, 2, 3, 4)]
    assert len(set(str(v)[:20] for v in vals)) == 4; n += 1
    for a, b in zip(vals, vals[1:]):
        assert a < b; n += 1
    # (iii) Jacobian rescaling at fixed det' = 2, J0 = 1: exact.
    det_prime = F(2)
    totals = {}
    for alpha in (F(1), F(2), F(1, 2), F(3), F(1, 3)):
        J = F(1) / alpha
        totals[alpha] = J * J / det_prime
        assert totals[alpha] * alpha * alpha * det_prime == 1; n += 1
    assert totals[F(1)] == F(1, 2); n += 1
    assert totals[F(2)] == F(1, 8); n += 1
    assert totals[F(1, 2)] == 2; n += 1
    assert len(set(totals.values())) == 5; n += 1
    # (iv) Joint two-parameter family sqrt(s/(2 pi)) / alpha^2:
    # distinct (s, alpha) pairs give distinct totals on the grid,
    # and each parameter moves the total at fixed other parameter.
    grid = {}
    for s in (1, 2, 3):
        for alpha in (F(1), F(2), F(1, 2)):
            grid[(s, alpha)] = sqrt(mpf(s) / (2 * pi)) / \
                (mpf(alpha.numerator) / alpha.denominator) ** 2
    assert len(set(str(v)[:18] for v in grid.values())) == 9; n += 1
    for alpha in (F(1), F(2)):
        assert grid[(1, alpha)] < grid[(2, alpha)] < grid[(3, alpha)]
        n += 1
    for s in (1, 2, 3):
        assert grid[(s, F(2))] < grid[(s, F(1))] < grid[(s, F(1, 2))]
        n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "prefactor-computed"; forged.append(r)
    r = honest_records()[0]; r["prefactor_computed_for_wrapped_D0"] = True; forged.append(r)
    r = honest_records()[0]; r["leaf_constructed"] = True; forged.append(r)
    r = honest_records()[0]; r["p3_supplied_conditionally"] = False; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = ["zero-mode-normalisation",
                            "tower-shape-and-operator-scale"]; forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = ["fluctuation-spectrum"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_prefactor_inputs: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())

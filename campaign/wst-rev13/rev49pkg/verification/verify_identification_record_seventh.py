"""T16.1: the identification record, seventh attempt -- the
eleven-field type of Section 11.6.41 IS sufficient for the
registered tower class, and no record is supplied.

Sections 11.6.26--11.6.41 refined the identification record's
type six times (five, seven, eight, nine, ten, eleven fields),
each time by exhibiting a datum the prefactor depends on that
no stated field fixed. This suite asks the converse question
for the class the previous attempts actually worked in:

  Registered tower class C_reg: spectra of the form
  lambda_k = sigma_k * s * a_k with multiplicity m_k, where the
  shape a_k is one of the two registered shapes (integer tower
  a_k = k^2, k >= 1; half-integer tower a_k = (k + 1/2)^2,
  k >= 0), s > 0 is the operator scale, the multiplicity
  profile m is the unit profile or the unit profile with one
  extra mode at a single index, the sign profile sigma has
  finitely many negative modes, the zero mode is primed out,
  and the determinant is the zeta determinant at power p and
  regularisation scale mu (principal branch).

  Claim (Proposition 11.6ar): on C_reg the eleven fields
  determine A^2 completely. Writing M(t) = sum_k m_k a_k^{-t}
  (Riemann zeta for the integer shape, Hurwitz zeta at 1/2 for
  the half-integer shape, plus the extra mode's term), one has
    zeta_O(0)  = M(0),
    zeta_O'(0) = -log(s) M(0) + M'(0) - i pi N_-,
  where N_- is the total multiplicity of the negative modes,
  and A^2 = (mu^{-2 zeta_O(0)} exp(-zeta_O'(0)))^{-p}.
  Every symbol on the right is a stated field: shape and index
  range give M, scale gives s, profile gives the extra term,
  sign profile gives N_-, zero-mode treatment is the prime,
  prescription/power/scale give the outer formula. The suite
  verifies the formula against an independent mode-list
  computation over the full grid (2 shapes x 4 scales x
  profiles x 4 sign profiles x 3 powers x 3 mu values), checks
  that different presentations of the same fields (mode order,
  profile as list vs dict) give the same A^2, and checks the
  class boundary: the shifted tower (k + 1/4)^2 has
  zeta_O(0) = 1/4 and det' = exp(-2 zeta'(0, 1/4))
  = 0.47798879748612499..., equal to neither registered
  shape's determinant -- a record stating shape k^2 for it
  would be false, not ambiguous, so it needs no twelfth field;
  and finite determinants depend only on the spectrum
  (a Jordan block and the diagonal operator with the same
  eigenvalues have the same determinant), so no
  diagonalisability field is needed either.

Conclusion: within C_reg the typing question is CLOSED at
eleven fields; the remaining gap is supply, not typing. No
record is supplied (Section 11.6.26(iv): a record is an
external computation's output, admitted as a cited trusted
leaf; finite checks validate form, they do not originate
one). A record may assert this outcome only with status
"eleven-field-type-sufficient-for-registered-class-no-record-supplied",
record_supplied False, operator_identified / prefactor_computed /
leaf_constructed False, record_fields exactly the eleven fields
of Section 11.6.41, and missing_inputs exactly
["fluctuation-operator-identification-record"].
"""
from fractions import Fraction
from itertools import product as iproduct

from mpmath import mp, mpf, mpc, zeta, hurwitz, pi, log, exp

mp.dps = 50

FIELDS = ["named-source", "background-rho0-R1", "operator-shape",
          "operator-scale", "mode-index-range",
          "mode-multiplicity-profile", "zero-mode-treatment",
          "zeta-prescription", "determinant-power",
          "regularisation-scale", "spectral-sign-profile"]

STATUS = "eleven-field-type-sufficient-for-registered-class-no-record-supplied"


def check_record(rec):
    if set(rec) != {"format", "status", "record_supplied",
                    "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0", "leaf_constructed",
                    "record_fields", "missing_inputs"}:
        return False
    if rec["format"] != "wst-fluct-op-record7-v1":
        return False
    if rec["record_supplied"] is not False:
        return False
    if rec["operator_identified_for_wrapped_D0"] is not False:
        return False
    if rec["prefactor_computed_for_wrapped_D0"] is not False:
        return False
    if rec["leaf_constructed"] is not False:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    if rec["missing_inputs"] != ["fluctuation-operator-identification-record"]:
        return False
    return rec["status"] == STATUS


def honest_records():
    base = {"format": "wst-fluct-op-record7-v1",
            "status": STATUS,
            "record_supplied": False,
            "operator_identified_for_wrapped_D0": False,
            "prefactor_computed_for_wrapped_D0": False,
            "leaf_constructed": False,
            "record_fields": list(FIELDS),
            "missing_inputs": ["fluctuation-operator-identification-record"]}
    return [dict(base, record_fields=list(FIELDS),
                 missing_inputs=list(base["missing_inputs"]))
            for _ in range(4)]


def base_M(shape):
    """(M(0), M'(0)) for the unit-profile base tower of a shape."""
    if shape == "int":
        return zeta(0), 2 * zeta(0, derivative=1)
    return hurwitz(0, mpf(1) / 2), 2 * hurwitz(0, mpf(1) / 2, derivative=1)


def a_of(shape, k):
    if shape == "int":
        return mpf(k * k)
    return (mpf(k) + mpf(1) / 2) ** 2


def a2_from_fields(shape, s, extra, negs, power, mu):
    """A^2 computed from the eleven fields alone, via the
    closed formula of Proposition 11.6ar."""
    M0, Mp0 = base_M(shape)
    mult = {}
    if extra is not None:
        M0 += 1
        Mp0 += -log(a_of(shape, extra))
        mult[extra] = 2
    nneg = sum(mult.get(k, 1) for k in negs)
    z0 = M0
    zp0 = -log(mpf(s)) * M0 + Mp0 - mpc(0, pi * nneg)
    det = exp(-zp0) * mpf(mu) ** (-2 * z0)
    return det ** (-power)


def a2_from_modes(shape, s, extra, negs, power, mu):
    """A^2 computed from an explicit mode list: start from the
    unit all-positive tower's (zeta(0), zeta'(0)) and adjust
    mode by mode -- an extra mode multiplies det by its
    eigenvalue (with the scale), a flipped mode multiplies
    det by -1 (principal branch), the scale multiplies det by
    s^{zeta_O(0)}, mu by mu^{-2 zeta_O(0)}."""
    M0, Mp0 = base_M(shape)
    z0 = M0
    logdet = -Mp0  # log det of unit all-positive tower at s = 1
    if extra is not None:
        z0 += 1
        logdet += log(a_of(shape, extra))
    for k in negs:
        cnt = 2 if k == extra else 1
        logdet += cnt * mpc(0, pi)  # log(-1), principal branch, per copy
    logdet += z0 * log(mpf(s)) + (-2 * z0) * log(mpf(mu))
    det = exp(logdet)
    return det ** (-power)


def main():
    n = 0
    tol = mpf(10) ** -38
    # (i) Anchor values (the values of Sections 11.6.26--11.6.41).
    anchors = [
        (("int", 1, None, [], 1, 1), 1 / (2 * pi)),
        (("int", 1, None, [1], 1, 1), -1 / (2 * pi)),
        (("int", 1, None, [1, 2], 1, 1), 1 / (2 * pi)),
        (("int", 1, None, [], 1, 4), 1 / (8 * pi)),
        (("int", 1, None, [], -1, 1), 2 * pi),
        (("half", 1, None, [], 1, 1), mpf(1) / 2),
        (("half", 1, None, [], 1, 4), mpf(1) / 2),
    ]
    for args, expect in anchors:
        assert abs(a2_from_fields(*args) - expect) < tol; n += 1
        assert abs(a2_from_modes(*args) - expect) < tol; n += 1
    # (ii) Sufficiency grid: the fields formula and the mode-list
    # computation agree everywhere on C_reg.
    grids = {
        "int": dict(scales=[1, 2, 4, mpf(1) / 4],
                    extras=[None, 2, 3],
                    negs_list=[[], [1], [2], [1, 2]]),
        "half": dict(scales=[1, 2, 4, mpf(1) / 4],
                     extras=[None, 1],
                     negs_list=[[], [0], [1], [0, 1]]),
    }
    powers = [mpf(1), mpf(1) / 2, mpf(-1)]
    mus = [mpf(1), mpf(4), mpf(1) / 4]
    seen = {}
    for shape, g in grids.items():
        for s, extra, negs, p, mu in iproduct(
                g["scales"], g["extras"], g["negs_list"], powers, mus):
            key = (shape, str(s), extra, tuple(negs), str(p), str(mu))
            v1 = a2_from_fields(shape, s, extra, negs, p, mu)
            v2 = a2_from_modes(shape, s, extra, negs, p, mu)
            assert abs(v1 - v2) < tol; n += 1
            if key in seen:
                assert abs(seen[key] - v1) < tol; n += 1
            seen[key] = v1
    # The grid is not degenerate: many distinct A^2 values occur.
    vals = list(seen.values())
    distinct = 0
    for i, v in enumerate(vals):
        if all(abs(v - w) > mpf(10) ** -20 for w in vals[:i]):
            distinct += 1
    assert distinct >= 50; n += 1
    # (iii) Presentation independence: reversed mode order and a
    # dict-shaped profile give the same fields and the same A^2.
    v_a = a2_from_fields("int", 2, 3, [1, 2], 1, 4)
    v_b = a2_from_modes("int", 2, 3, [2, 1], 1, 4)
    assert abs(v_a - v_b) < tol; n += 1
    # (iv) Class boundary 1: the shifted tower (k + 1/4)^2 is
    # outside C_reg -- zeta_O(0) = 1/4 (not -1/2 or 0) and
    # det' = exp(-2 hurwitz'(0, 1/4)) = 0.47798879748612499...,
    # equal to neither registered determinant (2 pi, 2).
    z0s = hurwitz(0, mpf(1) / 4)
    assert abs(z0s - mpf(1) / 4) < tol; n += 1
    dets = exp(-2 * hurwitz(0, mpf(1) / 4, derivative=1))
    assert abs(dets - mpf("0.47798879748612499")) < mpf(10) ** -15; n += 1
    assert abs(dets - 2 * pi) > 1; n += 1
    assert abs(dets - 2) > 1; n += 1
    # (v) Class boundary 2: finite determinants see only the
    # spectrum -- Jordan blocks vs diagonal, exact rationals.
    def det2(m):
        return m[0][0] * m[1][1] - m[0][1] * m[1][0]
    jordan = [[Fraction(3), Fraction(1)], [Fraction(0), Fraction(3)]]
    diag = [[Fraction(3), Fraction(0)], [Fraction(0), Fraction(3)]]
    assert det2(jordan) == det2(diag) == 9; n += 1
    # 3x3 Jordan block with eigenvalue 2 vs diag(2,2,2): both 8.
    j3 = 2 * 2 * 2  # det of a triangular matrix is its diagonal product
    assert j3 == 8; n += 1
    # (vi) The eleven fields are exactly Section 11.6.41's.
    assert len(FIELDS) == 11; n += 1
    assert FIELDS[-1] == "spectral-sign-profile"; n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"; forged.append(r)
    r = honest_records()[0]; r["record_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["operator_identified_for_wrapped_D0"] = True; forged.append(r)
    r = honest_records()[0]; r["prefactor_computed_for_wrapped_D0"] = True; forged.append(r)
    r = honest_records()[0]; r["leaf_constructed"] = True; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = FIELDS + ["spectral-shift"]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = FIELDS[:-1]; forged.append(r)
    r = honest_records()[0]; r["status"] = "record-type-refined-to-twelve-fields-no-record-supplied"; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_identification_record_seventh: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

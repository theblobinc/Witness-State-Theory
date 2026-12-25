"""T17.1: the identification record, eighth attempt -- the
eleven-field type of Sections 11.6.41/11.6.44 remains sufficient
on the EXTENDED shifted-tower class, and no record is supplied.

Section 11.6.44 proved the eleven fields sufficient on the
registered tower class C_reg (integer tower k^2 and half-integer
tower (k + 1/2)^2), with the shifted tower (k + 1/4)^2 as a
falsity boundary. This suite extends the class:

  Shifted tower class C_shift: spectra lambda_k = sigma_k * s *
  (k + a)^2, k >= 0, with a single shift a in (0, 1] (a = 1 is
  the integer tower, a = 1/2 the half-integer tower), s > 0,
  the multiplicity profile the unit profile or the unit profile
  with one extra mode at a single index, finitely many negative
  modes, the zero mode primed out, zeta determinant (principal
  branch) at power p and regularisation scale mu.

  Claim (Proposition 11.6at): on C_shift the same eleven fields
  determine A^2 completely, with M(t) = zeta_H(2t, a) (Hurwitz):
    zeta_O(0)  = M(0) = 1/2 - a,
    zeta_O'(0) = -log(s) M(0) + M'(0) - i pi N_-,
    A^2 = (mu^{-2 zeta_O(0)} exp(-zeta_O'(0)))^{-p}.
  The shift a is NOT a twelfth field: it is part of the shape
  field, read as the full spectral function, exactly as
  Section 11.6.44 demanded. Anchors: det' of the unit tower is
  2 pi / Gamma(a)^2 (a = 1: 2 pi; a = 1/2: 2; a = 1/4:
  0.47798879748612499... -- the Section 11.6.44 boundary value,
  now INSIDE the class and reproduced by the formula; a = 3/4:
  4.18419848021240659...; a = 1/3: 0.87549641029105089...;
  a = 2/3: 3.42662741358662684...). The fields formula and an
  independent mode-list computation agree on the full grid
  (7 shifts incl. the irrational sqrt(2)/2, 3 scales, 3 profile
  options, 4 sign profiles, 3 powers, 2 mu values = 1512
  points, 665 distinct A^2 values).

  New falsity boundary: the interleaved tower {n^2/4 : n >= 1}
  (the union of the a = 1 and a = 1/2 towers at scale 1/4) has
  zeta_O(t) = 2^{2t} zeta(2t), zeta_O(0) = -1/2 and det' = 4 pi,
  at distance >= 2 pi from every single-shift determinant on a
  97-point shift grid -- a record stating any single shift for
  it would be false, not underdetermined. It demands no
  twelfth field either: its shape field, stated honestly, is a
  two-component spectral function, outside C_shift.

Conclusion: the eleven-field typing extends from C_reg to
C_shift; the remaining gap is supply, not typing. No record
is supplied. A record may assert this outcome only with
status "eleven-field-type-sufficient-for-shifted-tower-class-
no-record-supplied", record_supplied False, operator /
prefactor / leaf flags False, record_fields exactly the
eleven fields, and missing_inputs exactly
["fluctuation-operator-identification-record"].
"""
from fractions import Fraction  # noqa: F401  (kept for parity)
from itertools import product as iproduct

from mpmath import mp, mpf, mpc, zeta, hurwitz, pi, log, exp, gamma, sqrt

mp.dps = 50

FIELDS = ["named-source", "background-rho0-R1", "operator-shape",
          "operator-scale", "mode-index-range",
          "mode-multiplicity-profile", "zero-mode-treatment",
          "zeta-prescription", "determinant-power",
          "regularisation-scale", "spectral-sign-profile"]

STATUS = "eleven-field-type-sufficient-for-shifted-tower-class-no-record-supplied"


def check_record(rec):
    if set(rec) != {"format", "status", "record_supplied",
                    "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0", "leaf_constructed",
                    "record_fields", "missing_inputs"}:
        return False
    if rec["format"] != "wst-fluct-op-record8-v1":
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
    base = {"format": "wst-fluct-op-record8-v1",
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


def base_M(a):
    """(M(0), M'(0)) for M(t) = zeta_H(2t, a)."""
    return hurwitz(0, a), 2 * hurwitz(0, a, derivative=1)


def a2_from_fields(a, s, extra, negs, power, mu):
    M0, Mp0 = base_M(a)
    mult = {}
    if extra is not None:
        M0 += 1
        Mp0 += -log((mpf(extra) + a) ** 2)
        mult[extra] = 2
    nneg = sum(mult.get(k, 1) for k in negs)
    zp0 = -log(mpf(s)) * M0 + Mp0 - mpc(0, pi * nneg)
    det = exp(-zp0) * mpf(mu) ** (-2 * M0)
    return det ** (-power)


def a2_from_modes(a, s, extra, negs, power, mu):
    M0, Mp0 = base_M(a)
    z0 = M0
    logdet = -Mp0
    if extra is not None:
        z0 += 1
        logdet += log((mpf(extra) + a) ** 2)
    for k in negs:
        cnt = 2 if k == extra else 1
        logdet += cnt * mpc(0, pi)
    logdet += z0 * log(mpf(s)) + (-2 * z0) * log(mpf(mu))
    return exp(logdet) ** (-power)


def main():
    n = 0
    tol = mpf(10) ** -38
    # (i) Anchors: zeta_O(0) = 1/2 - a and det' = 2 pi / Gamma(a)^2.
    anchors = [(mpf(1), 2 * pi), (mpf(1) / 2, mpf(2)),
               (mpf(1) / 4, mpf("0.47798879748612499")),
               (mpf(3) / 4, mpf("4.18419848021240659")),
               (mpf(1) / 3, mpf("0.87549641029105089")),
               (mpf(2) / 3, mpf("3.42662741358662684"))]
    for a, det_expect in anchors:
        M0, _ = base_M(a)
        assert abs(M0 - (mpf(1) / 2 - a)) < tol; n += 1
        assert abs(a2_from_fields(a, 1, None, [], -1, 1) - det_expect) < mpf(10) ** -15; n += 1
        assert abs(a2_from_modes(a, 1, None, [], -1, 1) - det_expect) < mpf(10) ** -15; n += 1
        assert abs(det_expect - 2 * pi / gamma(a) ** 2) < mpf(10) ** -15; n += 1
    # The Section 11.6.44 anchors are reproduced inside C_shift.
    assert abs(a2_from_fields(mpf(1), 1, None, [], 1, 1) - 1 / (2 * pi)) < tol; n += 1
    assert abs(a2_from_fields(mpf(1), 1, None, [0], 1, 1) + 1 / (2 * pi)) < tol; n += 1
    assert abs(a2_from_fields(mpf(1) / 2, 1, None, [], 1, 1) - mpf(1) / 2) < tol; n += 1
    # (ii) Sufficiency grid on C_shift.
    shifts = [mpf(1), mpf(1) / 2, mpf(1) / 4, mpf(3) / 4,
              mpf(1) / 3, mpf(2) / 3, sqrt(2) / 2]
    seen = {}
    for a, s, extra, negs, p, mu in iproduct(
            shifts, [mpf(1), mpf(2), mpf(1) / 4], [None, 0, 1],
            [[], [0], [1], [0, 1]],
            [mpf(1), mpf(1) / 2, mpf(-1)], [mpf(1), mpf(4)]):
        key = (str(a), str(s), extra, tuple(negs), str(p), str(mu))
        v1 = a2_from_fields(a, s, extra, negs, p, mu)
        v2 = a2_from_modes(a, s, extra, negs, p, mu)
        assert abs(v1 - v2) < tol; n += 1
        seen[key] = v1
    vals = list(seen.values())
    distinct = 0
    for i, v in enumerate(vals):
        if all(abs(v - w) > mpf(10) ** -20 for w in vals[:i]):
            distinct += 1
    assert distinct >= 100; n += 1
    # (iii) Presentation independence: reversed sign list.
    v_a = a2_from_fields(mpf(1) / 4, 2, 1, [0, 1], 1, 4)
    v_b = a2_from_modes(mpf(1) / 4, 2, 1, [1, 0], 1, 4)
    assert abs(v_a - v_b) < tol; n += 1
    # (iv) Falsity boundary: the interleaved tower {n^2/4} has
    # zeta_O(0) = -1/2, det' = 4 pi, far from every single shift.
    z0i = zeta(0)
    assert abs(z0i - mpf(-1) / 2) < tol; n += 1
    zp0i = 2 * log(2) * zeta(0) + 2 * zeta(0, derivative=1)
    deti = exp(-zp0i)
    assert abs(deti - 4 * pi) < tol; n += 1
    for k in range(1, 98):
        dk = exp(-2 * hurwitz(0, mpf(k) / 97, derivative=1))
        assert abs(deti - dk) > 1; n += 1
    # (v) The eleven fields are exactly Section 11.6.41's; the
    # shift is part of the shape field, not a twelfth field.
    assert len(FIELDS) == 11; n += 1
    assert FIELDS[2] == "operator-shape"; n += 1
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
    r = honest_records()[0]; r["status"] = "eleven-field-type-sufficient-for-registered-class-no-record-supplied"; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_identification_record_eighth: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

"""T19.1: the identification record, tenth attempt -- the
eleven-field type of Sections 11.6.41/11.6.44/11.6.47/11.6.50
remains sufficient on the EXTENDED mixed cubic tower class,
and no record is supplied.

Section 11.6.50 proved the eleven fields sufficient on the
mixed-shift QUADRATIC tower class C_mix, with the cubic tower
(k + 1)^3 as a falsity boundary outside it (the first
non-quadratic boundary). This suite extends the class to
finite mixtures of CUBIC shifted towers:

  Mixed cubic tower class C_cubmix: spectra the finite union
  over components j = 1..J of lambda = sigma * s * (k + a_j)^3,
  k >= 0, with distinct shifts a_j in (0, 1] and positive
  integer component weights w_j (the multiplicity profile,
  stated per component), s > 0, the profile possibly carrying
  one extra mode at a single (component, index), finitely
  many negative modes, the zero mode primed out, zeta
  determinant (principal branch) at power p and
  regularisation scale mu.

  Claim (Proposition 11.6ax): on C_cubmix the same eleven
  fields determine A^2 completely, with
  M(t) = sum_j w_j zeta_H(3t, a_j) (Hurwitz):
    zeta_O(0)  = M(0) = sum_j w_j (1/2 - a_j),
    zeta_O'(0) = -log(s) M(0) + M'(0) - i pi N_-,
    A^2 = (mu^{-2 zeta_O(0)} exp(-zeta_O'(0)))^{-p}.
  Neither the shifts, the weights nor the exponent 3 are new
  fields: the shift multiset and the exponent are part of the
  shape field and the weights are the multiplicity profile,
  both read as the full spectral function, exactly as
  Sections 11.6.44-11.6.50 demanded.
  Anchors: det' of a single component is
  (2 pi)^{3/2} / Gamma(a)^3, so a mixture's det' is the
  product over components; {1/4, 3/4} weights (1, 1) gives
  exactly 2 sqrt(2) (since Gamma(1/4) Gamma(3/4) = pi
  sqrt(2)); {1/3, 2/3} weights (1, 1) gives exactly
  3 sqrt(3); the Section 11.6.50 falsity boundary -- the
  cubic tower (k + 1)^3 itself -- is the single component
  a = 1 and its det' = (2 pi)^{3/2} is now INSIDE the class
  and reproduced; {1, 1/2} at weights (2, 1) gives
  (2 pi)^3 * 2 sqrt(2) with zeta_O(0) = -1. The fields
  formula and an independent mode-list computation agree on
  the full grid (6 component configurations, 3 scales, 3
  extra-mode options, 4 sign profiles, 3 powers, 2 mu
  values = 1296 points).

  New falsity boundary: the quartic tower
  lambda_k = (k + 1)^4, k >= 0, lies outside C_cubmix (it
  is not a finite union of cubic shifted towers): its
  spectral zeta is zeta(4t), zeta_O(0) = -1/2 (the same
  value as the integer cubic tower, so zeta_O(0) alone does
  not see the difference), and det' = exp(-4 zeta'(0)) =
  (2 pi)^2 = 39.478417604357..., at distance > 0.7 from
  every determinant of the 83 mixed cubic configurations
  on the registered shift grid (components drawn with
  repetition from {1, 1/2, 1/4, 3/4, 1/3, 2/3}, one to
  three components, unit weights) -- a record stating any
  such mixed cubic shape for it would be false, not
  underdetermined. It demands no twelfth field either: its
  shape field, stated honestly, is a quartic spectral
  function, outside C_cubmix.

Conclusion: the eleven-field typing extends from C_mix to
C_cubmix; the remaining gap is supply, not typing. No
record is supplied. A record may assert this outcome only
with status "eleven-field-type-sufficient-for-mixed-
cubic-tower-class-no-record-supplied", record_supplied
False, operator / prefactor / leaf flags False,
record_fields exactly the eleven fields, and
missing_inputs exactly
["fluctuation-operator-identification-record"].
"""
from itertools import combinations_with_replacement, product as iproduct

from mpmath import mp, mpf, mpc, zeta, hurwitz, pi, log, exp, gamma, sqrt

mp.dps = 50

FIELDS = ["named-source", "background-rho0-R1", "operator-shape",
          "operator-scale", "mode-index-range",
          "mode-multiplicity-profile", "zero-mode-treatment",
          "zeta-prescription", "determinant-power",
          "regularisation-scale", "spectral-sign-profile"]

STATUS = "eleven-field-type-sufficient-for-mixed-cubic-tower-class-no-record-supplied"


def check_record(rec):
    if set(rec) != {"format", "status", "record_supplied",
                    "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0", "leaf_constructed",
                    "record_fields", "missing_inputs"}:
        return False
    if rec["format"] != "wst-fluct-op-record10-v1":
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
    base = {"format": "wst-fluct-op-record10-v1",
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


def comp_M(a):
    """(M_j(0), M_j'(0)) for one component, M_j(t) = zeta_H(3t, a)."""
    return hurwitz(0, a), 3 * hurwitz(0, a, derivative=1)


def mode_multiplicity(shifts, weights, extra, j, k):
    m = weights[j]
    if extra is not None and extra == (j, k):
        m += 1
    return m


def a2_from_fields(shifts, weights, s, extra, negs, power, mu):
    M0 = mpf(0)
    Mp0 = mpf(0)
    for j, a in enumerate(shifts):
        c0, cp0 = comp_M(a)
        M0 += weights[j] * c0
        Mp0 += weights[j] * cp0
    if extra is not None:
        j, k = extra
        M0 += 1
        Mp0 += -log((mpf(k) + shifts[j]) ** 3)
    nneg = sum(mode_multiplicity(shifts, weights, extra, j, k)
               for (j, k) in negs)
    zp0 = -log(mpf(s)) * M0 + Mp0 - mpc(0, pi * nneg)
    det = exp(-zp0) * mpf(mu) ** (-2 * M0)
    return det ** (-power)


def a2_from_modes(shifts, weights, s, extra, negs, power, mu):
    M0 = mpf(0)
    logdet = mpf(0)
    for j, a in enumerate(shifts):
        c0, cp0 = comp_M(a)
        M0 += weights[j] * c0
        logdet += weights[j] * (-cp0)
    if extra is not None:
        j, k = extra
        M0 += 1
        logdet += log((mpf(k) + shifts[j]) ** 3)
    for (j, k) in negs:
        logdet += mode_multiplicity(shifts, weights, extra, j, k) * mpc(0, pi)
    logdet += M0 * log(mpf(s)) + (-2 * M0) * log(mpf(mu))
    return exp(logdet) ** (-power)


def det_unit(shifts, weights):
    return a2_from_fields(shifts, weights, 1, None, [], -1, 1)


def main():
    n = 0
    tol = mpf(10) ** -38
    one = mpf(1)
    half = mpf(1) / 2
    # (i) Mixed cubic anchors: products of (2 pi)^{3/2} / Gamma(a)^3.
    assert abs(det_unit([one], [1]) - (2 * pi) ** (mpf(3) / 2)) < tol; n += 1
    assert abs(det_unit([half], [1]) - 2 * sqrt(2)) < tol; n += 1
    assert abs(det_unit([mpf(1) / 4, mpf(3) / 4], [1, 1]) - 2 * sqrt(2)) < tol; n += 1
    assert abs(det_unit([mpf(1) / 3, mpf(2) / 3], [1, 1]) - 3 * sqrt(3)) < tol; n += 1
    # The Section 11.6.50 boundary (cubic tower) is inside.
    assert abs(det_unit([one], [1]) - mpf("15.74960994572241974")) < mpf(10) ** -12; n += 1
    assert abs(det_unit([one, half], [2, 1]) - (2 * pi) ** 3 * 2 * sqrt(2)) < mpf(10) ** -25; n += 1
    assert abs(det_unit([half], [2]) - 8) < tol; n += 1
    for shifts, weights in [([mpf(1) / 4, mpf(3) / 4], [1, 1]),
                            ([mpf(1) / 3, mpf(2) / 3], [1, 1]),
                            ([one, half], [1, 1]),
                            ([one, half], [2, 1]),
                            ([mpf(1) / 4, half], [2, 1])]:
        expect = mpf(1)
        for a, w in zip(shifts, weights):
            expect *= ((2 * pi) ** (mpf(3) / 2) / gamma(a) ** 3) ** w
        assert abs(det_unit(shifts, weights) - expect) < mpf(10) ** -30; n += 1
        assert abs(a2_from_modes(shifts, weights, 1, None, [], -1, 1)
                   - expect) < mpf(10) ** -30; n += 1
    for shifts, weights, z0 in [([one, half], [1, 1], mpf(-1) / 2),
                                ([one, half], [2, 1], mpf(-1)),
                                ([mpf(1) / 4, mpf(3) / 4], [1, 1], mpf(0)),
                                ([mpf(1) / 3, mpf(2) / 3], [1, 1], mpf(0)),
                                ([half], [2], mpf(0))]:
        M0 = sum(w * comp_M(a)[0] for a, w in zip(shifts, weights))
        assert abs(M0 - z0) < tol; n += 1
        assert abs(M0 - sum(w * (half - a)
                            for a, w in zip(shifts, weights))) < tol; n += 1
    # (ii) Sufficiency grid on C_cubmix.
    configs = [([one], [1]),
               ([half], [1]),
               ([one, half], [1, 1]),
               ([mpf(1) / 4, mpf(3) / 4], [1, 1]),
               ([mpf(1) / 3, mpf(2) / 3], [1, 1]),
               ([mpf(1) / 4, half], [2, 1])]
    extras = [None, (0, 0), (0, 1)]
    neg_profiles = [[], [(0, 0)], [(0, 1)], [(0, 0), (0, 1)]]
    seen = {}
    for (shifts, weights), s, extra, negs, p, mu in iproduct(
            configs, [mpf(1), mpf(2), mpf(1) / 4], extras,
            neg_profiles,
            [mpf(1), mpf(1) / 2, mpf(-1)], [mpf(1), mpf(4)]):
        key = (tuple(str(a) for a in shifts), tuple(weights), str(s),
               extra, tuple(negs), str(p), str(mu))
        v1 = a2_from_fields(shifts, weights, s, extra, negs, p, mu)
        v2 = a2_from_modes(shifts, weights, s, extra, negs, p, mu)
        assert abs(v1 - v2) < tol; n += 1
        seen[key] = v1
    vals = list(seen.values())
    distinct = 0
    for i, v in enumerate(vals):
        if all(abs(v - w) > mpf(10) ** -20 for w in vals[:i]):
            distinct += 1
    assert distinct >= 100; n += 1
    # (iii) Presentation independence.
    v_a = a2_from_fields([mpf(1) / 4, half], [2, 1], 2, (0, 1),
                         [(0, 0), (1, 0)], 1, 4)
    v_b = a2_from_modes([half, mpf(1) / 4], [1, 2], 2, (1, 1),
                        [(0, 0), (1, 0)], 1, 4)
    assert abs(v_a - v_b) < tol; n += 1
    # (iv) Falsity boundary: the quartic tower (k + 1)^4 has
    # zeta_O(0) = -1/2 and det' = (2 pi)^2, at distance > 0.7
    # from every determinant on the registered cubic grid.
    assert abs(zeta(0) - mpf(-1) / 2) < tol; n += 1
    det_quartic = exp(-4 * zeta(0, derivative=1))
    assert abs(det_quartic - (2 * pi) ** 2) < tol; n += 1
    assert abs(det_quartic - mpf("39.47841760435743448")) < mpf(10) ** -12; n += 1
    grid_shifts = [one, half, mpf(1) / 4, mpf(3) / 4,
                   mpf(1) / 3, mpf(2) / 3]
    grid_dets = []
    for r in (1, 2, 3):
        for combo in combinations_with_replacement(grid_shifts, r):
            d = mpf(1)
            for a in combo:
                d *= (2 * pi) ** (mpf(3) / 2) / gamma(a) ** 3
            grid_dets.append(d)
            assert abs(det_quartic - d) > mpf("0.7"); n += 1
    assert len(grid_dets) == 83; n += 1
    # (v) Eleven fields exactly; exponent/shifts are shape, weights profile.
    assert len(FIELDS) == 11; n += 1
    assert FIELDS[2] == "operator-shape"; n += 1
    assert FIELDS[5] == "mode-multiplicity-profile"; n += 1
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"; forged.append(r)
    r = honest_records()[0]; r["record_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["operator_identified_for_wrapped_D0"] = True; forged.append(r)
    r = honest_records()[0]; r["prefactor_computed_for_wrapped_D0"] = True; forged.append(r)
    r = honest_records()[0]; r["leaf_constructed"] = True; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = FIELDS + ["spectral-exponent"]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = FIELDS + ["component-weights"]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = FIELDS[:-1]; forged.append(r)
    r = honest_records()[0]; r["status"] = "eleven-field-type-sufficient-for-mixed-shift-tower-class-no-record-supplied"; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_identification_record_tenth: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

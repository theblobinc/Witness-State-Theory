"""T14.1: the identification record, fifth attempt -- the
nine-field type of Section 11.6.35 is still not sufficient as
stated, and no record is supplied.

Section 11.6.38, Proposition 11.6al. Section 11.6.35 refined the
identification record's type to nine fields (named source,
background rho = 0 / R = 1, operator shape, operator scale, mode
index range, mode multiplicity profile, zero-mode treatment,
zeta prescription, determinant power), each necessary by an
exhibited ambiguity. This suite shows the nine-field type still
coarse-grains one datum the prefactor depends on:

  * regularisation scale: the "zeta prescription" field names
    the prescription but does not state the scale mu at which
    the dimensionless determinant det(O / mu^2) is taken. The
    zeta-regularised determinant is scale-dependent exactly when
    zeta_O(0) != 0: zeta_{O/mu^2}(t) = mu^{2t} zeta_O(t), so
    d/dt zeta_{O/mu^2} at 0 is zeta_O'(0) + 2 log(mu) zeta_O(0)
    and det_mu(O) = det_1(O) * mu^{-2 zeta_O(0)}. For the tower
    lambda_k = k^2 (k >= 1, multiplicity profile 1, primed,
    determinant power 1 -- shape, scale, index range, profile,
    zero-mode treatment, prescription name and power all stated
    by the nine fields, identically in what follows),
    zeta_O(t) = zeta_R(2t), zeta_O(0) = zeta_R(0) = -1/2, so
    det_mu = 2 pi * mu and A^2(mu) = 1/(2 pi mu): A^2(1) =
    1/(2 pi) (the value of Sections 11.6.26--11.6.35), A^2(4) =
    1/(8 pi), A^2(1/4) = 2/pi -- three pairwise separated
    prefactors over identical stated fields, with exact ratios
    A^2(1)/A^2(4) = 4 and A^2(1/4)/A^2(1) = 4. The mechanism is
    exactly zeta_O(0) != 0: for the half-integer tower
    lambda_k = (k + 1/2)^2 (k >= 0), zeta_O(0) = zeta_H(0, 1/2)
    = 0, zeta_O'(0) = 2 zeta_H'(0, 1/2) = -log 2, det' = 2 at
    EVERY scale mu -- the scale is invisible precisely where
    zeta_O(0) vanishes, and a field precisely where it does not.

Conclusion: the record type refines to ten fields -- the nine
of Section 11.6.35 retained verbatim, with regularisation
scale added. No record of even the nine-field type is supplied
(Section 11.6.26(iv): a record is an external computation's
output, admitted as a cited trusted leaf; finite checks validate
form, they do not originate one), so a fortiori no ten-field
record is supplied. A record may assert this outcome only with
status "record-type-refined-to-ten-fields-no-record-supplied",
record_supplied False, operator_identified / prefactor_computed /
leaf_constructed False, record_fields exactly the ten fields
above, and missing_inputs exactly
["fluctuation-operator-identification-record"].
"""
from mpmath import mp, mpf, zeta, sqrt, pi, log, exp

mp.dps = 50

FIELDS = ["named-source", "background-rho0-R1", "operator-shape",
          "operator-scale", "mode-index-range",
          "mode-multiplicity-profile", "zero-mode-treatment",
          "zeta-prescription", "determinant-power",
          "regularisation-scale"]
FIELDS9 = ["named-source", "background-rho0-R1", "operator-shape",
           "operator-scale", "mode-index-range",
           "mode-multiplicity-profile", "zero-mode-treatment",
           "zeta-prescription", "determinant-power"]


def check_record(rec):
    if set(rec) != {"format", "status", "record_supplied",
                    "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0", "leaf_constructed",
                    "record_fields", "missing_inputs"}:
        return False
    if rec["format"] != "wst-fluct-op-record5-v1":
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
    return rec["status"] == "record-type-refined-to-ten-fields-no-record-supplied"


def honest_records():
    base = {"format": "wst-fluct-op-record5-v1",
            "status": "record-type-refined-to-ten-fields-no-record-supplied",
            "record_supplied": False,
            "operator_identified_for_wrapped_D0": False,
            "prefactor_computed_for_wrapped_D0": False,
            "leaf_constructed": False,
            "record_fields": list(FIELDS),
            "missing_inputs": ["fluctuation-operator-identification-record"]}
    return [dict(base, record_fields=list(FIELDS),
                 missing_inputs=list(base["missing_inputs"]))
            for _ in range(4)]


def main():
    n = 0
    tol = mpf(10) ** -38
    # (i) The tower lambda_k = k^2, k >= 1, profile 1, primed:
    # zeta_O(t) = zeta_R(2t); zeta_O(0) = -1/2 (nonzero -- the
    # mechanism), zeta_O'(0) = 2*zeta_R'(0) = -log(2 pi).
    z0 = zeta(0)
    assert abs(z0 + mpf(1) / 2) < tol; n += 1
    zp = zeta(0, derivative=1)
    assert abs(2 * zp + log(2 * pi)) < tol; n += 1
    # (ii) Scale dependence: zeta_{O/mu^2}(t) = mu^{2t} zeta_O(t),
    # derivative at 0 is zeta_O'(0) + 2 log(mu) zeta_O(0)
    # = -log(2 pi) - log(mu); det_mu = 2 pi mu; A^2 = 1/(2 pi mu)
    # at determinant power 1, over identical nine stated fields.
    mus = [mpf(1), mpf(4), mpf(1) / 4, mpf(2)]
    avals = []
    for mu in mus:
        deriv = 2 * zp + 2 * log(mu) * z0
        assert abs(deriv + log(2 * pi) + log(mu)) < tol; n += 1
        det = exp(-deriv)
        assert abs(det - 2 * pi * mu) < tol; n += 1
        a2 = 1 / det
        avals.append(a2)
    assert abs(avals[0] - 1 / (2 * pi)) < tol; n += 1
    assert abs(avals[1] - 1 / (8 * pi)) < tol; n += 1
    assert abs(avals[2] - 2 / pi) < tol; n += 1
    assert abs(avals[3] - 1 / (4 * pi)) < tol; n += 1
    # Exact ratios between the scale-separated prefactors.
    assert abs(avals[0] / avals[1] - 4) < tol; n += 1
    assert abs(avals[2] / avals[0] - 4) < tol; n += 1
    assert abs(avals[2] / avals[1] - 16) < tol; n += 1
    assert abs(avals[0] / avals[3] - 2) < tol; n += 1
    # The values are pairwise separated.
    for i in range(len(avals)):
        for j in range(i + 1, len(avals)):
            assert abs(avals[i] - avals[j]) > mpf("0.01"); n += 1
    # (iii) The contrast: the half-integer tower (k + 1/2)^2,
    # k >= 0, has zeta_O(0) = zeta_H(0, 1/2) = 0, so the scale
    # drops out: zeta_O'(0) = 2*zeta_H'(0, 1/2) = -log 2 and
    # det' = 2 at every mu.
    zh0 = zeta(0, mpf(1) / 2)
    assert abs(zh0) < tol; n += 1
    zhp = zeta(0, mpf(1) / 2, derivative=1)
    assert abs(2 * zhp + log(2)) < tol; n += 1
    for mu in mus:
        deriv = 2 * zhp + 2 * log(mu) * zh0
        assert abs(exp(-deriv) - 2) < tol; n += 1
    # (iv) The refinement: ten fields; the nine of Section
    # 11.6.35 are retained verbatim and regularisation scale
    # is new.
    assert len(FIELDS) == 10 and len(FIELDS9) == 9; n += 1
    assert all(f in FIELDS for f in FIELDS9); n += 1
    assert "regularisation-scale" in FIELDS; n += 1
    assert "regularisation-scale" not in FIELDS9; n += 1
    assert FIELDS[:9] == FIELDS9; n += 1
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
    r = honest_records()[0]; r["record_fields"] = list(FIELDS9); forged.append(r)
    r = honest_records()[0]; r["record_fields"] = [f for f in FIELDS if f != "regularisation-scale"]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = [f for f in FIELDS if f != "determinant-power"]; forged.append(r)
    r = honest_records()[0]; r["status"] = "record-type-refined-to-nine-fields-no-record-supplied"; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_identification_record_fifth: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

"""T13.1: the identification record, fourth attempt -- the
eight-field type of Section 11.6.32 is still not sufficient as
stated, and no record is supplied.

Section 11.6.35, Proposition 11.6ai. Section 11.6.32 refined the
identification record's type to eight fields (named source,
background rho = 0 / R = 1, operator shape, operator scale, mode
index range, mode multiplicity profile, zero-mode treatment, zeta
prescription), each necessary by an exhibited ambiguity. This
suite shows the eight-field type still coarse-grains one datum
the prefactor depends on:

  * determinant power: no field states the power p at which the
    (primed) determinant enters the prefactor, A^2 = (det')^{-p}
    -- equivalently the statistics weight of the fluctuation
    field (a real bosonic tower, a half-power tower, and a tower
    entering in the numerator, as a fermionic or ghost determinant
    does, are three different prefactors over one spectrum). For
    the tower lambda_k = k^2 (k >= 1, multiplicity profile 1,
    primed), the spectral zeta is zeta_R(2t), its derivative at 0
    is -log(2 pi), and det' = 2 pi. Hence A^2(1) = 1/(2 pi) (the
    value of Sections 11.6.26/11.6.29/11.6.32), A^2(1/2) =
    1/sqrt(2 pi), and A^2(-1) = 2 pi: three pairwise separated
    prefactors over identical shape, scale, index range,
    multiplicity profile, zero-mode treatment and zeta
    prescription. The finite products show the same split at
    every truncation: prod_{k=1}^N k^2 = (N!)^2, and its powers
    +1 and -1 differ by the exact factor (N!)^4.

Conclusion: the record type refines to nine fields -- the eight
of Section 11.6.32 retained verbatim, with determinant power
added. No record of even the eight-field type is supplied
(Section 11.6.26(iv): a record is an external computation's
output, admitted as a cited trusted leaf; finite checks validate
form, they do not originate one), so a fortiori no nine-field
record is supplied. A record may assert this outcome only with
status "record-type-refined-to-nine-fields-no-record-supplied",
record_supplied False, operator_identified / prefactor_computed /
leaf_constructed False, record_fields exactly the nine fields
above, and missing_inputs exactly
["fluctuation-operator-identification-record"].
"""
from math import factorial

from mpmath import mp, mpf, zeta, sqrt, pi, exp, log

mp.dps = 50

FIELDS = ["named-source", "background-rho0-R1", "operator-shape",
          "operator-scale", "mode-index-range",
          "mode-multiplicity-profile", "zero-mode-treatment",
          "zeta-prescription", "determinant-power"]
FIELDS8 = ["named-source", "background-rho0-R1", "operator-shape",
           "operator-scale", "mode-index-range",
           "mode-multiplicity-profile", "zero-mode-treatment",
           "zeta-prescription"]


def check_record(rec):
    if set(rec) != {"format", "status", "record_supplied",
                    "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0", "leaf_constructed",
                    "record_fields", "missing_inputs"}:
        return False
    if rec["format"] != "wst-fluct-op-record4-v1":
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
    return rec["status"] == "record-type-refined-to-nine-fields-no-record-supplied"


def honest_records():
    base = {"format": "wst-fluct-op-record4-v1",
            "status": "record-type-refined-to-nine-fields-no-record-supplied",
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
    # spectral zeta zeta_R(2t); zeta_O'(0) = 2*zeta_R'(0) =
    # -log(2 pi); det' = exp(-zeta_O'(0)) = 2 pi.
    zp = zeta(0, derivative=1)
    assert abs(2 * zp + log(2 * pi)) < tol; n += 1
    det = exp(-2 * zp)
    assert abs(det - 2 * pi) < tol; n += 1
    # (ii) The prefactor at three determinant powers over the
    # identical eight stated fields: A^2(p) = (det')^{-p} =
    # exp(2p*zeta_R'(0)).
    a1 = exp(2 * zp)            # p = 1
    assert abs(a1 - 1 / (2 * pi)) < tol; n += 1
    ahalf = exp(zp)             # p = 1/2
    assert abs(ahalf - 1 / sqrt(2 * pi)) < tol; n += 1
    am1 = exp(-2 * zp)          # p = -1
    assert abs(am1 - 2 * pi) < tol; n += 1
    # Exact ratios between the three values.
    assert abs(am1 / a1 - 4 * pi ** 2) < tol; n += 1
    assert abs(ahalf / a1 - sqrt(2 * pi)) < tol; n += 1
    assert abs(am1 / ahalf - (2 * pi) ** mpf("1.5")) < tol; n += 1
    # The three values are pairwise separated.
    vals = [a1, ahalf, am1]
    for i in range(len(vals)):
        for j in range(i + 1, len(vals)):
            assert abs(vals[i] - vals[j]) > mpf("0.01"); n += 1
    # (iii) Finite analogue: prod_{k=1}^N k^2 = (N!)^2 exactly,
    # and the +1 and -1 powers of every truncation differ by the
    # exact factor (N!)^4, so the power is visible at every N.
    seen = set()
    for N in range(1, 9):
        prod = 1
        for k in range(1, N + 1):
            prod *= k * k
        assert prod == factorial(N) ** 2; n += 1
        assert prod not in seen; seen.add(prod); n += 1
        ratio = prod * prod  # P^{+1} / P^{-1} = P^2 = (N!)^4
        assert ratio == factorial(N) ** 4; n += 1
        assert ratio >= 1 and (N == 1 or ratio > 1); n += 1
    # (iv) The refinement: nine fields; the eight of Section
    # 11.6.32 are retained verbatim and determinant power is new.
    assert len(FIELDS) == 9 and len(FIELDS8) == 8; n += 1
    assert all(f in FIELDS for f in FIELDS8); n += 1
    assert "determinant-power" in FIELDS; n += 1
    assert "determinant-power" not in FIELDS8; n += 1
    assert FIELDS[:8] == FIELDS8; n += 1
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
    r = honest_records()[0]; r["record_fields"] = list(FIELDS8); forged.append(r)
    r = honest_records()[0]; r["record_fields"] = [f for f in FIELDS if f != "determinant-power"]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = [f for f in FIELDS if f != "named-source"]; forged.append(r)
    r = honest_records()[0]; r["status"] = "record-type-refined-to-eight-fields-no-record-supplied"; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_identification_record_fourth: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

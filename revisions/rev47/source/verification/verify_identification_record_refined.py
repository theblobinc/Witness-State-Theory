"""T11.1: the identification record, second attempt -- the
five-field type of Section 11.6.26 is not sufficient as stated,
and no record is supplied.

Section 11.6.29, Proposition 11.6ac. Section 11.6.26 completed the
identification record's type at five fields (named source,
background rho = 0 / R = 1, operator shape, mode multiplicity, zeta
prescription), each necessary by an exhibited ambiguity. This suite
shows two of those fields are not atomic -- each hides an ambiguity
that changes the conditional prefactor while all five fields, as
typed in Section 11.6.26, stay fixed:

  * scale: the shape field names a tower family ("k", "k^2") but
    not its scale s. With eigenvalues s*k the zeta determinant is
    A^2 = sqrt(s / (2 pi)); with eigenvalues s*k^2 (single tower)
    it is A^2 = sqrt(s) / (2 pi). At s = 1, 2, 4 the values are
    pairwise distinct in both families. Two records identical in
    all five Section 11.6.26 fields but differing in s therefore
    give different prefactors: the shape field must be refined to
    carry the operator scale.
  * index range: the shape and multiplicity fields do not state
    where the tower starts. The shifted linear tower over
    k >= 0 (Hurwitz parameter a = 1/2) gives A^2 = 1/sqrt(2); the
    same tower over k >= 1 (a = 3/2) gives A^2 = 1/(2 sqrt(2)).
    The shifted quadratic tower gives 1/2 against 1/8. Same shape
    string, same per-mode multiplicity one, different prefactor:
    the record must carry the mode index range.

Conclusion: the record type refines to seven fields (named source,
background, operator shape, operator scale, mode index range, mode
multiplicity, zeta prescription). No record of even the five-field
type is supplied (Section 11.6.26(iv): a record is an external
computation's output, admitted as a cited trusted leaf; finite
checks validate form, they do not originate one), so a fortiori no
seven-field record is supplied. A record may assert this outcome
only with status
"record-type-refined-to-seven-fields-no-record-supplied",
record_supplied False, operator_identified / prefactor_computed /
leaf_constructed False, record_fields exactly the seven fields
above, and missing_inputs exactly
["fluctuation-operator-identification-record"].
"""
from mpmath import mp, mpf, zeta, hurwitz, sqrt, pi, exp, log

mp.dps = 50

FIELDS = ["named-source", "background-rho0-R1", "operator-shape",
          "operator-scale", "mode-index-range", "mode-multiplicity",
          "zeta-prescription"]
FIELDS5 = ["named-source", "background-rho0-R1", "operator-shape",
           "mode-multiplicity", "zeta-prescription"]


def check_record(rec):
    if set(rec) != {"format", "status", "record_supplied",
                    "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0", "leaf_constructed",
                    "record_fields", "missing_inputs"}:
        return False
    if rec["format"] != "wst-fluct-op-record2-v1":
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
    return rec["status"] == "record-type-refined-to-seven-fields-no-record-supplied"


def honest_records():
    base = {"format": "wst-fluct-op-record2-v1",
            "status": "record-type-refined-to-seven-fields-no-record-supplied",
            "record_supplied": False,
            "operator_identified_for_wrapped_D0": False,
            "prefactor_computed_for_wrapped_D0": False,
            "leaf_constructed": False,
            "record_fields": list(FIELDS),
            "missing_inputs": ["fluctuation-operator-identification-record"]}
    return [dict(base, record_fields=list(FIELDS),
                 missing_inputs=list(base["missing_inputs"]))
            for _ in range(4)]


def lin_scaled(s):
    """A^2 for eigenvalues s*k, k >= 1: zeta_O(z) = s^-z zeta(z)."""
    return exp(-log(s) * zeta(0) + zeta(0, derivative=1))


def quad_scaled(s):
    """A^2 for eigenvalues s*k^2, k >= 1: zeta_O(z) = s^-z zeta(2z)."""
    return exp(-log(s) * zeta(0) + 2 * zeta(0, derivative=1))


def main():
    n = 0
    tol = mpf(10) ** -38
    # (i) Scale ambiguity, linear family: A^2 = sqrt(s/(2 pi)).
    vals = []
    for s in (mpf(1), mpf(2), mpf(4), mpf(9)):
        got = lin_scaled(s)
        assert abs(got - sqrt(s / (2 * pi))) < tol; n += 1
        vals.append(got)
    for i in range(len(vals)):
        for j in range(i + 1, len(vals)):
            assert abs(vals[i] - vals[j]) > mpf("0.01"); n += 1
    # (ii) Scale ambiguity, quadratic family: A^2 = sqrt(s)/(2 pi).
    vals = []
    for s in (mpf(1), mpf(2), mpf(4), mpf(9)):
        got = quad_scaled(s)
        assert abs(got - sqrt(s) / (2 * pi)) < tol; n += 1
        vals.append(got)
    for i in range(len(vals)):
        for j in range(i + 1, len(vals)):
            assert abs(vals[i] - vals[j]) > mpf("0.005"); n += 1
    # Hence two five-field records differing only in the (unstated)
    # scale give different prefactors in both families.
    assert abs(lin_scaled(mpf(1)) - lin_scaled(mpf(2))) > mpf("0.1"); n += 1
    assert abs(quad_scaled(mpf(1)) - quad_scaled(mpf(2))) > mpf("0.05"); n += 1
    # (iii) Index-range ambiguity, shifted linear tower:
    # a = 1/2 (k >= 0) gives 1/sqrt(2); a = 3/2 (k >= 1) gives
    # 1/(2 sqrt(2)).
    full = exp(hurwitz(0, mpf("0.5"), derivative=1))
    trunc = exp(hurwitz(0, mpf("1.5"), derivative=1))
    assert abs(full - 1 / sqrt(2)) < tol; n += 1
    assert abs(trunc - 1 / (2 * sqrt(2))) < tol; n += 1
    assert abs(full - trunc) > mpf("0.3"); n += 1
    assert abs(full / trunc - 2) < tol; n += 1
    # (iv) Index-range ambiguity, shifted quadratic tower:
    # a = 1/2 gives 1/2; a = 3/2 gives 1/8.
    fullq = exp(2 * hurwitz(0, mpf("0.5"), derivative=1))
    truncq = exp(2 * hurwitz(0, mpf("1.5"), derivative=1))
    assert abs(fullq - mpf("0.5")) < tol; n += 1
    assert abs(truncq - mpf("0.125")) < tol; n += 1
    assert abs(fullq - truncq) > mpf("0.3"); n += 1
    assert abs(fullq / truncq - 4) < tol; n += 1
    # (v) The refinement: seven fields, the five old ones retained,
    # scale and index range added; neither new field is derivable
    # from the old five (parts (i)-(iv) are the exhibited proof).
    assert len(FIELDS) == 7 and len(FIELDS5) == 5; n += 1
    assert all(f in FIELDS for f in FIELDS5); n += 1
    assert "operator-scale" in FIELDS and "mode-index-range" in FIELDS; n += 1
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
    r = honest_records()[0]; r["record_fields"] = list(FIELDS5); forged.append(r)
    r = honest_records()[0]; r["record_fields"] = [f for f in FIELDS if f != "operator-scale"]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = [f for f in FIELDS if f != "mode-index-range"]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = [f for f in FIELDS if f != "named-source"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_identification_record_refined: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

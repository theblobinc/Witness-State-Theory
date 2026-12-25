"""T15.1: the identification record, sixth attempt -- the
ten-field type of Section 11.6.38 is still not sufficient as
stated, and no record is supplied.

Section 11.6.41, Proposition 11.6ao. Section 11.6.38 refined the
identification record's type to ten fields (named source,
background rho = 0 / R = 1, operator shape, operator scale, mode
index range, mode multiplicity profile, zero-mode treatment,
zeta prescription, determinant power, regularisation scale),
each necessary by an exhibited ambiguity. This suite shows the
ten-field type still coarse-grains one datum the prefactor
depends on:

  * spectral sign profile: the ten fields state the eigenvalue
    magnitudes' tower (shape k^2, scale, index range k >= 1,
    profile 1, primed, power 1, scale mu = 1) but no field states
    the SIGN of any eigenvalue. On the principal branch
    log(-k^2) = log(k^2) + i pi, replacing one positive eigenvalue
    +k^2 by -k^2 changes zeta_O'(0) by exactly -i pi and leaves
    zeta_O(0) = -1/2 unchanged (each mode contributes 1 at t = 0
    either way), so a tower with n_- negative modes has
    zeta_O'(0) = -log(2 pi) - i pi n_- and
    det' = exp(log(2 pi) + i pi n_-) = (-1)^{n_-} 2 pi. Hence
    A^2 = 1/(2 pi) for the all-positive tower (the value of
    Sections 11.6.26--11.6.38), A^2 = -1/(2 pi) with one negative
    mode (at k = 1 or at k = 2 -- the count, not the position,
    decides the sign), and A^2 = 1/(2 pi) again with two negative
    modes: the prefactor's sign is exactly (-1)^{n_-}, over
    identical stated fields. The finite products show the same
    split at every truncation: prod_{k=1}^N (sign_k k^2)
    = (-1)^{n_-} (N!)^2. A negative mode is the bounce case --
    the prefactor acquires the sign (at half power, the factor i)
    that makes an instanton prefactor a decay width rather than
    a real correction -- so the sign is physical data, not a
    convention the stated fields fix.

Conclusion: the record type refines to eleven fields -- the ten
of Section 11.6.38 retained verbatim, with spectral sign profile
added. No record of even the ten-field type is supplied
(Section 11.6.26(iv): a record is an external computation's
output, admitted as a cited trusted leaf; finite checks validate
form, they do not originate one), so a fortiori no eleven-field
record is supplied. A record may assert this outcome only with
status "record-type-refined-to-eleven-fields-no-record-supplied",
record_supplied False, operator_identified / prefactor_computed /
leaf_constructed False, record_fields exactly the eleven fields
above, and missing_inputs exactly
["fluctuation-operator-identification-record"].
"""
from mpmath import mp, mpf, mpc, zeta, sqrt, pi, log, exp

mp.dps = 50

FIELDS = ["named-source", "background-rho0-R1", "operator-shape",
          "operator-scale", "mode-index-range",
          "mode-multiplicity-profile", "zero-mode-treatment",
          "zeta-prescription", "determinant-power",
          "regularisation-scale", "spectral-sign-profile"]
FIELDS10 = ["named-source", "background-rho0-R1", "operator-shape",
            "operator-scale", "mode-index-range",
            "mode-multiplicity-profile", "zero-mode-treatment",
            "zeta-prescription", "determinant-power",
            "regularisation-scale"]


def check_record(rec):
    if set(rec) != {"format", "status", "record_supplied",
                    "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0", "leaf_constructed",
                    "record_fields", "missing_inputs"}:
        return False
    if rec["format"] != "wst-fluct-op-record6-v1":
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
    return rec["status"] == "record-type-refined-to-eleven-fields-no-record-supplied"


def honest_records():
    base = {"format": "wst-fluct-op-record6-v1",
            "status": "record-type-refined-to-eleven-fields-no-record-supplied",
            "record_supplied": False,
            "operator_identified_for_wrapped_D0": False,
            "prefactor_computed_for_wrapped_D0": False,
            "leaf_constructed": False,
            "record_fields": list(FIELDS),
            "missing_inputs": ["fluctuation-operator-identification-record"]}
    return [dict(base, record_fields=list(FIELDS),
                 missing_inputs=list(base["missing_inputs"]))
            for _ in range(4)]


def signed_deriv(zp, neg):
    """zeta_O'(0) for the tower with negative modes at the k in neg:
    start from 2*zeta_R'(0) (all-positive) and replace each flipped
    mode's derivative contribution -log(k^2) by -log(-k^2)
    = -log(k^2) - i pi (principal branch); magnitudes cancel, each
    flip contributes exactly -i pi."""
    d = mpc(2 * zp)
    for k in neg:
        d += (-log(mpf(k * k)) - mpc(0, pi)) - (-log(mpf(k * k)))
    return d


def main():
    n = 0
    tol = mpf(10) ** -38
    # (i) Base tower: zeta_R(0) = -1/2, 2*zeta_R'(0) = -log(2 pi).
    z0 = zeta(0)
    assert abs(z0 + mpf(1) / 2) < tol; n += 1
    zp = zeta(0, derivative=1)
    assert abs(2 * zp + log(2 * pi)) < tol; n += 1
    # (ii) Signed towers: zeta_O(0) = -1/2 for every sign profile
    # (each mode contributes (sign * k^2)^0 = 1 at t = 0), while
    # zeta_O'(0) = -log(2 pi) - i pi n_- and det' = (-1)^n_- 2 pi,
    # A^2 = (-1)^n_- / (2 pi) at power 1, mu = 1.
    profiles = [[], [1], [2], [1, 2], [1, 2, 3], [3]]
    dets = []
    for neg in profiles:
        nm = len(neg)
        d = signed_deriv(zp, neg)
        assert abs(d - (-log(2 * pi) - mpc(0, pi * nm))) < tol; n += 1
        det = exp(-d)
        expect = (2 * pi) if nm % 2 == 0 else (-2 * pi)
        assert abs(det - expect) < tol; n += 1
        a2 = 1 / det
        assert abs(a2 - (mpf(1) / (2 * pi) if nm % 2 == 0 else -mpf(1) / (2 * pi))) < tol; n += 1
        dets.append(det)
    # Position does not matter, count does: [1] and [2] agree,
    # [] and [1,2] agree, [1] and [1,2,3] agree in sign.
    assert abs(dets[1] - dets[2]) < tol; n += 1
    assert abs(dets[0] - dets[3]) < tol; n += 1
    assert abs(dets[1] - dets[4]) < tol; n += 1
    # Exact ratio between the one-negative and all-positive
    # prefactors is -1.
    assert abs((1 / dets[1]) / (1 / dets[0]) + 1) < tol; n += 1
    # (iii) Finite products in exact integer arithmetic:
    # prod_{k=1}^N sign_k k^2 = (-1)^n_- (N!)^2.
    from math import factorial
    for N in range(1, 9):
        base = factorial(N) ** 2
        p_pos = 1
        p_one = 1
        p_two = 1
        for k in range(1, N + 1):
            p_pos *= k * k
            p_one *= (-k * k) if k == 1 else (k * k)
            p_two *= (-k * k) if k in (1, 2) else (k * k)
        assert p_pos == base; n += 1
        assert p_one == -base; n += 1
        assert p_two == (base if N >= 2 else -base); n += 1
    # (iv) The refinement: eleven fields; the ten of Section
    # 11.6.38 are retained verbatim and spectral sign profile
    # is new.
    assert len(FIELDS) == 11 and len(FIELDS10) == 10; n += 1
    assert all(f in FIELDS for f in FIELDS10); n += 1
    assert "spectral-sign-profile" in FIELDS; n += 1
    assert "spectral-sign-profile" not in FIELDS10; n += 1
    assert FIELDS[:10] == FIELDS10; n += 1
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
    r = honest_records()[0]; r["record_fields"] = list(FIELDS10); forged.append(r)
    r = honest_records()[0]; r["record_fields"] = [f for f in FIELDS if f != "spectral-sign-profile"]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = [f for f in FIELDS if f != "regularisation-scale"]; forged.append(r)
    r = honest_records()[0]; r["status"] = "record-type-refined-to-ten-fields-no-record-supplied"; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_identification_record_sixth: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

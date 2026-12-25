"""T12.1: the identification record, third attempt -- the
seven-field type of Section 11.6.29 is still not sufficient as
stated, and no record is supplied.

Section 11.6.32, Proposition 11.6af. Section 11.6.29 refined the
identification record's type to seven fields (named source,
background rho = 0 / R = 1, operator shape, operator scale, mode
index range, mode multiplicity, zeta prescription), each necessary
by an exhibited ambiguity. This suite shows the seven-field type
still coarse-grains two data the prefactor depends on:

  * zero-mode treatment: none of the seven fields states whether
    a zero eigenvalue in the stated index range is removed (the
    primed determinant) or retained. For the scalar Laplacian on
    S^1 at R = 1 (eigenvalues k^2, k in Z), the primed spectral
    zeta is 2*zeta_R(2t), its derivative at 0 is -2 log(2 pi), and
    A^2 = 1/(4 pi^2). Retaining the zero mode makes every finite
    symmetric product exactly 0 (the k = 0 factor), so the
    determinant is 0 and no finite A^2 exists. The linear tower
    over k >= 0 shows the same split: products over k = 1..N give
    N!, the product including k = 0 is 0 at every N. Priming is a
    choice -- the removed mode becomes the collective coordinate
    whose measure Convention UJ then fixes -- not a consequence
    of the other seven fields.
  * multiplicity profile: the multiplicity field, as typed in
    Section 11.6.29, is a single integer. The tower lambda_k = k^2
    (k >= 1) with multiplicity 1 at every mode gives
    A^2 = 1/(2 pi). The same shape, scale, index range and zeta
    prescription with one extra mode at k = 2 (multiplicity
    profile 1 except m(2) = 2) gives A^2 = 1/(8 pi), exactly a
    factor 4 smaller; an extra mode at k = 3 gives 1/(18 pi),
    a factor 9. A scalar multiplicity cannot state either profile
    (both have asymptotic density 1, and "1" is false at the
    exceptional mode), so the field must be retyped as a profile
    -- a function on the index range.

Conclusion: the record type refines to eight fields -- the seven
of Section 11.6.29 retained in name, with mode multiplicity
retyped as a multiplicity profile, and zero-mode treatment added.
No record of even the seven-field type is supplied
(Section 11.6.26(iv): a record is an external computation's
output, admitted as a cited trusted leaf; finite checks validate
form, they do not originate one), so a fortiori no eight-field
record is supplied. A record may assert this outcome only with
status "record-type-refined-to-eight-fields-no-record-supplied",
record_supplied False, operator_identified / prefactor_computed /
leaf_constructed False, record_fields exactly the eight fields
above, and missing_inputs exactly
["fluctuation-operator-identification-record"].
"""
from fractions import Fraction
from math import factorial

from mpmath import mp, mpf, zeta, sqrt, pi, exp, log

mp.dps = 50

FIELDS = ["named-source", "background-rho0-R1", "operator-shape",
          "operator-scale", "mode-index-range",
          "mode-multiplicity-profile", "zero-mode-treatment",
          "zeta-prescription"]
FIELDS7 = ["named-source", "background-rho0-R1", "operator-shape",
           "operator-scale", "mode-index-range", "mode-multiplicity",
           "zeta-prescription"]


def check_record(rec):
    if set(rec) != {"format", "status", "record_supplied",
                    "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0", "leaf_constructed",
                    "record_fields", "missing_inputs"}:
        return False
    if rec["format"] != "wst-fluct-op-record3-v1":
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
    return rec["status"] == "record-type-refined-to-eight-fields-no-record-supplied"


def honest_records():
    base = {"format": "wst-fluct-op-record3-v1",
            "status": "record-type-refined-to-eight-fields-no-record-supplied",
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
    # (i) Zero-mode treatment, scalar Laplacian on S^1 at R = 1:
    # primed spectral zeta 2*zeta_R(2t); A^2 = exp(zeta_O'(0))
    # = exp(4*zeta_R'(0)) = 1/(4 pi^2).
    primed = exp(4 * zeta(0, derivative=1))
    assert abs(primed - 1 / (4 * pi ** 2)) < tol; n += 1
    # Retaining the zero mode: every finite symmetric product over
    # -N..N of k^2 is exactly 0 (the k = 0 factor); the primed
    # finite products are (N!)^4, nonzero and pairwise distinct.
    seen = set()
    for N in range(1, 9):
        with_zero = 1
        for k in range(-N, N + 1):
            with_zero *= k * k
        assert with_zero == 0; n += 1
        without = 1
        for k in range(-N, N + 1):
            if k != 0:
                without *= k * k
        assert without == factorial(N) ** 4; n += 1
        assert without not in seen; seen.add(without); n += 1
    # (ii) Zero-mode treatment, linear tower over k >= 0: the
    # product over k = 1..N is N! (the truncations of
    # Section 11.6.26(iii)); including k = 0 gives 0 at every N.
    for N in range(1, 9):
        prod = 1
        for k in range(1, N + 1):
            prod *= k
        assert prod == factorial(N); n += 1
        assert prod * 0 == 0; n += 1
    # The primed zeta value for this tower (Hurwitz/Riemann at
    # a = 1) is the finite 1/sqrt(2 pi) of Section 11.6.26 -- the
    # zeta prescription primes silently; the treatment is a datum.
    assert abs(exp(zeta(0, derivative=1)) - 1 / sqrt(2 * pi)) < tol; n += 1
    # (iii) Multiplicity profile, base tower: lambda_k = k^2,
    # k >= 1, multiplicity 1 everywhere: A^2 = exp(2*zeta_R'(0))
    # = 1/(2 pi).
    base = exp(2 * zeta(0, derivative=1))
    assert abs(base - 1 / (2 * pi)) < tol; n += 1
    # One extra mode at k = 2 (eigenvalue 4): the spectral zeta
    # gains the term 4^-t, whose derivative at 0 is -log 4, so
    # A^2 = 1/(8 pi), exactly a factor 4 below the base.
    extra2 = exp(2 * zeta(0, derivative=1) - log(4))
    assert abs(extra2 - 1 / (8 * pi)) < tol; n += 1
    assert abs(base / extra2 - 4) < tol; n += 1
    # One extra mode at k = 3 (eigenvalue 9): A^2 = 1/(18 pi),
    # exactly a factor 9 below the base.
    extra3 = exp(2 * zeta(0, derivative=1) - log(9))
    assert abs(extra3 - 1 / (18 * pi)) < tol; n += 1
    assert abs(base / extra3 - 9) < tol; n += 1
    # The three values are pairwise separated.
    vals = [base, extra2, extra3]
    for i in range(len(vals)):
        for j in range(i + 1, len(vals)):
            assert abs(vals[i] - vals[j]) > mpf("0.01"); n += 1
    # (iv) No scalar multiplicity states the exceptional profiles:
    # their asymptotic densities are exactly (N+1)/N -> 1, the same
    # as the constant profile, at every finite N; and the scalar
    # "1" disagrees with the profile at the exceptional mode.
    for N in (1, 2, 3, 5, 10, 50, 100):
        density = Fraction(N + 1, N)
        assert density == 1 + Fraction(1, N); n += 1
        assert density != 1; n += 1
    profile2 = {k: 1 for k in range(1, 21)}
    profile2[2] = 2
    assert profile2[2] != 1 and profile2[3] == 1; n += 1
    assert sum(profile2.values()) == 21; n += 1
    # (v) The refinement: eight fields; the six untouched fields of
    # the seven-field type are retained verbatim, the scalar
    # multiplicity field is replaced by the profile field, and
    # zero-mode treatment is new.
    assert len(FIELDS) == 8 and len(FIELDS7) == 7; n += 1
    retained = [f for f in FIELDS7 if f != "mode-multiplicity"]
    assert all(f in FIELDS for f in retained); n += 1
    assert "mode-multiplicity" not in FIELDS; n += 1
    assert "mode-multiplicity-profile" in FIELDS; n += 1
    assert "zero-mode-treatment" in FIELDS; n += 1
    assert "zero-mode-treatment" not in FIELDS7; n += 1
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
    r = honest_records()[0]; r["record_fields"] = list(FIELDS7); forged.append(r)
    r = honest_records()[0]; r["record_fields"] = [f for f in FIELDS if f != "zero-mode-treatment"]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = ["mode-multiplicity" if f == "mode-multiplicity-profile" else f for f in FIELDS]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = [f for f in FIELDS if f != "named-source"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_identification_record_third: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

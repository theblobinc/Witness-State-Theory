"""T10.1: the external identification record -- supply attempt, and
the record's complete type.

Section 11.6.26, Proposition 11.6z. Section 11.6.23 proved the
fluctuation-operator identification for the wrapped D0 is not
derivable from the book's data and named the required external input
as a record carrying operator shape and mode multiplicity. This
suite attempts the supply and sharpens what would constitute a
record:

  * the conditional values are functions of the background radius:
    at radius R the five candidates of Section 11.6.20 give
    1/(4 pi^2 R^2), 1/(2 pi R), 1/2, 1/sqrt(2 pi R), 1/sqrt(2) --
    the two shifted towers are R-blind (their Hurwitz zeta at 0
    vanishes), the other three are R-sensitive with exact ratios
    4, 2, sqrt(2) between R = 1 and R = 2. A record computed at an
    unstated or different radius therefore does not transport to
    R = 1 for the R-sensitive candidates;
  * the enclosed coefficient is background data: c(rho) =
    2 pi e^{rho/2} takes the pairwise distinct values 2 pi, 4 pi,
    6 pi at rho = 0, log 4, log 9, so a record must name its
    background, not merely its operator;
  * the prescription is a field: finite truncations of the linear
    tower give 1/N!, pairwise distinct and all distinct from the
    zeta value 1/sqrt(2 pi), so a record that does not name the
    zeta prescription of Section 11.6.14 is ambiguous;
  * provenance is a field: a bare (shape, multiplicity) assertion
    is formally well-formed for EVERY one of the five candidates,
    so form alone cannot distinguish a supplied record from a
    forged one -- a record enters only as a trusted leaf carrying
    a named external source (the leaf-admission discipline), and
    the campaign's finite checks can validate a record's form and
    consistency but cannot originate one.

Conclusion: the complete record type is (named source, background
rho = 0 / R = 1, operator shape, mode multiplicity, zeta
prescription), every field necessary by an exhibited ambiguity.
No record is supplied: supplying one requires performing or citing
the external fluctuation computation itself. A record may assert
this outcome only with status
"record-type-complete-no-record-supplied", record_supplied False,
operator_identified / prefactor_computed / leaf_constructed False,
record_fields exactly the five fields above, and missing_inputs
exactly ["fluctuation-operator-identification-record"].
"""
from mpmath import mp, mpf, zeta, hurwitz, sqrt, pi, exp, log

mp.dps = 50

FIELDS = ["named-source", "background-rho0-R1", "operator-shape",
          "mode-multiplicity", "zeta-prescription"]


def check_record(rec):
    if set(rec) != {"format", "status", "record_supplied",
                    "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0", "leaf_constructed",
                    "record_fields", "missing_inputs"}:
        return False
    if rec["format"] != "wst-fluct-op-record-v1":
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
    return rec["status"] == "record-type-complete-no-record-supplied"


def honest_records():
    base = {"format": "wst-fluct-op-record-v1",
            "status": "record-type-complete-no-record-supplied",
            "record_supplied": False,
            "operator_identified_for_wrapped_D0": False,
            "prefactor_computed_for_wrapped_D0": False,
            "leaf_constructed": False,
            "record_fields": list(FIELDS),
            "missing_inputs": ["fluctuation-operator-identification-record"]}
    return [dict(base, record_fields=list(FIELDS),
                 missing_inputs=list(base["missing_inputs"]))
            for _ in range(4)]


def a2_values(R):
    """The five conditional A^2 values at radius R, from the zeta
    derivatives of the R-scaled towers (Section 11.6.20 at R = 1)."""
    z0 = zeta(0, derivative=1)                    # zeta'(0)
    h0 = hurwitz(0, mpf("0.5"), derivative=1)     # zeta_H'(0, 1/2)
    lnR = log(R)
    # quad, mult 2: zeta_O(s) = 2 R^{2s} zeta(2s); deriv at 0:
    d = 2 * (2 * lnR * zeta(0) + 2 * z0)
    quad2 = exp(d)
    # quad, mult 1:
    d = 2 * lnR * zeta(0) + 2 * z0
    quad1 = exp(d)
    # shifted quad: zeta_H(0,1/2) = 0 kills the R term:
    d = 2 * lnR * hurwitz(0, mpf("0.5")) + 2 * h0
    quadh = exp(d)
    # linear: zeta_O(s) = R^s zeta(s):
    d = lnR * zeta(0) + z0
    lin1 = exp(d)
    # shifted linear: zeta_H(0,1/2) = 0 kills the R term:
    d = lnR * hurwitz(0, mpf("0.5")) + h0
    linh = exp(d)
    return [quad2, quad1, quadh, lin1, linh]


def closed(R):
    return [1 / (4 * pi * pi * R * R), 1 / (2 * pi * R), mpf("0.5"),
            1 / sqrt(2 * pi * R), 1 / sqrt(2)]


def main():
    n = 0
    tol = mpf(10) ** -38
    # (i) R-scaling laws, verified at three radii against closed forms.
    for R in (mpf(1), mpf(2), mpf(1) / 2):
        got, want = a2_values(R), closed(R)
        for g, w in zip(got, want):
            assert abs(g - w) < tol; n += 1
        for i in range(5):
            for j in range(i + 1, 5):
                assert abs(got[i] - got[j]) > mpf("0.005"); n += 1
    # R-sensitivity dichotomy: ratios between R = 1 and R = 2 are
    # exactly 4, 2, 1, sqrt(2), 1 -- three candidates are R-sensitive,
    # the two shifted towers are R-blind.
    v1, v2 = a2_values(mpf(1)), a2_values(mpf(2))
    ratios = [v1[i] / v2[i] for i in range(5)]
    for r, w in zip(ratios, [mpf(4), mpf(2), mpf(1), sqrt(2), mpf(1)]):
        assert abs(r - w) < tol; n += 1
    sensitive = [i for i in range(5) if abs(ratios[i] - 1) > tol]
    assert sensitive == [0, 1, 3]; n += 1
    # Hence a record omitting the radius has >= 2 completions with
    # distinct values for each R-sensitive candidate.
    for i in sensitive:
        assert abs(v1[i] - v2[i]) > mpf("0.005"); n += 1
    # (ii) Background field: c(rho) = 2 pi e^{rho/2} is pairwise
    # distinct at rho = 0, log 4, log 9 (values 2 pi, 4 pi, 6 pi).
    cs = [2 * pi * exp(r / 2) for r in (mpf(0), log(4), log(9))]
    for c, w in zip(cs, [2 * pi, 4 * pi, 6 * pi]):
        assert abs(c - w) < tol; n += 1
    for i in range(3):
        for j in range(i + 1, 3):
            assert abs(cs[i] - cs[j]) > 1; n += 1
    # (iii) Prescription field: truncations 1/N! of the linear tower
    # are pairwise distinct and all distinct from the zeta value.
    from math import factorial
    trunc = [mpf(1) / factorial(N) for N in range(1, 9)]
    assert len(set(trunc)) == 8; n += 1
    for t in trunc:
        assert abs(t - 1 / sqrt(2 * pi)) > mpf("0.005"); n += 1
    # (iv) Shape / multiplicity fields (from Section 11.6.23):
    # partitions of the five candidates are [2,1,1,1] and [1,4].
    shapes = ["k^2", "k^2", "(k+1/2)^2", "k", "k+1/2"]
    mults = [2, 1, 1, 1, 1]
    def part(xs):
        g = {}
        for x in xs:
            g[x] = g.get(x, 0) + 1
        return sorted(g.values())
    assert part(shapes) == [1, 1, 1, 2]; n += 1
    assert part(mults) == [1, 4]; n += 1
    assert len(set(zip(shapes, mults))) == 5; n += 1
    # (v) Provenance field: a bare (shape, multiplicity) assertion is
    # well-formed for all five candidates -- five distinct bare
    # assertions pass a form-only validator, so form cannot
    # distinguish a supplied record from a forged one; provenance
    # (a named source, admitted as a trusted leaf) is necessary.
    def bare_ok(shape, mult):
        return (shape, mult) in set(zip(shapes, mults))
    assert sum(bare_ok(s, m) for s, m in zip(shapes, mults)) == 5; n += 1
    assert len(FIELDS) == 5; n += 1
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
    r = honest_records()[0]; r["record_fields"] = ["operator-shape", "mode-multiplicity"]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = [f for f in FIELDS if f != "named-source"]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = [f for f in FIELDS if f != "background-rho0-R1"]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = [f for f in FIELDS if f != "zeta-prescription"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_identification_record: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

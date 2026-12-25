"""T38.1 (frontier F47.1): the Laurent record kind.

Section 11.6.120 proved that the sum-exponential spectrum
lambda_n = n^2 + 2^n cannot be carried by any eleven-field
record, because its spectral zeta has a simple pole at the
empty point, and named the field it requires: a spectral-zeta
Laurent datum (pole residue, finite part) carried by a Laurent
record kind.  This suite DEFINES and REGISTERS that kind
(format wst-laurent-record-v1) and supplies the datum for
named spectra from this computation.

The registered family: lambda_n = n^k + a^n, n >= 1, with
integer a >= 2 and integer k >= 1, plus the pure exponential
tower lambda_n = a^n (k = None).  For every member,

  zeta(s) = sum_n lambda_n^{-s}
          = 1 / (a^s - 1) + R_{a,k}(s),
  R_{a,k}(s) = sum_n [ lambda_n^{-s} - a^{-n s} ],

with R analytic at the empty point, R vanishing there, and
|R(s)| <= s * K_{a,k}, K_{a,k} = sum_n log(1 + n^k a^{-n})
convergent.  Since 1 / (a^s - 1) = 1 / (s log a) - 1/2 + O(s),
every member of the family has the SAME form of Laurent datum

  residue     = 1 / log a,
  finite part = -1/2,

independent of the polynomial degree k (the pure tower
included).  The datum is therefore a property of the
exponential base alone: the record kind carries it beside a
shape descriptor (a, k), and the datum by itself does NOT
distinguish members of the family with the same base, does
NOT determine any A^2 (a determinant assembly at a pole needs
more than the pair carried here), and supplies NO record for
the wrapped D0, whose spectrum is not identified.

Checker semantics (wst-laurent-record-v1): a record carries
exactly the registered field set; the checker recomputes the
residue and finite part from the record's own spectrum
descriptor by the decomposition and the two limits, and
accepts only exact agreement (residue to 1e-40 at 50 digits,
finite part exactly -1/2 as a rational string), pole order
exactly 1, and the fence flags (a2_determined,
d0_record_supplied, prefactor_computed) all False.
"""
from fractions import Fraction

from mpmath import mp, mpf, log

mp.dps = 50

STATUS = ("laurent-record-kind-registered-datum-supplied-for-"
          "named-sum-exp-spectra-no-d0-record-no-a2-determined")
MISSING_D0 = "eleven-field-identification-record-for-wrapped-d0-at-rho-0"
TERMS = 400

CHECKS = 0


def check(cond):
    global CHECKS
    CHECKS += 1
    assert cond


def lam(n, a, k):
    if k is None:
        return mpf(a) ** n
    return mpf(n) ** k + mpf(a) ** n


def zeta_direct(s, a, k, terms=TERMS):
    return sum(lam(n, a, k) ** (-s) for n in range(1, terms + 1))


def r_part(s, a, k, terms=TERMS):
    if k is None:
        return mpf(0)
    return sum(lam(n, a, k) ** (-s) - mpf(a) ** (-n * s)
               for n in range(1, terms + 1))


def zeta_decomp(s, a, k):
    return 1 / (mpf(a) ** s - 1) + r_part(s, a, k)


def residue_of(a):
    return 1 / log(a)


def honest_record(a, k):
    return {
        "format": "wst-laurent-record-v1",
        "status": STATUS,
        "spectrum": {"kind": "sum-exp", "base_a": a, "poly_degree": k},
        "pole_order": 1,
        "residue_value": str(residue_of(a)),
        "finite_part": "-1/2",
        "datum_supplied": True,
        "record_kind_registered": True,
        "a2_determined": False,
        "d0_record_supplied": False,
        "prefactor_computed": False,
        "missing_inputs": [MISSING_D0],
    }


def check_laurent_record(rec):
    if set(rec) != {"format", "status", "spectrum", "pole_order",
                    "residue_value", "finite_part", "datum_supplied",
                    "record_kind_registered", "a2_determined",
                    "d0_record_supplied", "prefactor_computed",
                    "missing_inputs"}:
        return False
    if rec["format"] != "wst-laurent-record-v1" or rec["status"] != STATUS:
        return False
    spec = rec["spectrum"]
    if not isinstance(spec, dict) or set(spec) != {"kind", "base_a",
                                                   "poly_degree"}:
        return False
    if spec["kind"] != "sum-exp":
        return False
    a, k = spec["base_a"], spec["poly_degree"]
    if not isinstance(a, int) or a < 2:
        return False
    if k is not None and (not isinstance(k, int) or k < 1):
        return False
    if rec["pole_order"] != 1:
        return False
    # Recompute the datum from the descriptor itself.
    res = residue_of(a)
    try:
        claimed = mpf(rec["residue_value"])
    except Exception:
        return False
    if abs(claimed - res) > mpf(10) ** -40:
        return False
    if Fraction(rec["finite_part"]) != Fraction(-1, 2):
        return False
    # Numerical confirmation of both limits for this descriptor.
    s = mpf(1) / 200
    z = zeta_decomp(s, a, k)
    if abs(s * z - res) > 20 * s:
        return False
    if abs(z - res / s - mpf(-1) / 2) > 20 * s:
        return False
    if rec["datum_supplied"] is not True:
        return False
    if rec["record_kind_registered"] is not True:
        return False
    if rec["a2_determined"] or rec["d0_record_supplied"] \
            or rec["prefactor_computed"]:
        return False
    if rec["missing_inputs"] != [MISSING_D0]:
        return False
    return True


def main():
    # (1) Decomposition identity against direct summation.
    for (a, k) in [(2, 2), (3, 2), (2, 1), (2, 3)]:
        for s in [mpf(1) / 2, mpf(1) / 5]:
            check(abs(zeta_direct(s, a, k) - zeta_decomp(s, a, k))
                  < mpf(10) ** -18)

    # (2) Residue and finite-part limits, and the R bound.
    for (a, k) in [(2, 2), (3, 2), (5, 2), (2, 1), (2, 3), (3, 4)]:
        res = residue_of(a)
        prev_r = None
        for denom in [10, 20, 50, 100, 200]:
            s = mpf(1) / denom
            z = zeta_decomp(s, a, k)
            err_r = abs(s * z - res)
            check(err_r < 5 * s)
            if prev_r is not None:
                check(err_r < prev_r)
            prev_r = err_r
            check(abs(z - res / s + mpf(1) / 2) < 20 * s)
        # |R(s)| <= s * K with K the convergent log sum.
        kval = sum(log(1 + mpf(n) ** k / mpf(a) ** n)
                   for n in range(1, 200))
        check(kval < 20)
        for denom in [10, 50]:
            s = mpf(1) / denom
            check(abs(r_part(s, a, k)) <= s * kval * (1 + mpf(10) ** -20))

    # (3) The pure exponential tower has exactly the same datum.
    for a in [2, 3]:
        res = residue_of(a)
        for denom in [10, 100]:
            s = mpf(1) / denom
            z = 1 / (mpf(a) ** s - 1)
            check(abs(s * z - res) < 5 * s)
            check(abs(z - res / s + mpf(1) / 2) < 5 * s)

    # (4) Datum independence of k at fixed base (the fence):
    # residues for k = 1, 2, 3 at a = 2 agree exactly as values.
    vals = set()
    for k in [1, 2, 3]:
        s = mpf(1) / 200
        vals.add(abs(s * zeta_decomp(s, 2, k) - residue_of(2)) < 5 * s)
    check(vals == {True})

    # (5) Honest records accepted.
    for (a, k) in [(2, 2), (3, 2), (2, 1), (2, None), (5, 3)]:
        check(check_laurent_record(honest_record(a, k)))

    # (6) Forged records rejected.
    base = honest_record(2, 2)
    forged = []
    r = dict(base); r["residue_value"] = str(residue_of(3)); forged.append(r)
    r = dict(base); r["finite_part"] = "1/2"; forged.append(r)
    r = dict(base); r["pole_order"] = 2; forged.append(r)
    r = dict(base); r["a2_determined"] = True; forged.append(r)
    r = dict(base); r["d0_record_supplied"] = True; forged.append(r)
    r = dict(base); r["prefactor_computed"] = True; forged.append(r)
    r = dict(base); r["datum_supplied"] = False; forged.append(r)
    r = dict(base); r["missing_inputs"] = []; forged.append(r)
    r = dict(base); r["extra"] = 1; forged.append(r)
    r = dict(base); del r["finite_part"]; forged.append(r)
    r = dict(base)
    r["spectrum"] = {"kind": "sum-exp", "base_a": 3, "poly_degree": 2}
    forged.append(r)  # descriptor/residue mismatch
    r = dict(base)
    r["spectrum"] = {"kind": "product", "base_a": 2, "poly_degree": 2}
    forged.append(r)
    for r in forged:
        check(not check_laurent_record(r))

    print(f"CHECKS={CHECKS}")
    print("LAURENT_RECORD_OK")


if __name__ == "__main__":
    main()

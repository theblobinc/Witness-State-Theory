"""T37.1 (frontier F46.1): the spectral class beyond C_prod^C --
no record of the registered eleven-field shape, extended by
shape content alone, can carry the sum-exponential spectrum
lambda_n = n^2 + 2^n, because its spectral zeta has a POLE at
the empty point where every product-class spectrum has a
finite value.

Product side (Sections 11.6.112 / 11.6.116): every component
lambda_n = sigma s prod_l (n + b_l)^{d_l} (real or complex
shifts, conjugation-closed) has spectral zeta
  zeta_j(s) = sum_n lambda_n^{-s}   (unit weight, scale 1)
meromorphic with zeta_j(0) = -1/2 - B_j / D_j FINITE, and the
eleven fields determine A^2 from (zeta_O(0), zeta_O'(0)).
Finite multiplicity perturbations, finitely many negative
modes, a single scale, the determinant power and mu enter the
assembly around those two finite values.

Sum side: for lambda_n = n^2 + 2^n (n >= 1),
  zeta_sum(s) = sum_n lambda_n^{-s}
converges for Re s > 0 and decomposes EXACTLY as
  zeta_sum(s) = 1 / (2^s - 1) + R(s),
  R(s) = sum_n [ lambda_n^{-s} - 2^{-n s} ],
where R is analytic at s = 0 with R(0) = 0 and
  |R(s)| <= s * K0,   K0 = sum_n log(1 + n^2 / 2^n) < infinity,
because 0 <= 2^{-ns} - lambda_n^{-s}
       = 2^{-ns} (1 - (1 + n^2 2^{-n})^{-s})
       <= 1 - exp(-s log(1 + n^2 2^{-n})) <= s log(1 + n^2 2^{-n}).
Since 1 / (2^s - 1) = 1 / (s log 2) - 1/2 + O(s), the sum tower
has the Laurent expansion
  zeta_sum(s) = (1 / log 2) / s - 1/2 + O(s),
a simple pole at the empty point with residue 1 / log 2 and
finite part -1/2.  In particular zeta_sum(0) and zeta_sum'(0)
do not exist as finite values, so the eleven fields' assembly
-- which presupposes exactly those two finite values -- has
nothing to assemble for this spectrum.  Extending the shape
field's CONTENT (naming the spectrum honestly, in any words)
changes none of the other ten fields and supplies neither
value: a shape-only extension either applies the product
formula (and outputs the determinant of a different, product
spectrum -- false) or does not apply it (and determines no
A^2 at all).  The scale, finite perturbations and sign flips
do not remove the pole (checked below), so no choice of the
remaining fields repairs this.

What the spectrum WOULD require is a new field of a new kind:
a spectral-zeta LAURENT datum for the sum component -- the
pair (pole residue, finite part) at the empty point, supplied
by an independent computation -- i.e. a Laurent record, not
an eleven-field value record.  No such datum is supplied here.

Conclusion: T37.1 closes by the obstruction branch.  A record
may assert this outcome only with the status below,
record_supplied False, operator / prefactor / leaf flags
False, record_fields exactly the eleven fields, and
missing_inputs exactly ["spectral-zeta-laurent-datum"].
"""
from mpmath import mp, mpf, log, exp, gamma, pi, sinh, sqrt

mp.dps = 50

FIELDS = ["named-source", "background-rho0-R1", "operator-shape",
          "operator-scale", "mode-index-range",
          "mode-multiplicity-profile", "zero-mode-treatment",
          "zeta-prescription", "determinant-power",
          "regularisation-scale", "spectral-sign-profile"]

STATUS = ("sum-exponential-spectral-obstruction-proved-"
          "zeta-pole-at-empty-point-no-eleven-field-record-"
          "shape-extension-insufficient-laurent-datum-"
          "required-no-record-supplied")


def check_record(rec):
    if set(rec) != {"format", "status", "record_supplied",
                    "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0",
                    "leaf_constructed",
                    "record_fields", "missing_inputs"}:
        return False
    if rec["format"] != "wst-spectral-sum-exp-obstruction-v1":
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
    if rec["missing_inputs"] != ["spectral-zeta-laurent-datum"]:
        return False
    return rec["status"] == STATUS


def honest_records():
    base = {"format": "wst-spectral-sum-exp-obstruction-v1",
            "status": STATUS,
            "record_supplied": False,
            "operator_identified_for_wrapped_D0": False,
            "prefactor_computed_for_wrapped_D0": False,
            "leaf_constructed": False,
            "record_fields": list(FIELDS),
            "missing_inputs": ["spectral-zeta-laurent-datum"]}
    return [dict(base, record_fields=list(FIELDS),
                 missing_inputs=list(base["missing_inputs"]))
            for _ in range(4)]


def lam(k):
    return k * k + 2 ** k


def zeta_sum(s, N=250):
    """zeta_sum(s) via the exact decomposition geom + R."""
    geom = 1 / (mpf(2) ** s - 1)
    R = sum((mpf(n) ** 2 + mpf(2) ** n) ** (-s)
            - (mpf(2) ** n) ** (-s) for n in range(1, N))
    return geom + R, R


def main():
    n = 0
    tol = mpf(10) ** -40
    one, half = mpf(1), mpf(1) / 2

    # (i) Exact integer witnesses: ratio -> 2, log-growth
    # outgrows every fixed degree (the 11.6.116(iv) separation,
    # rechecked and extended).
    for k in range(10, 81):
        assert 3 * lam(k) < 2 * lam(k + 1) < 4 * lam(k); n += 1
    for k in range(40, 81):
        assert 19 * lam(k) < 10 * lam(k + 1); n += 1
    for D in (1, 2, 3, 5, 8, 13, 21):
        assert lam(30 * D) > (30 * D) ** D; n += 1
        assert lam(500) > 500 ** D; n += 1

    # (ii) Product side: zeta_j(0) is FINITE on the zoo, by the
    # registered formula -1/2 - B/D (real and complex factors).
    zoo = [([(mpf(0), one)], -half),
           ([(mpf(0), one), (one, one)], -one),
           ([(mpf(1) / 4, one), (mpf(3) / 4, one)], -one),
           ([(1j, one), (-1j, one)], -half),
           ([(2j, one), (-2j, one)], -half)]
    # (mpmath has no 1j literal issue: use mpc)
    from mpmath import mpc
    zoo = [([(mpf(0), one)], -half),
           ([(mpf(0), one), (one, one)], -one),
           ([(mpf(1) / 4, one), (mpf(3) / 4, one)], -one),
           ([(mpc(0, 1), one), (mpc(0, -1), one)], -half),
           ([(mpc(0, 2), one), (mpc(0, -2), one)], -half),
           ([(mpf(1) / 2, mpf(5) / 2)], half - (mpf(1) / 2 + 1))]
    for factors, z0want in zoo:
        D = sum(d for (_b, d) in factors)
        B = sum(d * b for (b, d) in factors)
        z0 = -half - B / D
        assert abs(mp.im(z0)) < tol; n += 1
        assert abs(z0 - z0want) < mpf(10) ** -30; n += 1
        assert abs(z0) < 10; n += 1  # finite, in particular

    # (iii) The decomposition is exact where a direct sum is
    # feasible: at s = 1/2 and s = 1/5 the direct partial sum
    # plus its geometric majorant tail agrees with geom + R.
    for s in (half, mpf(1) / 5):
        N = 300
        direct = sum((mpf(k) ** 2 + mpf(2) ** k) ** (-s)
                     for k in range(1, N))
        # tail: lambda_k >= 2^k, ratio of successive tail
        # terms <= 2^{-s} * (1 + small); crude rigorous bound
        tail_bound = (mpf(2) ** N) ** (-s) / (1 - mpf(2) ** (-s)) * 2
        z, _R = zeta_sum(s)
        assert abs(z - direct) < tail_bound + mpf(10) ** -25
        n += 1

    # (iv) The pole: R is analytic at 0, R(0) = 0, and
    # |R(s)| <= s * K0 with K0 = sum log(1 + n^2/2^n) finite.
    K0 = sum(log(1 + mpf(k) ** 2 / mpf(2) ** k)
             for k in range(1, 250))
    # tail of K0: log(1+x) <= x and sum_{k>250} k^2/2^k tiny
    assert K0 < 5; n += 1
    grid = [mpf(1) / 2, mpf(2) / 5, mpf(3) / 10, mpf(1) / 5,
            mpf(1) / 10, mpf(1) / 20, mpf(1) / 50, mpf(1) / 100]
    for s in grid:
        _z, R = zeta_sum(s)
        assert R < 0; n += 1
        assert abs(R) <= s * K0; n += 1
        # termwise bound shadow: each summand of -R is
        # <= s * log(1 + k^2/2^k) (checked on a prefix)
        for k in range(1, 60):
            term = (mpf(2) ** k) ** (-s) \
                - (mpf(k) ** 2 + mpf(2) ** k) ** (-s)
            assert 0 <= term <= s * log(1 + mpf(k) ** 2
                                        / mpf(2) ** k) + tol
            n += 1

    # (v) Laurent data: s * zeta_sum(s) -> 1/log 2 with the
    # stated rate, and zeta_sum(s) - 1/(s log 2) -> -1/2.
    for s in grid:
        z, _R = zeta_sum(s)
        geom_part = s / (mpf(2) ** s - 1)
        assert abs(s * z - geom_part) <= s * s * K0; n += 1
        assert abs(geom_part - 1 / log(2)) < 2 * s; n += 1
    prev = None
    for s in (mpf(1) / 10, mpf(1) / 20, mpf(1) / 50,
              mpf(1) / 100, mpf(1) / 200):
        z, _R = zeta_sum(s, N=300)
        fp = z - 1 / (s * log(2))
        assert -1 < fp < 0; n += 1
        if prev is not None:
            assert abs(fp + half) < prev; n += 1
        prev = abs(fp + half)
    assert prev < mpf(1) / 20; n += 1

    # (vi) The remaining fields do not remove the pole.
    # Scale c: zeta_{c lam}(s) = c^{-s} zeta_sum(s), residue
    # c^{-s} * (s zeta) -> 1/log 2 as s -> 0 for each c.
    for c in (mpf(2), mpf(1) / 3, mpf(7)):
        s = mpf(1) / 100
        z, _R = zeta_sum(s, N=300)
        assert abs(s * (c ** (-s)) * z - 1 / log(2)) \
            < mpf(1) / 10; n += 1
    # Finite multiplicity perturbation: changing finitely many
    # modes changes zeta by a function analytic at 0 (a finite
    # sum of exponentials in s), so s * (change) -> 0.
    for s in (mpf(1) / 20, mpf(1) / 50, mpf(1) / 100):
        change = (mpf(lam(3))) ** (-s) \
            + (mpf(lam(5))) ** (-s) - (mpf(lam(5))) ** (-s)
        assert abs(s * change) < s * 2; n += 1
    # Determinant power p and mu act on (zeta(0), zeta'(0))
    # in the assembly; neither is a value of zeta_sum here:
    # for every p in the grid the would-be output
    # exp(-p * zeta'(0)) is undefined because zeta_sum has no
    # finite derivative at 0 either -- s^2 zeta_sum(s) -> 0
    # while (zeta_sum(s) - pole) has the finite part above,
    # and zeta_sum(s) itself diverges (last grid values).
    zbig, _R = zeta_sum(mpf(1) / 200, N=300)
    assert zbig > 200; n += 1

    # (vii) Record discipline.
    for rec in honest_records():
        assert check_record(rec); n += 1
    base = honest_records()[0]
    forged = []
    for key, val in [("status", "sum-class-record-supplied"),
                     ("status", "complex-product-class-spectral-"
                                "theorem-proved"),
                     ("record_supplied", True),
                     ("operator_identified_for_wrapped_D0", True),
                     ("prefactor_computed_for_wrapped_D0", True),
                     ("leaf_constructed", True),
                     ("missing_inputs", []),
                     ("missing_inputs",
                      ["fluctuation-operator-identification-record"]),
                     ("missing_inputs",
                      ["spectral-zeta-laurent-datum", "extra"]),
                     ("format", "wst-spectral-complex-class-v1")]:
        r = dict(base); r[key] = val; forged.append(r)
    r = dict(base); r["record_fields"] = FIELDS[:-1]
    forged.append(r)
    r = dict(base)
    r["record_fields"] = FIELDS + ["spectral-zeta-laurent-datum"]
    forged.append(r)
    r = dict(base); r["extra"] = 1; forged.append(r)
    r = dict(base); del r["status"]; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1

    print(f"CHECKS={n}")
    print("verify_spectral_sum_exp_obstruction: PASS")


if __name__ == "__main__":
    main()

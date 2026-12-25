"""T36.1 (frontier F45.1): the spectral class beyond C_prod --
the eleven-field type of Sections 11.6.8/11.6.112 is sufficient
on the COMPLEX product class C_prod^C, which strictly extends
C_prod, and a named eigenvalue-wise sum spectrum outside even
C_prod^C has its product record FALSE, not underdetermined.

Complex product class C_prod^C: spectra that are finite unions
over components j = 1..J of
  lambda_n = sigma * s * prod_l (n + b_{j,l})^{d_{j,l}},  n >= 1,
with factors l = 1..L_j, COMPLEX shifts b_{j,l} with
Re b_{j,l} > -1, real degrees d_{j,l} > 0, the factor multiset
of each component closed under complex conjugation (so every
lambda_n is real and positive), a single scale s > 0 and sign
sigma per component carried by the sign profile, and positive
integer component weights w_j; the profile carries finitely
many multiplicity perturbations, finitely many negative modes,
the zero mode primed out, the zeta determinant (principal
branch) at power p and regularisation scale mu.

Claim: on C_prod^C the same eleven fields determine A^2
completely, by the same formulas as C_prod, now read in C:
per unit-weight component, with D_j = sum_l d_{j,l} and
B_j = sum_l d_{j,l} b_{j,l} (real, by conjugation closure):
  zeta_j(0)  = -1/2 - B_j / D_j,
  zeta_j'(0) = sum_l d_{j,l} (log Gamma(b_{j,l} + 1)
                              - (1/2) log(2 pi)),
with log Gamma the DLMF principal branch (mpmath loggamma).
M(0), M'(0), zeta_O and A^2 assemble exactly as in C_prod.

Headline case: lambda_n = n^2 + 1 -- the eigenvalue-wise sum
of the product components n^2 and 1, and the boundary case of
Section 11.6.112(iv) -- is the component with conjugate
factors (b, d) = (i, 1), (-i, 1): zeta(0) = -1/2 and
det' = 2 sinh(pi) exactly (checked two ways: the Gamma-pair
formula, via |Gamma(1+i)|^2 = pi / sinh(pi), and the finite
Gamma-product extraction).  Further anchors:
(n+1)^2 + 1 has det' = sinh(pi); n^2 + 4 has det' = sinh(2 pi).

Outside even C_prod^C: lambda_n = n^2 + 2^n, the
eigenvalue-wise sum of the product component n^2 and the
exponential component 2^n (unrelated factors).  Every product
component (real or complex) has lambda_{n+1} / lambda_n -> 1
and log lambda_n / log n -> D_j finite; the sum tower has
lambda_{n+1} / lambda_n -> 2.  A product record for it is
therefore false, not underdetermined; it demands no twelfth
field either, only an honest shape field.

Conclusion: the eleven-field typing extends from C_prod to
C_prod^C; n^2 + 1 is inside; the sum-exponential tower is
outside with its product record false.  No record is
supplied.  A record may assert this outcome only with status
"complex-product-class-spectral-theorem-proved-n2plus1-"
"inside-sum-exponential-tower-false-no-record-supplied",
record_supplied False, operator / prefactor / leaf flags
False, record_fields exactly the eleven fields, and
missing_inputs exactly
["fluctuation-operator-identification-record"].
"""
from itertools import product as iproduct

from mpmath import (mp, mpf, mpc, pi, log, exp, gamma, sqrt,
                    sinh, bernoulli)

mp.dps = 50

FIELDS = ["named-source", "background-rho0-R1", "operator-shape",
          "operator-scale", "mode-index-range",
          "mode-multiplicity-profile", "zero-mode-treatment",
          "zeta-prescription", "determinant-power",
          "regularisation-scale", "spectral-sign-profile"]

STATUS = ("complex-product-class-spectral-theorem-proved-"
          "n2plus1-inside-sum-exponential-tower-false-"
          "no-record-supplied")


def check_record(rec):
    if set(rec) != {"format", "status", "record_supplied",
                    "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0", "leaf_constructed",
                    "record_fields", "missing_inputs"}:
        return False
    if rec["format"] != "wst-spectral-complex-class-v1":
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
    base = {"format": "wst-spectral-complex-class-v1",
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


def comp_zeta0(factors):
    D = sum(d for (_b, d) in factors)
    B = sum(d * b for (b, d) in factors)
    return -mpf(1) / 2 - B / D


def comp_mp(factors):
    """zeta_j'(0) at unit scale for one component (complex)."""
    return sum(d * (mp.loggamma(b + 1) - log(2 * pi) / 2)
               for (b, d) in factors)


def comp_det(factors):
    return exp(-comp_mp(factors))


def eig(factors, n):
    v = mpc(1)
    for (b, d) in factors:
        v *= (mpf(n) + b) ** d
    return v


def mode_mult(weights, perts, j, n):
    m = weights[j]
    for (jj, nn, delta) in perts:
        if jj == j and nn == n:
            m += delta
    return m


def a2_from_fields(components, s, perts, negs, power, mu):
    M0 = mpf(0)
    Mp0 = mpc(0)
    for j, (factors, w) in enumerate(components):
        M0 += w * comp_zeta0(factors)
        Mp0 += w * comp_mp(factors)
    for (j, n, delta) in perts:
        M0 += delta
        Mp0 += -delta * log(eig(components[j][0], n))
    nneg = sum(mode_mult([w for (_f, w) in components], perts, j, n)
               for (j, n) in negs)
    zp0 = -log(mpf(s)) * M0 + Mp0 - mpc(0, pi * nneg)
    det = exp(-zp0) * mpf(mu) ** (-2 * M0)
    return det ** (-power)


def logdet_extract(factors, N=200):
    """Independent assembly: finite Gamma product with the
    N-dependent Stirling terms subtracted (complex shifts);
    returns log det'."""
    tot = mpc(0)
    for (b, d) in factors:
        a = b + 1
        z = mpf(N) + a
        lg = mp.loggamma(z) - mp.loggamma(a)
        asym = (z - mpf(1) / 2) * log(z) - z
        for m in range(1, 7):
            asym += bernoulli(2 * m) / ((2 * m) * (2 * m - 1)
                                         * z ** (2 * m - 1))
        tot += d * (lg - asym)
    return tot


def conj_closed(factors):
    fac = list(factors)
    for (b, d) in fac:
        if abs(mp.im(b)) > 0:
            if not any(abs(bb - mp.conj(b)) == 0 and dd == d
                       for (bb, dd) in fac):
                return False
    return True


def main():
    n = 0
    tol = mpf(10) ** -38
    one = mpf(1)
    half = mpf(1) / 2
    iu = mpc(0, 1)

    # Component zoo: (factors, zeta0 closed value or None,
    # det closed value or None).  All conjugation-closed.
    zoo = [
        ([(iu, one), (-iu, one)], -half, 2 * sinh(pi)),
        ([(1 + iu, one), (1 - iu, one)], -mpf(3) / 2, sinh(pi)),
        ([(2 * iu, one), (-2 * iu, one)], -half, sinh(2 * pi)),
        ([(half + iu, one), (half - iu, one)], -one, None),
        ([(iu, mpf(2)), (-iu, mpf(2)), (mpf(0), one)], None, None),
        ([(mpf(0), one), (one, one)], mpf(-1), 2 * pi),
        ([(mpf(1) / 4, one), (mpf(3) / 4, one)], mpf(-1), None),
    ]

    # (0) Conjugation closure, reality and positivity of the
    # eigenvalues, zeta(0) formula and determinant formula per
    # component, against the independent Gamma extraction.
    for (factors, z0want, detwant) in zoo:
        assert conj_closed(factors); n += 1
        for k in range(1, 9):
            v = eig(factors, k)
            assert abs(mp.im(v)) < tol and mp.re(v) > 0; n += 1
        z0 = comp_zeta0(factors)
        assert abs(mp.im(z0)) < tol; n += 1
        if z0want is not None:
            assert abs(z0 - z0want) < tol; n += 1
        zp = comp_mp(factors)
        assert abs(mp.im(zp)) < mpf(10) ** -40; n += 1
        ld = logdet_extract(factors)
        assert abs(ld - (-zp)) < mpf(10) ** -25; n += 1
        if detwant is not None:
            assert abs(comp_det(factors) - detwant) \
                < detwant * mpf(10) ** -30; n += 1

    # (i) Headline: n^2 + 1 is the (i,1),(-i,1) component; its
    # first six eigenvalues, zeta(0) = -1/2, det' = 2 sinh(pi),
    # the last also via |Gamma(1+i)|^2 = pi / sinh(pi).
    n21 = [(iu, one), (-iu, one)]
    assert [eig(n21, k) for k in range(1, 7)] == \
        [mpc(x) for x in (2, 5, 10, 17, 26, 37)]; n += 1
    assert abs(comp_zeta0(n21) - (-half)) < tol; n += 1
    gabs = gamma(1 + iu) * gamma(1 - iu)
    assert abs(gabs - pi / sinh(pi)) < mpf(10) ** -40; n += 1
    assert abs(comp_det(n21) - 2 * sinh(pi)) \
        < 2 * sinh(pi) * mpf(10) ** -40; n += 1
    # eigenvalue-wise sum reading: n^2 + 1 = n^2 + 1 termwise
    for k in range(1, 51):
        assert eig(n21, k) == mpc(k * k + 1); n += 1

    # (ii) n^2 + 1 is outside C_prod (recheck of 11.6.112(iv)):
    # no two-factor real component on the rational shift grid
    # matches its first six values, and b1 + b2 = 0, b1 b2 = 1
    # is impossible over R since (b1+b2)^2 >= 4 b1 b2 fails.
    assert mpf(0) ** 2 < 4 * one; n += 1
    target2 = [mpf(k) ** 2 + 1 for k in range(1, 7)]
    gridb = [mpf(0), mpf(1) / 4, half, mpf(3) / 4, one,
             mpf(5) / 4, mpf(3) / 2, mpf(2)]
    sep2 = 0
    for b1 in gridb:
        for b2 in gridb:
            vals = [(mpf(k) + b1) * (mpf(k) + b2)
                    for k in range(1, 7)]
            assert max(abs(x - y) for x, y in zip(vals, target2)) \
                > mpf(10) ** -6; sep2 += 1
    n += sep2

    # (iii) Real slice: C_prod^C restricted to real shifts
    # reproduces C_prod's formulas and anchors (the sum tower
    # of 11.6.112(ii) among them).
    sumfac = [(mpf(0), one), (one, one)]
    assert abs(comp_det(sumfac) - 2 * pi) < 2 * pi * mpf(10) ** -40
    n += 1
    for b in [mpf(0), mpf(1) / 4, half, mpf(3) / 4]:
        for d in [half, one, mpf(7) / 4, mpf(2), sqrt(5), mpf(13)]:
            fac = [(b, d)]
            expect = (2 * pi) ** (d / 2) / gamma(b + 1) ** d
            assert abs(comp_det(fac) - expect) \
                < expect * mpf(10) ** -30; n += 1
            assert abs(comp_zeta0(fac) - (half - (b + 1))) < tol
            n += 1

    # (iv) Fields formula vs extraction assembly on a grid:
    # components x weights x scales x perturbation options
    # x sign profiles x powers x mu values.
    def a2_from_extract(components, s, perts, negs, power, mu):
        M0 = mpf(0)
        logdet = mpc(0)
        for j, (factors, w) in enumerate(components):
            M0 += w * comp_zeta0(factors)
            logdet += w * logdet_extract(factors)
        for (j, nn, delta) in perts:
            M0 += delta
            logdet += delta * log(eig(components[j][0], nn))
        for (j, nn) in negs:
            logdet += mode_mult([w for (_f, w) in components],
                                  perts, j, nn) * mpc(0, pi)
        logdet += M0 * log(mpf(s)) + (-2 * M0) * log(mpf(mu))
        return exp(logdet) ** (-power)

    comp_grid = [
        ([(iu, one), (-iu, one)], 1),
        ([(1 + iu, one), (1 - iu, one)], 1),
        ([(half + iu, one), (half - iu, one)], 2),
        ([(mpf(0), one), (one, one)], 1),
        ([(half, mpf(5) / 2)], 1),
    ]
    pert_options = [[], [(0, 2, 1)], [(0, 1, -1)], [(0, 3, 2)]]
    count = 0
    for comp, s, perts, negs, power, mu in iproduct(
            comp_grid, [mpf(1), mpf(2), mpf(1) / 3], pert_options,
            [[], [(0, 1)], [(0, 2)]],
            [mpf(1), half, mpf(-1)], [mpf(1), mpf(2)]):
        components = [comp]
        if any(mode_mult([comp[1]], perts, j, nn) < 0
               for (j, nn) in negs):
            continue
        x = a2_from_fields(components, s, perts, negs, power, mu)
        y = a2_from_extract(components, s, perts, negs, power, mu)
        assert abs(x - y) < mpf(10) ** -20 * max(one, abs(x))
        count += 1
    for s, power, mu in iproduct([mpf(1), mpf(2)], [one, half],
                                 [mpf(1), mpf(2)]):
        components = [comp_grid[0], comp_grid[3]]
        x = a2_from_fields(components, s, [], [], power, mu)
        y = a2_from_extract(components, s, [], [], power, mu)
        assert abs(x - y) < mpf(10) ** -20 * max(one, abs(x))
        count += 1
    assert count > 500; n += count

    # (v) The sum-exponential tower lambda_n = n^2 + 2^n lies
    # outside even C_prod^C, with the product record FALSE:
    # exact integer witnesses that its ratio tends to 2 while
    # every product component's ratio tends to 1, and that
    # log lambda_n / log n outgrows every fixed degree.
    def lam(k):
        return k * k + 2 ** k
    for k in range(10, 61):
        # ratio strictly between 3/2 and 2, increasing to 2
        assert 3 * lam(k) < 2 * lam(k + 1) < 4 * lam(k); n += 1
    for k in range(40, 61):
        assert 19 * lam(k) < 10 * lam(k + 1); n += 1
    # product components: ratio - 1 <= (D + o(1)) / n, here
    # checked as ratio < 1 + 6/n on the zoo at n >= 20 (each
    # zoo component has D <= 5 and shifts bounded by 2)
    for (factors, _z, _d) in zoo:
        D = sum(d for (_b, d) in factors)
        for k in range(20, 61):
            r = eig(factors, k + 1) / eig(factors, k)
            assert abs(r - 1) < (D + 2) / k; n += 1
    # log-growth separation at exact integer witnesses:
    # lam(k) > k^D for every D in the grid once k is large,
    # while a product component of degree D stays below
    # (k+3)^D * (its scale-free majorant) -- the finite shadow
    # of log lam(k) / log k -> infinity vs -> D.
    for D in (1, 2, 3, 5, 8, 13):
        assert lam(30 * D) > (30 * D) ** D; n += 1
        assert lam(400) > 400 ** D; n += 1

    # (vi) Record discipline.
    for rec in honest_records():
        assert check_record(rec); n += 1
    base = honest_records()[0]
    forged = []
    for key, val in [("status", "complex-class-theorem-proved"),
                     ("status", "product-class-spectral-theorem-proved-sum-tower-inside-no-record-supplied"),
                     ("record_supplied", True),
                     ("operator_identified_for_wrapped_D0", True),
                     ("prefactor_computed_for_wrapped_D0", True),
                     ("leaf_constructed", True),
                     ("missing_inputs", []),
                     ("missing_inputs", ["fluctuation-operator-identification-record", "extra"]),
                     ("format", "wst-spectral-product-class-v1")]:
        r = dict(base); r[key] = val; forged.append(r)
    r = dict(base); r["record_fields"] = FIELDS[:-1]; forged.append(r)
    r = dict(base); r["record_fields"] = FIELDS + ["factorisation"]
    forged.append(r)
    r = dict(base); r["extra"] = 1; forged.append(r)
    r = dict(base); del r["status"]; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1

    print(f"CHECKS={n}")
    print("verify_spectral_complex_class: PASS")


if __name__ == "__main__":
    main()

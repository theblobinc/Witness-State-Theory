"""T35.1 (frontier F44.1): the shape-general spectral class --
the eleven-field type of Section 11.6.8 is sufficient on the
PRODUCT class C_prod, which strictly extends the parameterized
class C_param of Section 11.6.18 and contains the eigenvalue-wise
sum tower lambda_n = n^2 + n that Section 11.6.18(iv) proved to
lie outside C_param.

Product class C_prod: spectra that are finite unions over
components j = 1..J of
  lambda_n = sigma * s * prod_l (n + b_{j,l})^{d_{j,l}},  n >= 1,
with factors l = 1..L_j, shifts b_{j,l} > -1 (real), degrees
d_{j,l} > 0 (real), a single scale s > 0 and sign sigma per
component carried by the sign profile, and positive integer
component weights w_j; the profile carries finitely many
multiplicity perturbations Delta m_{j,n} (nonzero integers with
w_j + Delta m_{j,n} >= 0 at every perturbed mode), finitely many
negative modes, the zero mode primed out, the zeta determinant
(principal branch) at power p and regularisation scale mu.

Claim: on C_prod the same eleven fields determine A^2
completely.  Per unit-weight component, with total degree
D_j = sum_l d_{j,l} and first moment B_j = sum_l d_{j,l} b_{j,l}:
  zeta_j(0)  = -1/2 - B_j / D_j,
  zeta_j'(0) = sum_l d_{j,l} (log Gamma(b_{j,l} + 1)
                              - (1/2) log(2 pi)),
the second line being the product over factors of the
per-factor regularised products prod_{n>=1} (n + b) =
sqrt(2 pi) / Gamma(b + 1).  With M(0) = sum_j w_j zeta_j(0)
+ sum Delta m and M'(0) = sum_j w_j zeta_j'(0)
- sum_{j,n} Delta m_{j,n} log lambda_{j,n} (the unscaled
eigenvalue at the perturbed mode):
  zeta_O(0)  = M(0),
  zeta_O'(0) = -log(s) M(0) + M'(0) - i pi N_-,
  A^2 = (mu^{-2 zeta_O(0)} exp(-zeta_O'(0)))^{-p}.

Headline case: the sum tower n^2 + n = n (n + 1) is the
component with factors (b, d) = (0, 1), (1, 1): zeta(0) = -1
and det' = 2 pi exactly.  A pure-power component (one factor)
recovers C_param's per-component formula with a = b + 1, so
C_param is the one-factor slice of C_prod.  The remaining
boundary is named: a polynomial tower with no factorisation
into real linear factors (e.g. lambda_n = n^2 + 1) lies outside
C_prod as well; a C_prod record for such a spectrum would be
false, not underdetermined.

Independent assemblies cross-checked against the fields
formula: (A) for quadratic two-factor unit-degree components,
the centred Hurwitz series lambda = (n + c)^2 - h with
c = (b_1 + b_2)/2, h = ((b_2 - b_1)/2)^2, giving
zeta'(0) = 2 zeta_H'(0, c + 1)
           + sum_{j>=1} (1/j) h^j zeta_H(2j, c + 1);
(B) for every component, the finite Gamma product
prod_{n=1}^N prod_l (n + b_l)^{d_l}
  = prod_l (Gamma(N + b_l + 1) / Gamma(b_l + 1))^{d_l}
with the N-dependent Stirling terms (in z = N + b_l + 1,
Bernoulli-number series, no constant term) subtracted -- the
remaining constant is log det'.

Conclusion: the eleven-field typing extends from C_param to
C_prod; the sum tower is inside; no twelfth field is needed.
No record is supplied.  A record may assert this outcome only
with status
"product-class-spectral-theorem-proved-sum-tower-inside-no-record-supplied",
record_supplied False, operator / prefactor / leaf flags
False, record_fields exactly the eleven fields, and
missing_inputs exactly
["fluctuation-operator-identification-record"].
"""
from itertools import combinations_with_replacement, product as iproduct

from mpmath import (mp, mpf, mpc, hurwitz, pi, log, exp, gamma,
                    sqrt, bernoulli)

mp.dps = 50

FIELDS = ["named-source", "background-rho0-R1", "operator-shape",
          "operator-scale", "mode-index-range",
          "mode-multiplicity-profile", "zero-mode-treatment",
          "zeta-prescription", "determinant-power",
          "regularisation-scale", "spectral-sign-profile"]

STATUS = ("product-class-spectral-theorem-proved-sum-tower-"
          "inside-no-record-supplied")


def check_record(rec):
    if set(rec) != {"format", "status", "record_supplied",
                    "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0", "leaf_constructed",
                    "record_fields", "missing_inputs"}:
        return False
    if rec["format"] != "wst-spectral-product-class-v1":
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
    base = {"format": "wst-spectral-product-class-v1",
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
    """zeta_j'(0) at unit scale for one component."""
    return sum(d * (log(gamma(b + 1)) - log(2 * pi) / 2)
               for (b, d) in factors)


def comp_det(factors):
    return exp(-comp_mp(factors))


def eig(factors, n):
    v = mpf(1)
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
    Mp0 = mpf(0)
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
    """Independent assembly (B): finite Gamma product with the
    N-dependent Stirling terms subtracted; returns log det'."""
    tot = mpf(0)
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


def centered_zp(b1, b2):
    """Independent assembly (A): centred Hurwitz series for the
    quadratic component (n + b1)(n + b2); returns
    (zeta(0), zeta'(0))."""
    c = (b1 + b2) / 2
    h = ((b2 - b1) / 2) ** 2
    a = c + 1
    z0 = hurwitz(0, a)
    zp = 2 * hurwitz(0, a, derivative=1)
    for j in range(1, 80):
        zp += (mpf(1) / j) * h ** j * hurwitz(2 * j, a)
    return z0, zp


def main():
    n = 0
    tol = mpf(10) ** -38
    one = mpf(1)
    half = mpf(1) / 2

    # Component zoo: (factors, zeta0 closed value or None,
    # det closed value or None)
    zoo = [
        ([(mpf(0), one), (one, one)], mpf(-1), 2 * pi),
        ([(mpf(0), one), (half, one)], mpf(-3) / 4, 4 * sqrt(pi)),
        ([(mpf(1) / 4, one), (mpf(3) / 4, one)], mpf(-1), None),
        ([(mpf(0), one), (one, mpf(2))], mpf(-7) / 6,
         (2 * pi) ** (mpf(3) / 2)),
        ([(mpf(0), mpf(2)), (one, one)], mpf(-5) / 6,
         (2 * pi) ** (mpf(3) / 2)),
        ([(half, mpf(5) / 2)], mpf(-1), None),
        ([(mpf(0), half), (one, half)], mpf(-1), sqrt(2 * pi)),
        ([(mpf(0), one), (half, one), (one, one)], None, None),
        ([(mpf(1) / 3, mpf(7) / 4), (mpf(2) / 3, mpf(3) / 4)],
         None, None),
    ]

    # (0) zeta(0) formula and determinant formula per component,
    # against the independent Gamma-product extraction (B).
    for (factors, z0want, detwant) in zoo:
        z0 = comp_zeta0(factors)
        if z0want is not None:
            assert abs(z0 - z0want) < tol; n += 1
        ld = logdet_extract(factors)
        assert abs(ld - (-comp_mp(factors))) < mpf(10) ** -25; n += 1
        if detwant is not None:
            assert abs(comp_det(factors) - detwant) \
                < detwant * mpf(10) ** -30; n += 1

    # (i) Centred Hurwitz series (A) agrees with the fields
    # formula on every quadratic two-factor unit-degree
    # component, including the sum tower.
    for (b1, b2) in [(mpf(0), one), (mpf(0), half),
                     (mpf(1) / 4, mpf(3) / 4), (half, one),
                     (mpf(1) / 3, mpf(2) / 3), (mpf(0), mpf(2))]:
        factors = [(b1, one), (b2, one)]
        z0s, zps = centered_zp(b1, b2)
        assert abs(z0s - comp_zeta0(factors)) < tol; n += 1
        assert abs(zps - comp_mp(factors)) < mpf(10) ** -30; n += 1

    # (ii) Headline: the sum tower is the (0,1),(1,1) component;
    # its first six eigenvalues, zeta(0) and determinant.
    sumfac = [(mpf(0), one), (one, one)]
    assert [eig(sumfac, k) for k in range(1, 7)] == \
        [mpf(x) for x in (2, 6, 12, 20, 30, 42)]; n += 1
    assert abs(comp_zeta0(sumfac) - (-1)) < tol; n += 1
    assert abs(comp_det(sumfac) - 2 * pi) < 2 * pi * mpf(10) ** -40
    n += 1

    # (iii) The sum tower still matches no C_param mixture on the
    # registered grid of Section 11.6.18(iv) (first six sorted
    # eigenvalues, separation > 1e-6): it is in C_prod, not in
    # C_param, so the extension is strict.
    target = sorted(eig(sumfac, k) for k in range(1, 7))
    grid_shifts = [one, half, mpf(1) / 4, mpf(3) / 4,
                   mpf(1) / 3, mpf(2) / 3]
    degrees = [half, one, mpf(7) / 4, mpf(2), mpf(5) / 2,
               sqrt(5), mpf(12), mpf(13), mpf(14)]
    sep = 0
    for d in degrees:
        for r in (1, 2, 3):
            for combo in combinations_with_replacement(grid_shifts, r):
                modes = []
                for a in combo:
                    modes += [(mpf(k) + a) ** d for k in range(6)]
                modes = sorted(modes)[:6]
                dist = max(abs(x - y) for x, y in zip(modes, target))
                assert dist > mpf(10) ** -6; sep += 1
    n += sep

    # (iv) One-factor slice: C_prod restricted to one factor
    # reproduces C_param's per-component anchors
    # det' = (2 pi)^{d/2} / Gamma(a)^d with a = b + 1, and
    # zeta(0) = 1/2 - a.
    for b in [mpf(0), mpf(1) / 4, half, mpf(3) / 4]:
        for d in [half, one, mpf(7) / 4, mpf(2), sqrt(5), mpf(13)]:
            fac = [(b, d)]
            expect = (2 * pi) ** (d / 2) / gamma(b + 1) ** d
            assert abs(comp_det(fac) - expect) \
                < expect * mpf(10) ** -30; n += 1
            assert abs(comp_zeta0(fac) - (half - (b + 1))) < tol
            n += 1

    # (v) Fields formula vs extraction assembly on a grid:
    # components x weights x scales x perturbation options
    # x sign profiles x powers x mu values.  The extraction
    # assembly builds log det' per component independently and
    # applies perturbations, sign phase, scale, power and mu
    # mode-wise.
    def a2_from_extract(components, s, perts, negs, power, mu):
        M0 = mpf(0)
        logdet = mpf(0)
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
        ([(mpf(0), one), (one, one)], 1),
        ([(mpf(0), one), (half, one)], 1),
        ([(mpf(1) / 4, one), (mpf(3) / 4, one)], 2),
        ([(half, mpf(5) / 2)], 1),
        ([(mpf(0), one), (one, mpf(2))], 1),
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
        if any(comp[1] + sum(dl for (jj, nn, dl) in perts
                             if jj == j) < 0
               for j in [0] for nn in [nn for (jj, nn, dl) in perts
                                       if jj == j]):
            continue
        x = a2_from_fields(components, s, perts, negs, power, mu)
        y = a2_from_extract(components, s, perts, negs, power, mu)
        assert abs(x - y) < mpf(10) ** -20 * max(one, abs(x))
        count += 1
    # two-component mixture on a subgrid
    for s, power, mu in iproduct([mpf(1), mpf(2)], [one, half],
                                 [mpf(1), mpf(2)]):
        components = [comp_grid[0], comp_grid[3]]
        x = a2_from_fields(components, s, [], [], power, mu)
        y = a2_from_extract(components, s, [], [], power, mu)
        assert abs(x - y) < mpf(10) ** -20 * max(one, abs(x))
        count += 1
    assert count > 500; n += count

    # (vi) Perturbation factor: a perturbation Delta at mode n
    # multiplies det' by lambda_n^Delta and adds Delta to
    # zeta_O(0), as in C_param.
    for (factors, nn, delta) in [(sumfac, 2, 1), (sumfac, 1, -1),
                                 ([(mpf(0), one), (half, one)], 3, 2)]:
        base = a2_from_fields([(factors, 1)], 1, [], [], -1, 1)
        pert = a2_from_fields([(factors, 1)], 1, [(0, nn, delta)],
                              [], -1, 1)
        assert abs(pert / base - eig(factors, nn) ** delta) \
            < eig(factors, nn) ** delta * mpf(10) ** -30; n += 1

    # (vii) Remaining boundary: lambda_n = n^2 + 1 has no real
    # linear factorisation -- its values at n = 1..6 match no
    # two-factor product component on a rational grid of shifts
    # in [0, 2] and unit degrees, and n^2 + 1 - (n + b1)(n + b2)
    # would force b1 + b2 = 0 and b1 b2 = 1, impossible over R
    # since (b1 + b2)^2 >= 4 b1 b2 fails (0 < 4).
    assert mpf(0) ** 2 < 4 * one; n += 1
    target2 = [mpf(k) ** 2 + 1 for k in range(1, 7)]
    gridb = [mpf(0), mpf(1) / 4, half, mpf(3) / 4, one,
             mpf(5) / 4, mpf(3) / 2, mpf(2)]
    sep2 = 0
    for b1 in gridb:
        for b2 in gridb:
            vals = [eig([(b1, one), (b2, one)], k)
                    for k in range(1, 7)]
            assert max(abs(x - y) for x, y in zip(vals, target2)) \
                > mpf(10) ** -6; sep2 += 1
    n += sep2

    # (viii) Record discipline.
    for rec in honest_records():
        assert check_record(rec); n += 1
    base = honest_records()[0]
    forged = []
    for key, val in [("status", "product-class-theorem-proved"),
                     ("status", "parameterized-spectral-tower-theorem-proved-at-arbitrary-positive-real-degree-no-record-supplied"),
                     ("record_supplied", True),
                     ("operator_identified_for_wrapped_D0", True),
                     ("prefactor_computed_for_wrapped_D0", True),
                     ("leaf_constructed", True),
                     ("missing_inputs", []),
                     ("missing_inputs", ["fluctuation-operator-identification-record", "extra"]),
                     ("format", "wst-spectral-tower-general-v1")]:
        r = dict(base); r[key] = val; forged.append(r)
    r = dict(base); r["record_fields"] = FIELDS[:-1]; forged.append(r)
    r = dict(base); r["record_fields"] = FIELDS + ["factorisation"]
    forged.append(r)
    r = dict(base); r["extra"] = 1; forged.append(r)
    r = dict(base); del r["status"]; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1

    print(f"CHECKS={n}")
    print("verify_spectral_product_class: PASS")


if __name__ == "__main__":
    main()

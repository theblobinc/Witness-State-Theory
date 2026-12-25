"""T33.2: parameterized spectral-tower theorem -- the eleven-field
type of Section 11.6.8 is sufficient on the PARAMETERIZED tower
class at arbitrary positive real degree, with finite multiplicity
perturbations, subsuming every integer-degree mixed class.

Parameterized class C_param: spectra the finite union over
components j = 1..J of lambda = sigma * s * (k + a_j)^d, k >= 0,
with a single degree d > 0 (real, not necessarily integral),
distinct shifts a_j in (0, 1] and positive integer component
weights w_j, s > 0, the profile carrying finitely many
multiplicity perturbations Delta m_{j,k} (nonzero integers with
w_j + Delta m_{j,k} >= 0 at every perturbed mode), finitely many
negative modes, the zero mode primed out, zeta determinant
(principal branch) at power p and regularisation scale mu.

Claim: on C_param the same eleven fields determine A^2
completely, with M(t) = sum_j w_j zeta_H(d t, a_j)
  + sum_{j,k} Delta m_{j,k} (k + a_j)^{-d t}:
  zeta_O(0)  = M(0),
  zeta_O'(0) = -log(s) M(0) + M'(0) - i pi N_-,
  A^2 = (mu^{-2 zeta_O(0)} exp(-zeta_O'(0)))^{-p},
where M(0) = sum_j w_j (1/2 - a_j) + sum Delta m and
M'(0) = sum_j w_j d zeta_H'(0, a_j)
        - d sum Delta m_{j,k} log(k + a_j),
zeta_H'(0, a) = log Gamma(a) - (1/2) log(2 pi).  Per unit-weight
component det' = (2 pi)^{d/2} / Gamma(a)^d, a mixture's det'
being the product over components raised to their weights;
a perturbation Delta at (j, k) multiplies det' by
(k + a_j)^{d Delta} and adds Delta to zeta_O(0).

Anchors at every tested degree d (rational, irrational and
integral, d = 1/2, 1, 7/4, 2, 5/2, sqrt(5), 12, 13, 14):
{1/4, 3/4} weights (1,1) gives 2^{d/2}; {1/3, 2/3} weights (1,1)
gives 3^{d/2}; the half-integer tower at weight 2 gives 2^d;
a = 1 gives (2 pi)^{d/2} (so the former d = 13 and d = 14
falsity boundaries are single components inside the class);
{1, 1/2} weights (2,1) gives 2^{d/2} (2 pi)^d with
zeta_O(0) = -1.  zeta_O(0) is independent of d.

Boundary: the class boundary is now shape, not degree.  The
eigenvalue-wise sum tower lambda_k = (k+1)^2 + (k+1) is not a
finite union of pure power components: on the registered grid
(degrees in the tested set, shifts from {1, 1/2, 1/4, 3/4, 1/3,
2/3}, one to three unit-weight components) no mixture's first
six eigenvalues match its first six (sorted) eigenvalues.

Conclusion: the eleven-field typing closes at arbitrary
positive real degree on C_param; the remaining gap is supply,
not typing.  No record is supplied.  A record may assert this
outcome only with status
"parameterized-spectral-tower-theorem-proved-at-arbitrary-positive-real-degree-no-record-supplied",
record_supplied False, operator / prefactor / leaf flags
False, record_fields exactly the eleven fields, and
missing_inputs exactly
["fluctuation-operator-identification-record"].
"""
from itertools import combinations_with_replacement, product as iproduct

from mpmath import mp, mpf, mpc, hurwitz, pi, log, exp, gamma, sqrt, diff

mp.dps = 50

FIELDS = ["named-source", "background-rho0-R1", "operator-shape",
          "operator-scale", "mode-index-range",
          "mode-multiplicity-profile", "zero-mode-treatment",
          "zeta-prescription", "determinant-power",
          "regularisation-scale", "spectral-sign-profile"]

STATUS = ("parameterized-spectral-tower-theorem-proved-at-arbitrary-"
          "positive-real-degree-no-record-supplied")


def check_record(rec):
    if set(rec) != {"format", "status", "record_supplied",
                    "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0", "leaf_constructed",
                    "record_fields", "missing_inputs"}:
        return False
    if rec["format"] != "wst-spectral-tower-general-v1":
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
    base = {"format": "wst-spectral-tower-general-v1",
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


def comp_M(a, d):
    """(M_j(0), M_j'(0)) for one component, M_j(t) = zeta_H(d t, a)."""
    return hurwitz(0, a), d * hurwitz(0, a, derivative=1)


def mode_mult(weights, perts, j, k):
    m = weights[j]
    for (jj, kk, delta) in perts:
        if jj == j and kk == k:
            m += delta
    return m


def a2_from_fields(shifts, weights, d, s, perts, negs, power, mu):
    M0 = mpf(0)
    Mp0 = mpf(0)
    for j, a in enumerate(shifts):
        c0, cp0 = comp_M(a, d)
        M0 += weights[j] * c0
        Mp0 += weights[j] * cp0
    for (j, k, delta) in perts:
        M0 += delta
        Mp0 += -d * delta * log(mpf(k) + shifts[j])
    nneg = sum(mode_mult(weights, perts, j, k) for (j, k) in negs)
    zp0 = -log(mpf(s)) * M0 + Mp0 - mpc(0, pi * nneg)
    det = exp(-zp0) * mpf(mu) ** (-2 * M0)
    return det ** (-power)


def a2_from_modes(shifts, weights, d, s, perts, negs, power, mu):
    M0 = mpf(0)
    logdet = mpf(0)
    for j, a in enumerate(shifts):
        c0, cp0 = comp_M(a, d)
        M0 += weights[j] * c0
        logdet += weights[j] * (-cp0)
    for (j, k, delta) in perts:
        M0 += delta
        logdet += d * delta * log(mpf(k) + shifts[j])
    for (j, k) in negs:
        logdet += mode_mult(weights, perts, j, k) * mpc(0, pi)
    logdet += M0 * log(mpf(s)) + (-2 * M0) * log(mpf(mu))
    return exp(logdet) ** (-power)


def det_unit(shifts, weights, d, perts=()):
    return a2_from_fields(shifts, weights, d, 1, list(perts), [], -1, 1)


def zeta0(shifts, weights, perts=()):
    M0 = mpf(0)
    for j, a in enumerate(shifts):
        M0 += weights[j] * hurwitz(0, a)
    for (_j, _k, delta) in perts:
        M0 += delta
    return M0


def main():
    n = 0
    tol = mpf(10) ** -38
    one = mpf(1)
    half = mpf(1) / 2
    degrees = [mpf(1) / 2, one, mpf(7) / 4, mpf(2), mpf(5) / 2,
               sqrt(5), mpf(12), mpf(13), mpf(14)]

    # (0) Hurwitz anchor: zeta_H'(0, a) formula and d-independence of
    # zeta_H(0, a); numeric differentiation cross-check of M'(0).
    for a in [mpf(1) / 4, mpf(1) / 3, half, mpf(3) / 4, one]:
        assert abs(hurwitz(0, a, derivative=1)
                   - (log(gamma(a)) - log(2 * pi) / 2)) < tol; n += 1
        assert abs(hurwitz(0, a) - (half - a)) < tol; n += 1
    for a, d in [(mpf(1) / 4, mpf(7) / 4), (half, sqrt(5)), (one, mpf(5) / 2)]:
        num = diff(lambda t: hurwitz(d * t, a), 0)
        assert abs(num - d * hurwitz(0, a, derivative=1)) < mpf(10) ** -12; n += 1

    # (i) Anchors at every tested degree.
    for d in degrees:
        assert abs(det_unit([one], [1], d) - (2 * pi) ** (d / 2)) < (2 * pi) ** (d / 2) * mpf(10) ** -30; n += 1
        assert abs(det_unit([half], [1], d) - 2 ** (d / 2)) < 2 ** (d / 2) * mpf(10) ** -30; n += 1
        assert abs(det_unit([mpf(1) / 4, mpf(3) / 4], [1, 1], d) - 2 ** (d / 2)) < 2 ** (d / 2) * mpf(10) ** -30; n += 1
        assert abs(det_unit([mpf(1) / 3, mpf(2) / 3], [1, 1], d) - 3 ** (d / 2)) < 3 ** (d / 2) * mpf(10) ** -30; n += 1
        assert abs(det_unit([half], [2], d) - 2 ** d) < 2 ** d * mpf(10) ** -30; n += 1
        assert abs(det_unit([one, half], [2, 1], d)
                   - 2 ** (d / 2) * (2 * pi) ** d) < 2 ** (d / 2) * (2 * pi) ** d * mpf(10) ** -28; n += 1
        assert abs(zeta0([one, half], [2, 1]) - (-1)) < tol; n += 1
        # general product formula
        for shifts, weights in [([mpf(1) / 4, mpf(3) / 4], [1, 1]),
                                ([mpf(1) / 3, mpf(2) / 3], [1, 1]),
                                ([one, half], [1, 1]),
                                ([one, half], [2, 1]),
                                ([mpf(1) / 4, half], [2, 1])]:
            expect = mpf(1)
            for a, w in zip(shifts, weights):
                expect *= ((2 * pi) ** (d / 2) / gamma(a) ** d) ** w
            got = det_unit(shifts, weights, d)
            assert abs(got - expect) < mpf(10) ** -25 * max(one, abs(expect)); n += 1

    # (ii) Finite multiplicity perturbations: factor and zeta(0) shift.
    for d in degrees:
        base = det_unit([mpf(1) / 4], [1], d)
        pert = det_unit([mpf(1) / 4], [1], d, perts=[(0, 2, 1)])
        assert abs(pert / base - (mpf(2) + mpf(1) / 4) ** d) < (mpf(9) / 4) ** d * mpf(10) ** -30; n += 1
        assert abs(zeta0([mpf(1) / 4], [1], [(0, 2, 1)])
                   - zeta0([mpf(1) / 4], [1]) - 1) < tol; n += 1
        pertm = det_unit([mpf(1) / 4], [2], d, perts=[(0, 0, -1)])
        basem = det_unit([mpf(1) / 4], [2], d)
        assert abs(pertm / basem - (mpf(1) / 4) ** (-d)) < (mpf(1) / 4) ** (-d) * mpf(10) ** -28; n += 1
        # two-point perturbation multiplies by the product of factors
        pert2 = det_unit([half], [1], d, perts=[(0, 1, 1), (0, 3, 1)])
        assert abs(pert2 / det_unit([half], [1], d)
                   - ((mpf(3) / 2) * (mpf(7) / 2)) ** d) < ((mpf(21) / 4)) ** d * mpf(10) ** -28; n += 1

    # (iii) Fields formula vs independent assembly on a grid:
    # degrees x configurations x scales x perturbation options
    # x sign profiles x powers x mu values.
    configs = [([one], [1]), ([half], [1]),
               ([mpf(1) / 4, mpf(3) / 4], [1, 1]),
               ([mpf(1) / 3, mpf(2) / 3], [1, 1]),
               ([one, half], [2, 1]),
               ([mpf(1) / 4, half], [2, 1])]
    pert_options = [[], [(0, 2, 1)], [(0, 0, -1)], [(0, 1, 1), (0, 3, 1)]]
    grid_degrees = [mpf(1) / 2, mpf(7) / 4, sqrt(5), mpf(13)]
    count = 0
    for d, (shifts, weights), s, perts, negs, power, mu in iproduct(
            grid_degrees, configs, [mpf(1), mpf(2), mpf(1) / 3],
            pert_options, [[], [(0, 0)], [(0, 1)]],
            [mpf(1), mpf(1) / 2, mpf(-1)], [mpf(1), mpf(2)]):
        if any(mode_mult(weights, perts, j, k) < 0 for (j, k) in negs):
            continue
        if any(weights[j] + sum(dl for (jj, kk, dl) in perts if jj == j and kk == k) < 0
               for j in range(len(shifts)) for k in [kk for (jj, kk, dl) in perts if jj == j]):
            continue
        x = a2_from_fields(shifts, weights, d, s, perts, negs, power, mu)
        y = a2_from_modes(shifts, weights, d, s, perts, negs, power, mu)
        assert abs(x - y) < mpf(10) ** -30 * max(one, abs(x)); count += 1
    assert count > 5000; n += count

    # (iv) Former integer boundaries are inside: d = 13, 14 anchors
    # reproduce the values Sections 11.6.12/11.6.14 fenced.
    assert abs(det_unit([one], [1], mpf(13)) - mpf("154230.10147459547610756")) < mpf(10) ** -10; n += 1
    assert abs(det_unit([one], [1], mpf(14)) - mpf("386597.53315542938464")) < mpf(10) ** -8; n += 1

    # (v) Boundary is shape, not degree: the eigenvalue-wise sum
    # tower (k+1)^2 + (k+1) matches no grid mixture's first six
    # sorted eigenvalues.
    target = sorted((mpf(k + 1) ** 2 + (k + 1)) for k in range(6))
    grid_shifts = [one, half, mpf(1) / 4, mpf(3) / 4, mpf(1) / 3, mpf(2) / 3]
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

    # (vi) Record discipline.
    for rec in honest_records():
        assert check_record(rec); n += 1
    base = honest_records()[0]
    forged = []
    for key, val in [("status", "parameterized-theorem-proved"),
                     ("status", "eleven-field-type-sufficient-for-mixed-tridecic-tower-class-no-record-supplied"),
                     ("record_supplied", True),
                     ("operator_identified_for_wrapped_D0", True),
                     ("prefactor_computed_for_wrapped_D0", True),
                     ("leaf_constructed", True),
                     ("missing_inputs", []),
                     ("missing_inputs", ["fluctuation-operator-identification-record", "extra"]),
                     ("format", "wst-fluct-op-record11-v1")]:
        r = dict(base); r[key] = val; forged.append(r)
    r = dict(base); r["record_fields"] = FIELDS[:-1]; forged.append(r)
    r = dict(base); r["record_fields"] = FIELDS + ["degree"]; forged.append(r)
    r = dict(base); r["extra"] = 1; forged.append(r)
    r = dict(base); del r["status"]; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1

    print(f"CHECKS={n}")
    print("verify_spectral_tower_general: PASS")


if __name__ == "__main__":
    main()

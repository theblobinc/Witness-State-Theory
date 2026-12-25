"""Continuum Sigma record: the finite record is not the physical spec
(Rev 36, F5 -- peer review of the Rev 34 manuscript, Sec. 6.3).

Sections 11.3.7-11.3.11 type the Sigma record inside the REGISTERED
FINITE dispersion model: Sigma_mu(z) = sum_i w_i/(z - x_i), a rational
function whose record is the triple (support, weights-residues, common
basis), equivalently the labeled triple (W, p, b).  That record is the
complete output specification OF THE FINITE MODEL.  The physical
self-energy of a level in a continuum theory has the dispersive form

    Sigma(z) = P(z) + integral rho(s)/(z - s) ds,

with a polynomial (subtraction) part P, a continuum spectral density
rho, branch cuts where rho is supported, subtraction data fixing P,
and matrix mixing when Sigma is matrix-valued.  This suite checks, in
exact arithmetic where possible and in high-precision quadrature where
the continuum forces it, the statements of Section 11.3.12:

(1) The finite record is the delta-density special case: with
    rho = sum_i w_i delta_{x_i} and P = 0 the continuum form is
    exactly the finite Sigma_mu (exact rational checks).
(2) A genuine continuum density produces an object no finite record
    reproduces: for rho = 1 on [0, 1], Sigma(z) = log(z/(z-1))
    (quadrature cross-checked against the closed form at z = 2, 3, 4),
    and Sigma has jump -2 pi i * rho(x) = -2 pi i at EVERY interior
    point x of the cut, while a finite record's jump across the real
    axis is 0 at every non-pole point and it has only finitely many
    poles -- so no finite record equals this Sigma on any set with a
    limit point off the cut, by analytic continuation.
(3) The density is recovered from the function by the jump:
    rho(x) = -(Sigma(x + i0) - Sigma(x - i0)) / (2 pi i).
(4) Subtraction data are independent of the density: the subtracted
    difference Sigma(z) - Sigma(z0) is independent of P (checked
    exactly in the finite case and by quadrature in the continuum
    case), so the absorptive density alone does not fix P -- P is a
    separate record component.
(5) Matrix mixing persists in the continuum: two matrix densities
    with identical channel-diagonal densities and off-diagonal
    densities b = 1 vs b = 2 on [0, 1] give the same diagonal
    Sigma entries at z = 2 but distinct eigenvalue sets
    ((3 -+ sqrt(5))/2 * log 2 vs (3 -+ sqrt(17))/2 * log 2).

Conclusion recorded: a continuum witness record for a physical
self-energy is the five-component type (polynomial part, spectral
density, branch-cut data, subtraction data, matrix mixing) stated in
Section 11.3.12; the finite (W, p, b) record is its delta-density
special case and is NOT the complete physical output specification.
No component of the continuum record is supplied for the first
massive level and no self-energy or spectrum rate is computed.

A `wst-continuum-sigma-v1` record may assert this outcome only with
status "continuum-record-typed-finite-record-not-complete-spec",
finite_record_is_delta_special_case True,
finite_record_complete_physical_spec False,
continuum_record_supplied and spectrum_rate_computed all False, and
continuum_components exactly ["polynomial-part", "spectral-density",
"branch-cut-data", "subtraction-data", "matrix-mixing"].
"""
import copy

import mpmath as mp
import sympy as sp
from fractions import Fraction as F

mp.mp.dps = 40
CHECKS = 0

COMPONENTS = ["polynomial-part", "spectral-density", "branch-cut-data",
              "subtraction-data", "matrix-mixing"]


def check(cond):
    global CHECKS
    CHECKS += 1
    assert cond


def check_record(rec):
    if set(rec) != {"format", "status",
                    "finite_record_is_delta_special_case",
                    "finite_record_complete_physical_spec",
                    "continuum_record_supplied",
                    "spectrum_rate_computed",
                    "continuum_components"}:
        return False
    if rec["format"] != "wst-continuum-sigma-v1":
        return False
    if rec["finite_record_is_delta_special_case"] is not True:
        return False
    if rec["finite_record_complete_physical_spec"] is not False:
        return False
    if rec["continuum_record_supplied"] is not False:
        return False
    if rec["spectrum_rate_computed"] is not False:
        return False
    if rec["continuum_components"] != COMPONENTS:
        return False
    return rec["status"] == \
        "continuum-record-typed-finite-record-not-complete-spec"


def finite_sigma(weights, nodes, z):
    return sum(w / (z - x) for w, x in zip(weights, nodes))


def main():
    # (1) Finite record = delta-density special case (exact rationals).
    nodes = [F(0), F(1), F(2), F(3)]
    weights = [F(1, 2), F(1, 4), F(1, 4), F(1, 12)]
    for z in [F(4), F(5), F(7, 2), F(-1)]:
        # continuum integral of sum_i w_i delta_{x_i} against 1/(z-s)
        val = sum(w / (z - x) for w, x in zip(weights, nodes))
        check(val == finite_sigma(weights, nodes, z))
    check(finite_sigma(weights, nodes, F(4)) == F(5, 12))

    # (2) Continuum density rho = 1 on [0,1]: Sigma(z) = log(z/(z-1)).
    def sigma_cont(z):
        if not isinstance(z, mp.mpc):
            z = mp.mpf(z)
        return mp.log(z / (z - 1))

    for z, approx in [(2, mp.log(2)), (3, mp.log(mp.mpf(3) / 2)),
                      (4, mp.log(mp.mpf(4) / 3))]:
        quad = mp.quad(lambda s: 1 / (z - s), [0, 1])
        check(abs(quad - sigma_cont(z)) < mp.mpf("1e-30"))
        check(abs(sigma_cont(z) - approx) < mp.mpf("1e-30"))
    # Jump across the cut is -2 pi i at every interior point checked;
    # a finite record's jump at a non-pole real point is exactly 0.
    eps = mp.mpf("1e-20")
    for x in [mp.mpf("0.25"), mp.mpf("0.5"), mp.mpf("0.75")]:
        jump = sigma_cont(x + 1j * eps) - sigma_cont(x - 1j * eps)
        check(abs(jump - (-2 * mp.pi * 1j)) < mp.mpf("1e-15"))
        # (3) density recovery: rho(x) = -jump / (2 pi i) = 1.
        check(abs(-jump / (2 * mp.pi * 1j) - 1) < mp.mpf("1e-15"))
    for x in [F(1, 4), F(1, 2), F(3, 4)]:
        check(x not in nodes)
        # Real coefficients and x not a pole: the finite record's value
        # at x is a single real rational -- its jump across the axis
        # at x is exactly 0, unlike the continuum jump -2 pi i above.
        check(isinstance(finite_sigma(weights, nodes, x), F))

    # (4) Subtraction: Sigma(z) - Sigma(z0) is independent of P.
    # Finite case, exact: adding any constant (degree-0 P) cancels.
    for c in [F(0), F(3), F(-7, 2)]:
        d = (finite_sigma(weights, nodes, F(5)) + c) - \
            (finite_sigma(weights, nodes, F(4)) + c)
        check(d == finite_sigma(weights, nodes, F(5)) -
              finite_sigma(weights, nodes, F(4)))
    # Continuum case: subtracted dispersion identity by quadrature.
    z, z0 = mp.mpf(3), mp.mpf(2)
    lhs = sigma_cont(z) - sigma_cont(z0)
    rhs = (z0 - z) * mp.quad(lambda s: 1 / ((z - s) * (z0 - s)), [0, 1])
    check(abs(lhs - rhs) < mp.mpf("1e-30"))

    # (5) Matrix mixing in the continuum (exact sympy, at z = 2).
    L = sp.log(2)
    eig_sets = {}
    for b in [1, 2]:
        M = sp.Matrix([[1 * L, b * L], [b * L, 2 * L]])
        check(M[0, 0] == L and M[1, 1] == 2 * L)  # diagonals b-free
        eig_sets[b] = set(M.eigenvals())
    check(eig_sets[1] == {(sp.Rational(3, 2) - sp.sqrt(5) / 2) * L,
                          (sp.Rational(3, 2) + sp.sqrt(5) / 2) * L})
    check(eig_sets[2] == {(sp.Rational(3, 2) - sp.sqrt(17) / 2) * L,
                          (sp.Rational(3, 2) + sp.sqrt(17) / 2) * L})
    check(eig_sets[1] != eig_sets[2])

    honest = [{
        "format": "wst-continuum-sigma-v1",
        "status": "continuum-record-typed-finite-record-not-complete-spec",
        "finite_record_is_delta_special_case": True,
        "finite_record_complete_physical_spec": False,
        "continuum_record_supplied": False,
        "spectrum_rate_computed": False,
        "continuum_components": list(COMPONENTS),
    }]
    for rec in honest:
        check(check_record(rec))
    forged = []
    for key, val in [("finite_record_complete_physical_spec", True),
                     ("continuum_record_supplied", True),
                     ("spectrum_rate_computed", True),
                     ("finite_record_is_delta_special_case", False),
                     ("status", "finite-record-complete")]:
        bad = copy.deepcopy(honest[0]); bad[key] = val; forged.append(bad)
    bad = copy.deepcopy(honest[0]); bad["extra"] = 1; forged.append(bad)
    bad = copy.deepcopy(honest[0]); bad["format"] = "wst-sigma-function-v1"
    forged.append(bad)
    bad = copy.deepcopy(honest[0])
    bad["continuum_components"] = COMPONENTS[:-1]; forged.append(bad)
    bad = copy.deepcopy(honest[0])
    bad["continuum_components"] = ["support", "weights-residues",
                                   "common-basis"]; forged.append(bad)
    for rec in forged:
        check(not check_record(rec))
    print(f"CONTINUUM_SIGMA_OK checks={CHECKS} records={len(honest)} "
          f"forged_rejected={len(forged)}")


if __name__ == "__main__":
    main()

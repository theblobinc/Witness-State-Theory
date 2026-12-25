"""T29.5 (Rev 40): racetrack / multi-field stabilization attempt against
Props 10.3, 11.4, 11.4a-c.

Section 11.4.3 left one gap exact: an opposite-sign racetrack satisfying
the envelope condition with a positive-definite Hessian, from named
microscopic ingredients with control over neglected terms.  This suite
does the potential-level half of that attempt and fences the rest.

THE CONSTRUCTION.  With s = e^rho, z = e^{phi_9},
    V(rho, phi) = z^2 + B(s) z,   B(s) = s^2 - 2s - 2 = (s-1)^2 - 3,
i.e. the monomial sum  z^2 + z s^2 - 2 z s - 2 z  with coefficients
(+1, +1, -2, -2) at (phi, rho) exponent pairs (2,0), (1,2), (1,1), (1,0).
This is Prop. 11.4b's racetrack with a=2, b=1, A=1, on the patch
s in [1/2, 3/2], where B < 0 throughout.

CHECKS (exact rational arithmetic; sympy only for the Hessian at the
point, where phi_* = log(3/2)):
(1) phi-stationarity: z_*(s) = -B(s)/2 and V_*(s) = -B(s)^2/4 on a
    rational grid; dV/dphi = z(2z + B) vanishes exactly at z_*.
(2) Envelope: dV_*/drho = s * (-B B') with B' = 2s - 2, so on the patch
    (B != 0) the envelope condition holds iff s = 1; V_*(1) = -9/4 and
    V_*(s) > -9/4 at every other rational grid point of the patch --
    the envelope has a strict local minimum, unlike 11.4.3's saddle
    family, whose V_* was maximal at its joint point.
(3) Hessian at (rho, phi) = (0, log(3/2)): exactly diag(3, 9/2),
    determinant 27/2, cross term 0 -- positive definite.  Together with
    (1)-(2) this is a strict joint local minimum of a two-field
    racetrack: the envelope-and-Hessian gap of 11.4.3 IS realisable at
    the level of potentials.
(4) The construction is outside every obstruction it is tested against:
    Prop. 10.3's class (negative coefficients present); Prop. 11.4 /
    11.4a dominance at the minimum (each monomial's phi-derivative
    contribution is 9/2, 3/2, -3, -3; for every choice of designated
    leading term the remaining derivative ratio eta is >= 1, never
    < 1 -- necessarily, since the point is stationary).
(5) RECORD: a wst-racetrack-multifield-v1 record is accepted only with
    status "joint-local-minimum-constructed-at-potential-level-
    provenance-not-supplied", the exact monomials, point, value and
    Hessian, and microscopic_provenance_supplied / zero_energy /
    global_minimum / d_vacuum_derived all False.  Forged records --
    claiming provenance, a zero-energy or global minimum, D derived,
    a misstated Hessian or point, or membership in Prop. 10.3's
    class -- are rejected.

Conclusion recorded: T29.5's construction branch succeeds at the
potential level (a strict two-field local minimum exists and is
mechanically checked, so no extension of Props 10.3/11.4/11.4a-c can
exclude racetrack minima in general).  What is NOT supplied is the
microscopic provenance of the four monomial coefficients and control
over neglected terms; that input is named exactly in the record.
The minimum has V_* = -9/4 != 0, so it is not a flat vacuum, and D
remains a trial potential.
"""
import copy
from fractions import Fraction

import sympy as sp

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def B(s):
    return s * s - 2 * s - 2


def main():
    # (1) phi-stationarity and V_* on an exact rational grid
    grid = [Fraction(k, 20) for k in range(10, 31)]  # s in [1/2, 3/2]
    for s in grid:
        check(B(s) < 0, "B negative on patch")
        zs = -B(s) / 2
        check(zs > 0, "z_* positive")
        check(2 * zs + B(s) == 0, "dV/dphi = z(2z+B) = 0 at z_*")
        check(zs * zs + B(s) * zs == -B(s) ** 2 / 4, "V_* = -B^2/4")
    # (2) envelope: zero only at s=1 on the patch; strict local minimum
    for s in grid:
        env = s * (-B(s) * (2 * s - 2))  # dV_*/drho = s dV_*/ds
        check((env == 0) == (s == 1), "envelope condition iff s=1")
        if s != 1:
            check(-B(s) ** 2 / 4 > Fraction(-9, 4), "V_* strict local min")
    check(-B(Fraction(1)) ** 2 / 4 == Fraction(-9, 4), "V_*(1) = -9/4")
    # (3) Hessian at the joint point, exact via sympy
    rho, phi = sp.symbols("rho phi")
    V = sp.exp(2 * phi) + (sp.exp(2 * rho) - 2 * sp.exp(rho) - 2) * sp.exp(phi)
    pt = {rho: 0, phi: sp.log(sp.Rational(3, 2))}
    check(sp.simplify(sp.diff(V, phi).subs(pt)) == 0, "phi stationary")
    check(sp.simplify(sp.diff(V, rho).subs(pt)) == 0, "rho stationary")
    H = sp.hessian(V, (rho, phi)).subs(pt)
    H = sp.Matrix([[sp.simplify(x) for x in row] for row in H.tolist()])
    check(H == sp.Matrix([[3, 0], [0, sp.Rational(9, 2)]]), "Hessian diag(3, 9/2)")
    check(sp.simplify(H.det()) == sp.Rational(27, 2), "det = 27/2")
    check(H[0, 0] > 0 and H.det() > 0, "Hessian positive definite")
    check(sp.simplify(V.subs(pt)) == sp.Rational(-9, 4), "V(point) = -9/4")
    # (4) monomial decomposition and obstruction escape, exact
    monomials = [  # (coefficient, phi_exp, rho_exp)
        (Fraction(1), 2, 0), (Fraction(1), 1, 2),
        (Fraction(-2), 1, 1), (Fraction(-2), 1, 0),
    ]
    for s in grid:
        z = -B(s) / 2
        tot = sum(c * z ** p * s ** r for c, p, r in monomials)
        check(tot == z * z + B(s) * z, "monomial sum = V on grid")
    check(any(c < 0 for c, _, _ in monomials), "outside Prop 10.3 sign class")
    # phi-derivative contributions at the point (z=3/2, s=1)
    z1, s1 = Fraction(3, 2), Fraction(1)
    contrib = [c * p * z1 ** p * s1 ** r for c, p, r in monomials]
    check(contrib == [Fraction(9, 2), Fraction(3, 2), Fraction(-3), Fraction(-3)],
          "derivative contributions")
    check(sum(contrib) == 0, "contributions cancel exactly")
    for i in range(4):
        rest = sum(contrib) - contrib[i]
        eta = abs(rest) / abs(contrib[i])
        check(eta >= 1, "no term derivative-dominates at the minimum (eta >= 1)")

    # (5) record discipline
    rec = {
        "format": "wst-racetrack-multifield-v1",
        "status": "joint-local-minimum-constructed-at-potential-level-provenance-not-supplied",
        "monomials": [[str(c), p, r] for c, p, r in monomials],
        "stationary_point": {"s": "1", "z": "3/2"},
        "value": "-9/4",
        "hessian": [["3", "0"], ["0", "9/2"]],
        "hessian_determinant": "27/2",
        "microscopic_provenance_supplied": False,
        "neglected_terms_controlled": False,
        "zero_energy": False,
        "global_minimum": False,
        "d_vacuum_derived": False,
        "missing_input": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    }

    def accepts(r):
        return (
            set(r.keys()) == set(rec.keys())
            and r["format"] == rec["format"]
            and r["status"] == rec["status"]
            and r["monomials"] == rec["monomials"]
            and r["stationary_point"] == rec["stationary_point"]
            and r["value"] == rec["value"]
            and r["hessian"] == rec["hessian"]
            and r["hessian_determinant"] == rec["hessian_determinant"]
            and r["microscopic_provenance_supplied"] is False
            and r["neglected_terms_controlled"] is False
            and r["zero_energy"] is False
            and r["global_minimum"] is False
            and r["d_vacuum_derived"] is False
            and r["missing_input"] == rec["missing_input"]
        )

    check(accepts(rec), "honest racetrack record accepted")
    forged = []
    f = copy.deepcopy(rec); f["microscopic_provenance_supplied"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["d_vacuum_derived"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["zero_energy"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["global_minimum"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["neglected_terms_controlled"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["hessian"] = [["3", "0"], ["0", "2"]]; forged.append(f)
    f = copy.deepcopy(rec); f["stationary_point"] = {"s": "1", "z": "1"}; forged.append(f)
    f = copy.deepcopy(rec); f["value"] = "0"; forged.append(f)
    f = copy.deepcopy(rec); f["status"] = "microscopic-stabilization-derived"; forged.append(f)
    f = copy.deepcopy(rec); f["monomials"] = rec["monomials"][:-1]; forged.append(f)
    n_rej = sum(1 for f in forged if not accepts(f))
    check(n_rej == len(forged), f"all {len(forged)} forged rejected (got {n_rej})")

    print(f"CHECKS={CHECKS} FORGED_REJECTED={n_rej}")
    print("PASS verify_racetrack_multifield")


if __name__ == "__main__":
    main()

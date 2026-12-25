"""T31.4 (Rev 42): the racetrack missing input of Sections 11.4.4-11.4.5
-- "microscopic-coefficient-provenance-and-neglected-term-control-for-
racetrack-monomials" -- is minimal in the JOINT sense, strictly
stronger than Section 11.4.5's uniform sense.

Section 11.4.5 showed each component load-bearing one at a time: four
coefficient counterpairs, and three neglected-term components (value,
gradient, Hessian at the joint point).  This suite proves the joint
form: the missing input has SEVEN components -- provenance for each
of the four coefficients c1..c4, and control of each of the three
neglected-term components -- and for EACH component there is a
countermodel in which the other six components are supplied exactly
and the conclusion still fails.  Hence no six of the seven suffice,
no component substitutes for another even jointly, and a supply
attempt missing any one component is a class-F step for the minimum
data it claims.

Coefficient components (neglected terms exactly zero, the other
three coefficients at their base values (+1,+1,-2,-2)):
  c1: 1 -> 2 moves the joint point to (0, log(3/4)), value -9/8,
      Hessian diag(3/2, 9/4);
  c2: 1 -> 2 makes the gradient at its phi-stationary point (2, 0):
      joint stationarity fails;
  c3: -2 -> -1 makes the gradient (1, 0): joint stationarity fails;
  c4: -2 -> -4 moves the joint point to (0, log(5/2)), value -25/4,
      Hessian diag(5, 25/2).

Neglected-term components (coefficients exactly the base four, the
other two components controlled exactly at the joint point
(0, log(3/2))):
  value:    delta_c = 9/4 changes no gradient or Hessian entry, yet
            moves the value from -9/4 to exactly 0;
  gradient: delta_d = rho has value 0 and Hessian contribution
            exactly the zero matrix at the point, yet its gradient
            is (1, 0), so joint stationarity fails (perturbed
            gradient (1, 0));
  Hessian:  delta_a = -(3/2)(s-1)^2 z has value 0 and gradient
            (0, 0) at the point, yet shifts the Hessian to
            diag(-3/2, 9/2): the point is a saddle, not a minimum.

Record discipline: a wst-racetrack-joint-weakening-v1 record is
accepted only with status
"racetrack-missing-input-minimal-in-joint-sense",
joint_components_checked = 7, coefficient_components_checked = 4,
neglected_term_components_checked = 3, and
microscopic_provenance_supplied / neglected_terms_controlled /
stabilization_derived / d_vacuum_derived all False, with the missing
input named exactly as in Section 11.4.4.  Forged records -- claiming
any supply, the weaker Rev 41 uniform-sense status string, a
six-component acceptance, or a renamed missing input -- are rejected.

Exact rational arithmetic throughout; sympy only for gradients and
Hessians at the displayed points, as in
verify_racetrack_provenance_weakening.py.

Conclusion recorded: T31.4 is sharpened, not supplied.  The missing
input is minimal in the joint sense: all seven components are
required together.  No microscopic provenance is supplied, no
neglected term is bounded, no stabilization is derived, and D
remains a trial potential.
"""
import copy

import sympy as sp

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


rho, phi = sp.symbols("rho phi")
S = sp.exp(rho)
Z = sp.exp(phi)


def potential(c1, c2, c3, c4):
    return c1 * Z**2 + (c2 * S**2 + c3 * S + c4) * Z


def point_data(V, zstar):
    pt = {rho: 0, phi: sp.log(zstar)}
    grad = [sp.simplify(sp.diff(V, v).subs(pt)) for v in (rho, phi)]
    H = sp.hessian(V, (rho, phi)).subs(pt)
    H = [[sp.simplify(x) for x in row] for row in H.tolist()]
    val = sp.simplify(V.subs(pt))
    return val, grad, H


BASE = (1, 1, -2, -2)
BASE_VAL = sp.Rational(-9, 4)
BASE_H = [[3, 0], [0, sp.Rational(9, 2)]]


def main():
    V0 = potential(*BASE)
    val, grad, H = point_data(V0, sp.Rational(3, 2))
    check(val == BASE_VAL, "base value -9/4")
    check(grad == [0, 0], "base gradient zero")
    check(H == BASE_H, "base Hessian diag(3, 9/2)")

    # ---- four coefficient components, other six exact ----
    val, grad, H = point_data(potential(2, 1, -2, -2), sp.Rational(3, 4))
    check(val == sp.Rational(-9, 8) and grad == [0, 0]
          and H == [[sp.Rational(3, 2), 0], [0, sp.Rational(9, 4)]],
          "c1 component: point/value/Hessian all move")
    val, grad, H = point_data(potential(1, 2, -2, -2), sp.Integer(1))
    check(grad == [2, 0], "c2 component: joint stationarity fails, gradient (2,0)")
    val, grad, H = point_data(potential(1, 1, -1, -2), sp.Integer(1))
    check(grad == [1, 0], "c3 component: joint stationarity fails, gradient (1,0)")
    val, grad, H = point_data(potential(1, 1, -2, -4), sp.Rational(5, 2))
    check(val == sp.Rational(-25, 4) and grad == [0, 0]
          and H == [[5, 0], [0, sp.Rational(25, 2)]],
          "c4 component: point/value/Hessian all move")

    # ---- three neglected-term components, other six exact ----
    pt = {rho: 0, phi: sp.log(sp.Rational(3, 2))}
    # value component: delta_c = 9/4
    val, grad, H = point_data(V0 + sp.Rational(9, 4), sp.Rational(3, 2))
    check(val == 0 and grad == [0, 0] and H == BASE_H,
          "value component: value moves to 0, gradient/Hessian exact")
    # gradient component: delta_d = rho
    dd = rho
    check(sp.simplify(dd.subs(pt)) == 0, "delta_d value 0 at point")
    Hd = sp.hessian(dd, (rho, phi)).subs(pt)
    check([[sp.simplify(x) for x in row] for row in Hd.tolist()]
          == [[0, 0], [0, 0]], "delta_d Hessian contribution exactly zero")
    val, grad, H = point_data(V0 + dd, sp.Rational(3, 2))
    check(val == BASE_VAL and H == BASE_H and grad == [1, 0],
          "gradient component: value/Hessian exact, stationarity fails (1,0)")
    # Hessian component: delta_a = -(3/2)(s-1)^2 z
    da = sp.Rational(-3, 2) * (S - 1) ** 2 * Z
    check(sp.simplify(da.subs(pt)) == 0, "delta_a value 0 at point")
    check([sp.simplify(sp.diff(da, v).subs(pt)) for v in (rho, phi)] == [0, 0],
          "delta_a gradient (0,0) at point")
    val, grad, H = point_data(V0 + da, sp.Rational(3, 2))
    check(val == BASE_VAL and grad == [0, 0]
          and H == [[sp.Rational(-3, 2), 0], [0, sp.Rational(9, 2)]],
          "Hessian component: value/gradient exact, point is a saddle")

    # joint count: 4 + 3 = 7 single-component countermodels
    check(4 + 3 == 7, "seven joint components")

    # ---- record discipline ----
    honest = {
        "format": "wst-racetrack-joint-weakening-v1",
        "status": "racetrack-missing-input-minimal-in-joint-sense",
        "missing_input": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
        "joint_components_checked": 7,
        "coefficient_components_checked": 4,
        "neglected_term_components_checked": 3,
        "microscopic_provenance_supplied": False,
        "neglected_terms_controlled": False,
        "stabilization_derived": False,
        "d_vacuum_derived": False,
    }
    fields = set(honest)

    def accepts(rec):
        if not isinstance(rec, dict) or set(rec) != fields:
            return False
        return (
            rec["format"] == "wst-racetrack-joint-weakening-v1"
            and rec["status"] == honest["status"]
            and rec["missing_input"] == honest["missing_input"]
            and rec["joint_components_checked"] == 7
            and rec["coefficient_components_checked"] == 4
            and rec["neglected_term_components_checked"] == 3
            and rec["microscopic_provenance_supplied"] is False
            and rec["neglected_terms_controlled"] is False
            and rec["stabilization_derived"] is False
            and rec["d_vacuum_derived"] is False
        )

    check(accepts(copy.deepcopy(honest)), "honest record accepted")
    forged = []
    r = copy.deepcopy(honest); r["microscopic_provenance_supplied"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["neglected_terms_controlled"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["stabilization_derived"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["d_vacuum_derived"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "racetrack-missing-input-not-weakenable"; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "six-of-seven-components-suffice"; forged.append(r)
    r = copy.deepcopy(honest); r["joint_components_checked"] = 6; forged.append(r)
    r = copy.deepcopy(honest); r["coefficient_components_checked"] = 3; forged.append(r)
    r = copy.deepcopy(honest); r["neglected_term_components_checked"] = 2; forged.append(r)
    r = copy.deepcopy(honest); r["missing_input"] = "racetrack-provenance"; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    n_rej = sum(0 if accepts(r) else 1 for r in forged)
    check(n_rej == len(forged),
          f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"verify_racetrack_joint_weakening: {CHECKS} checks passed")


if __name__ == "__main__":
    main()

"""T30.4 (Rev 41): the racetrack missing input of Section 11.4.4 --
"microscopic-coefficient-provenance-and-neglected-term-control-for-
racetrack-monomials" -- cannot be weakened.

Section 11.4.4 constructs a strict joint local minimum of
V = z^2 + B(s) z, B(s) = s^2 - 2s - 2 (monomial coefficients
(+1, +1, -2, -2) at (phi, rho) exponent pairs (2,0), (1,2), (1,1),
(1,0)), at (rho, phi) = (0, log(3/2)), value -9/4, Hessian
diag(3, 9/2), and names the single missing input: a microscopic
provenance for the four coefficients, together with control over
neglected terms.  This suite sharpens that input to its floor:

(W1) EVERY COEFFICIENT IS LOAD-BEARING.  Varying any one coefficient
     (the other three fixed) changes the minimum data exactly:
     c1: 1 -> 2 moves the joint point to (0, log(3/4)), the value to
         -9/8 and the Hessian to diag(3/2, 9/4);
     c2: 1 -> 2 makes the envelope derivative at s = 1 exactly 2, so
         joint stationarity at s = 1 fails (gradient (2, 0) at its
         phi-stationary point z = 1);
     c3: -2 -> -1 makes the envelope derivative at s = 1 exactly 1
         (gradient (1, 0) at z = 1);
     c4: -2 -> -4 moves the joint point to (0, log(5/2)), the value
         to -25/4 and the Hessian to diag(5, 25/2).
     Hence a provenance covering only three monomials, or only the
     sign pattern (+, +, -, -), or only the support, leaves the
     fourth coefficient free and the minimum data undetermined:
     sign-only pairs share the pattern and differ in all the data.
(W2) NEGLECTED-TERM CONTROL IS THREE-COMPONENT.  At the joint point:
     (a) delta_a = -(3/2)(s-1)^2 z has value 0 and gradient (0, 0)
         there, yet shifts the Hessian to diag(-3/2, 9/2) -- the
         perturbed point is a saddle, not a minimum.  Control of the
         neglected terms' values and first derivatives at the point
         therefore does not control the minimum.
     (b) delta_b = (s-1) z has value 0 and phi-derivative 0 there,
         yet its rho-derivative is exactly 3/2, so joint
         stationarity fails.  Value-level control alone does not
         control stationarity.
     (c) delta_c = 9/4 (a field-independent neglected term) changes
         no derivative or Hessian entry at the point, yet moves the
         value from -9/4 to exactly 0.  Derivative-level control
         alone does not control the value (e.g. any zero-energy
         conclusion).
     So value, gradient and Hessian control are each load-bearing,
     and none substitutes for another.
(W3) THE TWO HALVES ARE INDEPENDENT.  Provenance without control
     fails by (W2): the derived four monomials plus delta_a are a
     saddle.  Control without provenance fails by (W1)'s record
     side: with neglected terms exactly zero, the minimum is a fact
     about the stipulated potential, and a record claiming a
     microscopic derivation from the potential data alone is forged
     -- the coefficients' values are the same in both records; only
     their provenance differs, exactly as with field F1 in
     Section 11.6.11.
(W4) RECORD: a wst-racetrack-weakening-v1 record is accepted only
     with status "racetrack-missing-input-not-weakenable",
     coefficient_counterpairs_checked = 4,
     neglected_term_components_checked = 3, and
     microscopic_provenance_supplied / neglected_terms_controlled /
     stabilization_derived / d_vacuum_derived all False, with the
     missing input named exactly as in Section 11.4.4.  Forged
     records -- claiming provenance, control, a derived
     stabilization or D, a weakened (three-monomial / sign-only /
     value-only / gradient-only / Hessian-only) acceptance, or a
     renamed missing input -- are rejected.

Exact rational arithmetic throughout; sympy only for gradients and
Hessians at the displayed points (logarithms of rationals), as in
verify_racetrack_multifield.py.

Conclusion recorded: T30.4 is sharpened, not supplied.  The missing
input is minimal in the uniform sense above: all four coefficients
need provenance, and neglected-term control needs all three
components.  No microscopic provenance is supplied, no neglected
term is bounded, no stabilization is derived, and D remains a trial
potential.
"""
import copy
from fractions import Fraction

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


def main():
    # base point data (Section 11.4.4)
    V0 = potential(*BASE)
    val, grad, H = point_data(V0, sp.Rational(3, 2))
    check(val == sp.Rational(-9, 4), "base value -9/4")
    check(grad == [0, 0], "base gradient zero")
    check(H == [[3, 0], [0, sp.Rational(9, 2)]], "base Hessian diag(3, 9/2)")

    # (W1) one-coefficient counterpairs
    # c1: 1 -> 2 : point (0, log 3/4), value -9/8, Hessian diag(3/2, 9/4)
    val, grad, H = point_data(potential(2, 1, -2, -2), sp.Rational(3, 4))
    check(val == sp.Rational(-9, 8), "c1=2 value -9/8")
    check(grad == [0, 0], "c1=2 joint stationarity at z=3/4")
    check(H == [[sp.Rational(3, 2), 0], [0, sp.Rational(9, 4)]],
          "c1=2 Hessian diag(3/2, 9/4)")
    # c2: 1 -> 2 : envelope derivative at s=1 is 2; gradient (2,0) at z=1
    val, grad, H = point_data(potential(1, 2, -2, -2), sp.Integer(1))
    check(val == -1, "c2=2 phi-stationary value -1")
    check(grad == [2, 0], "c2=2 gradient (2,0): joint stationarity fails")
    # c3: -2 -> -1 : envelope derivative at s=1 is 1; gradient (1,0) at z=1
    val, grad, H = point_data(potential(1, 1, -1, -2), sp.Integer(1))
    check(val == -1, "c3=-1 phi-stationary value -1")
    check(grad == [1, 0], "c3=-1 gradient (1,0): joint stationarity fails")
    # c4: -2 -> -4 : point (0, log 5/2), value -25/4, Hessian diag(5, 25/2)
    val, grad, H = point_data(potential(1, 1, -2, -4), sp.Rational(5, 2))
    check(val == sp.Rational(-25, 4), "c4=-4 value -25/4")
    check(grad == [0, 0], "c4=-4 joint stationarity at z=5/2")
    check(H == [[5, 0], [0, sp.Rational(25, 2)]], "c4=-4 Hessian diag(5, 25/2)")
    # sign pattern alone: base and the c4 pair share (+,+,-,-)
    signs = [1 if c > 0 else -1 for c in BASE]
    check(signs == [1, 1, -1, -1], "base sign pattern (+,+,-,-)")
    check([1 if c > 0 else -1 for c in (1, 1, -2, -4)] == signs,
          "c4 pair shares the sign pattern yet differs in all minimum data")

    # (W2) neglected-term components
    pt = {rho: 0, phi: sp.log(sp.Rational(3, 2))}
    # (a) value + gradient at the point unchanged, Hessian flipped
    da = sp.Rational(-3, 2) * (S - 1) ** 2 * Z
    check(sp.simplify(da.subs(pt)) == 0, "delta_a value 0 at point")
    check([sp.simplify(sp.diff(da, v).subs(pt)) for v in (rho, phi)] == [0, 0],
          "delta_a gradient (0,0) at point")
    val, grad, H = point_data(V0 + da, sp.Rational(3, 2))
    check(val == sp.Rational(-9, 4) and grad == [0, 0],
          "delta_a leaves value and gradient at the point unchanged")
    check(H == [[sp.Rational(-3, 2), 0], [0, sp.Rational(9, 2)]],
          "delta_a Hessian diag(-3/2, 9/2): saddle, not a minimum")
    # (b) value + phi-derivative unchanged, rho-derivative 3/2
    db = (S - 1) * Z
    check(sp.simplify(db.subs(pt)) == 0, "delta_b value 0 at point")
    check(sp.simplify(sp.diff(db, phi).subs(pt)) == 0,
          "delta_b phi-derivative 0 at point")
    check(sp.simplify(sp.diff(db, rho).subs(pt)) == sp.Rational(3, 2),
          "delta_b rho-derivative exactly 3/2 at point")
    val, grad, H = point_data(V0 + db, sp.Rational(3, 2))
    check(grad == [sp.Rational(3, 2), 0],
          "delta_b destroys joint stationarity, gradient (3/2, 0)")
    # (c) all derivatives unchanged, value moved to exactly 0
    dc = sp.Rational(9, 4)
    val, grad, H = point_data(V0 + dc, sp.Rational(3, 2))
    check(val == 0, "delta_c moves the value to exactly 0")
    check(grad == [0, 0] and H == [[3, 0], [0, sp.Rational(9, 2)]],
          "delta_c leaves gradient and Hessian unchanged")

    # (W4) record discipline
    honest = {
        "format": "wst-racetrack-weakening-v1",
        "status": "racetrack-missing-input-not-weakenable",
        "missing_input": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
        "coefficient_counterpairs_checked": 4,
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
            rec["format"] == "wst-racetrack-weakening-v1"
            and rec["status"] == honest["status"]
            and rec["missing_input"] == honest["missing_input"]
            and rec["coefficient_counterpairs_checked"] == 4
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
    r = copy.deepcopy(honest); r["status"] = "three-monomial-provenance-suffices"; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "sign-pattern-provenance-suffices"; forged.append(r)
    r = copy.deepcopy(honest); r["coefficient_counterpairs_checked"] = 3; forged.append(r)
    r = copy.deepcopy(honest); r["neglected_term_components_checked"] = 2; forged.append(r)
    r = copy.deepcopy(honest); r["missing_input"] = "racetrack-provenance"; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    n_rej = sum(0 if accepts(r) else 1 for r in forged)
    check(n_rej == len(forged),
          f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"verify_racetrack_provenance_weakening: {CHECKS} checks passed")


if __name__ == "__main__":
    main()

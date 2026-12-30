#!/usr/bin/env python3
"""Linear-space deformation on the Fermat cubic fourfold.

Frontier items 27/32, second experiment.  Let zeta = exp(i pi/3)
(zeta^3 = -1) and let L0 in the Fermat cubic fourfold
F0 = sum x_i^3 in P^5 be the pair-join linear plane
    x1 = zeta x0,  x3 = zeta x2,  x5 = zeta x4.
In the graph slice over parameters (u, v, w) = (x0, x2, x4),
deforming along F_t = F0 + t G gives at each order the operator
    (A, B, C) |-> -3 zeta^2 (u^2 A + v^2 B + w^2 C),
whose image in cubic forms in (u, v, w) is exactly the
9-dimensional space of cubics with zero uvw coefficient.  The
uvw coefficient of the order-n source is therefore an exact
obstruction functional: the formal deformation continues iff it
vanishes at every order.  This module solves the recursion over
Q(zeta) = Q(sqrt(-3)) exactly and reports the first obstructed
order with its obstruction value when one occurs.

Contrast with the cubic-surface line probe, whose operator is
onto: here codimension and dimension make obstruction genuine.
Formal graph-slice statement only; algebraization separate.

SPDX-License-Identifier: MIT OR Apache-2.0
"""

from __future__ import annotations

import json

import sympy as sp

u, v, w, t = sp.symbols("u v w t")
x0, x1, x2, x3, x4, x5 = sp.symbols("x0 x1 x2 x3 x4 x5")
ZETA = (1 + sp.sqrt(-3)) / 2
MONOMIALS = [(3, 0, 0), (2, 1, 0), (2, 0, 1), (1, 2, 0), (1, 1, 1),
             (1, 0, 2), (0, 3, 0), (0, 2, 1), (0, 1, 2), (0, 0, 3)]


def _monom(exp):
    return u**exp[0] * v**exp[1] * w**exp[2]


def _coeffs(expr):
    p = sp.Poly(sp.expand(expr), u, v, w)
    return [sp.simplify(p.coeff_monomial(_monom(e))) for e in MONOMIALS]


def operator_image_characterization() -> dict:
    images = []
    for base in (u**2, v**2, w**2):
        for lin in (u, v, w):
            images.append(_monom(
                tuple(int(x) for x in
                      sp.Poly(base * lin, u, v, w).monoms()[0])))
    covered = {tuple(int(x) for x in sp.Poly(img, u, v, w).monoms()[0])
               for img in images}
    return {
        "domain_dim": 9, "codomain_dim": 10,
        "covered_monomials": [list(e) for e in sorted(covered)],
        "missing_monomial": [1, 1, 1],
        "image_equals_uvw_coefficient_zero":
            covered == {e for e in MONOMIALS if e != (1, 1, 1)},
        "operator_injective": len(covered) == 9,
    }


def deform_plane(G, order: int = 4) -> dict:
    """G: sympy cubic in x0..x5.  Solve the graph-slice recursion."""
    forms = {"A": [], "B": [], "C": []}
    syms = sp.symbols("a0:3 b0:3 c0:3")
    trials = {
        "A": syms[0] * u + syms[1] * v + syms[2] * w,
        "B": syms[3] * u + syms[4] * v + syms[5] * w,
        "C": syms[6] * u + syms[7] * v + syms[8] * w,
    }
    params = [u, v, w]
    bases = [ZETA * u, ZETA * v, ZETA * w]

    def build(trial_order=None):
        xs = [u, None, v, None, w, None]
        for idx, key in ((1, "A"), (3, "B"), (5, "C")):
            expr = bases[idx // 2] - sum(
                forms[key][i] * t**(i + 1) for i in range(len(forms[key])))
            if trial_order is not None:
                expr -= trials[key] * t**trial_order
            xs[idx] = expr
        F = sum(x**3 for x in (x0, x1, x2, x3, x4, x5)) + t * G
        return sp.expand(F.subs(
            dict(zip((x0, x1, x2, x3, x4, x5), xs))))

    for n in range(1, order + 1):
        coeff_n = sp.expand(build(trial_order=n).coeff(t, n))
        source = sp.expand(coeff_n.subs(
            {s: 0 for s in syms}))
        obstruction = sp.simplify(_coeffs(source)[4])
        eqs = _coeffs(coeff_n)
        sol = sp.solve(eqs, list(syms), dict=True)
        if len(sol) != 1:
            return {"G": str(G), "order_reached": n - 1,
                    "obstructed_at_order": n,
                    "obstruction_uvw_coefficient": str(obstruction),
                    "A_forms": [str(x) for x in forms["A"]],
                    "B_forms": [str(x) for x in forms["B"]],
                    "C_forms": [str(x) for x in forms["C"]]}
        s0 = sol[0]
        for key in forms:
            forms[key].append(sp.expand(trials[key].subs(s0)))
    sub = build()
    residual = all(sp.expand(sub.coeff(t, n)) == 0
                   for n in range(order + 1))
    return {"G": str(G), "order": order,
            "A_forms": [str(x) for x in forms["A"]],
            "B_forms": [str(x) for x in forms["B"]],
            "C_forms": [str(x) for x in forms["C"]],
            "residual_zero_through_order": bool(residual),
            "obstructed_at_order": None}


def first_order_obstruction_map() -> dict:
    """Obstruction functional at order 1 on all 56 cubic monomial
    directions: restrict G to L0 and read the uvw coefficient.
    Nonzero exactly for monomials with one factor from each
    complementary pair."""
    from itertools import combinations_with_replacement
    xs = [x0, x1, x2, x3, x4, x5]
    subs = {x0: u, x1: ZETA * u, x2: v, x3: ZETA * v,
            x4: w, x5: ZETA * w}
    nonzero = {}
    total = 0
    for combo in combinations_with_replacement(range(6), 3):
        total += 1
        monom = sp.Integer(1)
        for i in combo:
            monom *= xs[i]
        restricted = sp.expand(monom.subs(subs))
        coeff = sp.simplify(sp.Poly(restricted, u, v, w)
                            .coeff_monomial(u * v * w))
        if coeff != 0:
            nonzero[str(monom)] = str(coeff)
    return {"cubic_monomial_directions": total,
            "obstructed_directions_at_order_1": nonzero,
            "obstructed_count": len(nonzero),
            "kernel_dim_at_order_1": total - 1,
            "note": "order-1 obstruction is one linear functional; "
                    "higher-order conditions are polynomial, so "
                    "the full unobstructed locus is a cone inside "
                    "this hyperplane, not the hyperplane itself"}


def build_report() -> dict:
    return {
        "schema": "wst-hodge-fermat-fourfold-deformation/v1",
        "operator": operator_image_characterization(),
        "first_order_obstruction_map": first_order_obstruction_map(),
        "G_equals_x0_x2_x4": deform_plane(x0 * x2 * x4, order=4),
        "G_equals_x0sq_x2": deform_plane(x0**2 * x2, order=4),
        "G_equals_x0sq_x2_plus_x2sq_x4": deform_plane(
            x0**2 * x2 + x2**2 * x4, order=5),
        "algebraization_asserted": False,
    }


if __name__ == "__main__":
    print(json.dumps(build_report(), indent=2, sort_keys=True))

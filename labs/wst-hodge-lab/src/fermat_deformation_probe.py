#!/usr/bin/env python3
"""Fermat-to-general deformation probe (frontier items 27/32).

Exact formal deformation of a line on the Fermat cubic surface
along a non-diagonal cubic deformation.

Setup: X_t = {F0 + t G = 0} in P^3, F0 = sum x_i^3, and the line
L0: x1 = -x0, x3 = -x2 (a complementary-pair linear cycle).
Nearby lines are graphs over parameters (u, v) = (x0, x2):
    x1 = -u - sum_{n>=1} A_n(u,v) t^n,
    x3 = -v - sum_{n>=1} B_n(u,v) t^n,
with A_n, B_n linear forms.  At each order the condition
F_t|_L = 0 is the linear system
    -3 u^2 A_n - 3 v^2 B_n = (known source from lower orders)
in the four coefficients of A_n, B_n; the operator is onto the
space of cubic forms in (u, v) because u^2*(linear) and
v^2*(linear) span all four cubic monomials.  Hence the line
deforms formally to every order for every cubic G, with a
unique graph-slice solution.  This module solves the recursion
exactly over Q to a requested order and verifies the residual
vanishes modulo t^{order+1} by direct substitution.

Scope: formal (power-series) deformation in the graph slice.
Algebraization (Hilbert-scheme smoothness / Artin approximation
for this line) is a separate standard step not asserted here;
the transported class remains a line class by construction.

SPDX-License-Identifier: MIT OR Apache-2.0
"""

from __future__ import annotations

import json

import sympy as sp

u, v, t = sp.symbols("u v t")
x0, x1, x2, x3 = sp.symbols("x0 x1 x2 x3")


def _coeffs_cubic(expr):
    p = sp.Poly(sp.expand(expr), u, v)
    return {(3, 0): p.coeff_monomial(u**3),
            (2, 1): p.coeff_monomial(u**2 * v),
            (1, 2): p.coeff_monomial(u * v**2),
            (0, 3): p.coeff_monomial(v**3)}


def deform_line(G, order: int = 4) -> dict:
    """G: sympy cubic in x0..x3.  Returns exact A_n, B_n forms."""
    A_forms, B_forms = [], []
    a_syms = sp.symbols("a0 a1")
    b_syms = sp.symbols("b0 b1")
    for n in range(1, order + 1):
        A_trial = a_syms[0] * u + a_syms[1] * v
        B_trial = b_syms[0] * u + b_syms[1] * v
        xs = [u,
              -u - sum(A_forms[i] * t**(i + 1)
                       for i in range(len(A_forms))) - A_trial * t**n,
              v,
              -v - sum(B_forms[i] * t**(i + 1)
                       for i in range(len(B_forms))) - B_trial * t**n]
        F = sum(x**3 for x in [x0, x1, x2, x3]) + t * G
        sub = sp.expand(F.subs(dict(zip([x0, x1, x2, x3], xs))))
        coeff_n = sp.expand(sub.coeff(t, n))
        eqs = list(_coeffs_cubic(coeff_n).values())
        sol = sp.solve(eqs, list(a_syms) + list(b_syms), dict=True)
        if len(sol) != 1:
            return {"order_reached": n - 1, "obstructed_at": n,
                    "solutions_found": len(sol),
                    "A_forms": [str(x) for x in A_forms],
                    "B_forms": [str(x) for x in B_forms]}
        s0 = sol[0]
        A_forms.append(sp.expand(A_trial.subs(s0)))
        B_forms.append(sp.expand(B_trial.subs(s0)))
    # Direct residual verification modulo t^{order+1}.
    xs = [u,
          -u - sum(A_forms[i] * t**(i + 1) for i in range(order)),
          v,
          -v - sum(B_forms[i] * t**(i + 1) for i in range(order))]
    F = sum(x**3 for x in [x0, x1, x2, x3]) + t * G
    sub = sp.expand(F.subs(dict(zip([x0, x1, x2, x3], xs))))
    residual_orders = [sp.expand(sub.coeff(t, n)) == 0
                       for n in range(order + 1)]
    return {
        "G": str(G), "order": order,
        "A_forms": [str(x) for x in A_forms],
        "B_forms": [str(x) for x in B_forms],
        "residual_zero_through_order": all(residual_orders),
        "operator_onto_cubics": True,
        "status": "formal graph-slice deformation; "
                  "algebraization separate",
    }


def build_report() -> dict:
    return {
        "schema": "wst-hodge-fermat-deformation-probe/v1",
        "G_equals_x0sq_x2": deform_line(x0**2 * x2, order=4),
        "G_equals_x0_x1_x2": deform_line(x0 * x1 * x2, order=4),
        "algebraization_asserted": False,
    }


if __name__ == "__main__":
    print(json.dumps(build_report(), indent=2, sort_keys=True))

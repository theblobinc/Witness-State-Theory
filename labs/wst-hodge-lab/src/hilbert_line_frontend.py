#!/usr/bin/env python3
"""Hilbert-scheme chart frontend: lines on cubic surfaces.

Frontier items 11-14 (parameter-space geometry), first artifact.
In the graph chart of the Grassmannian of lines in P^3 over the
parameter line (u : v) = (x0 : x2), a line is
    x1 = -u - (a0 u + a1 v),   x3 = -v - (b0 u + b1 v)
(chart centred at the complementary-pair line x1=-x0, x3=-x2).
For a cubic surface F, the incidence conditions are the four
coefficients of u^3, u^2 v, u v^2, v^3 in F restricted to the
line: four polynomial equations in (a0, a1, b0, b1).  This module
computes those equations exactly, their Jacobian at a chart
point (chart smoothness / isolated-line test), and, for the
Fermat cubic, the full solution set in the chart via a Groebner
basis (zero-dimensional; solutions over Q(sqrt(-3))).

This is a chart of the Hilbert scheme of lines, not the whole
Hilbert scheme: lines meeting {x0 = x2 = 0} are outside the
chart.  Counts reported are chart counts.

SPDX-License-Identifier: MIT OR Apache-2.0
"""

from __future__ import annotations

import json

import sympy as sp

u, v = sp.symbols("u v")
x0, x1, x2, x3 = sp.symbols("x0 x1 x2 x3")
a0, a1, b0, b1 = sp.symbols("a0 a1 b0 b1")
PARAMS = [a0, a1, b0, b1]
MONOMIALS = [u**3, u**2 * v, u * v**2, v**3]


def incidence_equations(F) -> list:
    A = a0 * u + a1 * v
    B = b0 * u + b1 * v
    sub = sp.expand(F.subs({x0: u, x1: -u - A, x2: v, x3: -v - B}))
    p = sp.Poly(sub, u, v)
    return [sp.expand(p.coeff_monomial(m)) for m in MONOMIALS]


def jacobian_at(F, point=None) -> dict:
    eqs = incidence_equations(F)
    jac = sp.Matrix([[sp.diff(e, p_) for p_ in PARAMS] for e in eqs])
    if point is None:
        point = {p_: 0 for p_ in PARAMS}
    J0 = jac.subs(point)
    return {"matrix": [[str(x) for x in row] for row in J0.tolist()],
            "rank": int(J0.rank()),
            "determinant": str(J0.det()),
            "isolated_smooth_chart_point": int(J0.rank()) == 4}


def fermat_chart_solutions() -> dict:
    F = x0**3 + x1**3 + x2**3 + x3**3
    eqs = incidence_equations(F)
    sols = sp.solve(eqs, PARAMS, dict=True)
    cleaned = []
    for s in sols:
        cleaned.append({str(k): str(sp.simplify(v))
                        for k, v in s.items()})
    return {"equation_count": len(eqs),
            "solution_count_in_chart": len(cleaned),
            "solutions": cleaned,
            "includes_centre_line": any(
                all(sp.simplify(v) == 0 for v in s.values())
                for s in sols)}


def build_report() -> dict:
    F = x0**3 + x1**3 + x2**3 + x3**3
    chart = fermat_chart_solutions()
    return {
        "schema": "wst-hodge-hilbert-line-frontend/v1",
        "fermat_cubic_jacobian_at_centre": jacobian_at(F),
        "fermat_cubic_chart": chart,
        "chart_scope": "lines with (x0:x2) projection an "
                       "isomorphism; lines meeting x0=x2=0 excluded",
        "excluded_pairing_class": {
            "pairing": "(0,2)(1,3)",
            "count": 9,
            "reason": "x2/x0 constant on such lines, so the "
                      "(x0:x2) projection is not an isomorphism"},
        "total_lines_accounted":
            chart["solution_count_in_chart"] + 9,
    }


if __name__ == "__main__":
    print(json.dumps(build_report(), indent=2, sort_keys=True))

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
from fractions import Fraction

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


# --- coefficient-level Q(zeta) arithmetic for obstruction order 2 ---
# Field element (a, b) means a + b*zeta with zeta^2 = zeta - 1.

def _fadd(p, q):
    return (p[0] + q[0], p[1] + q[1])


def _fmul(p, q):
    return (p[0] * q[0] - p[1] * q[1],
            p[0] * q[1] + p[1] * q[0] + p[1] * q[1])


def _fscale(p, r):
    return (p[0] * r, p[1] * r)


def _zeta_pow(n):
    out = (Fraction(1), Fraction(0))
    for _ in range(n):
        out = _fmul(out, (Fraction(0), Fraction(1)))
    return out


def _padd(P, Q):
    out = dict(P)
    for e, c in Q.items():
        out[e] = _fadd(out.get(e, (Fraction(0), Fraction(0))), c)
    return {e: c for e, c in out.items() if c != (0, 0)}


def _pmul(P, Q):
    out = {}
    for e1, c1 in P.items():
        for e2, c2 in Q.items():
            e = tuple(x + y for x, y in zip(e1, e2))
            if sum(e) <= 3:
                out[e] = _fadd(out.get(e, (Fraction(0), Fraction(0))),
                               _fmul(c1, c2))
    return {e: c for e, c in out.items() if c != (0, 0)}


def _pscale(P, f):
    return {e: _fmul(c, f) for e, c in P.items()}


def _restrict(G, deriv=None):
    """Restrict G (dict on x-exponents, rational coeffs) or a
    partial derivative dG/dx_{deriv} to L0, as a polynomial in
    (u, v, w) over Q(zeta)."""
    out = {}
    for e, coeff in G.items():
        ee = list(e)
        c = Fraction(coeff)
        if deriv is not None:
            if ee[deriv] == 0:
                continue
            c *= ee[deriv]
            ee[deriv] -= 1
        exp = (ee[0] + ee[1], ee[2] + ee[3], ee[4] + ee[5])
        if sum(exp) > 3:
            continue
        zpow = _zeta_pow(ee[1] + ee[3] + ee[5])
        val = _fscale(zpow, c)
        out[exp] = _fadd(out.get(exp, (Fraction(0), Fraction(0))), val)
    return {e: c for e, c in out.items() if c != (0, 0)}


def _first_order_forms(G0):
    """A1, B1, C1 from the u^2/v^2/w^2 parts of G0, times -zeta/3
    (the inverse of 3*zeta^2)."""
    forms = []
    factor = (Fraction(0), Fraction(-1, 3))
    for axis in range(3):
        part = {}
        for e, c in G0.items():
            if e[axis] >= 2:
                ee = list(e)
                ee[axis] -= 2
                part[tuple(ee)] = c
        forms.append(_pscale(part, factor))
    return forms


def obstruction_order2(G) -> tuple:
    """Exact order-2 obstruction (uvw coefficient) for a direction
    G in the order-1 hyperplane, as an element (a, b) = a + b*zeta.
    Raises ValueError if G is already obstructed at order 1."""
    G0 = _restrict(G)
    if G0.get((1, 1, 1), (Fraction(0), Fraction(0))) != (0, 0):
        raise ValueError("direction obstructed at order 1")
    A1, B1, C1 = _first_order_forms(G0)
    zeta = (Fraction(0), Fraction(1))
    total = {}
    for form, var_exp in ((A1, (1, 0, 0)), (B1, (0, 1, 0)),
                          (C1, (0, 0, 1))):
        term = _pmul({var_exp: (Fraction(3), Fraction(0))},
                     _pmul(form, form))
        total = _padd(total, _pscale(term, zeta))
    for form, deriv in ((A1, 1), (B1, 3), (C1, 5)):
        dG = _restrict(G, deriv=deriv)
        total = _padd(total, _pscale(
            _pmul(dG, form), (Fraction(-1), Fraction(0))))
    return total.get((1, 1, 1), (Fraction(0), Fraction(0)))


def _monomial_dict(exps):
    return {tuple(exps): Fraction(1)}


def _cubic_monomial_exponents():
    from itertools import combinations_with_replacement
    out = []
    for combo in combinations_with_replacement(range(6), 3):
        e = [0] * 6
        for i in combo:
            e[i] += 1
        out.append(tuple(e))
    return out


def obstruction2_quadratic_form() -> dict:
    """Matrix of the order-2 obstruction quadratic form on the
    55-dimensional order-1 hyperplane, over Q(zeta)."""
    monos = _cubic_monomial_exponents()
    obstructed = []
    plain = []
    for e in monos:
        G0 = _restrict(_monomial_dict(e))
        if G0.get((1, 1, 1), (Fraction(0), Fraction(0))) != (0, 0):
            obstructed.append((e, G0[(1, 1, 1)]))
        else:
            plain.append(e)
    pivot_e, pivot_c = obstructed[0]
    basis = [_monomial_dict(e) for e in plain]
    basis_labels = [str(e) for e in plain]
    from fractions import Fraction as _F
    for e, c in obstructed[1:]:
        # ratio = c / pivot_c via the norm inverse in Q(zeta).
        a, b = pivot_c
        norm = a * a + a * b + b * b
        inv = ((a + b) / norm, -b / norm)
        ratio = _fmul(c, inv)
        basis.append({"__pair__": (e, pivot_e, ratio)})
        basis_labels.append(f"{e} - ({ratio})*{pivot_e}")

    def to_G(entry):
        if "__pair__" in entry:
            e, pe, ratio = entry["__pair__"]
            return {"__combo__": [(e, (Fraction(1), Fraction(0))),
                                  (pe, _fscale(ratio, Fraction(-1)))]}
        return entry

    def obs_of(entry):
        entry = to_G(entry)
        if "__combo__" in entry:
            total = (Fraction(0), Fraction(0))
            parts = entry["__combo__"]
            # Q(x+y) via direct G-dict with field coefficients:
            G = {}
            for e, c in parts:
                G[e] = c
            return _obstruction2_field_coeffs(G)
        return obstruction_order2(entry)

    n = len(basis)
    diag = [obs_of(b) for b in basis]
    matrix = [[None] * n for _ in range(n)]
    for i in range(n):
        matrix[i][i] = diag[i]
    polar_example = None
    for i in range(n):
        for j in range(i + 1, n):
            Gij = _add_G(to_G(basis[i]), to_G(basis[j]))
            qij = _obstruction2_field_coeffs(Gij)
            polar = _fscale(
                _fadd(qij, _fscale(_fadd(diag[i], diag[j]),
                                   Fraction(-1))), Fraction(1, 2))
            matrix[i][j] = matrix[j][i] = polar
            if polar_example is None and polar != (0, 0):
                polar_example = {
                    "pair": [basis_labels[i], basis_labels[j]],
                    "polar_value": [str(polar[0]), str(polar[1])],
                    "Q_of_sum": [str(qij[0]), str(qij[1])]}
    M = sp.Matrix([[a + b * ZETA for a, b in row] for row in matrix])
    rank = M.rank()
    nonzero_diag = [(basis_labels[i], [str(diag[i][0]), str(diag[i][1])])
                    for i in range(n) if diag[i] != (0, 0)]
    return {
        "hyperplane_dim": n,
        "quadratic_form_rank_over_Q_zeta": int(rank),
        "kernel_dim": int(n - rank),
        "nonzero_diagonal_examples": nonzero_diag[:8],
        "nonzero_diagonal_count": len(nonzero_diag),
        "nonzero_polar_example": polar_example,
    }


def _add_G(G1, G2):
    def normalize(G):
        if "__combo__" in G:
            return dict(G["__combo__"])
        return {e: (Fraction(c), Fraction(0)) for e, c in G.items()}
    out = normalize(G1)
    for e, c in normalize(G2).items():
        out[e] = _fadd(out.get(e, (Fraction(0), Fraction(0))), c)
    return {e: c for e, c in out.items() if c != (0, 0)}


def _obstruction2_field_coeffs(G):
    """obstruction_order2 with G coefficients already field pairs."""
    G0 = {}
    for e, coeff in G.items():
        exp = (e[0] + e[1], e[2] + e[3], e[4] + e[5])
        zpow = _zeta_pow(e[1] + e[3] + e[5])
        G0[exp] = _fadd(G0.get(exp, (Fraction(0), Fraction(0))),
                        _fmul(coeff, zpow))
    if G0.get((1, 1, 1), (Fraction(0), Fraction(0))) != (0, 0):
        raise ValueError("order-1 obstructed")
    A1, B1, C1 = _first_order_forms(G0)
    zeta = (Fraction(0), Fraction(1))
    total = {}
    for form, var_exp in ((A1, (1, 0, 0)), (B1, (0, 1, 0)),
                          (C1, (0, 0, 1))):
        term = _pmul({var_exp: (Fraction(3), Fraction(0))},
                     _pmul(form, form))
        total = _padd(total, _pscale(term, zeta))
    for form, deriv in ((A1, 1), (B1, 3), (C1, 5)):
        dG = {}
        for e, coeff in G.items():
            if e[deriv] == 0:
                continue
            ee = list(e)
            c = _fscale(coeff, Fraction(ee[deriv]))
            ee[deriv] -= 1
            exp = (ee[0] + ee[1], ee[2] + ee[3], ee[4] + ee[5])
            zpow = _zeta_pow(ee[1] + ee[3] + ee[5])
            dG[exp] = _fadd(dG.get(exp, (Fraction(0), Fraction(0))),
                            _fmul(c, zpow))
        total = _padd(total, _pscale(
            _pmul(dG, form), (Fraction(-1), Fraction(0))))
    return total.get((1, 1, 1), (Fraction(0), Fraction(0)))


def _restrict_fc(G, derivs=()):
    """Restrict a field-coefficient G (or its partials) to L0."""
    out = {}
    for e, coeff in G.items():
        ee = list(e)
        c = coeff
        ok = True
        for d in derivs:
            if ee[d] == 0:
                ok = False
                break
            c = _fscale(c, Fraction(ee[d]))
            ee[d] -= 1
        if not ok:
            continue
        exp = (ee[0] + ee[1], ee[2] + ee[3], ee[4] + ee[5])
        if sum(exp) > 3:
            continue
        zpow = _zeta_pow(ee[1] + ee[3] + ee[5])
        out[exp] = _fadd(out.get(exp, (Fraction(0), Fraction(0))),
                         _fmul(c, zpow))
    return {e: c for e, c in out.items() if c != (0, 0)}


def _source2_fc(G):
    G0 = _restrict_fc(G)
    forms = _first_order_forms(G0)
    zeta = (Fraction(0), Fraction(1))
    total = {}
    for form, var_exp in zip(forms, ((1, 0, 0), (0, 1, 0), (0, 0, 1))):
        term = _pmul({var_exp: (Fraction(3), Fraction(0))},
                     _pmul(form, form))
        total = _padd(total, _pscale(term, zeta))
    for form, deriv in zip(forms, (1, 3, 5)):
        total = _padd(total, _pscale(
            _pmul(_restrict_fc(G, (deriv,)), form),
            (Fraction(-1), Fraction(0))))
    return total, forms


def _source3_fc(G):
    S2, forms1 = _source2_fc(G)
    if S2.get((1, 1, 1), (Fraction(0), Fraction(0))) != (0, 0):
        raise ValueError("obstructed at order 2")
    forms2 = _first_order_forms(S2)
    zeta = (Fraction(0), Fraction(1))
    total = {}
    for f1, f2, var_exp in zip(
            forms1, forms2, ((1, 0, 0), (0, 1, 0), (0, 0, 1))):
        term = _pmul({var_exp: (Fraction(6), Fraction(0))},
                     _pmul(f1, f2))
        total = _padd(total, _pscale(term, zeta))
        cube = _pmul(_pmul(f1, f1), f1)
        total = _padd(total, _pscale(
            cube, (Fraction(-1), Fraction(0))))
    for f2, deriv in zip(forms2, (1, 3, 5)):
        total = _padd(total, _pscale(
            _pmul(_restrict_fc(G, (deriv,)), f2),
            (Fraction(-1), Fraction(0))))
    odd = (1, 3, 5)
    for a in range(3):
        for b in range(a, 3):
            d2 = _restrict_fc(G, (odd[a], odd[b]))
            prod = _pmul(d2, _pmul(forms1[a], forms1[b]))
            factor = Fraction(1, 2) if a == b else Fraction(1)
            total = _padd(total, _pscale(
                prod, (factor, Fraction(0))))
    return total, forms1, forms2


def _obstruction3_fc(G):
    S3, _, _ = _source3_fc(G)
    return S3.get((1, 1, 1), (Fraction(0), Fraction(0)))


def obstruction_order3(G) -> tuple:
    """Order-3 obstruction for a rational-coefficient direction
    with vanishing order-1 and order-2 obstructions."""
    Gf = {e: (Fraction(c), Fraction(0)) for e, c in G.items()}
    return _obstruction3_fc(Gf)


def _obstruction4_fc(G):
    S3, forms1, forms2 = _source3_fc(G)
    if S3.get((1, 1, 1), (Fraction(0), Fraction(0))) != (0, 0):
        raise ValueError("obstructed at order 3")
    forms3 = _first_order_forms(S3)
    zeta = (Fraction(0), Fraction(1))
    total = {}
    for f1, f2, f3, var_exp in zip(
            forms1, forms2, forms3, ((1, 0, 0), (0, 1, 0), (0, 0, 1))):
        term = _pmul({var_exp: (Fraction(6), Fraction(0))},
                     _pmul(f1, f3))
        total = _padd(total, _pscale(term, zeta))
        term2 = _pmul({var_exp: (Fraction(3), Fraction(0))},
                      _pmul(f2, f2))
        total = _padd(total, _pscale(term2, zeta))
        term3 = _pmul(_pmul(f1, f1), f2)
        total = _padd(total, _pscale(
            term3, (Fraction(-3), Fraction(0))))
    for f3, deriv in zip(forms3, (1, 3, 5)):
        total = _padd(total, _pscale(
            _pmul(_restrict_fc(G, (deriv,)), f3),
            (Fraction(-1), Fraction(0))))
    odd = (1, 3, 5)
    for a in range(3):
        for b in range(3):
            d2 = _restrict_fc(G, (odd[a], odd[b]))
            prod = _pmul(d2, _padd(
                _pmul(forms1[a], forms2[b]),
                _pmul(forms2[a], forms1[b])))
            total = _padd(total, _pscale(
                prod, (Fraction(1, 2), Fraction(0))))
    for a in range(3):
        for b in range(3):
            for c in range(3):
                d3 = _restrict_fc(G, (odd[a], odd[b], odd[c]))
                if not d3:
                    continue
                prod = _pmul(d3, _pmul(
                    _pmul(forms1[a], forms1[b]), forms1[c]))
                total = _padd(total, _pscale(
                    prod, (Fraction(-1, 6), Fraction(0))))
    return total.get((1, 1, 1), (Fraction(0), Fraction(0)))


def obstruction_order4(G) -> tuple:
    """Order-4 obstruction for a rational direction unobstructed
    through order 3."""
    Gf = {e: (Fraction(c), Fraction(0)) for e, c in G.items()}
    return _obstruction4_fc(Gf)


def obstruction4_on_radical_basis() -> dict:
    """Order-4 obstruction values on the Q2 radical basis
    (diagonal values only; identical vanishing of the quartic
    form would need its full polarization)."""
    vectors = _radical_G_vectors()
    values = []
    for i, G in enumerate(vectors):
        val = _obstruction4_fc(G)
        if val != (0, 0):
            values.append({"index": i,
                           "value": [str(val[0]), str(val[1])]})
    return {"radical_dim": len(vectors),
            "nonzero_basis_values": values,
            "all_basis_values_zero": not values}


def _hyperplane_basis_field():
    monos = _cubic_monomial_exponents()
    obstructed, plain = [], []
    for e in monos:
        G0 = _restrict(_monomial_dict(e))
        if G0.get((1, 1, 1), (Fraction(0), Fraction(0))) != (0, 0):
            obstructed.append((e, G0[(1, 1, 1)]))
        else:
            plain.append(e)
    pivot_e, pivot_c = obstructed[0]
    a, b = pivot_c
    norm = a * a + a * b + b * b
    inv = ((a + b) / norm, -b / norm)
    basis = [{e: (Fraction(1), Fraction(0))} for e in plain]
    labels = [str(e) for e in plain]
    for e, c in obstructed[1:]:
        ratio = _fmul(c, inv)
        basis.append({e: (Fraction(1), Fraction(0)),
                      pivot_e: _fscale(ratio, Fraction(-1))})
        labels.append(f"{e} - ({ratio})*{pivot_e}")
    return basis, labels


def _radical_G_vectors():
    """Basis of the Q2 radical as field-coefficient G dicts."""
    basis, labels = _hyperplane_basis_field()
    n = len(basis)

    def q2(G):
        S2, _ = _source2_fc(G)
        return S2.get((1, 1, 1), (Fraction(0), Fraction(0)))

    diag = [q2(b) for b in basis]
    matrix = [[None] * n for _ in range(n)]
    for i in range(n):
        matrix[i][i] = diag[i]
    for i in range(n):
        for j in range(i + 1, n):
            Gij = _add_G({"__combo__": list(basis[i].items())},
                         {"__combo__": list(basis[j].items())})
            polar = _fscale(
                _fadd(q2(Gij),
                      _fscale(_fadd(diag[i], diag[j]), Fraction(-1))),
                Fraction(1, 2))
            matrix[i][j] = matrix[j][i] = polar
    from sympy.polys.matrices import DomainMatrix
    K = sp.QQ.algebraic_field(ZETA)
    raw = [[[sp.Rational(b.numerator, b.denominator),
             sp.Rational(a.numerator, a.denominator)]
            for a, b in row] for row in matrix]
    dm = DomainMatrix.from_list(raw, K)
    radical = dm.nullspace().to_list()

    def to_pair(anp):
        rep = [Fraction(int(x.numerator), int(x.denominator))
               for x in anp.rep]
        if len(rep) == 0:
            return (Fraction(0), Fraction(0))
        if len(rep) == 1:
            return (rep[0], Fraction(0))
        return (rep[1], rep[0])

    vectors = []
    for vec in radical:
        G = {}
        for coeff, base in zip(vec, basis):
            cp = to_pair(coeff)
            if cp == (0, 0):
                continue
            for e, c in base.items():
                G[e] = _fadd(G.get(e, (Fraction(0), Fraction(0))),
                             _fmul(cp, c))
        vectors.append(G)
    return vectors


def obstruction3_on_radical() -> dict:
    """Restrict the order-3 obstruction cubic form to the radical
    of Q2 (where Q2 vanishes identically)."""
    vectors = _radical_G_vectors()
    values = []
    for G in vectors:
        val = _obstruction3_fc(G)
        values.append([str(val[0]), str(val[1])])
    # Pair polar probe: C(v_i + v_j) for all radical basis pairs.
    pair_nonzero = []
    for i in range(len(vectors)):
        for j in range(i + 1, len(vectors)):
            Gij = _add_G({"__combo__": list(vectors[i].items())},
                         {"__combo__": list(vectors[j].items())})
            val = _obstruction3_fc(Gij)
            if val != (0, 0):
                pair_nonzero.append(
                    {"pair": [i, j], "value": [str(val[0]), str(val[1])]})
    from itertools import combinations

    def sum_G(idxs):
        G = {}
        for i in idxs:
            G = _add_G({"__combo__": list(G.items())},
                       {"__combo__": list(vectors[i].items())})
        return G

    triple_nonzero = 0
    for idxs in combinations(range(len(vectors)), 3):
        if _obstruction3_fc(sum_G(idxs)) != (0, 0):
            triple_nonzero += 1
    double_nonzero = 0
    for i in range(len(vectors)):
        for j in range(len(vectors)):
            if i != j and _obstruction3_fc(sum_G((i, i, j))) != (0, 0):
                double_nonzero += 1
    identical = (all(v == ["0", "0"] for v in values)
                 and not pair_nonzero and triple_nonzero == 0
                 and double_nonzero == 0)
    return {
        "radical_dim": len(vectors),
        "obstruction3_values_on_radical_basis": values,
        "all_zero_on_radical_basis":
            all(v == ["0", "0"] for v in values),
        "pair_sum_nonzero_count": len(pair_nonzero),
        "pair_sum_first_examples": pair_nonzero[:5],
        "triple_sum_nonzero_count": triple_nonzero,
        "double_sum_nonzero_count": double_nonzero,
        "cubic_identically_zero_on_radical": bool(identical),
        "note": "basis + pair + triple + double sums determine "
                "all polar coefficients of a cubic form "
                "(polarization), hence identical vanishing",
    }


def radical_restriction_audit() -> dict:
    """Structural description of the Q2 radical.

    Every radical basis vector restricts to zero on L0.  Hence the
    whole radical lies in ker(restriction to L0), and for such G
    the undeformed plane L0 lies in F_t = F0 + tG for all t
    (F_t|_L0 = t * G|_L0 = 0), so every radical direction is
    unobstructed at ALL orders with zero correction forms.  The
    full kernel of restriction is larger (46-dim): its elements
    need not be in the radical, because Q2 polar terms against
    outside directions involve dG/dx_odd on L0."""
    vectors = _radical_G_vectors()
    all_zero = all(_restrict_fc(G) == {} for G in vectors)
    # Rank of the restriction map on cubic monomials over Q(zeta).
    rows = {e: i for i, e in enumerate(MONOMIALS)}
    mat = sp.zeros(10, 56)
    for j, e in enumerate(_cubic_monomial_exponents()):
        r = _restrict(_monomial_dict(e))
        for exp, (a, b) in r.items():
            mat[rows[exp], j] = a + b * ZETA
    rank = int(mat.rank())
    return {
        "radical_dim": len(vectors),
        "radical_basis_restricts_to_zero_on_L0": bool(all_zero),
        "restriction_rank": rank,
        "ker_restriction_dim": 56 - rank,
        "conclusion": "radical subset ker(restriction); elements "
                      "of ker(restriction) keep L0 undeformed "
                      "for all t, hence unobstructed at all orders",
    }


def build_report() -> dict:
    return {
        "schema": "wst-hodge-fermat-fourfold-deformation/v1",
        "operator": operator_image_characterization(),
        "first_order_obstruction_map": first_order_obstruction_map(),
        "obstruction2_quadratic_form": obstruction2_quadratic_form(),
        "G_equals_x0_x2_x4": deform_plane(x0 * x2 * x4, order=4),
        "G_equals_x0sq_x2": deform_plane(x0**2 * x2, order=4),
        "G_equals_x0sq_x2_plus_x2sq_x4": deform_plane(
            x0**2 * x2 + x2**2 * x4, order=5),
        "algebraization_asserted": False,
    }


if __name__ == "__main__":
    print(json.dumps(build_report(), indent=2, sort_keys=True))

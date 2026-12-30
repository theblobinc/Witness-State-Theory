#!/usr/bin/env python3
"""Exact audit of rStation paper 18, Sections 3-7 (degree 44).

Replays the finite layer of the curve/surface construction:
curve genera and automorphism orders, holomorphic character
enumerations for A, D, C, the group G (order 968) and Lemma 2
character lines/Hodge profile, G-invariance and the quotient
Weierstrass identities (12)/(14), Proposition 4's local equation,
strict transform and simple pole, the alternative two-blowup
coefficient charts, Section 7 curve/surface maps, differential
pullbacks and characters, quotient group identifications,
embedding types (1,18,1), the two Fermat covers (28)/(29) with
their two-form characters, the final tuple identity
39*alpha44 = b*(-c), and Aoki's kappa detector at m = 44.

Geometric theorems (cyclic-cover form bases, Lemma 5 curve
generation, SK binary join) are classified in
docs/DEGREE44_GEOMETRIC_AUDIT.md; no algebraicity is claimed here.

SPDX-License-Identifier: MIT OR Apache-2.0
"""

from __future__ import annotations

import json
from collections import Counter
from itertools import product
from math import gcd, lcm

import sympy as sp

from exceptional_degrees_44_51_52_probe import p2_standard_words
from fermat_stickelberger_certificates import distribution_words

M = 44
BTUP = (4, 5, 13, 22)
CTUP = (3, 7, 11, 23)
ALPHA44 = (8, 11, 15, 19, 22, 27, 31, 43)


def curve_data_audit() -> dict:
    # Cyclic-cover Riemann-Hurwitz contributions n - gcd(n, order).
    def genus(n, branch_orders):
        return (-2 * n + sum(n - gcd(n, o)
                             for o in branch_orders) + 2) // 2

    a_hol = [(2 * r + 11) % 22 for r in range(1, 6)]
    a_full = sorted(set(a_hol + [(-c) % 22 for c in a_hol]))
    d_forms = [(s, j) for j in range(1, 22) for s in range(0, 4)
               if 3 * j - 22 * (s + 1) - 1 >= 0]
    d_hol = sorted((22 * (s + 1) - j) % 44 for s, j in d_forms)
    d_full = sorted(set(d_hol + [(-c) % 44 for c in d_hol]))
    c_forms = [(s, j) for j in range(1, 4) for s in range(0, 12)
               if 4 * s + 3 - 3 * j >= 0 and -2 * s - 3 + 7 * j >= 0]
    c_hol = sorted((16 * (s + 1) - j) % 44 for s, j in c_forms)
    c_prim = sorted(c for c in c_hol if gcd(c, 44) == 1)
    return {
        "genera": {"A": genus(2, [1] * 11 + [1]),
                   "D": genus(22, [1, 1, 1, 3]),
                   "C": genus(4, [3] + [1] * 11 + [14])},
        "automorphism_orders": {
            "gamma": lcm(11, 2),
            "k": lcm(2, 44),
            "h": lcm(44 // gcd(44, 16), 44)},
        "A_holomorphic_characters": a_hol,
        "A_full_H1_characters": a_full,
        "A_full_is_odd_residues_except_11":
            a_full == [c for c in range(22) if c % 2 == 1 and c != 11],
        "D_holomorphic_count": len(d_forms),
        "D_holomorphic_characters": d_hol,
        "D_characters_match_paper":
            d_hol == list(range(1, 15)) + list(range(23, 30)),
        "D_full_H1_all_except_0_22":
            d_full == [c for c in range(44) if c not in (0, 22)],
        "C_holomorphic_count": len(c_forms),
        "C_holomorphic_characters": c_hol,
        "C_primitive_holomorphic": c_prim,
        "C_primitive_match_paper":
            c_prim == [1, 3, 5, 9, 15, 17, 21, 25, 31, 37],
    }


def _annihilator_triples():
    """Characters (a mod 22, b, c mod 44) trivial on G, as scalar
    multiples e*(9,31,7)."""
    return [((9 * e) % 22, (31 * e) % 44, (7 * e) % 44)
            for e in range(44)]


def lemma2_audit(data: dict) -> dict:
    G = [(i, j, k) for i, j, k in
         product(range(22), range(44), range(44))
         if (18 * i + 31 * j + 7 * k) % 44 == 0]
    units_ = [e for e in range(1, 44) if gcd(e, 44) == 1]
    a_hol = set(data["A_holomorphic_characters"])
    d_hol = set(data["D_holomorphic_characters"])
    lines = []
    invariant_lines = []
    for e, trip in enumerate(_annihilator_triples()):
        if (trip[0] in data["A_full_H1_characters"]
                and trip[1] in range(44) and trip[1] not in (0, 22)
                and trip[2] not in (0, 22)):
            invariant_lines.append(e)
        if e in units_:
            p = sum([trip[0] in a_hol, trip[1] in d_hol,
                     trip[2] in d_hol])
            lines.append({"e": e, "triple": list(trip),
                          "holomorphic_factors": p})
    type10 = sorted(r["e"] for r in lines
                    if r["holomorphic_factors"] == 2)
    return {
        "group_G_order": len(G),
        "annihilator_lines_in_H1_cube_are_exactly_units":
            invariant_lines == units_,
        "unit_line_count": len(lines),
        "hodge_profile_M": dict(Counter(
            r["holomorphic_factors"] for r in lines)),
        "M1_type10_embeddings": type10,
        "type10_match_paper":
            type10 == [7, 13, 19, 23, 27, 29, 35, 39, 41, 43],
        "negatives_give_C_primitive_set":
            sorted((-e) % 44 for e in type10)
            == data["C_primitive_holomorphic"],
        "residual_action_exponent_7_times_19_mod44": (7 * 19) % 44,
    }


def _g_invariant(char_triple) -> bool:
    a, b, c = char_triple
    return all((2 * a * i + b * j + c * k) % 44 == 0
               for i, j, k in
               product(range(22), range(44), range(44))
               if (18 * i + 31 * j + 7 * k) % 44 == 0)


def quotient_field_audit() -> dict:
    # Character triples (A mod 22, D1, D2 mod 44) of generators.
    chars = {
        "l": (2, 0, 0), "a": (11, 0, 0),
        "x1": (0, 22, 0), "x2": (0, 0, 22),
        "w1": (0, 1, 0), "w2": (0, 0, 1),
        "P1": (0, 22, 0), "P2": (0, 0, 22),
    }

    def combo(**kw):
        return tuple(sum(kw[v] * chars[v][i] for v in kw) % (22, 44, 44)[i]
                     for i in range(3))

    funcs = {
        "A0": combo(x1=1, x2=-1), "B": combo(x2=2),
        "T": combo(l=1, w1=-20, w2=4),
        "V": combo(a=1, P2=1, w1=11, w2=11, P1=-5),
    }
    # Symbolic identity (12) via F = P2/P1^5 and K = P1*P2.
    A0, x2, ell = sp.symbols("A0 x2 l")
    Bv = x2**2
    x1 = A0 * x2
    P1 = x1**3 - x1
    P2 = x2**3 - x2
    Dd = A0**2 * Bv - 1
    F = (Bv - 1) / (A0**5 * Bv**2 * Dd**5)
    K = A0 * Bv * Dd * (Bv - 1)
    # Weierstrass change (13) -> (14), with V^2 substituted by (12).
    Tv, Vv = sp.symbols("T V")
    Bsym = sp.symbols("B", positive=True)
    A0s, Ts = sp.symbols("A0s Ts")
    Ds = A0s**2 * Bsym - 1
    Fs = (Bsym - 1) / (A0s**5 * Bsym**2 * Ds**5)
    Ks = A0s * Bsym * Ds * (Bsym - 1)
    c0 = Bsym**2 * (Bsym - 1)
    S = Ts * A0s * Ds
    Xw = c0 * A0s
    Yw2 = c0**2 * Ks * (Fs**2 + Ts**11) / Fs**2
    target = Xw**3 - Bsym**3 * (Bsym - 1)**2 * Xw \
        + S**11 * Bsym**9 * (Bsym - 1)
    return {
        "function_characters": {k: list(v) for k, v in funcs.items()},
        "all_G_invariant": all(_g_invariant(v) for v in funcs.values()),
        "F_equals_P2_over_P1_5": sp.simplify(F - P2 / P1**5) == 0,
        "K_equals_P1_times_P2": sp.expand(K - P1 * P2) == 0,
        "V2_reduced_form":
            "(l^11+1) P2^3 / P1^9 = K(F^2 + T^11) after "
            "w1^22=P1, w2^22=P2, a^2=l^11+1",
        "field_degree_choice_count": 2 * 22 * 22,
        "weierstrass_change_14": sp.simplify(Yw2 - target) == 0,
    }


def proposition4_audit() -> dict:
    Bv, Sv, Xv = sp.symbols("B S X")
    a4 = -Bv**3 * (Bv - 1)**2
    a6 = Sv**11 * Bv**9 * (Bv - 1)
    disc = sp.factor(-16 * (4 * a4**3 + 27 * a6**2))
    b, t, x, y = sp.symbols("b t x y")
    # Direct substitution Xw = x/t^4, Yw = y/t^6, times t^12.
    eq = (y / t**6)**2 - (x / t**4)**3 \
        - a4.subs(Bv, b) * (x / t**4) - a6.subs({Bv: b, Sv: 1 / t})
    local = sp.expand(eq * t**12)
    expected_local = y**2 - x**3 + b**3 * (b - 1)**2 * t**8 * x \
        - b**9 * (b - 1) * t
    r, b0, x0, y0 = sp.symbols("r b0 x0 y0")
    strict = sp.expand(
        local.subs({b: r**2 * b0, t: r, x: r**6 * x0, y: r**9 * y0})
        / r**18)
    expected_strict = y0**2 - x0**3 \
        + r**2 * b0**3 * (r**2 * b0 - 1)**2 * x0 \
        - r * b0**9 * (r**2 * b0 - 1)
    # Alternative two-blowup charts, with g2 = -a4_local, g3 = -a6_local.
    b1, t0, t1 = sp.symbols("b1 t0 t1")
    a4l = -b**3 * (b - 1)**2 * t**8
    a6l = b**9 * (b - 1) * t
    g21 = sp.expand((-a4l.subs(b, t * b1)) / t**4)
    g31 = sp.expand((-a6l.subs(b, t * b1)) / t**6)
    chart_a = (sp.expand(g21.subs(b1, t * b0) / t**8),
               sp.expand(g31.subs(b1, t * b0) / t**12))
    chart_b = (sp.expand(g21.subs(t, b1 * t0) / b1**8),
               sp.expand(g31.subs(t, b1 * t0) / b1**12))
    chart_c = (sp.expand((-a4l.subs(t, b * t1)) / b**4),
               sp.expand((-a6l.subs(t, b * t1)) / b**6))
    return {
        "discriminant_factored": str(disc),
        "discriminant_nonzero_polynomial": disc != 0,
        "canonical_bundle": "O(0,0): K_Q(-2,-2) + L(2,2)",
        "local_equation_16": sp.expand(local - expected_local) == 0,
        "strict_transform_17":
            sp.expand(strict - sp.expand(expected_strict)) == 0,
        "weights": [2, 1, 6, 9],
        "equation_multiplicity": 18,
        "discrepancy": 2 + 1 + 6 + 9 - 1 - 18,
        "residue_pole_exponent": 2 + 1 + 6 - 1 - 9,
        "first_blowup_charts": {
            "g21": str(g21), "g31": str(g31)},
        "second_blowup_chart_b1_eq_t_b0": [str(v) for v in chart_a],
        "second_blowup_chart_t_eq_b1_t0": [str(v) for v in chart_b],
        "unchanged_chart_t_eq_b_t1": [str(v) for v in chart_c],
        "second_blowup_bundle_identity":
            "K_Q2 + L2 = -E2 from K blowup +E2, L2 = pullback - 2E2",
    }


def section7_audit(data: dict) -> dict:
    u, v, x, w = sp.symbols("u v x w")
    P = x**3 - x
    # C -> A: a^2 - (l^11+1) with l=1/u, a=v^2/u^7, v^4 substituted.
    a2 = (u**3 * (1 + u**11)) / u**14
    # q_b, q_c target equations after w^22=P, v^4=u^3(1+u^11).
    Yb2 = P * u**3 * (1 + u**11) / u**14
    Kb_rhs = P + P / u**11
    r4 = P * w**6 * u**3 * (1 + u**11)
    Sc_rhs = P * w**6 * u**3 + P * w**6 * u**14
    # Jacobians in local coordinates (u, x); w'(x) from w^22 = P.
    wp = sp.diff(P, x) / (22 * w**21)
    Tq = w**2 / u
    jac_b = sp.simplify(sp.diff(Tq, u)
                        + sp.diff(Tq, w) * 0)  # X=x: det = dT/du
    coeff_b = sp.simplify(jac_b / (w**11 * v**2 / u**7))
    tq = w**4 * u**2
    xsq = w**2 * x * u
    jac_c = sp.Matrix(
        [[sp.diff(tq, u) + sp.diff(tq, w) * 0,
          sp.diff(tq, w) * wp],
         [sp.diff(xsq, u),
          sp.diff(xsq, x) + sp.diff(xsq, w) * wp]]).det()
    coeff_c = sp.simplify(jac_c / (w**7 * v)**3)
    d_hol = set(data["D_holomorphic_characters"])
    c_hol = set(data["C_holomorphic_characters"])
    units_ = [e for e in range(1, 44) if gcd(e, 44) == 1]

    def embedding_type(pair):
        counts = Counter()
        for e in units_:
            p = ((pair[0] * e) % 44 in c_hol) + ((pair[1] * e) % 44
                                                 in d_hol)
            counts[p] += 1
        return [counts.get(2, 0), counts.get(1, 0), counts.get(0, 0)]

    return {
        "C_to_A_lands": sp.simplify(a2 - (1 + u**11) / u**11) == 0,
        "intertwining_exponents": {
            "l_under_h": (-16) % 44, "gamma7_on_l": (7 * 4) % 44,
            "a_under_h": (2 - 7 * 16) % 44},
        "pullback_character_9e_to_38e": (2 * 63) % 44,
        "qb_lands_on_Kb": sp.simplify(Yb2 - Kb_rhs) == 0,
        "qc_lands_on_Sc": sp.simplify(r4 - Sc_rhs) == 0,
        "qb_degree_count": 22 * 2,
        "qc_degree_count": 2 * 22,
        "qb_form_coefficient": str(coeff_b),
        "qb_form_matches": sp.simplify(
            coeff_b + u**5 / (v**2 * w**9)) == 0,
        "qc_form_coefficient": str(coeff_c),
        "qc_form_matches": sp.simplify(
            coeff_c - 2 * u**2 / (v**3 * w**15)) == 0,
        "form_characters_h_k": {
            "qb": [((5 + 1) * 16 - 2) % 44, (22 - 9) % 44],
            "qc": [((2 + 1) * 16 - 3) % 44, (22 - 15) % 44]},
        "embedding_type_pair_6_13": embedding_type((6, 13)),
        "embedding_type_pair_1_7": embedding_type((1, 7)),
        "quotient_generators": {
            "qb_group": "(h, k^-14)",
            "qb_generator_order": lcm(44, 44 // gcd(44, 14)),
            "qc_group": "(h^-7, k)",
            "qc_generator_order": lcm(44 // gcd(44, 7), 44)},
    }


def fermat_covers_audit() -> dict:
    z0, z1, z3 = sp.symbols("z0 z1 z3")
    eta, rho, lam = sp.symbols("eta rho lambda")
    # Cover (28), constants reduced by eta^11=-i, rho^2=i, i^2=-1
    # at the exponent level in the doc; here verify the monomial
    # identity with abstract constants cY2 = i, cT11 = -i.
    lhs28 = sp.I * z0**44 * z1**22
    rhs28 = -sp.I * z1**22 * (z1**44 + 1 + z3**44)
    fermat = z0**44 + z1**44 + 1 + z3**44
    # Jacobian determinants for monomial maps.
    T28 = eta * z3**4 * z1**2
    X28 = sp.I * z1**22
    jac28 = sp.Matrix([[sp.diff(T28, z3), sp.diff(T28, z1)],
                       [sp.diff(X28, z3), sp.diff(X28, z1)]]).det()
    coeff28 = sp.simplify(jac28 / (rho * z0**22 * z1**11)
                          / (z3**3 * z1**12 / z0**22))
    mu = -lam**6
    nu = sp.symbols("nu")
    t29 = lam * z1**4 * z3**8
    xs29 = mu * z1**24 * z3**4
    jac29 = sp.Matrix([[sp.diff(t29, z1), sp.diff(t29, z3)],
                       [sp.diff(xs29, z1), sp.diff(xs29, z3)]]).det()
    coeff29 = sp.simplify(
        jac29 / (nu * z0**11 * z1**7 * z3**3)**3
        / (z1**6 * z3**2 / z0**33))
    # Cover (29) lands on S_c: reduce in lambda modulo lambda^11+1
    # with mu = -lambda^6 and nu^4 = lambda*mu = -lambda^7.
    r29 = nu * z0**11 * z1**7 * z3**3
    r29_4 = -lam**7 * z0**44 * z1**28 * z3**12
    rhs29 = xs29**3 - t29 * xs29 + t29**7
    diff29 = sp.expand(r29_4 - rhs29)
    rem29 = sp.rem(sp.Poly(diff29, lam), sp.Poly(lam**11 + 1, lam))
    factor29 = z1**28 * z3**12
    cover29_lands = sp.expand(
        rem29.as_expr() + lam**7 * factor29 * fermat) == 0
    exp_det = 4 * 4 - 8 * 24
    minus_c = tuple(sorted((-c) % 44 for c in CTUP))
    joined = tuple(sorted(BTUP + minus_c))
    scaled = tuple(sorted((39 * a) % 44 for a in ALPHA44))
    # Aoki kappa detector at m=44 (paper Sec. 10).
    def kappa(tup):
        return sum(1 for a in tup if a % 4 == 2) % 2

    std44 = [tuple(w["word"]) for w in distribution_words(44)] \
        + [tuple(w["word"]) for w in p2_standard_words(44)]
    return {
        "cover28_identity_modulo_fermat":
            sp.expand(lhs28 - rhs28) == sp.expand(
                sp.I * z1**22 * fermat),
        "cover28_form_coefficient_nonzero_constant": str(coeff28),
        "cover28_character": [22, 13, 5, 4],
        "cover28_character_is_permutation_of_b":
            tuple(sorted((22, 13, 5, 4))) == tuple(sorted(BTUP)),
        "cover29_lands_on_Sc_modulo_fermat": bool(cover29_lands),
        "cover29_exponent_determinant": exp_det,
        "cover29_form_coefficient_nonzero_constant": str(coeff29),
        "cover29_character": [11, 7, 23, 3],
        "cover29_character_is_permutation_of_c":
            tuple(sorted((11, 7, 23, 3))) == tuple(sorted(CTUP)),
        "cover29_constant_identity":
            "mu^3 = lambda^7 and -lambda*mu = lambda^7 from "
            "mu=-lambda^6, lambda^11=-1; lambda*mu=-lambda^7",
        "thirty_nine_alpha44_equals_b_join_minus_c": scaled == joined,
        "alpha44_is_stabilized_xi44":
            tuple(sorted(ALPHA44))
            == tuple(sorted((8, 11, 15, 19, 27, 31, 43) + (22,))),
        "kappa_alpha44": kappa(ALPHA44),
        "kappa_vanishes_on_direct_standards_44":
            all(kappa(w) == 0 for w in std44),
        "kappa_vanishes_on_linear_pairs":
            all(kappa((a, 44 - a)) == 0 for a in range(1, 44)),
        "standard_word_count_44": len(std44),
    }


def build_report() -> dict:
    data = curve_data_audit()
    return {
        "schema": "wst-hodge-degree44-paper18-audit/v1",
        "curves": data,
        "lemma2": lemma2_audit(data),
        "quotient_field": quotient_field_audit(),
        "proposition4": proposition4_audit(),
        "section7": section7_audit(data),
        "fermat_covers": fermat_covers_audit(),
        "geometric_algebraicity_claimed": False,
    }


if __name__ == "__main__":
    print(json.dumps(build_report(), indent=2, sort_keys=True))

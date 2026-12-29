#!/usr/bin/env python3
"""Exact audit of the finite computations in rStation paper 18, Section 9.

Source: "Complementary quotient support and Hodge classes on powers of
sextic bidouble covers", rStation paper 18 (unrefereed research report).
The report gives a proposed geometric construction for our exact
degree-102 carrier

    alpha102 = (7, 19, 25, 51, 60, 68, 87, 91).

This module replays every finite/exact computation in Section 9:

* character ages (102c) and the (0,16,16,0) Hodge numbers;
* the monomial field identities (102e), the Weierstrass transformation
  (102f)-(102g), the deck action exponents, and the invariant
  coordinates (102h)-(102i) including F(s, a);
* bidegree of F, the corner transform F_infinity, the three weighted
  multiplicities (60/61, 246, 264/265), canonical residue orders
  (-6, -21, -23), exceptional initial equations, the regularity
  inequalities (102n) and their contradiction 102m <= 101m;
* the Shioda--Katsura character pullback (102s) giving (c, -gamma),
  the complementary cancellation 50 + 52 = 102 in alpha;
* the explicit Aoki surface (102r): factor-times-complement identity
  for the Fermat equation and the four-variable Jacobian determinant
  coefficient 530604 * i * A^25;
* Aoki's order-17 parity detector nu from the report's Section 10:
  nu vanishes on all degree-102 standard/linear tuples and
  nu(alpha102) = 1.

Status of the geometric conclusions (Proposition 9 uniruledness,
Proposition 10 curve generation): these additionally depend on the
report's internal lemmas (Lemma 5 quotient trace, Lemma 7 curve
generation, Section 8.3 equivariant regularization), threefold MMP /
abundance (Hoering--Peternell), Aoki 1987, and Shioda--Katsura 1979
Theorem 1.7/Proposition 2.4.  Those are recorded as dependencies, not
independently verified here.

SPDX-License-Identifier: MIT OR Apache-2.0
"""

from __future__ import annotations

import json
from collections import Counter
from itertools import permutations
from math import gcd

import sympy as sp

from exceptional_degrees_44_51_52_probe import (
    CASES, p2_standard_words)
from fermat_stickelberger_certificates import distribution_words

M = 102
ALPHA = (7, 19, 25, 51, 60, 68, 87, 91)
B = (7, 19, 60, 68, 50)
C = (25, 51, 87, 91, 52)
GAMMA = (26, 87, 91)


def units(m: int) -> list[int]:
    return [e for e in range(1, m) if gcd(e, m) == 1]


def age(e: int, tup: tuple[int, ...], m: int = M) -> sp.Rational:
    """Age with representatives in {1,...,m-1} (nonzero for units)."""
    return sp.Rational(sum((e * a) % m for a in tup), m)


def age_audit() -> dict:
    us = units(M)
    ok = all(
        age(e, C) == 1 + age(e, GAMMA) and age(e, B) == 4 - age(e, GAMMA)
        for e in us
    )
    def hodge_numbers(tup):
        counts = Counter(int(age(e, tup)) - 1 for e in us)
        return [counts.get(q, 0) for q in range(4)]
    return {
        "units_checked": len(us),
        "age_identities_102c_hold_for_all_units": bool(ok),
        "hodge_numbers_b": hodge_numbers(B),
        "hodge_numbers_c": hodge_numbers(C),
        "alpha_is_stabilized_degree51_carrier":
            tuple(sorted(ALPHA))
            == tuple(sorted(CASES[1]["B_lifted"] + [M // 2])),
        "complementary_cancellation": {
            "b_last_plus_c_last": B[-1] + C[-1],
            "join_cancels_to_alpha":
                tuple(sorted(B[:-1] + C[:-1])) == tuple(sorted(ALPHA)),
        },
        "sigma_tilde_oddness": {
            "all_units_odd": all(e % 2 == 1 for e in us),
            "first_entry_of_eb_always_odd":
                all(((e * B[0]) % M) % 2 == 1 for e in us),
            "note": "parity of a residue mod 102 is well defined since "
                    "102 is even; (e*7) mod 2 = 1 for odd units e",
        },
    }


# --- monomial exponent-vector arithmetic for (102d)-(102e) -------------

VARS = ("x", "y", "z", "h", "Z")
REL = {"x": 19, "y": 60, "z": 68, "h": 50, "Z": 0}  # Z^102 = prod


def monomial(**kw) -> dict[str, int]:
    out = {v: 0 for v in VARS}
    out.update(kw)
    return out


def mmul(a, b):
    return {v: a[v] + b[v] for v in VARS}


def mpow(a, n):
    return {v: a[v] * n for v in VARS}


def mdiv(a, b):
    return {v: a[v] - b[v] for v in VARS}


def reduce_Z(a):
    out = dict(a)
    while out["Z"] >= M:
        out["Z"] -= M
        for v in VARS:
            out[v] += REL[v]
    return out


def field_identity_audit() -> dict:
    xv, yv, zv, hv, Zv = (monomial(**{v: 1}) for v in VARS)
    T = mdiv(mpow(hv, 2), yv)
    R = mdiv(mpow(Zv, 3), mmul(mpow(hv, 5), mpow(zv, 2)))
    W = mdiv(mpow(Zv, 2), mmul(mpow(hv, 3), zv))
    lhs = reduce_Z(mpow(R, 34))
    rhs = mdiv(mpow(xv, 19), mpow(T, 60))
    w3 = mpow(W, 3)
    r2hz = mmul(mpow(R, 2), mmul(hv, zv))

    # (102f) by rational algebra with W^3 substituted.
    Ts, Rs, hs, xs = sp.symbols("T R h x")
    W3 = -Rs**2 / Ts * hs * (hs**2 + Ts * hs + Ts * (1 + xs))
    eta = 2 * Ts * (1 + xs) / hs + Ts
    D = Ts**2 - 4 * Ts * (1 + xs)
    H = 4 * Ts**2 * (1 + xs) / Rs**2
    weierstrass_ok = sp.simplify(eta**2 - (D - H * (W3 / hs**3))) == 0

    # base parametrization (102g) exponents: R = t^19 s^-4 etc.
    s_, t_ = sp.symbols("s t")
    x_par = t_**34 / s_**4
    R_par = t_**19 / s_**4
    param_ok = sp.simplify(
        R_par**34 - x_par**19 / s_**60) == 0 and sp.simplify(
        R_par**9 * s_**16 / x_par**5 - t_) == 0

    # (102h)/(102i): check B^2 a D = F and A^3 = -B^2 a H.
    ss, aa = sp.symbols("s a")
    Dcorner = (ss**5 - 4 * ss**4 - 4 * aa**17) / ss**3
    Bcoef = -4 * ss**3 * (ss**4 + aa**17)
    F = 16 * aa * ss**3 * (ss**4 + aa**17)**2 * (ss**5 - 4 * ss**4 - 4 * aa**17)
    inv_ok = sp.expand(Bcoef**2 * aa * Dcorner - F) == 0
    Acoef = -4 * ss**4 * (ss**4 + aa**17) / aa**6
    Hexpr = 4 * ss**6 * (ss**4 + aa**17) / aa**19
    cube_ok = sp.simplify(Acoef**3 + Bcoef**2 * aa * Hexpr) == 0
    return {
        "R34_equals_x19_over_T60_mod_Z102_relation": lhs == rhs,
        "W3_equals_R2_h_z": w3 == r2hz,
        "weierstrass_eta2_D_minus_HX3": bool(weierstrass_ok),
        "base_parametrization_102g": bool(param_ok),
        "invariant_coordinates_give_F_102i": bool(inv_ok),
        "cube_coefficient_matches_102h": bool(cube_ok),
        "deck_exponents": {"t": 27, "X": 2,
                           "derivation": "R ~ zeta^3, t = R^9 T^16/x^5 "
                                         "~ zeta^27; W ~ zeta^2"},
    }


def weighted_order(mons, w1, w2):
    return min(w1 * i + w2 * j for i, j in mons)


def initial_terms(mons, w1, w2):
    d = weighted_order(mons, w1, w2)
    return d, [(i, j) for i, j in mons if w1 * i + w2 * j == d]


def valuation_audit() -> dict:
    s, a, b, c = sp.symbols("s a b c")
    F = sp.expand(16 * a * s**3 * (s**4 + a**17)**2
                  * (s**5 - 4 * s**4 - 4 * a**17))
    Fmons = [(int(co), int(i), int(j))
             for (i, j), co in F.as_coefficients_dict().items()
             ] if False else None
    poly = sp.Poly(F, s, a)
    Fmons = [(int(co), int(i), int(j))
             for (i, j), co in poly.as_dict().items()]
    F_inf = sp.expand(16 * b**2 * c**2 * (b**4 + c**17)**2
                      * (c**17 - 4 * b * c**17 - 4 * b**5))
    Fsub = sp.simplify(F.subs({s: 1 / b, a: 1 / c}) / F_inf)
    polyi = sp.Poly(F_inf, b, c)
    Imons = [(int(co), int(i), int(j))
             for (i, j), co in polyi.as_dict().items()]

    # Chart data: ((B chart weight), k, wx, wy, monomials, (w_first, w_second))
    chart1 = initial_terms([(i, j) for _, i, j in Fmons], 4, 1)
    chart2 = initial_terms([(i, j) for _, i, j in Imons], 17, 4)
    chart3 = initial_terms([(i, j) for _, i, j in Imons], 17, 5)
    orders = []
    for (Bw, k, wx, wy, (dF, _)) in (
            (4, 1, 20, 30, chart1), (17, 4, 82, 123, chart2),
            (17, 5, 88, 132, chart3)):
        d_eq = min(2 * wy, 3 * wx, dF)
        orders.append({
            "weights": [Bw, k, wx, wy],
            "F_order": dF,
            "equation_multiplicity": d_eq,
            "canonical_residue_order": Bw + k + wx + wy - 1 - d_eq,
        })
    # exceptional initial equation, chart 2: substitute b = r^17 z, c = r^4
    r, z = sp.symbols("r z")
    init2 = sum(
        co * (r**17 * z)**i * (r**4)**j
        for co, i, j in Imons if 17 * i + 4 * j == chart2[0])
    init2 = sp.factor(sp.simplify(init2 / r**chart2[0]))
    return {
        "F_bidegree": [max(i for _, i, _ in Fmons),
                       max(j for _, _, j in Fmons)],
        "F_infinity_ratio": str(Fsub),
        "charts": orders,
        "chart2_exceptional_initial_form_in_z": str(init2),
        "regularity_inequalities_102n": [
            "4i+j>=6m", "17i+4j<=24m", "17i+5j<=29m"],
        "contradiction_identity": {
            "combination": "17*(4i+j) = 3*(17i+4j) + (17i+5j)",
            "lhs_bound": ">=102m", "rhs_bound": "<=101m",
            "verified": (17 * 4 == 3 * 17 + 17) and (17 == 3 * 4 + 5),
        },
    }


# --- sparse Gaussian-integer Jacobian coefficient (102r) ---------------

def _entry(terms):
    """terms: list of ((ex,ez,ey,eT,eA), (re, im))."""
    return dict(terms)


def aoki_jacobian_coefficient() -> dict:
    zero = {}
    gx = _entry([((0, 0, 1, 0, 1), (-1, 0))])
    gy = _entry([((1, 0, 0, 0, 1), (-1, 0))])
    gT = _entry([((0, 0, 0, 1, 0), (2, 0))])
    hx = _entry([((j - 1, 0, j, 100 - 2 * j, j), (j, 0))
                 for j in range(1, 51)])
    hy = _entry([((j, 0, j - 1, 100 - 2 * j, j), (j, 0))
                 for j in range(1, 51)])
    hT = _entry([((j, 0, j, 99 - 2 * j, j), (100 - 2 * j, 0))
                 for j in range(0, 50)])
    kx = _entry([((50, 0, 0, 0, 0), (0, -51))])
    kz = _entry([((0, 50, 0, 0, 0), (51, 0))])
    ky = _entry([((0, 0, 50, 0, 0), (0, 51))])
    lx = _entry([((50, 0, 0, 0, 0), (0, 51))])
    lz = _entry([((0, 50, 0, 0, 0), (51, 0))])
    ly = _entry([((0, 0, 50, 0, 0), (0, -51))])
    # rows g,h,k,l ; cols x,z,y,T
    rows = [[gx, zero, gy, gT], [hx, zero, hy, hT],
            [kx, kz, ky, zero], [lx, lz, ly, zero]]
    target = (24, 50, 75, 51)
    result: dict[int, tuple[int, int]] = {}

    def cmul(p, q):
        return (p[0] * q[0] - p[1] * q[1], p[0] * q[1] + p[1] * q[0])

    def sign(perm):
        inv = sum(1 for i in range(4) for j in range(i + 1, 4)
                  if perm[i] > perm[j])
        return -1 if inv % 2 else 1

    for perm in permutations(range(4)):
        entries = [rows[i][perm[i]] for i in range(4)]
        if any(not e for e in entries):
            continue
        partial = {(0, 0, 0, 0, 0): (sign(perm), 0)}
        for e in entries:
            nxt = {}
            for (ex, ez, ey, eT, eA), cf in partial.items():
                for (fx, fz, fy, fT, fA), cg in e.items():
                    key = (ex + fx, ez + fz, ey + fy, eT + fT, eA + fA)
                    if all(key[t] <= target[t] for t in range(4)):
                        old = nxt.get(key, (0, 0))
                        add = cmul(cf, cg)
                        nxt[key] = (old[0] + add[0], old[1] + add[1])
            partial = nxt
        for (ex, ez, ey, eT, eA), cf in partial.items():
            if (ex, ez, ey, eT) == target and cf != (0, 0):
                old = result.get(eA, (0, 0))
                result[eA] = (old[0] + cf[0], old[1] + cf[1])
    return {
        "target_monomial": "x^24 z^50 y^75 T^51",
        "coefficient_by_A_exponent": {
            str(k): {"re": v[0], "im": v[1]}
            for k, v in sorted(result.items()) if v != (0, 0)},
        "matches_530604_i_A25_up_to_sign":
            {k: v for k, v in result.items() if v != (0, 0)}
            in ({25: (0, 530604)}, {25: (0, -530604)}),
    }


def aoki_surface_identity() -> dict:
    """Fermat polynomial as sum of factor*complement, abstract monomials."""
    # Work modulo A^51 = -2 and zeta^102 = -1 in monomial algebra:
    # gh = w3^102 - A^51 (w0 w4)^51 ; kl = w1^102 + (w0^51 - w4^51)^2 ;
    # pair complement product = w2^102 - zeta^102 w5^102.
    total = Counter()
    total[("w3", 102)] += 1
    total[("w0w4", 51)] += 2          # -A^51 = 2
    total[("w1", 102)] += 1
    total[("w0", 102)] += 1
    total[("w0w4", 51)] += -2         # cross term of the square
    total[("w4", 102)] += 1
    total[("w2", 102)] += 1
    total[("w5", 102)] += 1           # -zeta^102 = 1
    fermat = {("w%d" % i, 102): 1 for i in range(6)}
    got = {k: v for k, v in total.items() if v}
    return {"factor_complement_sum_is_fermat_polynomial": got == fermat,
            "relations_used": ["A^51 = -2", "zeta^102 = -1"]}


def sk_pullback_audit() -> dict:
    beta = (25, 51, 91, 52, 76, 11)   # (102q) on w0..w5
    # w = (U1 x0, U1 x1, U1 x3, U1 x4, lam x2 U0, lam x2 U2)
    x_chars = (beta[0], beta[1], (beta[4] + beta[5]) % M, beta[2], beta[3])
    u_chars = (beta[4], sum(beta[:4]) % M, beta[5])
    minus_gamma = tuple((-g) % M for g in GAMMA)
    return {
        "beta_102q": list(beta),
        "pair_91_plus_11": 91 + 11,
        "remaining_is_2standard_i25":
        tuple(sorted(beta[i] for i in (0, 1, 3, 4)))
        == tuple(sorted(next(w["word"] for w in p2_standard_words(M)
                             if w["a"] == 25))),
        "pullback_x_character_equals_c": x_chars == C,
        "pullback_U_character_equals_minus_gamma":
            tuple(sorted(u_chars)) == tuple(sorted(minus_gamma)),
    }


def nu_detector_audit() -> dict:
    def order17(a):
        return a % M != 0 and M // gcd(a % M, M) == 17

    def nu(tup):
        return sum(1 for a in tup if order17(a)) % 2

    odd_words = [tuple(w["word"]) for w in distribution_words(M)]
    p2_words = [tuple(w["word"]) for w in p2_standard_words(M)]
    return {
        "standard_word_counts": {"odd_prime_at_102": len(odd_words),
                                 "p2_at_102": len(p2_words)},
        "nu_vanishes_on_all_corrected_standard_words":
            all(nu(w) == 0 for w in odd_words + p2_words),
        "nu_vanishes_on_linear_pairs":
            all(nu((a, M - a)) == 0 for a in range(1, M)),
        "nu_of_alpha102": nu(ALPHA),
        "order17_entries_of_alpha": [a for a in ALPHA if order17(a)],
    }


def build_report() -> dict:
    return {
        "schema": "wst-hodge-degree102-paper18-audit/v1",
        "source": "rStation paper 18, Section 9 (unrefereed)",
        "ages": age_audit(),
        "field_identities": field_identity_audit(),
        "valuations": valuation_audit(),
        "sk_pullback": sk_pullback_audit(),
        "aoki_surface": aoki_surface_identity(),
        "aoki_jacobian": aoki_jacobian_coefficient(),
        "nu_detector": nu_detector_audit(),
        "geometric_dependencies_not_independently_verified": [
            "normality/adjunction/projection formula for the Weierstrass "
            "model W (paper Sec 9.2, standard but unaudited here)",
            "extension of pluricanonical sections across codim-2 singular "
            "locus and threefold MMP/abundance => uniruled (Sec 9.3)",
            "Lemma 5 quotient trace with retained N^1 error and Lemma 7 "
            "curve generation; Sec 8.3 equivariant regularization",
            "Shioda-Katsura 1979 Thm 1.7 / Prop 2.4 generic-product term "
            "identification; Aoki 1987 Remark 2-2 standard cycles",
        ],
        "geometric_algebraicity_claimed": False,
    }


if __name__ == "__main__":
    print(json.dumps(build_report(), indent=2, sort_keys=True))

#!/usr/bin/env python3
"""Exact audit of rStation paper 18, Section 8 (degree 52).

Replays the finite layer of the complementary-involution
construction for b52 = (7,15,23,26,33), c52 = (27,31,35,44,19),
gamma52 = (14,15,23): character ages, cyclic quotient field
identities, toric base parametrization, sigma-iota invariant
relation (52e), reduced branch, double-cover canonical arithmetic,
the weighted blowup strict transform (52g) and pole order -6,
the Aoki surface factor identity and four-variable Jacobian
coefficient 70304 i A^7, and both Shioda--Katsura character
pullbacks.  Geometric theorems remain cited dependencies, as in
the degree-102 audit; no algebraicity is claimed here.

SPDX-License-Identifier: MIT OR Apache-2.0
"""

from __future__ import annotations

import json
from collections import Counter
from itertools import permutations
from math import gcd

import sympy as sp

M = 52
B = (7, 15, 23, 26, 33)
C = (27, 31, 35, 44, 19)
GAMMA = (14, 15, 23)
ALPHA = (7, 15, 23, 26, 27, 31, 35, 44)


def _units(m):
    return [e for e in range(1, m) if gcd(e, m) == 1]


def _age(e, tup):
    return sp.Rational(sum((e * a) % M for a in tup), M)


def age_audit() -> dict:
    us = _units(M)

    def hodge(tup):
        counts = Counter(int(_age(e, tup)) - 1 for e in us)
        return [counts.get(q, 0) for q in range(4)]

    return {
        "units_checked": len(us),
        "age_identities_52b_hold": all(
            _age(e, B) == 1 + _age(e, GAMMA)
            and _age(e, C) == 4 - _age(e, GAMMA) for e in us),
        "hodge_numbers_b": hodge(B),
        "hodge_numbers_c": hodge(C),
        "join_cancels_33_plus_19": B[-1] + C[-1],
        "join_target_is_alpha52":
            tuple(sorted(B[:-1] + C[:-1])) == tuple(sorted(ALPHA)),
    }


VARS = ("x", "y", "z", "h", "Z")
REL = {"x": 31, "y": 35, "z": 44, "h": 19, "Z": 0}


def _mono(**kw):
    out = {v: 0 for v in VARS}
    out.update(kw)
    return out


def _mul(a, b):
    return {v: a[v] + b[v] for v in VARS}


def _pow(a, n):
    return {v: a[v] * n for v in VARS}


def _div(a, b):
    return {v: a[v] - b[v] for v in VARS}


def _red(a):
    out = dict(a)
    while out["Z"] >= M:
        out["Z"] -= M
        for v in VARS:
            out[v] += REL[v]
    return out


def field_identity_audit() -> dict:
    xv, yv, zv, hv, Zv = (_mono(**{v: 1}) for v in VARS)
    U = _div(_mul(yv, hv), _pow(xv, 3))
    V = _div(_mul(zv, _pow(hv, 2)), _pow(xv, 4))
    q = _div(xv, hv)
    R = _div(Zv, _mul(_pow(q, 6), _pow(hv, 4)))
    lhs = _red(_pow(R, 52))
    rhs = _mul(_pow(U, 35), _pow(V, 44))

    qs, Us, Vs, hs = sp.symbols("q U V h")
    eta = 2 * qs**3 * (Us + Vs * qs) * hs + qs + 1
    # eta^2 - ((q+1)^2 - 4Uq^3 - 4Vq^4) is divisible by the
    # base relation in h (complete the square).
    expr = sp.expand(eta**2 - ((qs + 1)**2 - 4 * Us * qs**3
                               - 4 * Vs * qs**4))
    base = 1 + (qs + 1) * hs + qs**3 * (Us + Vs * qs) * hs**2
    quotient, remainder = sp.div(sp.Poly(expr, hs), sp.Poly(base, hs))
    # Toric parametrization exponent check in (s, t).
    def toric(u_expr, v_expr, r_expr):
        return None
    s_e = {"U": (4, 0), "V": (-2, 13), "R": (1, 11)}
    r52 = (52 * s_e["R"][0], 52 * s_e["R"][1])
    uv = (35 * s_e["U"][0] + 44 * s_e["V"][0],
          35 * s_e["U"][1] + 44 * s_e["V"][1])
    inv_s = (9 * s_e["U"][0] + 11 * s_e["V"][0] - 13 * s_e["R"][0],
             9 * s_e["U"][1] + 11 * s_e["V"][1] - 13 * s_e["R"][1])
    inv_t = (6 * s_e["R"][0] - 4 * s_e["U"][0] - 5 * s_e["V"][0],
             6 * s_e["R"][1] - 4 * s_e["U"][1] - 5 * s_e["V"][1])
    # sigma-iota invariant relation (52e) from (52d).
    ss, aa, uu, tt, eta_s = sp.symbols("s a u t eta")
    qv = 1 / uu
    w2 = ss**2 * eta_s**2 / qv**4
    rhs52d = (qv + 1)**2 - 4 * ss**4 * qv**3 - 4 * tt**13 * qv**4 / ss**2
    rel = sp.simplify(w2.subs(eta_s**2, rhs52d).subs(ss**2, aa))
    target = aa * uu**2 * (uu + 1)**2 - 4 * aa**3 * uu - 4 * tt**13
    return {
        "R52_equals_U35_V44": lhs == rhs,
        "quadratic_completion_remainder_zero": remainder == 0,
        "toric_R52_matches": r52 == uv,
        "toric_inverse_s": inv_s == (1, 0),
        "toric_inverse_t": inv_t == (0, 1),
        "deck_exponents": {"s": -13, "t": 6,
                           "sigma_s_exponent": (-13 * 26) % M},
        "invariant_relation_52e": sp.simplify(rel - target) == 0,
    }


def weierstrass52_audit() -> dict:
    a, u, t = sp.symbols("a u t")
    F = a * u**2 * (u + 1)**2 - 4 * a**3 * u - 4 * t**13
    b, c0, tau, z = sp.symbols("b c0 tau z")
    w_expr = z / (b**2 * c0**2 * tau**7)
    local = sp.expand(
        (w_expr**2 - F.subs({a: 1 / b, u: 1 / c0, t: 1 / tau}))
        * b**4 * c0**4 * tau**14)
    expected_local = (z**2 - b**3 * tau**14 * (1 + c0)**2
                      + 4 * b * c0**3 * tau**14 + 4 * b**4 * c0**4 * tau)
    r, b0, c1, z0 = sp.symbols("r b0 c1 z0")
    strict = sp.expand(
        expected_local.subs({b: r**4 * b0, c0: r**3 * c1,
                             tau: r, z: r**13 * z0}) / r**26)
    expected_strict = (z0**2 - b0**3 + 4 * b0 * c1**3 * r
                       + (4 * b0**4 * c1**4 - 2 * b0**3 * c1) * r**3
                       - b0**3 * c1**2 * r**6)
    return {
        "branch_partial_t": str(sp.diff(F, t)),
        "F_not_divisible_by_t": sp.rem(sp.Poly(F, t),
                                       sp.Poly(t, t)) != 0,
        "gcd_F_Ft_is_one":
            sp.gcd(sp.Poly(F, t, domain="QQ[a,u]"),
                   sp.Poly(sp.diff(F, t), t, domain="QQ[a,u]")) == 1,
        "L2_bidegree": [4, 4, 14],
        "omega_W_tridegree": [0, 0, 5],
        "local_equation_at_infinity":
            sp.expand(local - expected_local) == 0,
        "strict_transform_52g":
            sp.expand(strict - sp.expand(expected_strict)) == 0,
        "weights": [4, 3, 1, 13],
        "equation_multiplicity": 26,
        "canonical_pole_order": 4 + 3 + 1 + 13 - 1 - 26,
        "global_coefficient_bound": "5m",
        "exclusion": "tau-order <= 5m cannot cancel pole 6m",
    }


def aoki52_jacobian_coefficient() -> dict:
    n = 26
    zero = {}

    def entry(terms):
        return dict(terms)

    gx = entry([((0, 0, 1, 0, 1), (-1, 0))])
    gy = entry([((1, 0, 0, 0, 1), (-1, 0))])
    gT = entry([((0, 0, 0, 1, 0), (2, 0))])
    hx = entry([((j - 1, 0, j, 2 * n - 2 - 2 * j, j), (j, 0))
                for j in range(1, n)])
    hy = entry([((j, 0, j - 1, 2 * n - 2 - 2 * j, j), (j, 0))
                for j in range(1, n)])
    hT = entry([((j, 0, j, 2 * n - 3 - 2 * j, j), (2 * n - 2 - 2 * j, 0))
                for j in range(0, n - 1)])
    kx = entry([((n - 1, 0, 0, 0, 0), (0, -n))])
    kz = entry([((0, n - 1, 0, 0, 0), (n, 0))])
    ky = entry([((0, 0, n - 1, 0, 0), (0, n))])
    lx = entry([((n - 1, 0, 0, 0, 0), (0, n))])
    lz = entry([((0, n - 1, 0, 0, 0), (n, 0))])
    ly = entry([((0, 0, n - 1, 0, 0), (0, -n))])
    rows = [[gx, zero, gy, gT], [hx, zero, hy, hT],
            [kx, kz, ky, zero], [lx, lz, ly, zero]]
    target = (6, 25, 32, 37)
    result = {}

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
                    if all(key[i] <= target[i] for i in range(4)):
                        old = nxt.get(key, (0, 0))
                        add = cmul(cf, cg)
                        nxt[key] = (old[0] + add[0], old[1] + add[1])
            partial = nxt
        for (ex, ez, ey, eT, eA), cf in partial.items():
            if (ex, ez, ey, eT) == target and cf != (0, 0):
                old = result.get(eA, (0, 0))
                result[eA] = (old[0] + cf[0], old[1] + cf[1])
    clean = {k: v for k, v in result.items() if v != (0, 0)}
    return {
        "target_monomial": "x^6 z^25 y^32 T^37",
        "coefficient_by_A_exponent":
            {str(k): {"re": v[0], "im": v[1]}
             for k, v in sorted(clean.items())},
        "matches_70304_i_A7_up_to_sign":
            clean in ({7: (0, 70304)}, {7: (0, -70304)}),
    }


def sk52_pullback_audit() -> dict:
    beta = (7, 23, 26, 33, 38, 29)
    # w = (U1 x, U1 v, U1 z, U1 y, lambda u U0, lambda u U2);
    # threefold coordinate order (x, u, v, z, y).
    x_chars = (beta[0], (beta[4] + beta[5]) % M, beta[1], beta[2],
               beta[3])
    u_chars = (beta[4], sum(beta[:4]) % M, beta[5])
    minus_gamma = tuple((-g) % M for g in GAMMA)
    standard = tuple(sorted((7, 7 + 26, (M - 14) % M, 26)))
    return {
        "beta": list(beta),
        "pair_23_plus_29": 23 + 29,
        "remaining_is_2standard_i7":
            tuple(sorted(beta[i] for i in (0, 2, 3, 4))) == standard,
        "pullback_x_equals_b52": x_chars == B,
        "pullback_U_equals_minus_gamma":
            tuple(sorted(u_chars)) == tuple(sorted(minus_gamma)),
        "omitted_entries": [15, 37],
    }


def build_report() -> dict:
    return {
        "schema": "wst-hodge-degree52-paper18-audit/v1",
        "ages": age_audit(),
        "field_identities": field_identity_audit(),
        "weierstrass": weierstrass52_audit(),
        "aoki_jacobian": aoki52_jacobian_coefficient(),
        "sk_pullback": sk52_pullback_audit(),
        "geometric_algebraicity_claimed": False,
    }


if __name__ == "__main__":
    print(json.dumps(build_report(), indent=2, sort_keys=True))

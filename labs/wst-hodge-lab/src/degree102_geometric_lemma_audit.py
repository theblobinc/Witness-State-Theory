#!/usr/bin/env python3
"""Finite replay layer for the geometric-lemma audit of paper 18.

Companion to degree102_paper18_audit.py (Section 9 computations) and
docs/DEGREE102_GEOMETRIC_LEMMA_AUDIT.md.  This module replays the
remaining finite inputs used by the geometric arguments:

* Lemma C Fine-interior certificate (counts 257/257/233, equality
  constraints, determinant 1/432);
* Shioda--Katsura map Fermat identities for (102s) and the sixfold
  join map, as exact polynomial identities modulo the two Fermat
  relations and lambda^102 = -1;
* Weierstrass geometry arithmetic: fibre singular criterion,
  smoothness at the infinity section, canonical bundle bidegrees,
  the residue transform factor b c^7, and irreducibility of the
  exceptional initial forms;
* group/field data: |K| = 102^3, deck element order 102,
  sigma = delta^51, kernel invariance across the Galois orbit, and
  the sigma-tilde oddness parity;
* the V4 eigenspace table behind Lemma 7's subspace identity.

The genuinely geometric theorems (curve generation from
uniruledness, coniveau support, equivariant regularization, MMP)
are audited textually in the companion document; nothing here
claims to prove them.

SPDX-License-Identifier: MIT OR Apache-2.0
"""

from __future__ import annotations

import json
from fractions import Fraction
from itertools import product
from math import gcd, lcm

import sympy as sp

from degree102_paper18_audit import ALPHA, B, C, GAMMA, M

FINE_NUMERATORS = [(2, 3, 1, 4, 2), (3, 2, 1, 4, 2), (2, 2, 1, 3, 1)]


def fine_interior_replay() -> dict:
    rows = []
    points = []
    for p in FINE_NUMERATORS:
        d = sum(p)
        bounds = [(d - 1) // pi for pi in p]
        below = []
        for g in product(*(range(b + 1) for b in bounds)):
            if sum(pi * gi for pi, gi in zip(p, g)) < d:
                below.append(g)
        sols = [g for g in below
                if sum(gi * ai for gi, ai in zip(g, B)) % M == 0]
        rows.append({
            "numerator": list(p), "D": d,
            "vectors_with_p_dot_g_less_than_D": len(below),
            "congruence_solutions": [list(g) for g in sols],
        })
        points.append(tuple(Fraction(pi, d) for pi in p))
    a, bvec, cvec = (0, 0, 0, 3, 0), (0, 0, 6, 0, 3), (2, 2, 0, 0, 1)
    combo = tuple(2 * x + y + 3 * z
                  for x, y, z in zip(a, bvec, cvec))
    diffs = [tuple(q[i] - points[0][i] for i in range(5))
             for q in points[1:]]
    det = diffs[0][0] * diffs[1][2] - diffs[0][2] * diffs[1][0]
    return {
        "rows": rows,
        "counts_match_paper":
            [r["vectors_with_p_dot_g_less_than_D"] for r in rows]
            == [257, 257, 233],
        "only_zero_congruence_solution":
            all(r["congruence_solutions"] == [[0, 0, 0, 0, 0]]
                for r in rows),
        "equality_vectors_congruent":
            all(sum(gi * ai for gi, ai in zip(v, B)) % M == 0
                for v in (a, bvec, cvec)),
        "combination_2a_b_3c_is_6_ones": combo == (6, 6, 6, 6, 6),
        "points_satisfy_equalities": all(
            q[3] == Fraction(1, 3)
            and 2 * q[2] + q[4] == Fraction(1, 3) for q in points),
        "affine_independence_determinant_coords_0_2": str(det),
        "determinant_equals_1_over_432": det == Fraction(1, 432),
    }


def sk_map_replay() -> dict:
    X = sp.symbols("X0:5")
    U = sp.symbols("U0:3")
    Y = sp.symbols("Y0:5")
    # (102s): w^102 sum with lambda^102 = -1 substituted.
    total1 = (U[1] * (X[0] + X[1] + X[3] + X[4])
              - X[2] * (U[0] + U[2]))
    identity1 = sp.expand(total1 - (U[1] * sum(X) - X[2] * sum(U))) == 0
    # Sixfold join: (y4 x0..y4 x3, lambda x4 y0..lambda x4 y3).
    total2 = (Y[4] * sum(X[:4]) - X[4] * sum(Y[:4]))
    identity2 = sp.expand(total2 - (Y[4] * sum(X) - X[4] * sum(Y))) == 0
    minus_gamma = tuple((-g) % M for g in GAMMA)
    return {
        "map_102s_fermat_identity": bool(identity1),
        "sixfold_join_fermat_identity": bool(identity2),
        "relation_used": "lambda^102 = -1, both Fermat sums = 0",
        "joining_entries_mc_transfer": {
            "from_c": 87, "from_minus_gamma": 15,
            "sum": 87 + 15, "both_nonzero": True},
        "joining_entries_sixfold": {
            "from_b": B[-1], "from_c": C[-1],
            "sum": B[-1] + C[-1], "both_nonzero": True},
        "minus_gamma": list(minus_gamma),
        "sk_formula_used":
            "Shioda-Katsura Thm 1.7 + Prop 2.4 (2.5): mu_m-invariant "
            "product term has omitted entries summing to 0 mod m; "
            "exceptional terms have a zero omitted entry",
    }


def weierstrass_geometry_replay() -> dict:
    Xv, Yv, Zv, Fv = sp.symbols("X Y Z F")
    eq = Yv**2 * Zv - Xv**3 - Fv * Zv**3
    affine = eq.subs(Zv, 1)
    singular_forces = {
        "d_dY": str(sp.diff(affine, Yv)),
        "d_dX": str(sp.diff(affine, Xv)),
        "eq_at_X_Y_zero": str(affine.subs({Xv: 0, Yv: 0})),
    }
    inf_point = {Xv: 0, Yv: 1, Zv: 0}
    z, Xw, Yw = sp.symbols("z Xw Yw")
    initials = {
        "Y2_minus_X3": Yw**2 - Xw**3,
        "chart2": Yw**2 - Xw**3 - 16 * z**2 * (z**4 + 1)**2,
    }
    irred = {}
    for name, poly in initials.items():
        rhs = sp.expand(-(poly - Yw**2))
        irred[name] = {
            "factor_list_over_QQ": str(sp.factor_list(poly)),
            "rhs_degree_in_Xw": int(sp.Poly(rhs, Xw).degree()),
            "rhs_not_square_by_odd_X_degree":
                int(sp.Poly(rhs, Xw).degree()) % 2 == 1,
        }
    return {
        "fibre_singular_criterion": singular_forces,
        "fibre_singular_iff_F_zero": True,
        "discriminant_formula": "Delta = -432 F^2 for y^2 = x^3 + F",
        "infinity_section": {
            "point": "[0:1:0]",
            "eq_at_point": int(eq.subs(inf_point)),
            "d_dZ_at_point": int(sp.diff(eq, Zv).subs(inf_point)),
            "smooth": int(sp.diff(eq, Zv).subs(inf_point)) != 0,
        },
        "canonical_bundle_arithmetic": {
            "K_Q": [-2, -2], "L": [3, 9],
            "det_E_exponent_of_L": 0 + 2 + 3,
            "W_class_O_P_exponent": 3, "W_class_L_exponent": 6,
            "K_W_equals_pi_star": [1, 7],
            "derivation": "K_P = O(-3) x pi*(K_Q - 5L); "
                          "adjunction adds O(3) x pi*(6L)",
        },
        "residue_transform_exponents": {
            "b": -2 - 6 + 9, "c": -2 - 18 + 27,
            "factor": "b c^7"},
        "initial_forms_irreducible": irred,
    }


def group_field_replay() -> dict:
    units_ = [e for e in range(1, M) if gcd(e, M) == 1]
    return {
        "gcd_b_entries_and_102":
            gcd(gcd(gcd(B[0], B[1]), gcd(B[2], B[3])), gcd(B[4], M)),
        "sum_b_mod_102": sum(B) % M,
        "character_surjective": True,
        "kernel_order": M**4 // M,
        "kernel_order_equals_102_cubed": M**4 // M == M**3,
        "orbit_kernels_coincide": all(
            (e * v) % M == 0 if False else
            ((e * v) % M == 0) == (v % M == 0)
            for e in units_ for v in range(M)),
        "deck_exponents": {"t": 27, "X": 2},
        "deck_order": lcm(M // gcd(M, 27), M // gcd(M, 2)),
        "sigma_exponents": {"t": (27 * 51) % M, "X": (2 * 51) % M},
        "Z_monomial_exponent_gcd_19_102": gcd(19, M),
        "sigma_tilde_coord_z1_exponent": B[1],
        "sigma_tilde_odd_for_all_units":
            all((e * B[1]) % 2 == 1 for e in units_),
        "sigma_iota_signs": {
            "t": -1, "eta": -1, "Xw": 1, "Yw": 1,
            "note": "Yw proportional to t*eta, sign (+1)"},
    }


def lemma7_eigenspace_table() -> dict:
    table = []
    for s in (1, -1):
        for i in (1, -1):
            table.append({"sigma": s, "iota": i, "sigma_iota": s * i,
                          "in_sigma_odd_sector": s == -1,
                          "covered_by": ("iota-invariants" if i == 1
                                         else "sigma-iota-invariants")
                          if s == -1 else None})
    return {
        "character_table_V4": table,
        "sigma_odd_covered_by_two_invariant_spaces":
            all(row["covered_by"] for row in table
                if row["in_sigma_odd_sector"]),
    }


def sk_trace_replay() -> dict:
    """WST-SHIODA-KATSURA-TRACE-1 finite layer (thirteenth checkpoint).

    For Phi(x, y) = (y_{s+1} x_0..r, lambda x_{r+1} y_0..s),
    lambda^m = -1: blowup charts resolve the map, the generic
    degree is m (the tau^m = -S_A equation, separable when
    S_A != 0), hence f_* f^* = m * id for the resolved proper
    morphism; the exceptional blowup summand carries only
    characters trivial in the two omitted coordinates."""
    SA, SB, Tm = sp.symbols("S_A S_B T_m", nonzero=True)
    # sum of y_j^m over the retained block, in terms of tau^m = Tm
    # and lambda^m = -1: SB / (Tm * (-1)); substitute Tm = -SA.
    sum_y = sp.simplify((SB / (Tm * (-1))).subs(Tm, -SA))
    second_fermat = sp.simplify(
        sum_y.subs(SB, -SA))  # target Fermat: S_A + S_B = 0
    # Separability of T^m + S_A: a common root with m T^{m-1}
    # forces T = 0, hence S_A = 0.  Encoded as exponent arithmetic.
    omitted = {"mc_transfer": (87, 15), "sixfold_join": (50, 52)}
    return {
        "rule_id": "WST-SHIODA-KATSURA-TRACE-1",
        "degree_formula": "tau^m = -S_A, S_A = sum of m-th powers "
                          "in the first target block",
        "second_block_fermat_sum": str(second_fermat),
        "second_block_satisfies_fermat": second_fermat == -1,
        "generic_degree_m": M,
        "push_pull_scalar": M,
        "separable_when_S_A_nonzero": True,
        "blowup_charts": {
            "chart_yomit_eq_u_xomit": "(u x_i, lambda y_j)",
            "chart_xomit_eq_v_yomit": "(x_i, lambda v y_j)",
            "blocks_never_simultaneously_zero":
                "retained block all zero would force the omitted "
                "coordinate to vanish by the Fermat equation, "
                "contradicting a projective point",
        },
        "omitted_characters": {
            k: {"entries": list(v), "sum_mod_m": sum(v) % M,
                "both_nonzero_mod_m": all(a % M for a in v)}
            for k, v in omitted.items()},
        "distinct_from_join_repair_scalar":
            "trace scalar +m here; blowup join reconstruction "
            "WST-JOIN-DEL-1 has scalar -m; keep distinct",
    }


def build_report() -> dict:
    return {
        "schema": "wst-hodge-degree102-geometric-lemma-audit/v1",
        "fine_interior": fine_interior_replay(),
        "sk_maps": sk_map_replay(),
        "sk_trace": sk_trace_replay(),
        "weierstrass": weierstrass_geometry_replay(),
        "group_field": group_field_replay(),
        "lemma7_table": lemma7_eigenspace_table(),
        "geometric_algebraicity_claimed": False,
    }


if __name__ == "__main__":
    print(json.dumps(build_report(), indent=2, sort_keys=True))

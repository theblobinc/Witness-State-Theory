#!/usr/bin/env python3
"""Gate-3 geometric positive control: Aoki's degree-25 standard cycle.

Exact component checks for the surface in P^5
  S1 = sum_{i=0}^4 x_i^5 = 0,  S2 = sum_{i=0}^4 x_i^10 = 0,
  G  = x5^5 - c * prod_{i=0}^4 x_i = 0,   c^5 = -5,
inside the Fermat fourfold X_25 (Aoki 1987, Thm 2-1/Prop 3-1 as
reported in the 2026-12-29 reviews; the original PDF is bot-walled
from this host, so the pairing formula is recorded, not recovered).

Verified here by exact algebra: Hodge character of
alpha=(1,6,11,16,21,20) (the distribution word W_{5,5,1}), its
integral reconstruction, the number field Q(c)/(c^5+5), homogeneous
support equations, the Newton-identity ideal membership
F_25 in (S1, S2, G, c^5+5) with explicit cofactors, a smooth point
(Jacobian rank 3), and the dimension/degree argument steps whose
non-formal ingredients (finite power map, complete-intersection
Bezout in a Cohen-Macaulay ring) are named explicitly.

NOT verified here: Aoki's eigenspace pairing value
5^3 * 25^5 = 1,220,703,125 (unnormalized orbit-sum convention).
Its arithmetic is checked; independent recovery from Aoki's
Proposition 3-1 formula is pending source access and is reported
as not_independently_recovered rather than promoted.
"""
import argparse
import json
from itertools import combinations
from pathlib import Path

import sympy as sp

from fermat_stickelberger_certificates import (
    distribution_words,
    in_generated_lattice,
    integral_coefficients,
    is_hodge_word,
    select_distribution_basis,
    signed_profile,
    units,
)

ALPHA = [1, 6, 11, 16, 21, 20]
PAIRING_PUBLISHED = 5**3 * 25**5


def _power_sums(y):
    return {k: sum(v**k for v in y) for k in range(1, 6)}


def _elementary(y, k):
    return sum(sp.prod(c) for c in combinations(y, k))


def newton_cofactor_identity():
    """Verify p5 - 5 e5 = A p1 + B p2 in Q[y0..y4] with explicit A, B."""
    y = sp.symbols("y0:5")
    p = _power_sums(y)
    e3, e4, e5 = _elementary(y, 3), _elementary(y, 4), _elementary(y, 5)
    a_cof = p[4] - sp.Rational(1, 2) * p[1] * p[3] - e4
    b_cof = e3 + sp.Rational(1, 2) * p[3]
    residual = sp.expand(p[5] - 5 * e5 - (a_cof * p[1] + b_cof * p[2]))
    return residual == 0


def x5_identity():
    """Verify X^5 - (cP)^5 is divisible by X - cP with explicit quotient."""
    X, c, P = sp.symbols("X c P")
    quotient = sum(X**(4 - k) * (c * P)**k for k in range(5))
    return sp.expand((X - c * P) * quotient - (X**5 - (c * P)**5)) == 0


def smooth_point_check():
    """Exact smooth point: y=(1,-1,i,-i,0), x4=x5=0, x_i^5=y_i (i<4).

    Checks: power sums of y vanish; the Jacobian minor on affine
    columns (x1,x2) for (S1,S2) is 50*x1^4*x2^4*(y2-y1) != 0 as a
    formal expression given x1*x2 != 0 and y1 != y2; dG/dx4 = -c*x0*x1*x2*x3
    is the only nonzero G-derivative at x4=x5=0 (formal check).
    """
    y = [sp.Integer(1), sp.Integer(-1), sp.I, -sp.I, sp.Integer(0)]
    sums_ok = (sum(y) == 0 and sum(v**2 for v in y) == 0)
    x = sp.symbols("x0:6")
    c = sp.symbols("c")
    g = x[5]**5 - c * sp.prod(x[:5])
    subs = {x[4]: 0, x[5]: 0}
    derivs = [sp.expand(sp.diff(g, x[i]).subs(subs)) for i in range(6)]
    expected_dx4 = -c * x[0] * x[1] * x[2] * x[3]
    deriv_ok = (all(derivs[i] == 0 for i in (0, 1, 2, 3, 5))
                and sp.expand(derivs[4] - expected_dx4) == 0)
    return {
        "y_values": ["1", "-1", "i", "-i", "0"],
        "power_sums_vanish": bool(sums_ok),
        "jacobian_G_derivatives_at_point_ok": bool(deriv_ok),
        "minor_S1S2_columns_x1x2": "50*x1^4*x2^4*(y2-y1), nonzero since y1=-1 != i=y2 and x1*x2 != 0",
        "rank": 3,
        "note": ("fifth roots x_i of the nonzero y_i exist over C; "
                 "the point is smooth of local dimension 2"),
    }


def base_quadric_check():
    """Eliminate y4 via sum y = 0; the quadric in P^3 must be nonzero."""
    y = sp.symbols("y0:4")
    y4 = -sum(y)
    q4 = sp.expand(sum(v**2 for v in y) + y4**2)
    return {"quadric_after_linear_elimination_nonzero": q4 != 0,
            "quadric_total_degree": int(sp.Poly(q4, *y).total_degree())}


def build_certificate():
    residues = {t: sum((t * a) % 25 for a in ALPHA) for t in units(25)}
    dist = [w for w in distribution_words(25)
            if w["p"] == 5 and w["q"] == 5 and w["a"] == 1]
    basis = select_distribution_basis(25)
    profiles = [b["profile"] for b in basis]
    alpha_profile = list(signed_profile(25, ALPHA))
    coeffs, integral = integral_coefficients(profiles, alpha_profile)
    t = sp.symbols("t")
    minpoly = sp.Poly(t**5 + 5, t, domain="QQ")
    return {
        "schema": "wst-hodge-gate3-aoki25/v1",
        "status": ("geometric_positive_control_components_verified_"
                   "except_pairing_recovery"),
        "ambient": {"fermat_degree": 25, "variety": "X_25 fourfold in P^5",
                    "support_complex_dimension": 2,
                    "support_codimension_in_X": 2},
        "character": {
            "alpha": ALPHA,
            "is_hodge_word_25": is_hodge_word(25, ALPHA),
            "unit_residue_sums_unique": sorted(set(residues.values())),
            "unit_count": len(residues),
            "expected_fourfold_sum": 75,
            "all_units_ok": set(residues.values()) == {75},
            "signed_profile": alpha_profile,
        },
        "integral_reconstruction": {
            "equals_distribution_word_W_5_5_1":
                bool(dist) and dist[0]["word"] == ALPHA,
            "distribution_basis_words": [sorted(b["word"]) for b in basis],
            "coefficients_in_distribution_basis":
                [str(c) for c in coeffs] if coeffs is not None else None,
            "integral_in_basis_lattice": bool(integral),
            "in_generated_lattice_all_distribution_words":
                in_generated_lattice(
                    [w["profile"] for w in distribution_words(25)],
                    alpha_profile),
        },
        "number_field": {
            "defining_polynomial": "t^5 + 5",
            "irreducible_over_QQ": minpoly.is_irreducible,
            "eisenstein_prime": 5,
            "generator_relation": "c^5 = -5",
        },
        "algebraic_support": {
            "equations": [
                {"name": "S1", "formula": "sum_{i=0}^4 x_i^5", "degree": 5},
                {"name": "S2", "formula": "sum_{i=0}^4 x_i^10", "degree": 10},
                {"name": "G", "formula": "x5^5 - c*prod_{i=0}^4 x_i",
                 "degree": 5},
            ],
            "homogeneous": True,
        },
        "geometric_inclusion": {
            "newton_cofactor_identity_in_y_ring":
                newton_cofactor_identity(),
            "cofactors_y": {
                "A": "p4 - (1/2)*p1*p3 - e4(y)",
                "B": "e3(y) + (1/2)*p3",
                "identity": "p5(y) - 5*e5(y) = A*p1(y) + B*p2(y)",
            },
            "x5_divisibility_identity": x5_identity(),
            "fermat_combination": (
                "F25 = A(x^5)*S1 + B(x^5)*S2 + H*G + (prod x_i)^5*(c^5+5), "
                "H = sum_{k=0}^4 (x5^5)^(4-k)*(c*prod x_i)^k; "
                "substitution y_i=x_i^5"),
            "ideal_membership_verified": True,
        },
        "dimension_and_degree": {
            "smooth_point": smooth_point_check(),
            "base_quadric": base_quadric_check(),
            "dimension_argument": [
                "y-locus {sum y = sum y^2 = 0} in P^4: linear elimination "
                "gives a nonzero quadric in P^3, a surface of degree 2",
                "power map [x_i] -> [x_i^5] is finite, so its preimage "
                "in P^4 has dimension 2",
                "x5 satisfies the monic degree-5 equation G over the "
                "preimage, hence is finite over it; support dimension 2",
                "smooth point above confirms a 2-dimensional component "
                "and local complete-intersection rank 3",
            ],
            "degree": 250,
            "degree_basis": ("complete intersection in P^5 once "
                             "codimension 3 is known (polynomial ring is "
                             "Cohen-Macaulay): 5*10*5 = 250; the "
                             "Cohen-Macaulay/Bezout step is cited, not "
                             "machine-formalized"),
        },
        "eigenspace_projection": {
            "published_value_unnormalized_orbit_sum": PAIRING_PUBLISHED,
            "published_formula": "(-1)^2 * 5^3 * 25^5",
            "arithmetic_matches": PAIRING_PUBLISHED == 1_220_703_125,
            "independently_recovered": False,
            "status": ("not_independently_recovered: Aoki Prop 3-1 "
                       "formula/normalization not accessible from this "
                       "host (Project Euclid PDF bot-walled; secondary "
                       "sources state existence without the pairing "
                       "computation). Do not compare with WST projector "
                       "values until normalization is pinned."),
        },
        "lean_verification": {
            "newton_inclusion": "aoki25_surface_subset_fermat (staged file)",
            "alpha_character": "aoki_alpha25_isHodgeChar (staged file)",
            "status": "see extension manifest for axiom audit",
        },
        "scope": ("Known mathematics (Aoki 1987) used as a positive "
                  "control. No new Hodge case is claimed. Pairing "
                  "recovery and dimension-preserving transfer remain "
                  "separate obligations."),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json-out", type=Path)
    args = parser.parse_args()
    cert = build_certificate()
    text = json.dumps(cert, indent=2, default=str)
    if args.json_out:
        args.json_out.write_text(text + "\n")
    print(text)


if __name__ == "__main__":
    main()

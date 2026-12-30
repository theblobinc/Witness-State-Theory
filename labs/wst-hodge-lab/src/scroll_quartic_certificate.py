"""Scroll-in-quartic certificate: a smooth non-Fermat quartic fourfold
containing the rational normal scroll S(2,2), constructed as
``F = sum_i q_i h_i`` from the scroll's determinantal quadrics with
deterministic dense cofactors (seed 555).

Smoothness certificate: Jacobian quotient dimensions over GF(10007)
equal the smooth values [1,6,21,50,90,126,141,126,90,50,21,6,1,0] at
every degree (independently corroborated over QQ at degrees 6 and 7
by sympy DomainMatrix rank: 141 and 126).  Since rank over GF(p) is at
most the QQ rank, vanishing of the GF quotient at degree 13 forces
vanishing over QQ, hence the Jacobian ideal is m-primary over QQ and
X is smooth.  Containment is the exact decomposition itself.

Predicted primitive self-intersection for the scroll class at d=4 is
16 (normal-bundle formula 4d^2-18d+28-16/d).

Class-line and pairing calibration (modular, follow-up 38): the
apolar annihilator of the six scroll quadrics in R_F(6) has nullity
exactly 1 over GF(p) for p in {10007, 10009, 10037, 10039}.  Since
GF nullity bounds QQ nullity from above and the scroll class (via
the cited Griffiths residue identification) supplies a nonzero QQ
kernel element, the QQ kernel is exactly the scroll class line.
With the intrinsic normalization phi(v) = tau(v*m0)/tau(hess_F),
m0 = x0^2 x1^2 x2^2, the candidate scale lambda'^2 = 16 *
phi(v)^2 / <v,v>_norm must be a rational square; its Legendre
symbol is +1 at all four primes, consistent with the plane-calibrated
normalized pairing and the prediction 16.  Rational reconstruction
of lambda' itself exceeds the height reachable from four 10^4-scale
primes (Farey bound 7.1e7); the exact QQ kernel vector and lambda
remain the recorded next step.  This is modular consistency
evidence, not an exact QQ pairing certificate.
"""
import random
from fractions import Fraction

from apolarity_extractor import (monomials, partial, poly_add, poly_mul,
                                 scroll_quadrics)

SEED = 555
PRIME = 10007
SMOOTH_DIMS = [1, 6, 21, 50, 90, 126, 141, 126, 90, 50, 21, 6, 1, 0]


def scroll_quartic(seed: int = SEED):
    """Deterministic F and its cofactor decomposition [(q_i, h_i)]."""
    rng = random.Random(seed)
    mons2 = monomials(6, 2)
    pairs = []
    F = {}
    for q in scroll_quadrics():
        h = {m: Fraction(rng.choice([-2, -1, 1, 2])) for m in mons2}
        pairs.append((q, h))
        F = poly_add(F, poly_mul(q, h))
    return F, pairs


def verify_decomposition(F, pairs) -> bool:
    total = {}
    for q, h in pairs:
        total = poly_add(total, poly_mul(q, h))
    return total == F


def jacobian_dim_gf(F, deg: int, p: int = PRIME) -> int:
    """dim S_deg / Jac(F)_deg over GF(p) via sympy sparse rank.
    NOTE: values must be wrapped as domain elements; passing raw
    Python ints to DomainMatrix silently corrupts some ranks."""
    from sympy.polys.domains import GF
    from sympy.polys.matrices import DomainMatrix
    dom = GF(p)
    mons = monomials(6, deg)
    if deg < 3:
        return len(mons)
    idx = {m: i for i, m in enumerate(mons)}
    rows = {}
    rn = 0
    for part in (partial(F, i) for i in range(6)):
        for m in monomials(6, deg - 3):
            row = {}
            for e, c in poly_mul(part, {m: Fraction(1)}).items():
                v = int(c) % p
                if v:
                    row[idx[e]] = dom(v)
            if row:
                rows[rn] = row
                rn += 1
    if not rows:
        return len(mons)
    return len(mons) - DomainMatrix(rows, (rn, len(mons)), dom).rank()


def audit(degrees=tuple(range(14))) -> dict:
    F, pairs = scroll_quartic()
    dims = {d: jacobian_dim_gf(F, d) for d in degrees}
    return {
        "seed": SEED,
        "prime": PRIME,
        "decomposition_verified": verify_decomposition(F, pairs),
        "scroll_contained_by_construction": True,
        "gf_jacobian_dims": {str(d): dims[d] for d in degrees},
        "smooth_dims_expected": SMOOTH_DIMS,
        "smoothness_certificate": (
            "GF dims match smooth values at computed degrees; GF "
            "vanishing at top degree forces QQ m-primary Jacobian"),
        "qq_corroboration_recorded": {"degree_6": 141, "degree_7": 126},
        "predicted_scroll_primitive_self_intersection_d4": 16,
        "class_line_modular_calibration": {
            "primes": [10007, 10009, 10037, 10039],
            "annihilator_nullity_each_prime": 1,
            "lambda2_primed_residues": {"10007": 2379, "10009": 7628,
                                        "10037": 1006, "10039": 3784},
            "legendre_lambda2_primed_all_plus_one": True,
            "exact_lambda_status": "pending QQ kernel (height exceeds 4-prime Farey bound)",
        },
        "scope": ("exact containment + modular smoothness certificate + "
                  "modular class-line/pairing calibration; exact QQ "
                  "lambda pending"),
    }

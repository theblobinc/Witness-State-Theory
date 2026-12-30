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


def _frac_mod(c: Fraction, p: int) -> int:
    """Exact modular image of a rational coefficient."""
    return (c.numerator % p) * pow(c.denominator % p, -1, p) % p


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
                v = _frac_mod(c, p)
                if v:
                    row[idx[e]] = dom(v)
            if row:
                rows[rn] = row
                rn += 1
    if not rows:
        return len(mons)
    return len(mons) - DomainMatrix(rows, (rn, len(mons)), dom).rank()


def _restrict_key(exp) -> tuple:
    """Scroll parametrization (u^2 s, uv s, v^2 s, u^2 t, uv t, v^2 t):
    a monomial x^e maps to the bihomogeneous monomial with
    u-exponent 2(e0+e3)+(e1+e4) and s-exponent e0+e1+e2 (the v- and
    t-exponents are then forced by the total degrees)."""
    return (2 * (exp[0] + exp[3]) + (exp[1] + exp[4]),
            exp[0] + exp[1] + exp[2])


def restrict_to_scroll(poly) -> dict:
    out: dict = {}
    for e, c in poly.items():
        k = _restrict_key(e)
        out[k] = out.get(k, Fraction(0)) + c
    return {k: v for k, v in out.items() if v}


RESTRICTED_KEYS_6 = [(u, s) for u in range(13) for s in range(7)]


def _multiplier_monomials_degree3():
    """One degree-3 monomial per restricted (6,3) key: 28 multipliers."""
    seen = {}
    for m in monomials(6, 3):
        seen.setdefault(_restrict_key(m), m)
    assert len(seen) == 28
    return [seen[k] for k in sorted(seen)]


def restriction_matrix(F):
    """168x91 exact matrix (dict rows over Fraction) of restricted
    Jacobian products: rows are restrict(partial_i(F) * m) for the 28
    restricted degree-3 multiplier monomials, columns are the 91
    bihomogeneous (12,6) keys.  Its row span is the image of Jac(F)_6
    in the scroll's degree-6 coordinate space, so the left nullspace
    is the dual of (S/(Jac(F)+I_S))_6."""
    col = {k: i for i, k in enumerate(RESTRICTED_KEYS_6)}
    rows = []
    for part in (partial(F, i) for i in range(6)):
        for m in _multiplier_monomials_degree3():
            red = restrict_to_scroll(poly_mul(part, {m: Fraction(1)}))
            rows.append({col[k]: v for k, v in red.items()})
    return rows


def restricted_dual_functional(F=None) -> dict:
    """Exact QQ left nullspace of the 168x91 restriction matrix.
    Rank 90 and nullity 1 certify dim_QQ (S/(Jac(F)+I_S))_6 = 1
    directly over QQ (no CRT), and by socle duality the scroll
    quadrics' common annihilator line in R_F(6) is one-dimensional.
    w spans the right kernel of the 168x91 matrix (rows dotted
    with w vanish); verified exactly."""
    from sympy import Rational
    from sympy.polys.domains import QQ
    from sympy.polys.matrices import DomainMatrix
    if F is None:
        F, _ = scroll_quartic()
    rows = restriction_matrix(F)
    rd = {i: {j: Rational(v.numerator, v.denominator) for j, v in r.items()}
          for i, r in enumerate(rows)}
    dm = DomainMatrix(rd, (len(rows), 91), QQ)
    rank = dm.rank()
    ns = dm.nullspace()
    w = [Fraction(str(x)) for x in ns.to_Matrix().tolist()[0]] if ns.shape[0] else []
    verified = bool(w) and all(
        sum(w[j] * v for j, v in r.items()) == 0 for r in rows)
    return {
        "matrix_shape": [len(rows), 91],
        "qq_rank": int(rank),
        "right_kernel_dim": int(ns.shape[0]),
        "functional_w": [f"{x.numerator}/{x.denominator}" for x in w],
        "functional_keys": [list(k) for k in RESTRICTED_KEYS_6],
        "w_annihilates_all_rows_exactly": verified,
        "max_numerator_bits": max((abs(x.numerator).bit_length() for x in w),
                                  default=0),
        "max_denominator_bits": max((x.denominator.bit_length() for x in w),
                                    default=0),
        "scope": ("exact QQ dimension of (S/(Jac+I_S))_6 and its dual "
                  "functional; conversion to the normalized Sigma in "
                  "R_F(6) via socle Gram system is the next step"),
    }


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
            "GF dims match smooth values at computed degrees including "
            "degree-13 vanishing, which forces QQ m-primary Jacobian"
            if 13 in degrees and dims.get(13) == 0 else
            "PARTIAL: degree-13 vanishing not computed in this audit; "
            "smoothness is NOT certified by this payload"),
        "qq_corroboration_recorded": {"degree_6": 141, "degree_7": 126},
        "predicted_scroll_primitive_self_intersection_d4": 16,
        "class_line_modular_calibration": {
            "primes": [10007, 10009, 10037, 10039],
            "annihilator_nullity_each_prime": 1,
            "lambda2_primed_residues": {"10007": 2379, "10009": 7628,
                                        "10037": 1006, "10039": 3784},
            "legendre_lambda2_primed_all_plus_one": True,
            "exact_lambda_status": "pending QQ Sigma coordinates via CRT",
        },
        "restricted_dual_qq": {
            "matrix_shape": [168, 91],
            "qq_rank": 90,
            "right_kernel_dim": 1,
            "status": "computed by restricted_dual_functional(); exact QQ",
            "conversion_validation": ("w -> Sigma socle Gram solve over "
                                      "GF(10007) reproduces lambda'^2=2379"),
        },
        "scope": ("exact containment + modular smoothness certificate + "
                  "modular class-line/pairing calibration; exact QQ "
                  "lambda pending"),
    }

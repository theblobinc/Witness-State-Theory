"""Exact arithmetic replay of the sextic trigamma anchors (analytic lane only).

The classical Laplace-kernel bound is proved in docs/POLYGAMMA_TAIL_AUDIT.md.
No special-function evaluator, floating point or external package is required.
"""
from fractions import Fraction as F

ANCHORS = (656514225221589, 177603622859984, 86813958404375,
           53900266218349, 37997442013414)
MARGINS = (F(309258391604087, 8796093022208),
           F(61851678320817, 8796093022208))


def trigamma_bounds(k: int, terms: int = 512, bits: int = 100):
    if not 1 <= k <= 5 or terms <= 0 or bits <= 0:
        raise ValueError("outside sextic anchor domain")
    scale = 2**bits
    q = sum((36 * scale) // (6*j+k)**2 for j in range(terms))
    y = F(6*terms+k, 6)
    upper = 1/y + 1/(2*y**2) + 1/(6*y**3)
    lower = upper - 1/(30*y**5)
    return F(q, scale) + lower, F(q+terms, scale) + upper


def replay():
    bounds = [trigamma_bounds(k) for k in range(1, 6)]
    for (lo, hi), n in zip(bounds, ANCHORS):
        assert F(n, 2**44) < lo <= hi < F(n+1, 2**44)
    for (a, b), margin in zip(((0, 4), (1, 3)), MARGINS):
        assert bounds[a][0] - bounds[b][1] > margin
    return bounds


if __name__ == "__main__":
    replay()
    print("PASS: 5/5 dyadic cells and 2/2 breaker margins; 512 terms each")

"""Directive B.9: cos-theta one-bit witness example (compact track).

Continuous statement (analytic): for theta in [0, 2*pi), the projection
P(theta) = cos(theta) has fibres {theta, -theta mod 2*pi} of size 2,
except theta in {0, pi} where the fibre is a singleton. The one-bit
witness W(theta) = sign(sin(theta)) in {-1, 0, +1} (the value 0 occurs
only on the singleton fibres) separates every 2-element fibre, so the
witnessed projection (P, W) is injective on the circle: cos gives
|sin| = sqrt(1 - cos^2), and W gives its sign.

Exact finite model (this module): rational points on the unit circle
via the Pythagorean parametrization t -> ((1-t^2)/(1+t^2), 2t/(1+t^2))
for rational t, plus the point (-1, 0) (the t -> infinity limit).
All arithmetic is exact (fractions.Fraction). P = first coordinate,
W = sign of the second coordinate.
"""
from fractions import Fraction


def circle_point(t):
    """Rational point on the unit circle for Fraction t; None -> (-1, 0)."""
    if t is None:
        return (Fraction(-1), Fraction(0))
    d = 1 + t * t
    return ((1 - t * t) / d, 2 * t / d)


def sign(x):
    return (x > 0) - (x < 0)


def domain(ts):
    """Finite domain of rational circle points, deduplicated (A.2 semantics)."""
    pts = []
    for t in ts:
        p = circle_point(t)
        if p not in pts:
            pts.append(p)
    return pts


def proj(p):
    return p[0]  # cos theta


def witness(p):
    return sign(p[1])  # sign(sin theta): one bit on non-axis points


def witnessed(p):
    return (proj(p), witness(p))


def fibres(states, key):
    out = {}
    for s in states:
        out.setdefault(key(s), []).append(s)
    return out


def reconstruct(states, pw):
    """Decoder: the unique state in the domain with witnessed value pw."""
    hits = [s for s in states if witnessed(s) == pw]
    return hits[0] if len(hits) == 1 else None


def max_fibre(states, key):
    f = fibres(states, key)
    return max((len(v) for v in f.values()), default=0)

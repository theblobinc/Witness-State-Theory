#!/usr/bin/env python3
"""Tropical / Newton pre-filter (Tier 3, candidate — discounted form).

SCOPE (programme file, Tier 3): heuristic pre-filter for WST asymptotics
ONLY. The paste's claim that tropical methods "discover hyperbolic pivots
automatically" is an overclaim and is NOT built here: no derivation of
that kind exists in our tree — the (k+9)P pivot came from regime
analysis, not tropics. This module therefore never reports a pivot, a
proof, or a result. It reports only, in exact rational arithmetic:

1. The upper envelope of a tropical (max-plus) polynomial: the segments
   where each term dominates, and the exact breakpoints where the
   dominant term changes. For the TROPICAL polynomial itself this is
   exact; as a statement about the original (non-tropical) asymptotic
   problem it is a HEURISTIC hint about where regimes may switch —
   the owning lab's exact verifier decides.
2. The Newton polygon of a univariate polynomial under a prime
   valuation (lower convex hull of (i, v_p(coeff_i))): its segment
   slopes/widths are the standard Newton data (root valuations over
   an algebraically closed valued field — a checked classical leaf).
   Used here only as pre-filter data attached to a candidate record.
3. The convex hull of a multivariate support set (Newton polytope
   support hull in 2 variables), as candidate regime geometry.

Every output record carries epistemic = HEURISTIC_ONLY_NOT_A_RESULT
and gate = exact-verifier-required. Caps return UNKNOWN_OVER_CAP,
never a truncated verdict.

Statuses: ENVELOPE (exact for the tropical input) / NEWTON_POLYGON /
SUPPORT_HULL / NO_SWITCH_IN_RANGE / UNKNOWN_OVER_CAP / INVALID_INPUT.

Usage: tropical_prefilter.py --self-test
Exit: 0 pass, 1 fail.
MIT, (c) Us.
"""
import sys
from fractions import Fraction
from math import gcd

MAX_TERMS = 64
MAX_DEGREE = 4096
EPISTEMIC = "HEURISTIC_ONLY_NOT_A_RESULT"
GATE = "exact-verifier-required"


def _frac(x):
    if isinstance(x, Fraction):
        return x
    if isinstance(x, int):
        return Fraction(x)
    if isinstance(x, float):
        return Fraction(x).limit_denominator(10 ** 9)
    raise ValueError(f"not numeric: {x!r}")


def _record(status, **kw):
    r = {"status": status, "epistemic": EPISTEMIC, "gate": GATE}
    r.update(kw)
    return r


def envelope(terms):
    """Upper envelope of max_i (a_i + e_i * t) over t in R, exactly.

    terms: list of (a, e) pairs (constant, exponent/slope). Returns the
    ordered segments [(t_start, term_index), ...] covering R, with exact
    Fraction breakpoints, plus the breakpoint list. Duplicate slopes keep
    only the highest constant (the others never dominate)."""
    if not isinstance(terms, (list, tuple)) or not terms:
        return _record("INVALID_INPUT", error="terms must be a non-empty list")
    if len(terms) > MAX_TERMS:
        return _record("UNKNOWN_OVER_CAP",
                       note=f"{len(terms)} terms over cap {MAX_TERMS}")
    try:
        pts = [(_frac(a), _frac(e), i) for i, (a, e) in enumerate(terms)]
    except Exception as exc:  # noqa: BLE001 - named status, not a crash
        return _record("INVALID_INPUT", error=str(exc))
    for a, e, _ in pts:
        if abs(e) > MAX_DEGREE:
            return _record("UNKNOWN_OVER_CAP", note=f"slope {e} over cap")
    # Keep, per slope, the highest constant (original index of the keeper).
    best = {}
    for a, e, i in pts:
        if e not in best or a > best[e][0]:
            best[e] = (a, i)
    lines = sorted(((a, e, i) for e, (a, i) in best.items()),
                   key=lambda t: (t[1], -t[0]))  # by slope ascending
    # Upper hull for maximum, t increasing: slopes must strictly increase
    # along the envelope. Build with exact cross-multiplication.
    hull = []  # list of (a, e, i, t_start) ; t_start None = -inf
    for a, e, i in lines:
        start = None
        while hull:
            pa, pe, _pi, pstart = hull[-1]
            # intersection of prev line and this line: pa+pe*t = a+e*t
            t_cross = Fraction(pa - a, e - pe)
            if pstart is not None and t_cross <= pstart:
                hull.pop()  # prev never strictly dominates
                continue
            start = t_cross
            break
        hull.append((a, e, i, start))
    segments = [{"from": (None if s is None else str(s)),
                 "term_index": i, "constant": str(a), "slope": str(e)}
                for a, e, i, s in hull]
    breakpoints = [str(s) for _a, _e, _i, s in hull if s is not None]
    if len(hull) == 1:
        return _record("NO_SWITCH_IN_RANGE", segments=segments,
                       breakpoints=[],
                       note="one term dominates everywhere; no regime "
                            "switch suggested (heuristic only)")
    return _record("ENVELOPE", segments=segments, breakpoints=breakpoints,
                   note="dominant-term switches are exact for the tropical "
                        "polynomial; any regime claim for the original "
                        "problem is heuristic and needs exact verification")


def dominant_at(terms, t):
    """Indices of the terms attaining the tropical max at t (exact)."""
    try:
        tv = _frac(t)
        vals = [(_frac(a) + _frac(e) * tv, i)
                for i, (a, e) in enumerate(terms)]
    except Exception as exc:  # noqa: BLE001
        return _record("INVALID_INPUT", error=str(exc))
    m = max(v for v, _ in vals)
    return _record("DOMINANT", value=str(m),
                   term_indices=[i for v, i in vals if v == m],
                   note="ties at a breakpoint are the candidate regime "
                        "boundary (heuristic only)")


def _vp(n, p):
    if n == 0:
        return None  # infinite valuation: term absent
    n, v = abs(int(n)), 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def _is_prime(p):
    if not isinstance(p, int) or p < 2:
        return False
    d = 2
    while d * d <= p:
        if p % d == 0:
            return False
        d += 1 if d == 2 else 2
    return True


def newton_polygon(coeffs, p):
    """Newton polygon of sum coeffs[i] x^i under v_p (lower convex hull).

    Returns segments as (width, slope) pairs — the classical Newton data.
    Zero coefficients are skipped (infinite valuation)."""
    if not _is_prime(p):
        return _record("INVALID_INPUT", error=f"{p!r} is not prime")
    if not isinstance(coeffs, (list, tuple)) or len(coeffs) < 2:
        return _record("INVALID_INPUT", error="need >= 2 coefficients")
    if len(coeffs) - 1 > MAX_DEGREE:
        return _record("UNKNOWN_OVER_CAP", note="degree over cap")
    pts = []
    for i, c in enumerate(coeffs):
        if not isinstance(c, int):
            return _record("INVALID_INPUT",
                           error=f"coefficient {c!r} not an int")
        v = _vp(c, p)
        if v is not None:
            pts.append((i, v))
    if len(pts) < 2:
        return _record("INVALID_INPUT", error="fewer than 2 finite points")
    # Lower convex hull, x increasing; keep only hull vertices.
    hull = []
    for pt in pts:
        hull.append(pt)
        while len(hull) >= 3:
            (x1, y1), (x2, y2), (x3, y3) = hull[-3], hull[-2], hull[-1]
            # middle point is on/above the chord => not a lower vertex
            if (y2 - y1) * (x3 - x2) >= (y3 - y2) * (x2 - x1):
                hull.pop(-2)
            else:
                break
    segments = []
    for (x1, y1), (x2, y2) in zip(hull, hull[1:]):
        w = x2 - x1
        slope = Fraction(y1 - y2, w)  # root valuation = -polygon slope
        segments.append({"width": w, "root_valuation": str(slope),
                         "from": [x1, y1], "to": [x2, y2]})
    return _record("NEWTON_POLYGON", prime=p, vertices=hull,
                   segments=segments,
                   note="classical Newton data (checked leaf); using it "
                        "to rank WST asymptotic candidates is heuristic")


def support_hull(points):
    """Convex hull (monotone chain) of 2-D exponent support points."""
    if not isinstance(points, (list, tuple)) or len(points) < 1:
        return _record("INVALID_INPUT", error="points must be non-empty")
    if len(points) > MAX_TERMS * 4:
        return _record("UNKNOWN_OVER_CAP", note="support over cap")
    try:
        pts = sorted({(int(x), int(y)) for x, y in points})
    except Exception as exc:  # noqa: BLE001
        return _record("INVALID_INPUT", error=str(exc))
    if len(pts) <= 2:
        return _record("SUPPORT_HULL", hull=pts,
                       note="degenerate support (heuristic only)")

    def cross(o, a, b):
        return (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0])

    lower = []
    for pt in pts:
        while len(lower) >= 2 and cross(lower[-2], lower[-1], pt) <= 0:
            lower.pop()
        lower.append(pt)
    upper = []
    for pt in reversed(pts):
        while len(upper) >= 2 and cross(upper[-2], upper[-1], pt) <= 0:
            upper.pop()
        upper.append(pt)
    hull = lower[:-1] + upper[:-1]
    return _record("SUPPORT_HULL", hull=hull,
                   note="Newton-polytope support geometry only; no regime "
                        "or pivot claim follows (heuristic only)")


def self_test():
    # Envelope: max(0, -1 + t, -3 + 2t): breakpoints t=1 (0 vs -1+t tie
    # at 0... check: 0 = -1+t -> t=1) and t=2 (-1+t = -3+2t -> t=2).
    r = envelope([(0, 0), (-1, 1), (-3, 2)])
    assert r["status"] == "ENVELOPE", r
    assert r["breakpoints"] == ["1", "2"], r
    assert [s["term_index"] for s in r["segments"]] == [0, 1, 2], r
    assert r["epistemic"] == EPISTEMIC and r["gate"] == GATE
    # Dominance and ties are exact at / away from breakpoints.
    assert dominant_at([(0, 0), (-1, 1), (-3, 2)], 0)["term_indices"] == [0]
    assert dominant_at([(0, 0), (-1, 1), (-3, 2)], 1)["term_indices"] == [0, 1]
    assert dominant_at([(0, 0), (-1, 1), (-3, 2)], 5)["term_indices"] == [2]
    # A dominated same-slope term never appears; a single surviving line
    # is NO_SWITCH, not an envelope claim.
    r = envelope([(0, 1), (-5, 1), (-2, 1)])
    assert r["status"] == "NO_SWITCH_IN_RANGE", r
    assert r["segments"][0]["term_index"] == 0, r
    # Fractional breakpoints stay exact: max(0, -1/2 + (1/3) t) -> t = 3/2.
    r = envelope([(0, 0), (Fraction(-1, 2), Fraction(1, 3))])
    assert r["breakpoints"] == ["3/2"], r
    # A middle line that never dominates is pruned:
    # max(0, -10 + t, -3 + 2t): line 1 peaks below the 0/2 crossing (t=3/2,
    # value 3/2 vs line1 at 3/2 -> -17/2) so only terms 0 and 2 survive.
    r = envelope([(0, 0), (-10, 1), (-3, 2)])
    assert [s["term_index"] for s in r["segments"]] == [0, 2], r
    assert r["breakpoints"] == ["3/2"], r
    # Newton polygon: x^2 - 2 over v_2: points (0,1),(2,0) [x coeff 0
    # skipped] -> one segment width 2, root valuation 1/2.
    r = newton_polygon([-2, 0, 1], 2)
    assert r["status"] == "NEWTON_POLYGON", r
    assert r["segments"] == [{"width": 2, "root_valuation": "1/2",
                              "from": [0, 1], "to": [2, 0]}], r
    # (x-1)(x-2) = 2 -3x + x^2 over v_3? use v_2: points (0,1),(1,0),(2,0)
    # -> segments widths 1 (valuation 1) and 1 (valuation 0).
    r = newton_polygon([2, -3, 1], 2)
    assert [(s["width"], s["root_valuation"]) for s in r["segments"]] == \
        [(1, "1"), (1, "0")], r
    # Non-prime modulus / bad input are named statuses, never verdicts.
    assert newton_polygon([1, 1], 4)["status"] == "INVALID_INPUT"
    assert newton_polygon([1, "a"], 2)["status"] == "INVALID_INPUT"
    assert envelope([])["status"] == "INVALID_INPUT"
    assert envelope([(0, 0)] * (MAX_TERMS + 1))["status"] == \
        "UNKNOWN_OVER_CAP"
    # Support hull: square + interior point -> 4 corners only.
    r = support_hull([(0, 0), (2, 0), (2, 2), (0, 2), (1, 1)])
    assert r["status"] == "SUPPORT_HULL" and len(r["hull"]) == 4, r
    assert (1, 1) not in r["hull"]
    # The overclaim guard: no status this module emits claims a result.
    for rec in (envelope([(0, 0), (0, 1)]), newton_polygon([-2, 0, 1], 2),
                support_hull([(0, 0), (1, 0), (0, 1)])):
        assert rec["epistemic"] == "HEURISTIC_ONLY_NOT_A_RESULT"
    print("self-test PASS: tropical envelope exact (breakpoints 1, 2; "
          "fractional 3/2; dominated and never-dominant lines pruned; "
          "single line NO_SWITCH_IN_RANGE); dominant_at ties exact; "
          "Newton polygon x^2-2/v2 width-2 valuation-1/2 and two-segment "
          "case exact; support hull drops interior points; non-prime and "
          "over-cap are named statuses; every record carries "
          "HEURISTIC_ONLY_NOT_A_RESULT")
    return 0


if __name__ == "__main__":
    if "--self-test" in sys.argv:
        sys.exit(self_test())
    print("usage: tropical_prefilter.py --self-test")
    sys.exit(3)

"""Exact polygonal linking numbers and knot-diagram records.

Two closed polygonal loops with rational vertices in Q^3.  The linking
number is computed exactly: a projection direction is generic when every
inter-component projected segment pair is either disjoint or transverse
interior-interior with distinct heights, and the linking number is half
the sum of the signed inter-component crossings.  The sign of a crossing
is the sign of det(over, under) of the projected strand directions.  The
result is verified against EVERY generic direction in the candidate list
before a record is returned; disagreement raises ArithmeticError, so the
returned integer never depends on the chosen projection.

Components must be disjoint in 3D (checked exactly, segment by segment);
intersecting or touching components raise ValueError.  A single loop's
diagram record (self-crossings and writhe) is provided for the knot side
and for the Jones-polynomial iteration that consumes it.

Reidemeister content is in the verification suite: an R1 kink adds one
self-crossing and changes no linking number, an R2 detour adds a
cancelling inter-component crossing pair, and an R3 vertex slide
preserves the crossing count and sign multiset while migrating one
crossing to a neighbouring edge.
"""
from fractions import Fraction

from .weighted_assembly_invariants import rational
from .multivariate_wire import _q
from .wst_scalar import pack

MAX_VERTICES = 64
DIRECTIONS = ((0, 0, 1), (0, 1, 0), (1, 0, 0), (1, 1, 2), (2, 1, 1),
              (1, 3, 2), (3, 2, 1), (2, 3, 3), (3, 1, 2))


def _pt(v):
    if type(v) is not tuple or len(v) != 3:
        raise ValueError("rational vertex triple required")
    return tuple(Fraction(rational(x)) for x in v)


def _loop(loop):
    if type(loop) is not tuple or not 3 <= len(loop) <= MAX_VERTICES:
        raise ValueError("explicit bounded vertex tuple required")
    pts = tuple(_pt(v) for v in loop)
    n = len(pts)
    for i in range(n):
        if pts[i] == pts[(i + 1) % n]:
            raise ValueError("zero-length edge")
    return pts


def _basis(d):
    ax = min(range(3), key=lambda i: abs(d[i]))
    a = tuple(1 if i == ax else 0 for i in range(3))
    p = tuple(d[(i + 1) % 3] * a[(i + 2) % 3] - d[(i + 2) % 3] * a[(i + 1) % 3]
              for i in range(3))
    q = tuple(d[(i + 1) % 3] * p[(i + 2) % 3] - d[(i + 2) % 3] * p[(i + 1) % 3]
              for i in range(3))
    return p, q


def _proj(v, p, q, d):
    return (sum(x * y for x, y in zip(v, p)),
            sum(x * y for x, y in zip(v, q)),
            sum(x * y for x, y in zip(v, d)))


def _segments_meet(a, b, c, e):
    """Exact: do the closed segments ab and ce share a point in Q^3?"""
    u = [b[i] - a[i] for i in range(3)]
    w = [e[i] - c[i] for i in range(3)]
    r = [c[i] - a[i] for i in range(3)]
    for i, j in ((0, 1), (0, 2), (1, 2)):
        det = u[i] * (-w[j]) - u[j] * (-w[i])
        if det == 0:
            continue
        t = (r[i] * (-w[j]) - r[j] * (-w[i])) / det
        s = (u[i] * r[j] - u[j] * r[i]) / det
        k = 3 - i - j
        if a[k] + t * u[k] != c[k] + s * w[k]:
            return False
        return 0 <= t <= 1 and 0 <= s <= 1
    if all(r[i] * u[j] == r[j] * u[i] for i, j in ((0, 1), (0, 2), (1, 2))):
        k = max(range(3), key=lambda i: abs(u[i]))
        lo1, hi1 = sorted((a[k], b[k]))
        lo2, hi2 = sorted((c[k], e[k]))
        return max(lo1, lo2) <= min(hi1, hi2)
    return False


def _pair_crossing(a1, a2, b1, b2):
    """One projected segment pair: None when nongeneric (a projected point,
    collinear overlap, endpoint contact, or equal heights), otherwise a
    list of zero or one (sign, t, s) exact crossings."""
    ua = (a2[0] - a1[0], a2[1] - a1[1])
    ub = (b2[0] - b1[0], b2[1] - b1[1])
    if ua == (0, 0) or ub == (0, 0):
        return None
    det = ua[0] * (-ub[1]) - ua[1] * (-ub[0])
    rx, ry = b1[0] - a1[0], b1[1] - a1[1]
    if det == 0:
        return None if rx * ua[1] == ry * ua[0] else []
    t = (rx * (-ub[1]) - ry * (-ub[0])) / det
    s = (ua[0] * ry - ua[1] * rx) / det
    if not (0 <= t <= 1 and 0 <= s <= 1):
        return []
    if not (0 < t < 1 and 0 < s < 1):
        return None
    ha = a1[2] + t * (a2[2] - a1[2])
    hb = b1[2] + s * (b2[2] - b1[2])
    if ha == hb:
        return None
    o, u = (ua, ub) if ha > hb else (ub, ua)
    return [(1 if o[0] * u[1] - o[1] * u[0] > 0 else -1, t, s)]


def _crossings(PA, PB):
    """Signed crossings between two projected loops, or None when the
    direction is not generic for this pair.  Each entry is
    (i, j, sign, t, s) with t, s the exact interior parameters."""
    out = []
    n, m = len(PA), len(PB)
    for i in range(n):
        for j in range(m):
            c = _pair_crossing(PA[i], PA[(i + 1) % n], PB[j], PB[(j + 1) % m])
            if c is None:
                return None
            out.extend((i, j, s, t, u) for s, t, u in c)
    return out


def _wire_crossings(cross):
    return [{"a_edge": pack("Z", i), "b_edge": pack("Z", j),
             "sign": pack("Z", s), "t": _q(t), "s": _q(u)}
            for i, j, s, t, u in cross]


def polygonal_link(loop_a, loop_b, directions=None):
    """Exact linking number of two disjoint closed polygonal loops."""
    A, B = _loop(loop_a), _loop(loop_b)
    n, m = len(A), len(B)
    for i in range(n):
        for j in range(m):
            if _segments_meet(A[i], A[(i + 1) % n], B[j], B[(j + 1) % m]):
                raise ValueError("components intersect")
    dirs = DIRECTIONS if directions is None else tuple(directions)
    chosen, checked = None, 0
    for d in dirs:
        p, q = _basis(d)
        cross = _crossings([_proj(v, p, q, d) for v in A],
                           [_proj(v, p, q, d) for v in B])
        if cross is None:
            continue
        total = sum(c[2] for c in cross)
        if total % 2:
            raise ArithmeticError("crossing sign parity")
        if chosen is None:
            chosen = (d, cross, total // 2)
        elif total // 2 != chosen[2]:
            raise ArithmeticError("projection disagreement")
        checked += 1
    if chosen is None:
        raise ValueError("no generic projection direction")
    d, cross, lk = chosen
    return {"profile": "wsqit-polygonal-linking/v1",
            "linking": pack("Z", lk),
            "crossing_count": pack("Z", len(cross)),
            "crossings": _wire_crossings(cross),
            "direction": [pack("Z", x) for x in d],
            "generic_directions_checked": pack("Z", checked)}


def polygonal_diagram(loop, directions=None):
    """Exact self-crossing record (the knot diagram) of one closed loop.
    The loop must be embedded: non-adjacent segments may not meet in 3D."""
    A = _loop(loop)
    n = len(A)
    for i in range(n):
        for j in range(i + 1, n):
            if j == i + 1 or (i == 0 and j == n - 1):
                continue
            if _segments_meet(A[i], A[(i + 1) % n], A[j], A[(j + 1) % n]):
                raise ValueError("loop is not embedded")
    dirs = DIRECTIONS if directions is None else tuple(directions)
    chosen = None
    for d in dirs:
        p, q = _basis(d)
        P = [_proj(v, p, q, d) for v in A]
        pairs = []
        generic = True
        for i in range(n):
            for j in range(i + 1, n):
                if j == i + 1 or (i == 0 and j == n - 1):
                    continue
                c = _pair_crossing(P[i], P[(i + 1) % n], P[j], P[(j + 1) % n])
                if c is None:
                    generic = False
                    break
                pairs.extend((i, j, s, t, u) for s, t, u in c)
            if not generic:
                break
        if not generic:
            continue
        chosen = (d, pairs)
        break
    if chosen is None:
        raise ValueError("no generic projection direction")
    d, pairs = chosen
    return {"profile": "wsqit-polygonal-knot-diagram/v1",
            "crossing_count": pack("Z", len(pairs)),
            "writhe": pack("Z", sum(c[2] for c in pairs)),
            "crossings": [{"first_edge": pack("Z", i),
                           "second_edge": pack("Z", j),
                           "sign": pack("Z", s), "t": _q(t), "s": _q(u)}
                          for i, j, s, t, u in pairs],
            "direction": [pack("Z", x) for x in d],
            "generic_directions_checked": pack("Z", 1)}

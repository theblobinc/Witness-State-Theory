"""Targeted gates for wsqit.polygonal_linking.

Cases: Hopf link (+1), an unlinked pair (0), a Solomon-type double
winding (+2), orientation reversal and component swap, mirror image,
subdivision and rational-scaling invariance, the three Reidemeister
moves as explicit polygonal configurations (R1 kink, R2 cancelling
pair, R3 vertex slide), and rejection of intersecting components,
degenerate edges, and a non-embedded loop.
"""
from fractions import Fraction

from wsqit.polygonal_linking import polygonal_diagram, polygonal_link
from wsqit.wst_scalar import unpack


def lk(rec):
    return unpack(rec["linking"], "Z")


def signs(rec):
    return sorted(unpack(c["sign"], "Z") for c in rec["crossings"])


def pairs(rec):
    return sorted((unpack(c["a_edge"], "Z"), unpack(c["b_edge"], "Z"))
                  for c in rec["crossings"])


A = ((2, 2, 0), (-2, 2, 0), (-2, -2, 0), (2, -2, 0))
HOPF = ((0, -1, 2), (0, 5, 2), (0, 5, -2), (0, -1, -2))
FAR = ((0, 6, 2), (0, 9, 2), (0, 9, -2), (0, 6, -2))
SOLOMON = ((0, -1, -3), (0, -1, 3), (0, 5, 3), (0, 5, -3),
           (0, 1, -3), (0, 1, 3), (0, -4, 3), (0, -4, -3))
D321 = ((3, 2, 1),)
D132 = ((1, 3, 2),)

rec = polygonal_link(A, HOPF)
assert lk(rec) == 1 and unpack(rec["generic_directions_checked"], "Z") >= 1
assert lk(polygonal_link(A, FAR)) == 0
assert lk(polygonal_link(A, SOLOMON)) == 2
assert lk(polygonal_link(A, tuple(reversed(HOPF)))) == -1
assert lk(polygonal_link(HOPF, A)) == 1
MIRROR = tuple((x, y, -z) for x, y, z in HOPF)
assert lk(polygonal_link(A, MIRROR)) == -1

# Subdivision: midpoints inserted on every edge of both loops.
def subdiv(loop):
    out = []
    n = len(loop)
    for i in range(n):
        p, q = loop[i], loop[(i + 1) % n]
        out.append(p)
        out.append(tuple(Fraction(p[k] + q[k], 2) for k in range(3)))
    return tuple(out)

assert lk(polygonal_link(subdiv(A), subdiv(HOPF))) == 1
# Rational scaling by 1/2.
HALF = tuple(tuple(Fraction(x, 2) for x in v) for v in HOPF)
assert lk(polygonal_link(A, HALF)) == 1

# Base diagram data in the two directions used below.
base = polygonal_link(A, HOPF, directions=D321)
assert unpack(base["crossing_count"], "Z") == 2 and signs(base) == [1, 1]
assert pairs(base) == [(2, 3), (3, 3)]
diag = polygonal_diagram(A, directions=D132)
assert unpack(diag["crossing_count"], "Z") == 0
assert unpack(diag["writhe"], "Z") == 0

# R1: kink detour on A's first edge (a diamond loop passed over itself).
KINK = ((2, 2, 0), (1, 3, 0), (0, 2, 1), (1, 1, 1), (2, 2, 2),
        (0, 2, 0), (-2, 2, 0), (-2, -2, 0), (2, -2, 0))
diag = polygonal_diagram(KINK, directions=D132)
assert unpack(diag["crossing_count"], "Z") == 1
assert unpack(diag["writhe"], "Z") == -1
assert lk(polygonal_link(KINK, HOPF)) == 1

# R2: A's last edge detours across a strand of B and back, adding a
# cancelling crossing pair; the linking number is unchanged.
R2 = ((2, 2, 0), (-2, 2, 0), (-2, -2, 0), (-1, -2, 0), (-1, -1, -3),
      (1, -1, -3), (1, -2, 0), (2, -2, 0))
rec = polygonal_link(R2, HOPF, directions=D321)
assert unpack(rec["crossing_count"], "Z") == 4 and signs(rec) == [-1, 1, 1, 1]
assert lk(polygonal_link(R2, HOPF)) == 1

# R3: B's first vertex slides across A's corner; the crossing count and
# the sign multiset are preserved, one crossing migrates from A-edge 2
# to A-edge 1, and the linking number is unchanged.
SLID = ((-3, -2, 2), (0, 5, 2), (0, 5, -2), (0, -1, -2))
rec = polygonal_link(A, SLID, directions=D321)
assert unpack(rec["crossing_count"], "Z") == 2 and signs(rec) == [1, 1]
assert pairs(rec) == [(1, 3), (3, 3)]
assert lk(polygonal_link(A, SLID)) == 1


def rejected(fn):
    try:
        fn()
    except ValueError:
        return
    raise AssertionError("expected rejection")


# A component whose edge pierces A's first edge at (1, 2, 0).
PIERCE = ((1, 2, 2), (1, 2, -2), (5, 2, -2), (5, 2, 2))
rejected(lambda: polygonal_link(A, PIERCE))
# Zero-length edge.
rejected(lambda: polygonal_link(((0, 0, 0), (0, 0, 0), (1, 0, 0)), HOPF))
# Fewer than three vertices.
rejected(lambda: polygonal_link(((0, 0, 0), (1, 0, 0)), HOPF))
# Non-embedded loop (planar bowtie) has no diagram record.
BOWTIE = ((2, 2, 0), (-2, -2, 0), (-2, 2, 0), (2, -2, 0))
rejected(lambda: polygonal_diagram(BOWTIE))

print("PASS verify_polygonal_linking")

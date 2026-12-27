"""Targeted gates for wsqit.bigraded_signature.

Cases: d^2 = 0 on every test diagram; the unknot (ranks at (0, -1)
and (0, 1)); the two-component unlink (the tensor square of the
unknot table); both R1 kinks, whose writhe-normalized tables equal
the unknot's (Reidemeister I invariance up to the stated shift); the
trefoil and its mirror (exact tables in this module's conventions,
normalized tables distinct -- the bigraded witness detects the
chirality its Euler collapse keeps only in part); the Hopf link;
the graded Euler characteristic of the homology equals that of the
chain groups and equals the independent state sum over the loop
counts of wsqit.jones_polynomial; and rejection of malformed
diagrams and of diagrams over the crossing cap.
"""
from fractions import Fraction

from wsqit.bigraded_signature import (_differentials, _euler,
                                      _homology_ranks,
                                      bigraded_signature)
from wsqit.jones_polynomial import _PAIRINGS, _diagram, _loops
from wsqit.wst_scalar import unpack

UNKNOT = ((),)
UNLINK2 = ((), ())
KINK = (((0, "o"), (0, "u")),)
TREFOIL = (((0, "o"), (1, "u"), (2, "o"), (0, "u"), (1, "o"), (2, "u")),)
HOPF = (((0, "o"), (1, "o")), ((0, "u"), (1, "u")))
CASES = [(UNKNOT, ()), (UNLINK2, ()), (KINK, (1,)), (KINK, (-1,)),
         (TREFOIL, (1, 1, 1)), (TREFOIL, (-1, -1, -1)),
         (HOPF, (1, 1)), (HOPF, (-1, -1))]


def table(rec, key):
    return {(unpack(e["i"], "Z"), unpack(e["j"], "Z")):
            unpack(e["rank"], "Z") for e in rec[key]}


def euler_of(rec, key):
    return {unpack(e["j"], "Z"): unpack(e["coeff"], "Z")
            for e in rec[key]}


# d^2 = 0 on every case, exactly over Q.
for comp, signs in CASES:
    groups, diffs = _differentials(comp, signs)
    for i in range(len(diffs) - 1):
        for col in diffs[i]:
            acc = {}
            for r, v in col.items():
                for r2, v2 in diffs[i + 1][r].items():
                    acc[r2] = acc.get(r2, Fraction(0)) + v * v2
            assert not any(acc.values()), "d^2 != 0"

# Unknot and unlink.
h, _, _, _ = _homology_ranks(UNKNOT, ())
assert h == {(0, -1): 1, (0, 1): 1}
h, _, _, _ = _homology_ranks(UNLINK2, ())
assert h == {(0, -2): 1, (0, 0): 2, (0, 2): 1}

# R1 kinks: unnormalized tables are shifted, normalized tables are
# exactly the unknot's.
unk_norm = table(bigraded_signature(UNKNOT, ()), "normalized_homology")
for s in (1, -1):
    rec = bigraded_signature(KINK, (s,))
    assert table(rec, "normalized_homology") == unk_norm
    assert euler_of(rec, "normalized_euler_terms") == {-1: 1, 1: 1}

# Trefoil and mirror: exact tables in this module's conventions.
rec_t = bigraded_signature(TREFOIL, (1, 1, 1))
assert table(rec_t, "homology") == {
    (0, -2): 1, (0, 0): 1, (2, 2): 1, (3, 6): 1}
assert table(rec_t, "normalized_homology") == {
    (0, 1): 1, (0, 3): 1, (2, 5): 1, (3, 9): 1}
assert unpack(rec_t["total_rank"], "Z") == 4
rec_m = bigraded_signature(TREFOIL, (-1, -1, -1))
assert table(rec_m, "homology") == {
    (0, -3): 1, (1, 1): 1, (3, 3): 1, (3, 5): 1}
assert table(rec_m, "normalized_homology") == {
    (-3, -9): 1, (-2, -5): 1, (0, -3): 1, (0, -1): 1}
# The bigraded witness distinguishes the mirror pair.
assert table(rec_m, "normalized_homology") != table(
    rec_t, "normalized_homology")

# Hopf link.
rec_h = bigraded_signature(HOPF, (1, 1))
assert table(rec_h, "homology") == {
    (0, -2): 1, (0, 0): 1, (2, 2): 1, (2, 4): 1}
assert table(rec_h, "normalized_homology") == {
    (0, 0): 1, (0, 2): 1, (2, 4): 1, (2, 6): 1}

# Graded Euler characteristic: homology = chain groups = the
# independent state sum over the Jones module's loop counts,
# sum_s (-1)^r y^r (y + y^-1)^(loops(s)).
def state_sum_euler(components, signs):
    conn = _diagram(components, signs)
    n = len(signs)
    total = {}
    for state in range(1 << n):
        smooth = {}
        r = 0
        for c in range(n):
            bit = (state >> c) & 1
            r += bit if signs[c] > 0 else 1 - bit
            for a, b in _PAIRINGS[bit]:
                smooth[4 * c + a] = 4 * c + b
                smooth[4 * c + b] = 4 * c + a
        loops = _loops(conn, smooth) if n else len(components)
        # (y + y^-1)^loops expanded, times y^r
        terms = {0: 1}
        for _ in range(loops):
            nxt = {}
            for e, cf in terms.items():
                nxt[e + 1] = nxt.get(e + 1, 0) + cf
                nxt[e - 1] = nxt.get(e - 1, 0) + cf
            terms = nxt
        for e, cf in terms.items():
            total[e + r] = total.get(e + r, 0) + (
                -cf if r % 2 else cf)
    return {e: c for e, c in total.items() if c}


for comp, signs in CASES:
    h, chain, _, _ = _homology_ranks(comp, signs)
    assert _euler(h) == _euler(chain)
    assert _euler(h) == state_sum_euler(comp, signs)
assert euler_of(rec_t, "euler_terms") == {-2: 1, 0: 1, 2: 1, 6: -1}
assert euler_of(rec_h, "euler_terms") == {-2: 1, 0: 1, 2: 1, 4: 1}

# Wire record shape.
assert rec_t["profile"] == "wsqit-bigraded-signature/v1"
assert unpack(rec_t["crossing_count"], "Z") == 3
assert unpack(rec_t["component_count"], "Z") == 1
assert unpack(rec_t["writhe"], "Z") == 3


def rejected(fn):
    try:
        fn()
    except ValueError:
        return
    raise AssertionError("expected rejection")


# A crossing visited twice over and never under.
rejected(lambda: bigraded_signature((((0, "o"), (0, "o")),), (1,)))
# An unvisited crossing.
rejected(lambda: bigraded_signature(KINK, (1, 1)))
# Eleven one-crossing components exceed the crossing cap.
rejected(lambda: bigraded_signature(
    tuple(((k, "o"), (k, "u")) for k in range(11)),
    tuple(1 for _ in range(11))))

print("PASS verify_bigraded_signature")

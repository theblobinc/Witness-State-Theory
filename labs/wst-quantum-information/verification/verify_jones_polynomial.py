"""Targeted gates for wsqit.jones_polynomial.

Cases: the unknot and the two-component unlink, R1 kinks of both signs
(bracket -A^(+3) and -A^(-3), Jones 1 after writhe normalization), the
trefoil and its mirror (V = t + t^3 - t^4 and V = t^-1 + t^-3 - t^-4),
the Hopf link and its mirror (V = -t^(1/2) - t^(5/2) and its mirror),
the mirror law V_mirror(t) = V(t^-1) on both, exact cyclotomic
evaluations of the normalized bracket (trefoil: 1 at m = 3, 4, 12 and
-3 at m = 8; Hopf: 2 at m = 4, 2 zeta^2 at m = 8, -1 at m = 12), the
level evaluations (unknot 1 at levels 1-3; trefoil 1 at level 1 and
-1 at level 2), and rejection of malformed diagrams.
"""
from fractions import Fraction

from wsqit.jones_polynomial import (_bracket_terms, _jones_terms,
                                    _normalized_terms,
                                    cyclotomic_evaluation,
                                    jones_level_evaluation,
                                    jones_polynomial)
from wsqit.wst_scalar import unpack

UNKNOT = ((),)
UNLINK2 = ((), ())
KINK_P = (((0, "o"), (0, "u")),)
KINK_M = (((0, "o"), (0, "u")),)
TREFOIL = (((0, "o"), (1, "u"), (2, "o"), (0, "u"), (1, "o"), (2, "u")),)
HOPF = (((0, "o"), (1, "o")), ((0, "u"), (1, "u")))

# Unknot and unlink.
assert _bracket_terms(UNKNOT, ()) == {0: 1}
assert _jones_terms(UNKNOT, ()) == {Fraction(0): 1}
assert _bracket_terms(UNLINK2, ()) == {-2: -1, 2: -1}
assert _jones_terms(UNLINK2, ()) == {Fraction(1, 2): -1, Fraction(-1, 2): -1}

# R1 kinks: the bracket sees the kink, the Jones polynomial does not.
assert _bracket_terms(KINK_P, (1,)) == {3: -1}
assert _bracket_terms(KINK_M, (-1,)) == {-3: -1}
assert _jones_terms(KINK_P, (1,)) == {Fraction(0): 1}
assert _jones_terms(KINK_M, (-1,)) == {Fraction(0): 1}

# Trefoil and mirror.
assert _bracket_terms(TREFOIL, (1, 1, 1)) == {-7: 1, -3: -1, 5: -1}
assert _jones_terms(TREFOIL, (1, 1, 1)) == {
    Fraction(1): 1, Fraction(3): 1, Fraction(4): -1}
assert _bracket_terms(TREFOIL, (-1, -1, -1)) == {-5: -1, 3: -1, 7: 1}
assert _jones_terms(TREFOIL, (-1, -1, -1)) == {
    Fraction(-4): -1, Fraction(-3): 1, Fraction(-1): 1}

# Hopf link and mirror.
assert _bracket_terms(HOPF, (1, 1)) == {-4: -1, 4: -1}
assert _jones_terms(HOPF, (1, 1)) == {
    Fraction(1, 2): -1, Fraction(5, 2): -1}
assert _jones_terms(HOPF, (-1, -1)) == {
    Fraction(-5, 2): -1, Fraction(-1, 2): -1}

# Mirror law: negating every sign sends V(t) to V(t^-1).
for comp, signs in ((TREFOIL, (1, 1, 1)), (HOPF, (1, 1))):
    fwd = _jones_terms(comp, signs)
    rev = _jones_terms(comp, tuple(-s for s in signs))
    assert rev == {-e: c for e, c in fwd.items()}

# Wire record shape.
rec = jones_polynomial(TREFOIL, (1, 1, 1))
assert rec["profile"] == "wsqit-jones-polynomial/v1"
assert unpack(rec["crossing_count"], "Z") == 3
assert unpack(rec["component_count"], "Z") == 1
assert unpack(rec["writhe"], "Z") == 3
assert len(rec["bracket_terms"]) == 3 and len(rec["jones_terms"]) == 3


# Exact cyclotomic evaluations of the normalized bracket, asserted as
# plain rational coefficient lists in the power basis of Q(zeta_m);
# the wire records themselves are checked for profile and degree.
from wsqit.jones_polynomial import _eval_normalized_at_root

assert _eval_normalized_at_root(UNKNOT, (), 5, 1) == [Fraction(1)] + [Fraction(0)] * 3
assert _eval_normalized_at_root(TREFOIL, (1, 1, 1), 3, 1) == [Fraction(1), Fraction(0)]
assert _eval_normalized_at_root(TREFOIL, (1, 1, 1), 4, 1) == [Fraction(1), Fraction(0)]
assert _eval_normalized_at_root(TREFOIL, (1, 1, 1), 12, 1) == [Fraction(1)] + [Fraction(0)] * 3
assert _eval_normalized_at_root(TREFOIL, (1, 1, 1), 8, 1) == [Fraction(-3)] + [Fraction(0)] * 3
assert _eval_normalized_at_root(HOPF, (1, 1), 4, 1) == [Fraction(2), Fraction(0)]
assert _eval_normalized_at_root(HOPF, (1, 1), 8, 1) == [
    Fraction(0), Fraction(0), Fraction(2), Fraction(0)]
assert _eval_normalized_at_root(HOPF, (1, 1), 12, 1) == [Fraction(-1)] + [Fraction(0)] * 3
# Conjugation: evaluating the mirror at zeta is evaluating at zeta^-1.
assert (_eval_normalized_at_root(TREFOIL, (-1, -1, -1), 5, 1)
        == _eval_normalized_at_root(TREFOIL, (1, 1, 1), 5, -1))
# Wire degrees.
assert unpack(cyclotomic_evaluation(TREFOIL, (1, 1, 1), 5)["degree"], "Z") == 4
assert unpack(cyclotomic_evaluation(TREFOIL, (1, 1, 1), 8)["degree"], "Z") == 4

# Level evaluations: t = exp(2 pi i / (k + 2)), i.e. the normalized
# bracket at A = zeta_{4(k+2)}^-1 (orders 12 and 16 for k = 1 and 2).
assert _eval_normalized_at_root(UNKNOT, (), 12, -1) == [Fraction(1)] + [Fraction(0)] * 3
assert _eval_normalized_at_root(TREFOIL, (1, 1, 1), 12, -1) == [Fraction(1)] + [Fraction(0)] * 3
assert _eval_normalized_at_root(TREFOIL, (1, 1, 1), 16, -1) == [Fraction(-1)] + [Fraction(0)] * 7
rec = jones_level_evaluation(TREFOIL, (1, 1, 1), 1)
assert rec["profile"] == "wsqit-jones-level-evaluation/v1"
assert unpack(rec["q_order"], "Z") == 3
assert unpack(rec["a_order"], "Z") == 12
assert unpack(rec["degree"], "Z") == 4


def rejected(fn):
    try:
        fn()
    except ValueError:
        return
    raise AssertionError("expected rejection")


# A crossing visited twice over and never under.
rejected(lambda: jones_polynomial((((0, "o"), (0, "o")),), (1,)))
# An unvisited crossing.
rejected(lambda: jones_polynomial((((0, "o"), (0, "u")),), (1, 1)))
# A sign that is not +1 or -1.
rejected(lambda: jones_polynomial(KINK_P, (2,)))
# A passage to an undeclared crossing.
rejected(lambda: jones_polynomial((((1, "o"), (1, "u")),), (1,)))
# Passages declared with no crossings.
rejected(lambda: jones_polynomial((((0, "o"), (0, "u")),), ()))

print("PASS verify_jones_polynomial")

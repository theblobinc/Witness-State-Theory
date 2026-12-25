"""Spectrum self-energy sharpening (Tier T4.2, from T3.1): why the
one-loop self-energy of the first massive level is unattainable in the
book's current apparatus, stated more sharply than Section 11.3.4.

Section 11.3.5 and Proposition 11.3c.  Section 11.3.4 named the missing
datum: the level's one-loop self-energy, real and absorptive parts
together.  This suite checks the two exact reasons the book's present
data cannot substitute for that computation:

  (i) Finite-moment collapse (dispersion form).  In the registered
      finite dispersion model, an absorptive distribution is a set of
      positive weights w_i on nodes x_i; its scalar data are the
      moments m_k = sum_i w_i x_i^k, and its real (dispersive) part at
      an off-support point z is Re Sigma(z) = sum_i w_i / (z - x_i).
      The two positive distributions
        mu1 = (1/2, 0, 1/2, 0),  mu2 = (5/12, 1/4, 1/4, 1/12)
      on nodes (0, 1, 2, 3) have IDENTICAL moments of orders 0, 1, 2
      (1, 1, 2) yet Re Sigma(4) = 3/8 for mu1 and 19/48 for mu2,
      differing by exactly 1/48.  So no finite list of scalar moments
      of the kind the book computes (total weight / trace, bare
      moments) determines the dispersive part: the moment map on four
      nodes has rank 3 < 4, with an exact null direction.
  (ii) The same point at the level of the rate: the one-pole models
      M(d, e) share every bare-shell datum the book computes for the
      level (they are defined independently of it) while their rates
      I(d, e) differ by orders of magnitude -- so the apparatus's
      outputs do not determine even the sign regime of (d, e), let
      alone its value.  (Checked by the exact enclosures of
      Proposition 11.3b on two pairs.)

What a computation would have to add is therefore not "more moments"
but a new object: the self-energy as a FUNCTION (its absorptive
profile across the cut, or equivalently the loop integral that
produces it), in a common basis with the absorptive matrix (R4).

A `wst-self-energy-v1` record may assert the sharpening only with
status "sharpened-unattainable-in-current-apparatus",
finite_moments_determine_re_sigma False,
book_defines_sigma_as_function False,
book_computes_level_loop_integral False, spectrum_rate_computed
False, and missing_object "self-energy-function".
"""
from fractions import Fraction as F
import copy

import mpmath as mp

mp.mp.dps = 50

CHECKS = 0

def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond

NODES = [F(0), F(1), F(2), F(3)]
MU1 = [F(1, 2), F(0), F(1, 2), F(0)]
MU2 = [F(5, 12), F(1, 4), F(1, 4), F(1, 12)]

def moment(w, k):
    return sum(wi * x ** k for wi, x in zip(w, NODES))

def re_sigma(w, z):
    return sum(wi / (z - x) for wi, x in zip(w, NODES))

# ---- (i) finite-moment collapse -------------------------------------
for w in (MU1, MU2):
    ok(all(wi >= 0 for wi in w))
    ok(sum(w) == 1)
ok([moment(MU1, k) for k in range(3)] == [F(1), F(1), F(2)])
ok([moment(MU2, k) for k in range(3)] == [F(1), F(1), F(2)])
# the distributions are genuinely different, and first differ at m_3
ok(MU1 != MU2)
ok(moment(MU1, 3) != moment(MU2, 3))
ok(moment(MU1, 3) == F(4) and moment(MU2, 3) == F(9, 2))
# dispersive parts differ exactly at several off-support points
ok(re_sigma(MU1, F(4)) == F(3, 8))
ok(re_sigma(MU2, F(4)) == F(19, 48))
ok(re_sigma(MU2, F(4)) - re_sigma(MU1, F(4)) == F(1, 48))
for z in (F(4), F(5), F(7), F(10), F(-1), F(-3)):
    ok(re_sigma(MU1, z) != re_sigma(MU2, z))
# exact null direction of the moment map (orders 0..2) on the 4 nodes:
# v with sum v_i x_i^k = 0 for k=0,1,2 but sum v_i/(4-x_i) != 0
V = [MU2[i] - MU1[i] for i in range(4)]
ok(V == [F(-1, 12), F(1, 4), F(-1, 4), F(1, 12)])
for k in range(3):
    ok(sum(v * x ** k for v, x in zip(V, NODES)) == 0)
ok(sum(v / (F(4) - x) for v, x in zip(V, NODES)) == F(1, 48))
# Vandermonde rank: the 3x4 moment matrix has rank exactly 3 < 4
import sympy as sp
M = sp.Matrix([[x ** k for x in (0, 1, 2, 3)] for k in range(3)])
ok(M.rank() == 3)
# positivity is not the escape: both distributions are positive, and
# the segment between them stays positive and moment-matched
for t in (F(0), F(1, 4), F(1, 2), F(3, 4), F(1)):
    w = [(1 - t) * a + t * b for a, b in zip(MU1, MU2)]
    ok(all(wi >= 0 for wi in w))
    ok([moment(w, k) for k in range(3)] == [F(1), F(1), F(2)])
    ok(re_sigma(w, F(4)) == F(3, 8) + t * F(1, 48))

# ---- (ii) one-pole pairs: same bare data, very different rates ------
PI_LO, PI_HI = F(333, 106), F(355, 113)

def rate_enclosure(d, e, delta):
    lo = d ** 3 * (1 - 2 * d) / (48 * e)
    hi = PI_HI * (d + delta) ** 3 / (6 * e) + 1 / delta ** 2
    return lo, hi

def rate_value(d, e):
    f = mp.quad(lambda y: y ** 3 * mp.e ** (-y) / ((y - d) ** 2 + e ** 2), [0, mp.inf])
    return f / 6

for (d, e) in ((F(1, 10), F(1, 1000000)), (F(1, 4), F(1, 10000))):
    lo, hi = rate_enclosure(d, e, d / 2)
    val = rate_value(mp.mpf(d.numerator) / d.denominator,
                     mp.mpf(e.numerator) / e.denominator)
    ok(mp.mpf(lo.numerator) / lo.denominator < val <
       mp.mpf(hi.numerator) / hi.denominator)
    ok(lo > F(1, 6))  # both pairs provably exceed the bare moment 1/6
# and a nonpositive-shift model does not: I(-1/10, e) <= 1/6 numerically
val_neg = rate_value(mp.mpf("-0.1"), mp.mpf("0.000001"))
ok(val_neg < mp.mpf(1) / 6)

# ---- records ---------------------------------------------------------
def check_self_energy_record(rec):
    if set(rec) != {"format", "status", "finite_moments_determine_re_sigma",
                    "book_defines_sigma_as_function",
                    "book_computes_level_loop_integral",
                    "spectrum_rate_computed", "missing_object"}:
        return False
    if rec["format"] != "wst-self-energy-v1":
        return False
    # Established facts: each is False, by Proposition 11.3c and the
    # Section 11.3.4 inventory of what the book computes for the level.
    for key in ("finite_moments_determine_re_sigma",
                "book_defines_sigma_as_function",
                "book_computes_level_loop_integral",
                "spectrum_rate_computed"):
        if rec[key] is not False:
            return False
    if rec["missing_object"] != "self-energy-function":
        return False
    return rec["status"] == "sharpened-unattainable-in-current-apparatus"

def honest_records():
    base = {"format": "wst-self-energy-v1",
            "status": "sharpened-unattainable-in-current-apparatus",
            "finite_moments_determine_re_sigma": False,
            "book_defines_sigma_as_function": False,
            "book_computes_level_loop_integral": False,
            "spectrum_rate_computed": False,
            "missing_object": "self-energy-function"}
    return [copy.deepcopy(base) for _ in range(4)]

for rec in honest_records():
    ok(check_self_energy_record(rec))

base = honest_records()[0]
forged = []
r = copy.deepcopy(base); r["status"] = "computed"; forged.append(r)
r = copy.deepcopy(base); r["finite_moments_determine_re_sigma"] = True; forged.append(r)
r = copy.deepcopy(base); r["book_defines_sigma_as_function"] = True; forged.append(r)
r = copy.deepcopy(base); r["book_computes_level_loop_integral"] = True; forged.append(r)
r = copy.deepcopy(base); r["spectrum_rate_computed"] = True; forged.append(r)
r = copy.deepcopy(base); r["missing_object"] = "one-more-moment"; forged.append(r)
r = copy.deepcopy(base); r["format"] = "wst-self-energy-v2"; forged.append(r)
r = copy.deepcopy(base); r["extra"] = 1; forged.append(r)
r = copy.deepcopy(base); del r["status"]; forged.append(r)
for rec in forged:
    ok(not check_self_energy_record(rec))

print(f"verify_self_energy_sharpen: {CHECKS} checks passed")

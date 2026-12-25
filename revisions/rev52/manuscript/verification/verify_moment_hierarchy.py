"""Full moment hierarchy for the self-energy (Tier T5.2, from T4.2):
extend Proposition 11.3c's finite-moment theorem to the whole
hierarchy the book could in principle produce, and prove the
hierarchy is sharp.

Section 11.3.6, Proposition 11.3d.  In the registered finite
dispersion model of Section 11.3.5 (positive weights w_i on nodes
x_i, moments m_k = sum_i w_i x_i^k, Re Sigma(z) = sum_i w_i/(z-x_i)):

  (i) For every N >= 2, on the nodes (0, 1, ..., N-1) the signed
      vector v_i = (-1)^i C(N-1, i) is an exact null direction of
      the moment map through order N-2: sum_i v_i x_i^k = 0 for
      k = 0..N-2, while the first nonvanishing moment is
      sum_i v_i x_i^{N-1} = (-1)^{N-1} (N-1)! and the dispersive
      difference at z = N is exactly (-1)^{N-1}/N != 0.
  (ii) Positivity is no escape at any level: with the
      dimension-dependent base weight B_N = 1 + max_i C(N-1, i),
      mu = (B_N, ..., B_N) and mu' = mu + v are both positive
      (mu'_i >= 1, since |v_i| = C(N-1, i) <= B_N - 1),
      share ALL moments of orders 0..N-2, and have Re Sigma(N)
      differing by exactly (-1)^{N-1}/N.  Hence for every finite
      K, taking N = K+2 gives two positive distributions sharing
      moments 0..K whose dispersive parts differ: NO finite list
      of moments, of any length, determines Re Sigma uniformly --
      the list would have to grow with the support size, and the
      book neither bounds the level's absorptive support nor
      computes its moment list to any order beyond the scalars of
      Section 11.3.5.
  (iii) Sharpness: on a FIXED support of N known nodes, the full
      list of N moments (orders 0..N-1) DOES determine the weights
      uniquely -- the Vandermonde matrix is invertible, its
      determinant being prod_{i<j} (x_j - x_i) != 0, and solving
      recovers the weights exactly.  So the obstruction is exactly
      located: determination requires (a) a known finite support
      and (b) its complete moment list; the book has neither for
      the first massive level.  The missing object remains the
      self-energy as a function (Section 11.3.5).

REGRESSION (Rev 36, peer-review item F2): the earlier fixed
baseline B = 100 is FALSE at N = 10 (v_5 = -C(9, 5) = -126 gives
mu'_5 = -26 < 0); the suite checks that failure explicitly and
verifies the dimension-dependent baseline B_N instead, for
N = 2..12 (B_N as prescribed: 1 + max_i C(N-1, i), so every
mu'_i >= 1).

No self-energy is computed and no spectrum rate is claimed.

A `wst-moment-hierarchy-v1` record may assert this outcome only
with status "hierarchy-extended-sharp", finite_moment_list_
determines_re_sigma False, full_list_on_known_finite_support_
determines True, book_bounds_level_support False,
book_computes_complete_moment_list False, spectrum_rate_computed
False, and missing_object "self-energy-function".
"""
from fractions import Fraction as F
from math import comb, factorial
import copy

import sympy as sp

CHECKS = 0

def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond

def moment(w, nodes, k):
    return sum(wi * x ** k for wi, x in zip(w, nodes))

def re_sigma(w, nodes, z):
    return sum(wi / (z - x) for wi, x in zip(w, nodes))

def base_for(N):
    return F(1 + max(comb(N - 1, i) for i in range(N)))

# ---- (i)+(ii) the binomial null direction, N = 2..12 ----------------
for N in range(2, 13):
    nodes = [F(i) for i in range(N)]
    v = [F((-1) ** i * comb(N - 1, i)) for i in range(N)]
    # null through order N-2
    for k in range(N - 1):
        ok(sum(vi * x ** k for vi, x in zip(v, nodes)) == 0)
    # first nonvanishing moment, exact closed form
    ok(sum(vi * x ** (N - 1) for vi, x in zip(v, nodes))
       == F((-1) ** (N - 1) * factorial(N - 1)))
    # dispersive difference at z = N, exact closed form
    ok(sum(vi / (F(N) - x) for vi, x in zip(v, nodes))
       == F((-1) ** (N - 1), N))
    # positivity-preserving pair sharing moments 0..N-2
    BASE = base_for(N)
    mu = [BASE] * N
    mu2 = [b + vi for b, vi in zip(mu, v)]
    ok(all(wi >= 1 for wi in mu2))
    ok(mu != mu2)
    for k in range(N - 1):
        ok(moment(mu, nodes, k) == moment(mu2, nodes, k))
    ok(moment(mu, nodes, N - 1) != moment(mu2, nodes, N - 1))
    ok(re_sigma(mu2, nodes, F(N)) - re_sigma(mu, nodes, F(N))
       == F((-1) ** (N - 1), N))
    # the segment between them stays positive and moment-matched
    for t in (F(1, 4), F(1, 2), F(3, 4)):
        w = [(1 - t) * a + t * b for a, b in zip(mu, mu2)]
        ok(all(wi > 0 for wi in w))
        for k in range(N - 1):
            ok(moment(w, nodes, k) == moment(mu, nodes, k))

# ---- (ii) restated per finite K: N = K+2 ----------------------------
for K in range(0, 11):
    N = K + 2
    nodes = [F(i) for i in range(N)]
    v = [F((-1) ** i * comb(N - 1, i)) for i in range(N)]
    mu = [base_for(N)] * N
    mu2 = [b + vi for b, vi in zip(mu, v)]
    ok(all(wi > 0 for wi in mu2))
    for k in range(K + 1):
        ok(moment(mu, nodes, k) == moment(mu2, nodes, k))
    ok(re_sigma(mu, nodes, F(N)) != re_sigma(mu2, nodes, F(N)))

# ---- F2 regression: the old fixed baseline 100 fails at N = 10 -----
N = 10
v10 = [F((-1) ** i * comb(9, i)) for i in range(10)]
ok(v10[5] == F(-126))
ok(F(100) + v10[5] == F(-26) < 0)
ok(base_for(10) == F(127))
ok(all(F(127) + vi >= 1 for vi in v10))

# ---- (iii) sharpness: N moments on N known nodes determine ---------
for N in range(2, 7):
    nodes = list(range(N))
    M = sp.Matrix([[x ** k for x in nodes] for k in range(N)])
    det_expected = 1
    for i in range(N):
        for j in range(i + 1, N):
            det_expected *= (nodes[j] - nodes[i])
    ok(M.det() == det_expected != 0)
    ok(M.rank() == N)
    # exact recovery of two test weight vectors from their moments
    for wtest in ([F(3, 2), F(1)] + [F(i + 1, i + 2) for i in range(N - 2)],
                  [F(7)] + [F(1, 3)] * (N - 1)):
        moms = sp.Matrix([sum(sp.Rational(wi.numerator, wi.denominator)
                              * x ** k for wi, x in zip(wtest, nodes))
                          for k in range(N)])
        sol = M.LUsolve(moms)
        ok([sp.Rational(w.numerator, w.denominator) for w in wtest]
           == list(sol))

# Proposition 11.3c is the N = 4, orders 0..2 instance of the pattern:
# its null direction is proportional to (1, -3, 3, -1) up to scale.
v4 = [F((-1) ** i * comb(3, i)) for i in range(4)]
ok(v4 == [F(1), F(-3), F(3), F(-1)])
prop_c_null = [F(-1, 12), F(1, 4), F(-1, 4), F(1, 12)]
ok([x * F(-12) for x in prop_c_null] == v4)

# ---- records ---------------------------------------------------------
def check_hierarchy_record(rec):
    if set(rec) != {"format", "status",
                    "finite_moment_list_determines_re_sigma",
                    "full_list_on_known_finite_support_determines",
                    "book_bounds_level_support",
                    "book_computes_complete_moment_list",
                    "spectrum_rate_computed", "missing_object"}:
        return False
    if rec["format"] != "wst-moment-hierarchy-v1":
        return False
    if rec["finite_moment_list_determines_re_sigma"] is not False:
        return False
    if rec["full_list_on_known_finite_support_determines"] is not True:
        return False
    # Inventory facts about the book, as in Section 11.3.5.
    for key in ("book_bounds_level_support",
                "book_computes_complete_moment_list",
                "spectrum_rate_computed"):
        if rec[key] is not False:
            return False
    if rec["missing_object"] != "self-energy-function":
        return False
    return rec["status"] == "hierarchy-extended-sharp"

def honest_records():
    base = {"format": "wst-moment-hierarchy-v1",
            "status": "hierarchy-extended-sharp",
            "finite_moment_list_determines_re_sigma": False,
            "full_list_on_known_finite_support_determines": True,
            "book_bounds_level_support": False,
            "book_computes_complete_moment_list": False,
            "spectrum_rate_computed": False,
            "missing_object": "self-energy-function"}
    return [copy.deepcopy(base) for _ in range(4)]

for rec in honest_records():
    ok(check_hierarchy_record(rec))

base = honest_records()[0]
forged = []
r = copy.deepcopy(base); r["status"] = "computed"; forged.append(r)
r = copy.deepcopy(base); r["finite_moment_list_determines_re_sigma"] = True; forged.append(r)
r = copy.deepcopy(base); r["full_list_on_known_finite_support_determines"] = False; forged.append(r)
r = copy.deepcopy(base); r["book_bounds_level_support"] = True; forged.append(r)
r = copy.deepcopy(base); r["book_computes_complete_moment_list"] = True; forged.append(r)
r = copy.deepcopy(base); r["spectrum_rate_computed"] = True; forged.append(r)
r = copy.deepcopy(base); r["missing_object"] = "one-more-moment"; forged.append(r)
r = copy.deepcopy(base); r["format"] = "wst-moment-hierarchy-v2"; forged.append(r)
r = copy.deepcopy(base); r["extra"] = 1; forged.append(r)
r = copy.deepcopy(base); del r["status"]; forged.append(r)
for rec in forged:
    ok(not check_hierarchy_record(rec))

print(f"verify_moment_hierarchy: {CHECKS} checks passed")

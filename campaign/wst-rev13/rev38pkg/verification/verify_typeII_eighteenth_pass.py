"""Closed Type II steps M1-M6, eighteenth pass (Tier T20.4, from T19.4).

Section 11.5.21 and Proposition 11.5r.  Section 11.5.20 extended M1's
projector substep to the 18x18 grid and M3's cell substep to sixteen
dimensions, extended M4's projected convergence to a fifteenth ratio
(q = 1/16), and separated M2 (fourteen-cut insufficiency), M5
(fourteen-mode zero-mode regulator profile) and M6 (truncation fixing
at a fourteenth ratio, q = 1/15).  This suite works those forms an
eighteenth time:

  (i) M1 projector substep EXTENDED to the 19x19 grid: P and
      G = (1+S)/2, S = diag((-1)^i), idempotent and commuting,
      P L0 = P L0bar, joint trace exactly 10 (states (0,0), (2,2),
      ..., (18,18)); the trivial sign (-1)^(i+j) has joint trace 19
      and the flipped sign joint trace 9 (states (1,1), ..., (17,17))
      -- at odd size the flipped trace is strictly smaller again,
      completing the parity pattern at fifteen sizes (5,...,19).
  (ii) M2 separated COMPLETELY for its registered graph pair: the two
      5-edge graphs G_a = {(1,2),(1,3),(1,4),(1,5),(2,3)} and
      G_b = {(1,2),(1,3),(1,4),(1,5),(2,4)} have cut sums at a side S
      that agree iff vertices 3 and 4 lie on the same side of S
      (the only differing edge pair is (2,3) vs (2,4): both cross, or
      neither, exactly in that case).  Exactly 32 of the 64 sides
      agree; the fourteen agreeing sides of Section 11.5.20 are among
      them, and across {0,3} (3 and 4 separated) the sums are 2 and 1.
      So no further cut can extend the agreement list for this pair:
      M2's remaining content is the continuum cut data, not more cuts
      of this model.
  (iii) M3 cell substep EXTENDED to seventeen dimensions: the exact
      integral of x1^2 ... x17^2 over the unit 17-cube is
      1/129140163, reproduced as a sum of exact cell integrals for
      every N^17 subdivision with N = 1..3 (grouped by cell type at
      N = 3; grouping checked against the direct product sum at N = 2).
  (iv) M4 projected convergence EXTENDED to a sixteenth ratio:
      at q = 1/17 the unprojected sewing series sums to 17/16 while
      the level-matched series sums to (17/2) ln(9/8), so the
      separation is 17/16 - (17/2) ln(9/8) with
      1/17 < 17/16 - (17/2) ln(9/8) < 1/16 -- a sixteenth distinct gap.
  (v) M5 separated further, by the fifteen-mode zero-mode regulator
      profile: for L = diag(0 x15, 1, 2) the regulated propagators
      with regulator profiles (m x15) and (m, 2m, ..., 15m) both
      satisfy D_m L_m = I, share the nonzero block (1, 1/2) and
      tr P_zero = 15, yet their zero-mode entries are
      (1/m, ..., 1/m) and (1/m, 1/(2m), ..., 1/(15m)).
  (vi) M6 separated further, by truncation at a fifteenth ratio:
      matching the unprojected to the projected partial sums at
      q = 1/16 gives lambda_S = 1, 816/769, 1048320/984323,
      1879019520/1763906831 at S = 0, 1, 2, 3 -- all distinct,
      strictly increasing, every one strictly below the limit value
      2/(15 ln(17/15)), and none equal to any earlier ratio's
      truncation fixing beyond the shared S = 0 value 1.

A `wst-closed-typeII18-v1` record may assert this eighteenth pass only
with status "eighteenth-pass-substeps-closed", the step registry
{m1: "projector-substep-extended-19x19", m2:
"separated-agreement-family-characterised", m3:
"cell-substep-closed-17d", m4: "projected-convergence-sixteenth-ratio",
m5: "separated-zero-mode-regulator-profile-fifteen-modes", m6:
"separated-truncation-fixing-fifteenth-ratio"}, and
full_step_closed False and closed_typeII_derivation False.
"""

from fractions import Fraction as F
import copy
import itertools
import math

import sympy as sp
import mpmath as mp

CHECKS = 0

def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond

Z = F(0)
mp.mp.dps = 50

# ---- (i) M1: projector substep on the 19x19 grid --------------------
n = 19
N = n * n
def idx(i, j): return i * n + j
P = sp.zeros(N); G = sp.zeros(N); L0 = sp.zeros(N); L0b = sp.zeros(N)
Gt = sp.zeros(N); Gf = sp.zeros(N)
for i in range(n):
    for j in range(n):
        k = idx(i, j)
        P[k, k] = 1 if i == j else 0
        s = 1 if i % 2 == 0 else -1
        G[k, k] = sp.Rational(1 + s, 2)
        st = 1 if (i + j) % 2 == 0 else -1
        Gt[k, k] = sp.Rational(1 + st, 2)
        sf = 1 if i % 2 == 1 else -1
        Gf[k, k] = sp.Rational(1 + sf, 2)
        L0[k, k] = i
        L0b[k, k] = j
ok(P * P == P)
ok(G * G == G)
ok(P * G == G * P)
ok(P * L0 == P * L0b)
ok(sp.trace(P * G) == 10)         # (0,0), (2,2), ..., (18,18)
ok(sp.trace(P * Gt) == 19)        # trivial sign: invisible on diagonal
ok(sp.trace(P * Gf) == 9)         # flipped sign: (1,1),...,(17,17)
surv = {(i, j) for i in range(n) for j in range(n)
        if (P * G)[idx(i, j), idx(i, j)] == 1}
ok(surv == {(i, i) for i in range(0, 19, 2)})
survf = {(i, j) for i in range(n) for j in range(n)
         if (P * Gf)[idx(i, j), idx(i, j)] == 1}
ok(survf == {(i, i) for i in range(1, 19, 2)})
ok(sp.trace(P * Gf) < sp.trace(P * G))    # odd size: flipped smaller

# ---- (ii) M2: agreement family characterised exactly -----------------
def cut_sum(edges, side):
    return sum(1 for (a, b) in edges if (a in side) != (b in side))
ga = [(1, 2), (1, 3), (1, 4), (1, 5), (2, 3)]
gb = [(1, 2), (1, 3), (1, 4), (1, 5), (2, 4)]
ok(len(ga) == len(gb) == 5)
ok(len(set(ga) & set(gb)) == 4)
agree_count = 0
for r in range(7):
    for comb in itertools.combinations(range(6), r):
        side = set(comb)
        same = cut_sum(ga, side) == cut_sum(gb, side)
        ok(same == ((3 in side) == (4 in side)))
        if same:
            agree_count += 1
ok(agree_count == 32)             # exactly half of the 64 sides agree
for side, val in (({0, 1}, 4), ({0, 2}, 2), ({0, 5}, 1),
                  ({0, 1, 2}, 4), ({0, 1, 5}, 3), ({0, 2, 5}, 3),
                  ({0, 3, 4}, 3), ({0, 1, 2, 5}, 3), ({0, 1, 3, 4}, 3),
                  ({0, 2, 3, 4}, 3), ({0, 3, 4, 5}, 4),
                  ({0, 1, 2, 3, 4}, 1), ({0, 1, 3, 4, 5}, 2),
                  ({0, 2, 3, 4, 5}, 4)):
    ok(cut_sum(ga, side) == val)
    ok(cut_sum(gb, side) == val)  # the fourteen of Section 11.5.20
ok(cut_sum(ga, {0, 3}) == 2)
ok(cut_sum(gb, {0, 3}) == 1)      # 3 and 4 separated: disagreement

# ---- (iii) M3: cell substep in seventeen dimensions ------------------
def cells_of(Nn):
    return [(F(a + 1, Nn) ** 3 - F(a, Nn) ** 3) / 3 for a in range(Nn)]

def direct_sum(Nn):
    total = Z
    for combo in itertools.product(cells_of(Nn), repeat=17):
        prod = Z + 1
        for c in combo:
            prod *= c
        total += prod
    return total

def grouped_sum(Nn):
    cells = cells_of(Nn)
    total = Z
    for counts in itertools.product(range(18), repeat=Nn):
        if sum(counts) != 17:
            continue
        mult = F(math.factorial(17))
        term = Z + 1
        for c, k in zip(cells, counts):
            mult /= math.factorial(k)
            term *= c ** k
        total += mult * term
    return total

ok(direct_sum(1) == F(1, 129140163))
ok(direct_sum(2) == F(1, 129140163))
ok(grouped_sum(2) == direct_sum(2))
ok(grouped_sum(3) == F(1, 129140163))
ok(grouped_sum(1) == F(1, 129140163))

# ---- (iv) M4: projected convergence at the sixteenth ratio q = 1/17 --
q = F(1, 17)
for S in range(0, 12):
    partial = sum(q ** s for s in range(S + 1))
    ok(partial == (1 - q ** (S + 1)) / (1 - q))
ok(1 / (1 - q) == F(17, 16))
LN = mp.log(mp.mpf(9) / 8)
proj_val = mp.nsum(lambda k: mp.mpf(1) / 289 ** k / (2 * k + 1),
                   [0, mp.inf])
ok(abs(proj_val - mp.mpf(17) / 2 * LN) < mp.mpf(10) ** -40)
LN_LO = F(117783035656383, 10 ** 15)
LN_HI = F(117783035656384, 10 ** 15)
ok(mp.mpf(LN_LO.numerator) / LN_LO.denominator < LN
   < mp.mpf(LN_HI.numerator) / LN_HI.denominator)
ok(F(17, 16) - F(17, 2) * LN_HI > F(1, 17))   # separation > 1/17
ok(F(17, 16) - F(17, 2) * LN_LO < F(1, 16))   # and < 1/16: sixteenth gap
prev = Z
for K in range(0, 8):
    pk = sum(q ** (2 * k) / F(2 * k + 1) for k in range(K + 1))
    ok(pk > prev)
    ok(mp.mpf(pk.numerator) / pk.denominator < proj_val)
    prev = pk

# ---- (v) M5: fifteen-mode zero-mode regulator profile ----------------
L = sp.diag(*([0] * 15), 1, 2)
D = sp.diag(*([0] * 15), 1, sp.Rational(1, 2))
Pz = sp.diag(*([1] * 15), 0, 0)
ok(D * L == sp.eye(17) - Pz)
ok(sp.trace(Pz) == 15)
for m in (sp.Rational(1), sp.Rational(1, 2), sp.Rational(1, 10)):
    Deq = sp.diag(*([1 / m] * 15), 1, sp.Rational(1, 2))
    Leq = sp.diag(*([m] * 15), 1, 2)
    ok(Deq * Leq == sp.eye(17))
    Dpf = sp.diag(*([1 / (r * m) for r in range(1, 16)]),
                  1, sp.Rational(1, 2))
    Lpf = sp.diag(*([r * m for r in range(1, 16)]), 1, 2)
    ok(Dpf * Lpf == sp.eye(17))
    ok(Deq[15:, 15:] == Dpf[15:, 15:])      # same nonzero block
    ok(Deq[0, 0] == Dpf[0, 0])              # first zero entry agrees
    for r in range(1, 15):
        ok(Deq[r, r] != Dpf[r, r])          # entries 2..15 differ
        ok(Dpf[r, r] * (r + 1) == Deq[r, r])

# ---- (vi) M6: truncation-dependent fixing at the fifteenth ratio -----
lam = []
for S in range(4):
    U = sum(F(1, 16) ** s for s in range(S + 1))
    Pk = sum(F(1, 16) ** (2 * k) / F(2 * k + 1) for k in range(S + 1))
    lam.append(U / Pk)
ok(lam == [F(1), F(816, 769), F(1048320, 984323),
           F(1879019520, 1763906831)])
ok(len(set(lam)) == 4)
ok(all(lam[k] < lam[k + 1] for k in range(3)))
limit_lam = 2 / (15 * mp.log(mp.mpf(17) / 15))
ok(all(mp.mpf(x.numerator) / x.denominator < limit_lam for x in lam))
earlier = (F(18, 13), F(420, 263), F(12600, 7379),
           F(9, 7), F(585, 421), F(4725, 3316),
           F(60, 49), F(5040, 3923), F(571200, 439391),
           F(45, 38), F(11625, 9503), F(102375, 83152),
           F(126, 109), F(7740, 6541), F(1958040, 1648337),
           F(42, 37), F(41895, 36263), F(900375, 777389),
           F(216, 193), F(70080, 61763), F(31449600, 27669839),
           F(135, 122), F(36855, 32941), F(5230575, 4669388),
           F(330, 301), F(166500, 150503), F(2121000, 1915493),
           F(99, 91), F(241395, 220223), F(25575165, 23316112),
           F(468, 433), F(113040, 103921), F(114004800, 104752373),
           F(273, 254), F(463905, 429263), F(137257575, 126954536),
           F(630, 589), F(620340, 577223), F(851394600, 791949971),
           F(180, 169), F(271125, 253501), F(5339250, 4990801))
ok(all(x not in earlier for x in lam[1:]))

# ---- records ---------------------------------------------------------
REGISTRY = {"m1": "projector-substep-extended-19x19",
            "m2": "separated-agreement-family-characterised",
            "m3": "cell-substep-closed-17d",
            "m4": "projected-convergence-sixteenth-ratio",
            "m5": "separated-zero-mode-regulator-profile-fifteen-modes",
            "m6": "separated-truncation-fixing-fifteenth-ratio"}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "full_step_closed",
                    "closed_typeII_derivation"}:
        return False
    if rec["format"] != "wst-closed-typeII18-v1":
        return False
    if rec["steps"] != REGISTRY:
        return False
    if rec["full_step_closed"] is not False:
        return False
    if rec["closed_typeII_derivation"] is not False:
        return False
    return rec["status"] == "eighteenth-pass-substeps-closed"

def honest_records():
    base = {"format": "wst-closed-typeII18-v1",
            "status": "eighteenth-pass-substeps-closed",
            "steps": copy.deepcopy(REGISTRY),
            "full_step_closed": False,
            "closed_typeII_derivation": False}
    return [copy.deepcopy(base) for _ in range(4)]

for rec in honest_records():
    ok(check_record(rec))

base = honest_records()[0]
forged = []
r = copy.deepcopy(base); r["status"] = "closed"; forged.append(r)
r = copy.deepcopy(base); r["full_step_closed"] = True; forged.append(r)
r = copy.deepcopy(base); r["closed_typeII_derivation"] = True; forged.append(r)
r = copy.deepcopy(base); r["steps"]["m2"] = "closed"; forged.append(r)
r = copy.deepcopy(base); r["steps"]["m5"] = "closed"; forged.append(r)
r = copy.deepcopy(base); r["steps"]["m6"] = "closed"; forged.append(r)
r = copy.deepcopy(base); r["steps"]["m4"] = "closed"; forged.append(r)
r = copy.deepcopy(base); r["steps"]["m1"] = "projector-substep-closed"; forged.append(r)
r = copy.deepcopy(base); del r["steps"]["m3"]; forged.append(r)
r = copy.deepcopy(base); r["format"] = "wst-closed-typeII17-v2"; forged.append(r)
r = copy.deepcopy(base); r["extra"] = 1; forged.append(r)
for rec in forged:
    ok(not check_record(rec))

print(f"verify_typeII_eighteenth_pass: {CHECKS} checks passed")

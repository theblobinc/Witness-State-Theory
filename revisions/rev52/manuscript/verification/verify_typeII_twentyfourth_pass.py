"""Closed Type II steps M1-M6, twenty-fourth pass (Tier T26.4, from T25.4).

Section 11.5.4 (Proposition 11.5a, consolidated) at Rev 37 strength
extended M1's projector substep to the 24x24 grid and M3's cell
substep to twenty-two dimensions, extended M4's projected convergence
to a twenty-first ratio (q = 1/22), characterised M2's agreement
family for a sixth registered graph pair, and separated M5
(twenty-mode zero-mode regulator profile) and M6 (truncation
fixing at a twentieth ratio, q = 1/21).  This suite works those
forms a twenty-fourth time, in the consolidated section's terms:

  (i) M1 projector substep EXTENDED to the 25x25 grid: P and
      G = (1+S)/2, S = diag((-1)^i), idempotent and commuting,
      P L0 = P L0bar, joint trace exactly 13 (states (0,0), (2,2),
      ..., (24,24)); the trivial sign (-1)^(i+j) has joint trace 25
      and the flipped sign joint trace 12 (states (1,1), ..., (23,23))
      -- at odd size the flipped trace is the SMALLER again,
      completing the parity pattern at twenty-one sizes (5,...,25).
  (ii) M2 separated for a SEVENTH registered graph pair: the two
      5-edge graphs on {0,...,8}, G_a = {(0,8),(1,8),(2,8),(3,8),
      (0,1)} and G_b = {(0,8),(1,8),(2,8),(3,8),(0,5)}, have cut
      sums at a side S that agree iff vertices 1 and 5 lie on the
      same side of S (the only differing edge pair is (0,1) vs
      (0,5): both cross, or neither, exactly in that case).
      Exactly 256 of the 512 sides agree; across {0,1} (1 and 5
      separated) the sums are 2 and 3.
  (iii) M3 cell substep EXTENDED to twenty-three dimensions: the
      exact integral of x1^2 ... x23^2 over the unit 23-cube is
      1/94143178827, reproduced as a sum of exact cell integrals
      for every N^23 subdivision with N = 1..3 (grouped by cell
      type; the grouping is checked against the direct product
      sum at dimension 6, N = 2..3, and against the factorised
      product (sum of cells)^23 at N = 2..3 -- direct product
      enumeration at 23 dimensions and N = 2 would range over
      2^23 cell tuples, so the enumeration is grouped, as
      recorded here).
  (iv) M4 projected convergence EXTENDED to a twenty-second ratio:
      at q = 1/23 the unprojected sewing series sums to 23/22 while
      the level-matched series sums to (23/2) ln(12/11), so the
      separation is 23/22 - (23/2) ln(12/11) with
      1/23 < 23/22 - (23/2) ln(12/11) < 1/22 -- a twenty-second gap.
  (v) M5 separated further, by the twenty-one-mode zero-mode
      regulator profile: for L = diag(0 x21, 1, 2) the regulated
      propagators with regulator profiles (m x21) and
      (m, 2m, ..., 21m) both satisfy D_m L_m = I, share the nonzero
      block (1, 1/2) and tr P_zero = 21, yet their zero-mode
      entries are (1/m, ..., 1/m) and (1/m, 1/(2m), ..., 1/(21m)).
  (vi) M6 separated further, by truncation at a twenty-first ratio:
      matching the unprojected to the projected partial sums at
      q = 1/22 gives lambda_S = 1, 1518/1453, 3680820/3516263,
      12471736200/11913099059 at S = 0, 1, 2, 3 -- all distinct,
      strictly increasing, every one strictly below the limit value
      2/(21 ln(23/21)), and none equal to any earlier ratio's
      truncation fixing beyond the shared S = 0 value 1.

A `wst-closed-typeII24-v1` record may assert this twenty-fourth
pass only with status "twenty-fourth-pass-substeps-closed", the
step registry {m1: "projector-substep-extended-25x25", m2:
"separated-seventh-pair-agreement-family", m3:
"cell-substep-closed-23d", m4: "projected-convergence-twenty-second-ratio",
m5: "separated-zero-mode-regulator-profile-twenty-one-modes", m6:
"separated-truncation-fixing-twenty-first-ratio"}, and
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

# ---- (i) M1: projector substep on the 25x25 grid --------------------
n = 25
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
ok(sp.trace(P * G) == 13)         # (0,0), (2,2), ..., (24,24)
ok(sp.trace(P * Gt) == 25)        # trivial sign: invisible on diagonal
ok(sp.trace(P * Gf) == 12)        # flipped sign: (1,1),...,(23,23)
surv = {(i, j) for i in range(n) for j in range(n)
        if (P * G)[idx(i, j), idx(i, j)] == 1}
ok(surv == {(i, i) for i in range(0, 25, 2)})
survf = {(i, j) for i in range(n) for j in range(n)
         if (P * Gf)[idx(i, j), idx(i, j)] == 1}
ok(survf == {(i, i) for i in range(1, 25, 2)})
ok(sp.trace(P * Gf) < sp.trace(P * G))        # odd size: flipped smaller

# ---- (ii) M2: seventh graph pair's agreement family --------------------
def cut_sum(edges, side):
    return sum(1 for (a, b) in edges if (a in side) != (b in side))
ga = [(0, 8), (1, 8), (2, 8), (3, 8), (0, 1)]
gc = [(0, 8), (1, 8), (2, 8), (3, 8), (0, 5)]
ok(len(ga) == len(gc) == 5)
ok(len(set(ga) & set(gc)) == 4)
agree_count = 0
for r in range(10):
    for comb in itertools.combinations(range(9), r):
        side = set(comb)
        same = cut_sum(ga, side) == cut_sum(gc, side)
        ok(same == ((1 in side) == (5 in side)))
        if same:
            agree_count += 1
ok(agree_count == 256)            # exactly half of the 512 sides agree
ok(cut_sum(ga, {0, 1, 5}) == cut_sum(gc, {0, 1, 5}))  # 1,5 same side
ok(cut_sum(ga, {0, 1}) == 2)
ok(cut_sum(gc, {0, 1}) == 3)      # 1 and 5 separated: disagreement

# ---- (iii) M3: cell substep in twenty-three dimensions ----------------
def cells_of(Nn):
    return [(F(a + 1, Nn) ** 3 - F(a, Nn) ** 3) / 3 for a in range(Nn)]

def direct_sum(Nn, dim):
    total = Z
    for combo in itertools.product(cells_of(Nn), repeat=dim):
        prod = Z + 1
        for c in combo:
            prod *= c
        total += prod
    return total

def grouped_sum(Nn, dim):
    cells = cells_of(Nn)
    total = Z
    for counts in itertools.product(range(dim + 1), repeat=Nn):
        if sum(counts) != dim:
            continue
        mult = F(math.factorial(dim))
        term = Z + 1
        for c, k in zip(cells, counts):
            mult /= math.factorial(k)
            term *= c ** k
        total += mult * term
    return total

TARGET23 = F(1, 94143178827)      # 1/3^23
ok(grouped_sum(1, 23) == TARGET23)
ok(grouped_sum(2, 23) == TARGET23)
ok(grouped_sum(3, 23) == TARGET23)
for Nn in (2, 3):                  # factorised product: independent route
    ok(sum(cells_of(Nn)) ** 23 == TARGET23)
    ok(direct_sum(Nn, 6) == grouped_sum(Nn, 6) == F(1, 729))  # grouping valid

# ---- (iv) M4: projected convergence at the twenty-second ratio q = 1/23 --
q = F(1, 23)
for S in range(0, 12):
    partial = sum(q ** s for s in range(S + 1))
    ok(partial == (1 - q ** (S + 1)) / (1 - q))
ok(1 / (1 - q) == F(23, 22))
LN = mp.log(mp.mpf(12) / 11)
proj_val = mp.nsum(lambda k: mp.mpf(1) / 529 ** k / (2 * k + 1),
                   [0, mp.inf])
ok(abs(proj_val - mp.mpf(23) / 2 * LN) < mp.mpf(10) ** -40)
LN_LO = F(870113769896297, 10 ** 16)
LN_HI = F(870113769896298, 10 ** 16)
ok(mp.mpf(LN_LO.numerator) / LN_LO.denominator < LN
   < mp.mpf(LN_HI.numerator) / LN_HI.denominator)
ok(F(23, 22) - F(23, 2) * LN_HI > F(1, 23))   # separation > 1/23
ok(F(23, 22) - F(23, 2) * LN_LO < F(1, 22))   # and < 1/22: twenty-second gap
prev = Z
for K in range(0, 8):
    pk = sum(q ** (2 * k) / F(2 * k + 1) for k in range(K + 1))
    ok(pk > prev)
    ok(mp.mpf(pk.numerator) / pk.denominator < proj_val)
    prev = pk

# ---- (v) M5: twenty-one-mode zero-mode regulator profile -------------------
L = sp.diag(*([0] * 21), 1, 2)
D = sp.diag(*([0] * 21), 1, sp.Rational(1, 2))
Pz = sp.diag(*([1] * 21), 0, 0)
ok(D * L == sp.eye(23) - Pz)
ok(sp.trace(Pz) == 21)
for m in (sp.Rational(1), sp.Rational(1, 2), sp.Rational(1, 10)):
    Deq = sp.diag(*([1 / m] * 21), 1, sp.Rational(1, 2))
    Leq = sp.diag(*([m] * 21), 1, 2)
    ok(Deq * Leq == sp.eye(23))
    Dpf = sp.diag(*([1 / (r * m) for r in range(1, 22)]),
                  1, sp.Rational(1, 2))
    Lpf = sp.diag(*([r * m for r in range(1, 22)]), 1, 2)
    ok(Dpf * Lpf == sp.eye(23))
    ok(Deq[21:, 21:] == Dpf[21:, 21:])      # same nonzero block
    ok(Deq[0, 0] == Dpf[0, 0])              # first zero entry agrees
    for r in range(1, 21):
        ok(Deq[r, r] != Dpf[r, r])          # entries 2..21 differ
        ok(Dpf[r, r] * (r + 1) == Deq[r, r])

# ---- (vi) M6: truncation-dependent fixing at the twenty-first ratio ------
lam = []
for S in range(4):
    U = sum(F(1, 22) ** s for s in range(S + 1))
    Pk = sum(F(1, 22) ** (2 * k) / F(2 * k + 1) for k in range(S + 1))
    lam.append(U / Pk)
ok(lam == [F(1), F(1518, 1453), F(3680820, 3516263),
           F(12471736200, 11913099059)])
ok(len(set(lam)) == 4)
ok(all(lam[k] < lam[k + 1] for k in range(3)))
limit_lam = 2 / (21 * mp.log(mp.mpf(23) / 21))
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
           F(459, 434), F(1330845, 1254263), F(673203825, 634343516),
           F(273, 254), F(463905, 429263), F(137257575, 126954536),
           F(630, 589), F(620340, 577223), F(851394600, 791949971),
           F(180, 169), F(271125, 253501), F(5339250, 4990801),
           F(816, 769), F(1048320, 984323), F(1879019520, 1763906831),
           F(1026, 973), F(555660, 525421), F(1260441000, 1191654833),
           F(285, 271), F(2063115, 1956623), F(651776475, 618048292),
           F(1260, 1201), F(2526000, 2402003), F(1414728000, 1345121683),
           F(693, 662), F(1020915, 973141), F(71633835, 68274688))
ok(all(x not in earlier for x in lam[1:]))

# ---- records ---------------------------------------------------------
REGISTRY = {"m1": "projector-substep-extended-25x25",
            "m2": "separated-seventh-pair-agreement-family",
            "m3": "cell-substep-closed-23d",
            "m4": "projected-convergence-twenty-second-ratio",
            "m5": "separated-zero-mode-regulator-profile-twenty-one-modes",
            "m6": "separated-truncation-fixing-twenty-first-ratio"}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "full_step_closed",
                    "closed_typeII_derivation"}:
        return False
    if rec["format"] != "wst-closed-typeII24-v1":
        return False
    if rec["steps"] != REGISTRY:
        return False
    if rec["full_step_closed"] is not False:
        return False
    if rec["closed_typeII_derivation"] is not False:
        return False
    return rec["status"] == "twenty-fourth-pass-substeps-closed"

def honest_records():
    base = {"format": "wst-closed-typeII24-v1",
            "status": "twenty-fourth-pass-substeps-closed",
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
r = copy.deepcopy(base); r["format"] = "wst-closed-typeII23-v1"; forged.append(r)
r = copy.deepcopy(base); r["extra"] = 1; forged.append(r)
for rec in forged:
    ok(not check_record(rec))

print(f"verify_typeII_twentyfourth_pass: {CHECKS} checks passed")

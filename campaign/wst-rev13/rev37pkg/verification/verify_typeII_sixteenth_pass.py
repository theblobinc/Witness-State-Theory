"""Closed Type II steps M1-M6, sixteenth pass (Tier T18.4, from T17.4).

Section 11.5.19 and Proposition 11.5p.  Section 11.5.18 extended M1's
projector substep to the 16x16 grid and M3's cell substep to fourteen
dimensions, extended M4's projected convergence to a thirteenth ratio
(q = 1/14), and separated M2 (twelve-cut insufficiency), M5 (twelve-mode
zero-mode regulator profile) and M6 (truncation fixing at a twelfth
ratio, q = 1/13).  This suite works those forms a sixteenth time:

  (i) M1 projector substep EXTENDED to the 17x17 grid: P and
      G = (1+S)/2, S = diag((-1)^i), idempotent and commuting,
      P L0 = P L0bar, joint trace exactly 9 (states (0,0), (2,2),
      (4,4), (6,6), (8,8), (10,10), (12,12), (14,14), (16,16)); the
      trivial sign (-1)^(i+j) has joint trace 17 and the flipped sign
      joint trace 8 (states (1,1), (3,3), (5,5), (7,7), (9,9),
      (11,11), (13,13), (15,15)) -- at odd size the flipped trace is
      STRICTLY SMALLER again, completing the parity pattern at
      thirteen sizes (5,...,17).
  (ii) M2 separated further, by thirteen-cut insufficiency: the two
      5-edge graphs on {0,...,5}, G_a = {(1,2),(1,3),(1,4),(1,5),
      (2,3)} and G_b = {(1,2),(1,3),(1,4),(1,5),(2,4)}, share four
      edges and agree at THIRTEEN cuts -- the twelve of Section
      11.5.18 plus across {0,1,3,4,5} both 2 -- yet their cut sums
      across {0,3} are 2 and 1.  Agreement at thirteen partitions'
      cuts still does not determine the cut data at a fourteenth.
  (iii) M3 cell substep EXTENDED to fifteen dimensions: the exact
      integral of x1^2 ... x15^2 over the unit 15-cube is
      1/14348907, reproduced as a sum of exact cell integrals for
      every N^15 subdivision with N = 1..3 (the N = 3 sum is grouped
      by cell type with exact multinomial multiplicities; the
      grouping is itself checked against the direct product sum
      at N = 2).
  (iv) M4 projected convergence EXTENDED to a fourteenth ratio:
      at q = 1/15 the unprojected sewing series sums to 15/14 while
      the level-matched series sums to (15/2) ln(8/7), so the
      separation is 15/14 - (15/2) ln(8/7) with
      1/15 < 15/14 - (15/2) ln(8/7) < 1/14 -- a fourteenth
      distinct gap.
  (v) M5 separated further, by the thirteen-mode zero-mode regulator
      profile: for L = diag(0 x13, 1, 2) the regulated propagators
      with regulator profiles (m x13) and (m, 2m, ..., 13m) both
      satisfy D_m L_m = I, share the nonzero block (1, 1/2) and
      tr P_zero = 13, yet their zero-mode entries are
      (1/m, ..., 1/m) and (1/m, 1/(2m), ..., 1/(13m)).
  (vi) M6 separated further, by truncation at a thirteenth ratio:
      matching the unprojected to the projected partial sums at
      q = 1/14 gives lambda_S = 1, 630/589, 620340/577223,
      851394600/791949971 at S = 0, 1, 2, 3 -- all distinct,
      strictly increasing, every one strictly below the limit value
      2/(13 ln(15/13)), and none equal to any earlier ratio's
      truncation fixing beyond the shared S = 0 value 1.

A `wst-closed-typeII16-v1` record may assert this sixteenth pass only
with status "sixteenth-pass-substeps-closed", the step registry
{m1: "projector-substep-extended-17x17", m2:
"separated-thirteen-cut-insufficiency", m3: "cell-substep-closed-15d",
m4: "projected-convergence-fourteenth-ratio", m5:
"separated-zero-mode-regulator-profile-thirteen-modes", m6:
"separated-truncation-fixing-thirteenth-ratio"}, and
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

# ---- (i) M1: projector substep on the 17x17 grid --------------------
n = 17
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
ok(sp.trace(P * G) == 9)          # (0,0), (2,2), ..., (16,16)
ok(sp.trace(P * Gt) == 17)        # trivial sign: invisible on diagonal
ok(sp.trace(P * Gf) == 8)         # flipped sign: (1,1),...,(15,15)
surv = {(i, j) for i in range(n) for j in range(n)
        if (P * G)[idx(i, j), idx(i, j)] == 1}
ok(surv == {(0, 0), (2, 2), (4, 4), (6, 6), (8, 8), (10, 10),
            (12, 12), (14, 14), (16, 16)})
survf = {(i, j) for i in range(n) for j in range(n)
         if (P * Gf)[idx(i, j), idx(i, j)] == 1}
ok(survf == {(1, 1), (3, 3), (5, 5), (7, 7), (9, 9), (11, 11), (13, 13),
             (15, 15)})
ok(sp.trace(P * Gf) < sp.trace(P * G))     # odd size: flipped smaller

# ---- (ii) M2: thirteen cuts do not determine a fourteenth ------------
def cut_sum(edges, side):
    return sum(1 for (a, b) in edges if (a in side) != (b in side))
ga = [(1, 2), (1, 3), (1, 4), (1, 5), (2, 3)]
gb = [(1, 2), (1, 3), (1, 4), (1, 5), (2, 4)]
ok(len(ga) == len(gb) == 5)               # same edge count
ok(len(set(ga) & set(gb)) == 4)           # four shared edges
for side, val in (({0, 1}, 4), ({0, 2}, 2), ({0, 5}, 1),
                  ({0, 1, 2}, 4), ({0, 1, 5}, 3), ({0, 2, 5}, 3),
                  ({0, 3, 4}, 3), ({0, 1, 2, 5}, 3), ({0, 1, 3, 4}, 3),
                  ({0, 2, 3, 4}, 3), ({0, 3, 4, 5}, 4),
                  ({0, 1, 2, 3, 4}, 1), ({0, 1, 3, 4, 5}, 2)):
    ok(cut_sum(ga, side) == val)
    ok(cut_sum(gb, side) == val)          # agreement at thirteen cuts
ok(cut_sum(ga, {0, 3}) == 2)
ok(cut_sum(gb, {0, 3}) == 1)              # disagreement at the fourteenth

# ---- (iii) M3: cell substep in fifteen dimensions --------------------
def cells_of(Nn):
    return [(F(a + 1, Nn) ** 3 - F(a, Nn) ** 3) / 3 for a in range(Nn)]

def direct_sum(Nn):
    total = Z
    for combo in itertools.product(cells_of(Nn), repeat=15):
        prod = Z + 1
        for c in combo:
            prod *= c
        total += prod
    return total

def grouped_sum(Nn):
    # exact sum over all Nn^14 cells, grouped by how many factors of
    # each cell type occur, with multinomial multiplicities
    cells = cells_of(Nn)
    total = Z
    for counts in itertools.product(range(16), repeat=Nn):
        if sum(counts) != 15:
            continue
        mult = F(math.factorial(15))
        term = Z + 1
        for c, k in zip(cells, counts):
            mult /= math.factorial(k)
            term *= c ** k
        total += mult * term
    return total

ok(direct_sum(1) == F(1, 14348907))
ok(direct_sum(2) == F(1, 14348907))
ok(grouped_sum(2) == direct_sum(2))       # grouping checked at N = 2
ok(grouped_sum(3) == F(1, 14348907))
ok(grouped_sum(1) == F(1, 14348907))

# ---- (iv) M4: projected convergence at the fourteenth ratio q = 1/15 -
q = F(1, 15)
for S in range(0, 12):
    partial = sum(q ** s for s in range(S + 1))
    ok(partial == (1 - q ** (S + 1)) / (1 - q))
ok(1 / (1 - q) == F(15, 14))
# projected: sum_k q^(2k)/(2k+1) = artanh(q)/q = (15/2) ln(8/7)
LN = mp.log(mp.mpf(8) / 7)
proj_val = mp.nsum(lambda k: mp.mpf(1) / 225 ** k / (2 * k + 1),
                   [0, mp.inf])
ok(abs(proj_val - mp.mpf(15) / 2 * LN) < mp.mpf(10) ** -40)
LN_LO = F(133531392624522, 10 ** 15)
LN_HI = F(133531392624523, 10 ** 15)
ok(mp.mpf(LN_LO.numerator) / LN_LO.denominator < LN
   < mp.mpf(LN_HI.numerator) / LN_HI.denominator)
ok(F(15, 14) - F(15, 2) * LN_HI > F(1, 15))   # separation > 1/15
ok(F(15, 14) - F(15, 2) * LN_LO < F(1, 14))   # and < 1/14: a fourteenth gap
prev = Z
for K in range(0, 8):
    pk = sum(q ** (2 * k) / F(2 * k + 1) for k in range(K + 1))
    ok(pk > prev)
    ok(mp.mpf(pk.numerator) / pk.denominator < proj_val)
    prev = pk

# ---- (v) M5: thirteen-mode zero-mode regulator profile ---------------
L = sp.diag(*([0] * 13), 1, 2)
D = sp.diag(*([0] * 13), 1, sp.Rational(1, 2))
Pz = sp.diag(*([1] * 13), 0, 0)
ok(D * L == sp.eye(15) - Pz)
ok(sp.trace(Pz) == 13)
for m in (sp.Rational(1), sp.Rational(1, 2), sp.Rational(1, 10)):
    Deq = sp.diag(*([1 / m] * 13), 1, sp.Rational(1, 2))
    Leq = sp.diag(*([m] * 13), 1, 2)
    ok(Deq * Leq == sp.eye(15))
    Dpf = sp.diag(*([1 / (r * m) for r in range(1, 14)]),
                  1, sp.Rational(1, 2))
    Lpf = sp.diag(*([r * m for r in range(1, 14)]), 1, 2)
    ok(Dpf * Lpf == sp.eye(15))
    ok(Deq[13:, 13:] == Dpf[13:, 13:])      # same nonzero block
    ok(Deq[0, 0] == Dpf[0, 0])              # first zero entry agrees
    for r in range(1, 13):
        ok(Deq[r, r] != Dpf[r, r])          # entries 2..13 differ
        ok(Dpf[r, r] * (r + 1) == Deq[r, r])

# ---- (vi) M6: truncation-dependent fixing at the thirteenth ratio ----
lam = []
for S in range(4):
    U = sum(F(1, 14) ** s for s in range(S + 1))
    Pk = sum(F(1, 14) ** (2 * k) / F(2 * k + 1) for k in range(S + 1))
    lam.append(U / Pk)
ok(lam == [F(1), F(630, 589), F(620340, 577223),
           F(851394600, 791949971)])
ok(len(set(lam)) == 4)                            # all distinct
ok(all(lam[k] < lam[k + 1] for k in range(3)))    # strictly increasing
limit_lam = 2 / (13 * mp.log(mp.mpf(15) / 13))
ok(all(mp.mpf(x.numerator) / x.denominator < limit_lam for x in lam))
# distinct from all earlier ratios' truncation fixings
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
           F(273, 254), F(463905, 429263), F(137257575, 126954536))
ok(all(x not in earlier for x in lam[1:]))

# ---- records ---------------------------------------------------------
REGISTRY = {"m1": "projector-substep-extended-17x17",
            "m2": "separated-thirteen-cut-insufficiency",
            "m3": "cell-substep-closed-15d",
            "m4": "projected-convergence-fourteenth-ratio",
            "m5": "separated-zero-mode-regulator-profile-thirteen-modes",
            "m6": "separated-truncation-fixing-thirteenth-ratio"}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "full_step_closed",
                    "closed_typeII_derivation"}:
        return False
    if rec["format"] != "wst-closed-typeII16-v1":
        return False
    if rec["steps"] != REGISTRY:
        return False
    if rec["full_step_closed"] is not False:
        return False
    if rec["closed_typeII_derivation"] is not False:
        return False
    return rec["status"] == "sixteenth-pass-substeps-closed"

def honest_records():
    base = {"format": "wst-closed-typeII16-v1",
            "status": "sixteenth-pass-substeps-closed",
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
r = copy.deepcopy(base); r["format"] = "wst-closed-typeII15-v2"; forged.append(r)
r = copy.deepcopy(base); r["extra"] = 1; forged.append(r)
for rec in forged:
    ok(not check_record(rec))

print(f"verify_typeII_sixteenth_pass: {CHECKS} checks passed")

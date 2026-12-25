"""Closed Type II steps M1-M6, twelfth pass (Tier T14.4, from T13.4).

Section 11.5.15 and Proposition 11.5l.  Section 11.5.14 extended M1's
projector substep to the 12x12 grid and M3's cell substep to ten
dimensions, extended M4's projected convergence to a ninth ratio
(q = 1/10), and separated M2 (eight-cut insufficiency), M5 (eight-mode
zero-mode regulator profile) and M6 (truncation fixing at an eighth
ratio).  This suite works those forms a twelfth time:

  (i) M1 projector substep EXTENDED to the 13x13 grid: P and
      G = (1+S)/2, S = diag((-1)^i), idempotent and commuting,
      P L0 = P L0bar, joint trace exactly 7 (states (0,0), (2,2),
      (4,4), (6,6), (8,8), (10,10), (12,12)); the trivial sign
      (-1)^(i+j) has joint trace 13 and the flipped sign joint
      trace 6 (states (1,1), (3,3), (5,5), (7,7), (9,9), (11,11))
      -- at odd size the flipped trace is STRICTLY SMALLER again,
      completing the parity pattern at nine sizes (5,...,13).
  (ii) M2 separated further, by nine-cut insufficiency: the two
      5-edge graphs on {0,...,5}, G_a = {(1,2),(1,3),(1,4),(1,5),
      (2,3)} and G_b = {(1,2),(1,3),(1,4),(1,5),(2,4)}, share four
      edges and agree at NINE cuts -- across {0,1} both 4, across
      {0,2} both 2, across {0,5} both 1, across {0,1,2} both 4,
      across {0,1,5} both 3, across {0,2,5} both 3, across
      {0,3,4} both 3, across {0,1,2,5} both 3 and across
      {0,1,3,4} both 3 -- yet their cut sums across {0,3} are 2
      and 1.  Agreement at nine partitions' cuts still does not
      determine the cut data at a tenth.
  (iii) M3 cell substep EXTENDED to eleven dimensions: the exact
      integral of x1^2 ... x11^2 over the unit 11-cube is 1/177147,
      reproduced as a sum of exact cell integrals for every N^11
      subdivision with N = 1..3.
  (iv) M4 projected convergence EXTENDED to a tenth ratio:
      at q = 1/11 the unprojected sewing series sums to 11/10 while
      the level-matched series sums to (11/2) ln(6/5), so the
      separation is 11/10 - (11/2) ln(6/5) with
      1/11 < 11/10 - (11/2) ln(6/5) < 1/10 -- a tenth distinct gap.
  (v) M5 separated further, by the nine-mode zero-mode regulator
      profile: for L = diag(0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2) the
      regulated propagators with regulator profiles
      (m, m, m, m, m, m, m, m, m) and (m, 2m, 3m, 4m, 5m, 6m, 7m,
      8m, 9m) both satisfy D_m L_m = I, share the nonzero block
      (1, 1/2) and tr P_zero = 9, yet their zero-mode entries are
      (1/m, ..., 1/m) and
      (1/m, 1/(2m), 1/(3m), 1/(4m), 1/(5m), 1/(6m), 1/(7m),
      1/(8m), 1/(9m)).
  (vi) M6 separated further, by truncation at a ninth ratio:
      matching the unprojected to the projected partial sums at
      q = 1/10 gives lambda_S = 1, 330/301, 166500/150503,
      2121000/1915493 at S = 0, 1, 2, 3 -- all distinct, strictly
      increasing, every one strictly below the limit value
      2/(9 ln(11/9)), and none equal to any earlier ratio's
      truncation fixing beyond the shared S = 0 value 1.

A `wst-closed-typeII12-v1` record may assert this twelfth pass only
with status "twelfth-pass-substeps-closed", the step registry
{m1: "projector-substep-extended-13x13", m2:
"separated-nine-cut-insufficiency", m3: "cell-substep-closed-11d",
m4: "projected-convergence-tenth-ratio", m5:
"separated-zero-mode-regulator-profile-nine-modes", m6:
"separated-truncation-fixing-ninth-ratio"}, and
full_step_closed False and closed_typeII_derivation False.
"""
from fractions import Fraction as F
import copy
import itertools

import sympy as sp
import mpmath as mp

CHECKS = 0

def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond

Z = F(0)
mp.mp.dps = 50

# ---- (i) M1: projector substep on the 13x13 grid --------------------
n = 13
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
ok(sp.trace(P * G) == 7)          # (0,0), (2,2), ..., (12,12)
ok(sp.trace(P * Gt) == 13)        # trivial sign: invisible on diagonal
ok(sp.trace(P * Gf) == 6)         # flipped sign: (1,1),...,(11,11)
surv = {(i, j) for i in range(n) for j in range(n)
        if (P * G)[idx(i, j), idx(i, j)] == 1}
ok(surv == {(0, 0), (2, 2), (4, 4), (6, 6), (8, 8), (10, 10), (12, 12)})
survf = {(i, j) for i in range(n) for j in range(n)
         if (P * Gf)[idx(i, j), idx(i, j)] == 1}
ok(survf == {(1, 1), (3, 3), (5, 5), (7, 7), (9, 9), (11, 11)})
ok(sp.trace(P * Gf) < sp.trace(P * G))    # odd size: flipped smaller

# ---- (ii) M2: nine cuts do not determine a tenth ---------------------
def cut_sum(edges, side):
    return sum(1 for (a, b) in edges if (a in side) != (b in side))
ga = [(1, 2), (1, 3), (1, 4), (1, 5), (2, 3)]
gb = [(1, 2), (1, 3), (1, 4), (1, 5), (2, 4)]
ok(len(ga) == len(gb) == 5)               # same edge count
ok(len(set(ga) & set(gb)) == 4)           # four shared edges
for side, val in (({0, 1}, 4), ({0, 2}, 2), ({0, 5}, 1),
                  ({0, 1, 2}, 4), ({0, 1, 5}, 3), ({0, 2, 5}, 3),
                  ({0, 3, 4}, 3), ({0, 1, 2, 5}, 3), ({0, 1, 3, 4}, 3)):
    ok(cut_sum(ga, side) == val)
    ok(cut_sum(gb, side) == val)          # agreement at nine cuts
ok(cut_sum(ga, {0, 3}) == 2)
ok(cut_sum(gb, {0, 3}) == 1)              # disagreement at the tenth

# ---- (iii) M3: cell substep in eleven dimensions ---------------------
for Nn in range(1, 4):
    total = Z
    cells = []
    for a in range(Nn):
        cells.append((F(a + 1, Nn) ** 3 - F(a, Nn) ** 3) / 3)
    for combo in itertools.product(cells, repeat=11):
        prod = Z + 1
        for c in combo:
            prod *= c
        total += prod
    ok(total == F(1, 177147))

# ---- (iv) M4: projected convergence at the tenth ratio q = 1/11 -----
q = F(1, 11)
for S in range(0, 12):
    partial = sum(q ** s for s in range(S + 1))
    ok(partial == (1 - q ** (S + 1)) / (1 - q))
ok(1 / (1 - q) == F(11, 10))
# projected: sum_k q^(2k)/(2k+1) = artanh(q)/q = (11/2) ln(6/5) at q = 1/11
LN65 = mp.log(mp.mpf(6) / 5)
proj_val = mp.nsum(lambda k: mp.mpf(1) / 11 ** (2 * k) / (2 * k + 1),
                   [0, mp.inf])
ok(abs(proj_val - mp.mpf(11) / 2 * LN65) < mp.mpf(10) ** -40)
LN65_LO = F(182321556793954, 10 ** 15)
LN65_HI = F(182321556793955, 10 ** 15)
ok(mp.mpf(LN65_LO.numerator) / LN65_LO.denominator < LN65
   < mp.mpf(LN65_HI.numerator) / LN65_HI.denominator)
ok(F(11, 10) - F(11, 2) * LN65_HI > F(1, 11))   # separation > 1/11
ok(F(11, 10) - F(11, 2) * LN65_LO < F(1, 10))   # and < 1/10: a tenth gap
prev = Z
for K in range(0, 8):
    pk = sum(q ** (2 * k) / F(2 * k + 1) for k in range(K + 1))
    ok(pk > prev)
    ok(mp.mpf(pk.numerator) / pk.denominator < proj_val)
    prev = pk

# ---- (v) M5: nine-mode zero-mode regulator profile -------------------
L = sp.diag(0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2)
D = sp.diag(0, 0, 0, 0, 0, 0, 0, 0, 0, 1, sp.Rational(1, 2))
Pz = sp.diag(1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0)
ok(D * L == sp.eye(11) - Pz)
ok(sp.trace(Pz) == 9)
for m in (sp.Rational(1), sp.Rational(1, 2), sp.Rational(1, 10)):
    Deq = sp.diag(1 / m, 1 / m, 1 / m, 1 / m, 1 / m, 1 / m, 1 / m,
                  1 / m, 1 / m, 1, sp.Rational(1, 2))
    Leq = sp.diag(m, m, m, m, m, m, m, m, m, 1, 2)
    ok(Deq * Leq == sp.eye(11))
    Dpf = sp.diag(1 / m, 1 / (2 * m), 1 / (3 * m), 1 / (4 * m),
                  1 / (5 * m), 1 / (6 * m), 1 / (7 * m),
                  1 / (8 * m), 1 / (9 * m), 1, sp.Rational(1, 2))
    Lpf = sp.diag(m, 2 * m, 3 * m, 4 * m, 5 * m, 6 * m, 7 * m, 8 * m,
                  9 * m, 1, 2)
    ok(Dpf * Lpf == sp.eye(11))
    ok(Deq[9:, 9:] == Dpf[9:, 9:])          # same nonzero block
    ok(Deq[0, 0] == Dpf[0, 0])              # first zero entry agrees
    for r in range(1, 9):
        ok(Deq[r, r] != Dpf[r, r])          # entries 2..9 differ
        ok(Dpf[r, r] * (r + 1) == Deq[r, r])

# ---- (vi) M6: truncation-dependent fixing at the ninth ratio ---------
lam = []
for S in range(4):
    U = sum(F(1, 10) ** s for s in range(S + 1))
    Pk = sum(F(1, 10) ** (2 * k) / F(2 * k + 1) for k in range(S + 1))
    lam.append(U / Pk)
ok(lam == [F(1), F(330, 301), F(166500, 150503), F(2121000, 1915493)])
ok(len(set(lam)) == 4)                            # all distinct
ok(all(lam[k] < lam[k + 1] for k in range(3)))    # strictly increasing
limit_lam = 2 / (9 * mp.log(mp.mpf(11) / 9))
ok(all(mp.mpf(x.numerator) / x.denominator < limit_lam for x in lam))
# distinct from all earlier ratios' truncation fixings
earlier = (F(18, 13), F(420, 263), F(12600, 7379),
           F(9, 7), F(585, 421), F(4725, 3316),
           F(60, 49), F(5040, 3923), F(571200, 439391),
           F(45, 38), F(11625, 9503), F(102375, 83152),
           F(126, 109), F(7740, 6541), F(1958040, 1648337),
           F(42, 37), F(41895, 36263), F(900375, 777389),
           F(216, 193), F(70080, 61763), F(31449600, 27669839),
           F(135, 122), F(36855, 32941), F(5230575, 4669388))
ok(all(x not in earlier for x in lam[1:]))

# ---- records ---------------------------------------------------------
REGISTRY = {"m1": "projector-substep-extended-13x13",
            "m2": "separated-nine-cut-insufficiency",
            "m3": "cell-substep-closed-11d",
            "m4": "projected-convergence-tenth-ratio",
            "m5": "separated-zero-mode-regulator-profile-nine-modes",
            "m6": "separated-truncation-fixing-ninth-ratio"}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "full_step_closed",
                    "closed_typeII_derivation"}:
        return False
    if rec["format"] != "wst-closed-typeII12-v1":
        return False
    if rec["steps"] != REGISTRY:
        return False
    if rec["full_step_closed"] is not False:
        return False
    if rec["closed_typeII_derivation"] is not False:
        return False
    return rec["status"] == "twelfth-pass-substeps-closed"

def honest_records():
    base = {"format": "wst-closed-typeII12-v1",
            "status": "twelfth-pass-substeps-closed",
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
r = copy.deepcopy(base); r["format"] = "wst-closed-typeII12-v2"; forged.append(r)
r = copy.deepcopy(base); r["extra"] = 1; forged.append(r)
for rec in forged:
    ok(not check_record(rec))

print(f"verify_typeII_twelfth_pass: {CHECKS} checks passed")

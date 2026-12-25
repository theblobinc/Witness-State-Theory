"""Closed Type II steps M1-M6, seventh pass (Tier T9.4, from T8.4).

Section 11.5.10 and Proposition 11.5g.  Section 11.5.9 extended M1's
projector substep to the 7x7 grid and M3's cell substep to five
dimensions, extended M4's projected convergence to a fourth ratio
(q = 1/5), and separated M2 (two-cut insufficiency), M5 (zero-mode
regulator profile) and M6 (truncation fixing at a third ratio).
This suite works those forms a seventh time:

  (i) M1 projector substep EXTENDED to the 8x8 grid: P and
      G = (1+S)/2, S = diag((-1)^i), idempotent and commuting,
      P L0 = P L0bar, joint trace exactly 4 (states (0,0), (2,2),
      (4,4), (6,6)); the trivial sign (-1)^(i+j) has joint trace 8
      and the flipped sign joint trace 4 (states (1,1), (3,3),
      (5,5), (7,7)) -- at even size the flipped trace EQUALS the
      working trace again (as at 6x6), while at 5x5 and 7x7 it was
      strictly smaller, completing the parity pattern at four sizes.
  (ii) M2 separated further, by three-cut insufficiency: the two
      4-edge graphs on {0,...,4}, G_a = {(0,2),(1,3),(1,4),(2,4)}
      and G_b = {(0,3),(1,2),(1,4),(3,4)}, agree at THREE cuts --
      across {0,4} both 3, across {0,1,2,3} both 2, across {0,1}
      both 3 -- yet their cut sums across {0,2} are 1 and 2.
      Agreement at three partitions' cuts still does not determine
      the cut data at a fourth.
  (iii) M3 cell substep EXTENDED to six dimensions: the exact
      integral of x1^2 ... x6^2 over the unit 6-cube is 1/729,
      reproduced as a sum of exact cell integrals for every N^6
      subdivision with N = 1..3.
  (iv) M4 projected convergence EXTENDED to a fifth ratio:
      at q = 1/6 the unprojected sewing series sums to 6/5 while
      the level-matched series sums to 3 ln(7/5), so the separation
      is 6/5 - 3 ln(7/5) with 1/6 < 6/5 - 3 ln(7/5) < 1/5 -- a
      fifth distinct gap.
  (v) M5 separated further, by the extended zero-mode regulator
      profile: for L = diag(0, 0, 0, 0, 1, 2) the regulated
      propagators with regulator profiles (m, m, m, m) and
      (m, 2m, 3m, 4m) both satisfy D_m L_m = I, share the nonzero
      block (1, 1/2) and tr P_zero = 4, yet their zero-mode entries
      are (1/m, 1/m, 1/m, 1/m) and (1/m, 1/(2m), 1/(3m), 1/(4m)) --
      the profile is an independent datum at every zero-sector
      dimension checked.
  (vi) M6 separated further, by truncation at a fourth ratio:
      matching the unprojected to the projected partial sums at
      q = 1/5 gives lambda_S = 1, 45/38, 11625/9503, 102375/83152
      at S = 0, 1, 2, 3 -- all distinct, strictly increasing, every
      one strictly below the limit value 1/(2 ln(3/2)), and none
      equal to any q = 1/2, q = 1/3 or q = 1/4 truncation fixing
      beyond the shared S = 0 value 1.

A `wst-closed-typeII7-v1` record may assert this seventh pass only
with status "seventh-pass-substeps-closed", the step registry
{m1: "projector-substep-extended-8x8", m2:
"separated-three-cut-insufficiency", m3: "cell-substep-closed-6d",
m4: "projected-convergence-fifth-ratio", m5:
"separated-zero-mode-regulator-profile-extended", m6:
"separated-truncation-fixing-fourth-ratio"}, and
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

# ---- (i) M1: projector substep on the 8x8 grid ----------------------
n = 8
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
ok(sp.trace(P * G) == 4)          # states (0,0), (2,2), (4,4), (6,6)
ok(sp.trace(P * Gt) == 8)         # trivial sign: invisible on diagonal
ok(sp.trace(P * Gf) == 4)         # flipped sign: states (1,1), (3,3), (5,5), (7,7)
surv = {(i, j) for i in range(n) for j in range(n)
        if (P * G)[idx(i, j), idx(i, j)] == 1}
ok(surv == {(0, 0), (2, 2), (4, 4), (6, 6)})
survf = {(i, j) for i in range(n) for j in range(n)
         if (P * Gf)[idx(i, j), idx(i, j)] == 1}
ok(survf == {(1, 1), (3, 3), (5, 5), (7, 7)})
ok(sp.trace(P * Gf) == sp.trace(P * G))   # even size: traces equal again

# ---- (ii) M2: three cuts do not determine a fourth -------------------
def cut_sum(edges, side):
    return sum(1 for (a, b) in edges if (a in side) != (b in side))
ga = [(0, 2), (1, 3), (1, 4), (2, 4)]
gb = [(0, 3), (1, 2), (1, 4), (3, 4)]
ok(len(ga) == len(gb) == 4)               # same edge count
ok(cut_sum(ga, {0, 4}) == 3)
ok(cut_sum(gb, {0, 4}) == 3)              # agreement at cut one
ok(cut_sum(ga, {0, 1, 2, 3}) == 2)
ok(cut_sum(gb, {0, 1, 2, 3}) == 2)        # agreement at cut two
ok(cut_sum(ga, {0, 1}) == 3)
ok(cut_sum(gb, {0, 1}) == 3)              # agreement at cut three
ok(cut_sum(ga, {0, 2}) == 1)
ok(cut_sum(gb, {0, 2}) == 2)              # disagreement at cut four

# ---- (iii) M3: cell substep in six dimensions ------------------------
for Nn in range(1, 4):
    total = Z
    cells = []
    for a in range(Nn):
        cells.append((F(a + 1, Nn) ** 3 - F(a, Nn) ** 3) / 3)
    for combo in itertools.product(cells, repeat=6):
        prod = Z + 1
        for c in combo:
            prod *= c
        total += prod
    ok(total == F(1, 729))

# ---- (iv) M4: projected convergence at the fifth ratio q = 1/6 ------
q = F(1, 6)
for S in range(0, 12):
    partial = sum(q ** s for s in range(S + 1))
    ok(partial == (1 - q ** (S + 1)) / (1 - q))
ok(1 / (1 - q) == F(6, 5))
# projected: sum_k q^(2k)/(2k+1) = artanh(q)/q = 3 ln(7/5) at q = 1/6
LN75 = mp.log(mp.mpf(7) / 5)
proj_val = mp.nsum(lambda k: mp.mpf(1) / 6 ** (2 * k) / (2 * k + 1),
                   [0, mp.inf])
ok(abs(proj_val - 3 * LN75) < mp.mpf(10) ** -40)
LN75_LO = F(336472236621212, 10 ** 15)
LN75_HI = F(336472236621213, 10 ** 15)
ok(mp.mpf(LN75_LO.numerator) / LN75_LO.denominator < LN75
   < mp.mpf(LN75_HI.numerator) / LN75_HI.denominator)
ok(F(6, 5) - 3 * LN75_HI > F(1, 6))    # separation > 1/6
ok(F(6, 5) - 3 * LN75_LO < F(1, 5))    # and < 1/5: a fifth distinct gap
prev = Z
for K in range(0, 8):
    pk = sum(q ** (2 * k) / F(2 * k + 1) for k in range(K + 1))
    ok(pk > prev)
    ok(mp.mpf(pk.numerator) / pk.denominator < proj_val)
    prev = pk

# ---- (v) M5: extended zero-mode regulator profile --------------------
L = sp.diag(0, 0, 0, 0, 1, 2)
D = sp.diag(0, 0, 0, 0, 1, sp.Rational(1, 2))
Pz = sp.diag(1, 1, 1, 1, 0, 0)
ok(D * L == sp.eye(6) - Pz)
ok(sp.trace(Pz) == 4)
for m in (sp.Rational(1), sp.Rational(1, 2), sp.Rational(1, 10)):
    Deq = sp.diag(1 / m, 1 / m, 1 / m, 1 / m, 1, sp.Rational(1, 2))
    Leq = sp.diag(m, m, m, m, 1, 2)
    ok(Deq * Leq == sp.eye(6))
    Dpf = sp.diag(1 / m, 1 / (2 * m), 1 / (3 * m), 1 / (4 * m), 1,
                  sp.Rational(1, 2))
    Lpf = sp.diag(m, 2 * m, 3 * m, 4 * m, 1, 2)
    ok(Dpf * Lpf == sp.eye(6))
    ok(Deq[4:, 4:] == Dpf[4:, 4:])          # same nonzero block
    ok(Deq[0, 0] == Dpf[0, 0])              # first zero entry agrees
    ok(Deq[1, 1] != Dpf[1, 1])              # second differs by factor 2
    ok(Deq[2, 2] != Dpf[2, 2])              # third differs by factor 3
    ok(Deq[3, 3] != Dpf[3, 3])              # fourth differs by factor 4
    ok(Dpf[1, 1] * 2 == Deq[1, 1])
    ok(Dpf[2, 2] * 3 == Deq[2, 2])
    ok(Dpf[3, 3] * 4 == Deq[3, 3])

# ---- (vi) M6: truncation-dependent fixing at the fourth ratio --------
lam = []
for S in range(4):
    U = sum(F(1, 5) ** s for s in range(S + 1))
    Pk = sum(F(1, 5) ** (2 * k) / F(2 * k + 1) for k in range(S + 1))
    lam.append(U / Pk)
ok(lam == [F(1), F(45, 38), F(11625, 9503), F(102375, 83152)])
ok(len(set(lam)) == 4)                            # all distinct
ok(all(lam[k] < lam[k + 1] for k in range(3)))    # strictly increasing
limit_lam = 1 / (2 * mp.log(mp.mpf(3) / 2))
ok(all(mp.mpf(x.numerator) / x.denominator < limit_lam for x in lam))
# distinct from the q = 1/2, q = 1/3 and q = 1/4 truncation fixings
ok(all(x not in (F(18, 13), F(420, 263), F(12600, 7379)) for x in lam[1:]))
ok(all(x not in (F(9, 7), F(585, 421), F(4725, 3316)) for x in lam[1:]))
ok(all(x not in (F(60, 49), F(5040, 3923), F(571200, 439391)) for x in lam[1:]))

# ---- records ---------------------------------------------------------
REGISTRY = {"m1": "projector-substep-extended-8x8",
            "m2": "separated-three-cut-insufficiency",
            "m3": "cell-substep-closed-6d",
            "m4": "projected-convergence-fifth-ratio",
            "m5": "separated-zero-mode-regulator-profile-extended",
            "m6": "separated-truncation-fixing-fourth-ratio"}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "full_step_closed",
                    "closed_typeII_derivation"}:
        return False
    if rec["format"] != "wst-closed-typeII7-v1":
        return False
    if rec["steps"] != REGISTRY:
        return False
    if rec["full_step_closed"] is not False:
        return False
    if rec["closed_typeII_derivation"] is not False:
        return False
    return rec["status"] == "seventh-pass-substeps-closed"

def honest_records():
    base = {"format": "wst-closed-typeII7-v1",
            "status": "seventh-pass-substeps-closed",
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
r = copy.deepcopy(base); r["format"] = "wst-closed-typeII7-v2"; forged.append(r)
r = copy.deepcopy(base); r["extra"] = 1; forged.append(r)
for rec in forged:
    ok(not check_record(rec))

print(f"verify_typeII_seventh_pass: {CHECKS} checks passed")

"""Closed Type II steps M1-M6, sixth pass (Tier T8.4, from T7.4).

Section 11.5.9 and Proposition 11.5f.  Section 11.5.8 extended M1's
projector substep to the 6x6 grid and M3's cell substep to four
dimensions, extended M4's projected convergence to a third ratio
(q = 1/4), and separated M2 (single-cut insufficiency), M5
(zero-mode regulator ratio) and M6 (truncation fixing at a second
ratio).  This suite works those forms a sixth time:

  (i) M1 projector substep EXTENDED to the 7x7 grid: P and
      G = (1+S)/2, S = diag((-1)^i), idempotent and commuting,
      P L0 = P L0bar, joint trace exactly 4 (states (0,0), (2,2),
      (4,4), (6,6)); the trivial sign (-1)^(i+j) has joint trace 7
      and the flipped sign joint trace 3 (states (1,1), (3,3),
      (5,5)) -- at odd size the flipped sign is again the smaller
      trace (it equalled the working trace at 6x6), so which GSO
      sign survives more states is grid-parity data at every size.
  (ii) M2 separated further, by two-cut insufficiency: the path
      P4 and the star K1,3 have the same edge count 3 and agree at
      TWO cuts -- across {0,3}|{1,2} both 2 (Section 11.5.8) and
      across {0,1,2}|{3} both 1 -- yet their cut sums across
      {0,1}|{2,3} are 1 and 2.  Agreement at two partitions'
      cuts still does not determine the cut data at a third.
  (iii) M3 cell substep EXTENDED to five dimensions: the exact
      integral of x1^2 x2^2 x3^2 x4^2 x5^2 over the unit 5-cube
      is 1/243, reproduced as a sum of exact cell integrals for
      every N^5 subdivision with N = 1..3.
  (iv) M4 projected convergence EXTENDED to a fourth ratio:
      at q = 1/5 the unprojected sewing series sums to 5/4 while
      the level-matched series sums to (5/2) ln(3/2), so the
      separation is 5/4 - (5/2) ln(3/2) with
      1/5 < 5/4 - (5/2) ln(3/2) < 1/4 -- a fourth distinct gap.
  (v) M5 separated further, by zero-mode regulator profile: for
      L = diag(0, 0, 0, 1, 2) the regulated propagators with
      regulator profiles (m, m, m) and (m, 2m, 3m) both satisfy
      D_m L_m = I, share the nonzero block (1, 1/2) and
      tr P_zero = 3, yet their zero-mode entries are
      (1/m, 1/m, 1/m) and (1/m, 1/(2m), 1/(3m)) -- multiplicity
      plus a single ratio (Section 11.5.8) do not fix the full
      regulator profile of the zero sector, a further datum.
  (vi) M6 separated further, by truncation at a third ratio:
      matching the unprojected to the projected partial sums at
      q = 1/4 gives lambda_S = 1, 60/49, 5040/3923,
      571200/439391 at S = 0, 1, 2, 3 -- all distinct, strictly
      increasing, every one strictly below the limit value
      (4/3) / (2 ln(5/3)), and none equal to any q = 1/2 or
      q = 1/3 truncation fixing beyond the shared S = 0 value 1.

A `wst-closed-typeII6-v1` record may assert this sixth pass only
with status "sixth-pass-substeps-closed", the step registry
{m1: "projector-substep-extended-7x7", m2:
"separated-two-cut-insufficiency", m3: "cell-substep-closed-5d",
m4: "projected-convergence-fourth-ratio", m5:
"separated-zero-mode-regulator-profile", m6:
"separated-truncation-fixing-third-ratio"}, and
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

# ---- (i) M1: projector substep on the 7x7 grid ----------------------
n = 7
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
ok(sp.trace(P * Gt) == 7)         # trivial sign: invisible on diagonal
ok(sp.trace(P * Gf) == 3)         # flipped sign: states (1,1), (3,3), (5,5)
surv = {(i, j) for i in range(n) for j in range(n)
        if (P * G)[idx(i, j), idx(i, j)] == 1}
ok(surv == {(0, 0), (2, 2), (4, 4), (6, 6)})
survf = {(i, j) for i in range(n) for j in range(n)
         if (P * Gf)[idx(i, j), idx(i, j)] == 1}
ok(survf == {(1, 1), (3, 3), (5, 5)})
ok(sp.trace(P * Gf) < sp.trace(P * G))   # odd size: flipped is smaller again

# ---- (ii) M2: two cuts do not determine a third ----------------------
def cut_sum(edges, side):
    return sum(1 for (a, b) in edges if (a in side) != (b in side))
path = [(0, 1), (1, 2), (2, 3)]
star = [(0, 1), (0, 2), (0, 3)]
ok(len(path) == len(star) == 3)               # same edge count
ok(cut_sum(path, {0, 3}) == 2)
ok(cut_sum(star, {0, 3}) == 2)                # agreement at cut one
ok(cut_sum(path, {0, 1, 2}) == 1)
ok(cut_sum(star, {0, 1, 2}) == 1)             # agreement at cut two
ok(cut_sum(path, {0, 1}) == 1)
ok(cut_sum(star, {0, 1}) == 2)                # disagreement at cut three

# ---- (iii) M3: cell substep in five dimensions -----------------------
for Nn in range(1, 4):
    total = Z
    cells = []
    for a in range(Nn):
        cells.append((F(a + 1, Nn) ** 3 - F(a, Nn) ** 3) / 3)
    for combo in itertools.product(cells, repeat=5):
        prod = Z + 1
        for c in combo:
            prod *= c
        total += prod
    ok(total == F(1, 243))

# ---- (iv) M4: projected convergence at the fourth ratio q = 1/5 -----
q = F(1, 5)
for S in range(0, 12):
    partial = sum(q ** s for s in range(S + 1))
    ok(partial == (1 - q ** (S + 1)) / (1 - q))
ok(1 / (1 - q) == F(5, 4))
# projected: sum_k q^(2k)/(2k+1) = artanh(q)/q = (5/2) ln(3/2) at q = 1/5
LN32 = mp.log(mp.mpf(3) / 2)
proj_val = mp.nsum(lambda k: mp.mpf(1) / 5 ** (2 * k) / (2 * k + 1),
                   [0, mp.inf])
ok(abs(proj_val - mp.mpf(5) / 2 * LN32) < mp.mpf(10) ** -40)
LN32_LO = F(405465108108164, 10 ** 15)
LN32_HI = F(405465108108165, 10 ** 15)
ok(mp.mpf(LN32_LO.numerator) / LN32_LO.denominator < LN32
   < mp.mpf(LN32_HI.numerator) / LN32_HI.denominator)
ok(F(5, 4) - F(5, 2) * LN32_HI > F(1, 5))    # separation > 1/5
ok(F(5, 4) - F(5, 2) * LN32_LO < F(1, 4))    # and < 1/4: a fourth distinct gap
prev = Z
for K in range(0, 8):
    pk = sum(q ** (2 * k) / F(2 * k + 1) for k in range(K + 1))
    ok(pk > prev)
    ok(mp.mpf(pk.numerator) / pk.denominator < proj_val)
    prev = pk

# ---- (v) M5: zero-mode regulator profile ------------------------------
L = sp.diag(0, 0, 0, 1, 2)
D = sp.diag(0, 0, 0, 1, sp.Rational(1, 2))
Pz = sp.diag(1, 1, 1, 0, 0)
ok(D * L == sp.eye(5) - Pz)
ok(sp.trace(Pz) == 3)
for m in (sp.Rational(1), sp.Rational(1, 2), sp.Rational(1, 10)):
    Deq = sp.diag(1 / m, 1 / m, 1 / m, 1, sp.Rational(1, 2))
    Leq = sp.diag(m, m, m, 1, 2)
    ok(Deq * Leq == sp.eye(5))
    Dpf = sp.diag(1 / m, 1 / (2 * m), 1 / (3 * m), 1, sp.Rational(1, 2))
    Lpf = sp.diag(m, 2 * m, 3 * m, 1, 2)
    ok(Dpf * Lpf == sp.eye(5))
    ok(Deq[3:, 3:] == Dpf[3:, 3:])          # same nonzero block
    ok(Deq[0, 0] == Dpf[0, 0])              # first zero entry agrees
    ok(Deq[1, 1] != Dpf[1, 1])              # second differs by factor 2
    ok(Deq[2, 2] != Dpf[2, 2])              # third differs by factor 3
    ok(Dpf[1, 1] * 2 == Deq[1, 1])
    ok(Dpf[2, 2] * 3 == Deq[2, 2])

# ---- (vi) M6: truncation-dependent fixing at the third ratio ---------
lam = []
for S in range(4):
    U = sum(F(1, 4) ** s for s in range(S + 1))
    Pk = sum(F(1, 4) ** (2 * k) / F(2 * k + 1) for k in range(S + 1))
    lam.append(U / Pk)
ok(lam == [F(1), F(60, 49), F(5040, 3923), F(571200, 439391)])
ok(len(set(lam)) == 4)                            # all distinct
ok(all(lam[k] < lam[k + 1] for k in range(3)))    # strictly increasing
limit_lam = (mp.mpf(4) / 3) / (2 * mp.log(mp.mpf(5) / 3))
ok(all(mp.mpf(x.numerator) / x.denominator < limit_lam for x in lam))
# distinct from the q = 1/2 and q = 1/3 truncation fixings
ok(all(x not in (F(18, 13), F(420, 263), F(12600, 7379)) for x in lam[1:]))
ok(all(x not in (F(9, 7), F(585, 421), F(4725, 3316)) for x in lam[1:]))

# ---- records ---------------------------------------------------------
REGISTRY = {"m1": "projector-substep-extended-7x7",
            "m2": "separated-two-cut-insufficiency",
            "m3": "cell-substep-closed-5d",
            "m4": "projected-convergence-fourth-ratio",
            "m5": "separated-zero-mode-regulator-profile",
            "m6": "separated-truncation-fixing-third-ratio"}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "full_step_closed",
                    "closed_typeII_derivation"}:
        return False
    if rec["format"] != "wst-closed-typeII6-v1":
        return False
    if rec["steps"] != REGISTRY:
        return False
    if rec["full_step_closed"] is not False:
        return False
    if rec["closed_typeII_derivation"] is not False:
        return False
    return rec["status"] == "sixth-pass-substeps-closed"

def honest_records():
    base = {"format": "wst-closed-typeII6-v1",
            "status": "sixth-pass-substeps-closed",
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
r = copy.deepcopy(base); r["format"] = "wst-closed-typeII6-v2"; forged.append(r)
r = copy.deepcopy(base); r["extra"] = 1; forged.append(r)
for rec in forged:
    ok(not check_record(rec))

print(f"verify_typeII_sixth_pass: {CHECKS} checks passed")

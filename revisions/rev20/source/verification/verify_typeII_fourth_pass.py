"""Closed Type II steps M1-M6, fourth pass (Tier T6.4, from T5.4).

Section 11.5.7 and Proposition 11.5d.  Section 11.5.6 extended M2's
insertion invariance to all finite graphs, extended M1's projector
substep to the 4x4 grid and M3's cell substep to two dimensions,
closed M4's projected convergence in the finite diagonal model at
q = 1/2, and separated M5 (regulator) and M6 (fixing choice).
This suite works those forms a fourth time:

  (i) M1 projector substep EXTENDED to the 5x5 grid: P and
      G = (1+S)/2, S = diag((-1)^i), idempotent and commuting,
      P L0 = P L0bar, joint trace exactly 3 (states (0,0), (2,2),
      (4,4)); the trivial sign (-1)^(i+j) has joint trace 5 and
      the flipped sign joint trace 2 -- the pattern of
      Sections 11.5.5-11.5.6 persists at the next grid size.
  (ii) M2 separated further, by the cut functional: the path P4
      and the star K1,3 on 4 vertices have the same edge count 3
      and the same unit-weight insertion-invariant totals, but
      their cut sums across the partition {0,1}|{2,3} are 1 and
      2 -- cut data are partition-dependent and are not determined
      by the insertion-invariant totals of Section 11.5.6.
  (iii) M3 cell substep EXTENDED to three dimensions: the exact
      integral of x^2 y^2 z^2 over the unit cube is 1/27,
      reproduced as a sum of exact cell integrals for every
      N x N x N subdivision with N = 1..5.
  (iv) M4 projected convergence EXTENDED to a second ratio:
      at q = 1/3 the unprojected sewing series sums to 3/2 while
      the level-matched series sums to (3/2) ln 2, so the
      separation is (3/2)(1 - ln 2) > 9/20 -- the closed substep
      of Section 11.5.6 is ratio-by-ratio data; convergence at
      the physical sewing ratio remains M4's content.
  (v) M5 separated further, by zero-mode multiplicity: for
      L = diag(0, 0, 1, 2) the pseudoinverse
      Delta = diag(0, 0, 1, 1/2) satisfies Delta L = 1 - P_zero
      with tr P_zero = 2, while the nonzero block (1, 2) is the
      same as in the one-zero-mode model of Section 11.5.5 --
      the dimension of the zero sector is itself a datum the
      nonzero sector does not fix.
  (vi) M6 separated further, by truncation: matching the
      unprojected partial sum to the projected partial sum at
      q = 1/2 gives lambda_S = 1, 18/13, 420/263, 12600/7379
      at S = 0, 1, 2, 3 -- all distinct, none equal to the
      limit value 2/ln 3 (enclosed) -- so a fixing performed
      at any finite truncation is truncation-dependent, and
      the limit fixing of Section 11.5.6 is not recovered at
      any finite stage.

A `wst-closed-typeII4-v1` record may assert this fourth pass only
with status "fourth-pass-substeps-closed", the step registry
{m1: "projector-substep-extended-5x5", m2: "separated-cut-data",
m3: "cell-substep-closed-3d", m4:
"projected-convergence-second-ratio", m5:
"separated-zero-mode-multiplicity", m6:
"separated-truncation-fixing"}, and full_step_closed False and
closed_typeII_derivation False.
"""
from fractions import Fraction as F
import copy

import sympy as sp

CHECKS = 0

def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond

Z = F(0)

# ---- (i) M1: projector substep on the 5x5 grid ----------------------
n = 5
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
ok(sp.trace(P * G) == 3)          # states (0,0), (2,2), (4,4)
ok(sp.trace(P * Gt) == 5)         # trivial sign: invisible on diagonal
ok(sp.trace(P * Gf) == 2)         # flipped sign: states (1,1), (3,3)
surv = {(i, j) for i in range(n) for j in range(n)
        if (P * G)[idx(i, j), idx(i, j)] == 1}
ok(surv == {(0, 0), (2, 2), (4, 4)})

# ---- (ii) M2: cut functional separates path from star ---------------
def cut_sum(edges, side):
    return sum(1 for (a, b) in edges if (a in side) != (b in side))
path = [(0, 1), (1, 2), (2, 3)]
star = [(0, 1), (0, 2), (0, 3)]
side = {0, 1}
ok(len(path) == len(star) == 3)               # same edge count
ok(sum(1 for _ in path) == sum(1 for _ in star))  # same unit total
ok(cut_sum(path, side) == 1)
ok(cut_sum(star, side) == 2)
ok(cut_sum(path, side) != cut_sum(star, side))
# every partition: totals stay equal, some cut differs
import itertools
diff_found = False
for r in range(1, 4):
    for combo in itertools.combinations(range(4), r):
        s = set(combo)
        ok(sum(1 for _ in path) == sum(1 for _ in star))
        if cut_sum(path, s) != cut_sum(star, s):
            diff_found = True
ok(diff_found)

# ---- (iii) M3: cell substep in three dimensions ---------------------
for Nn in range(1, 6):
    total = Z
    for a in range(Nn):
        for b in range(Nn):
            for c in range(Nn):
                cell = ((F(a + 1, Nn) ** 3 - F(a, Nn) ** 3) / 3
                        * (F(b + 1, Nn) ** 3 - F(b, Nn) ** 3) / 3
                        * (F(c + 1, Nn) ** 3 - F(c, Nn) ** 3) / 3)
                total += cell
    ok(total == F(1, 27))

# ---- (iv) M4: projected convergence at the second ratio q = 1/3 -----
q = F(1, 3)
# unprojected: shell s has s+1 states cancelling weight 1/(s+1)
for S in range(0, 12):
    partial = sum(q ** s for s in range(S + 1))
    ok(partial == (1 - q ** (S + 1)) / (1 - q))
ok(1 / (1 - q) == F(3, 2))
# projected: sum_k q^(2k)/(2k+1) = artanh(q)/q = (3/2) ln 2 at q = 1/3
# enclosed via 50-digit mpmath inside rational bounds
import mpmath as mp
mp.mp.dps = 50
LN2 = mp.log(2)
proj_val = mp.nsum(lambda k: mp.mpf(1) / 3 ** (2 * k) / (2 * k + 1),
                   [0, mp.inf])
ok(abs(proj_val - mp.mpf(3) / 2 * LN2) < mp.mpf(10) ** -40)
LN2_LO = F(693147180559945, 10 ** 15)
LN2_HI = F(693147180559946, 10 ** 15)
ok(mp.mpf(LN2_LO.numerator) / LN2_LO.denominator < LN2
   < mp.mpf(LN2_HI.numerator) / LN2_HI.denominator)
ok(F(3, 2) * (1 - LN2_HI) > F(9, 20))   # separation (3/2)(1-ln2) > 9/20
ok(F(3, 2) * (1 - LN2_LO) < F(1, 2))    # and < 1/2: a distinct gap
# projected partial sums are rational, increasing, bounded by the limit
prev = Z
for K in range(0, 8):
    pk = sum(q ** (2 * k) / F(2 * k + 1) for k in range(K + 1))
    ok(pk > prev)
    ok(mp.mpf(pk.numerator) / pk.denominator < proj_val)
    prev = pk

# ---- (v) M5: zero-mode multiplicity ---------------------------------
L = sp.diag(0, 0, 1, 2)
D = sp.diag(0, 0, 1, sp.Rational(1, 2))
Pz = sp.diag(1, 1, 0, 0)
ok(D * L == sp.eye(4) - Pz)
ok(L * D == sp.eye(4) - Pz)
ok(D * L * D == D)
ok(sp.trace(Pz) == 2)
ok(sp.det(L) == 0)
# nonzero block identical to the one-zero-mode model of Sec. 11.5.5
L1 = sp.diag(0, 1, 2)
D1 = sp.diag(0, 1, sp.Rational(1, 2))
ok(L[2:, 2:] == L1[1:, 1:])
ok(D[2:, 2:] == D1[1:, 1:])
ok(sp.trace(sp.diag(1, 0, 0)) == 1)   # the older model's P_zero trace
# regulated version: both zero entries diverge together as 1/m
for m in (sp.Rational(1), sp.Rational(1, 2), sp.Rational(1, 10)):
    Dm = sp.diag(1 / m, 1 / m, 1, sp.Rational(1, 2))
    Lm = sp.diag(m, m, 1, 2)
    ok(Dm * Lm == sp.eye(4))

# ---- (vi) M6: truncation-dependent fixing ---------------------------
lam = []
for S in range(4):
    U = F(2) - F(1, 2) ** S                       # unprojected partial
    Pk = sum(F(1, 2) ** (2 * k) / F(2 * k + 1) for k in range(S + 1))
    lam.append(U / Pk)
ok(lam == [F(1), F(18, 13), F(420, 263), F(12600, 7379)])
ok(len(set(lam)) == 4)                            # all distinct
ok(all(lam[k] < lam[k + 1] for k in range(3)))    # strictly increasing
LN3 = mp.log(3)
limit_lam = 2 / LN3
ok(all(mp.mpf(x.numerator) / x.denominator < limit_lam for x in lam))
# the limit fixing of Sec. 11.5.6 (480/263) is the S=2 truncation of
# the UNPROJECTED limit against the S=2 projected partial -- distinct
# from every lambda_S above except through its own definition
ok(F(480, 263) not in lam[0:2])
ok(F(2) / F(263, 240) == F(480, 263))

# ---- records ---------------------------------------------------------
REGISTRY = {"m1": "projector-substep-extended-5x5",
            "m2": "separated-cut-data",
            "m3": "cell-substep-closed-3d",
            "m4": "projected-convergence-second-ratio",
            "m5": "separated-zero-mode-multiplicity",
            "m6": "separated-truncation-fixing"}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "full_step_closed",
                    "closed_typeII_derivation"}:
        return False
    if rec["format"] != "wst-closed-typeII4-v1":
        return False
    if rec["steps"] != REGISTRY:
        return False
    if rec["full_step_closed"] is not False:
        return False
    if rec["closed_typeII_derivation"] is not False:
        return False
    return rec["status"] == "fourth-pass-substeps-closed"

def honest_records():
    base = {"format": "wst-closed-typeII4-v1",
            "status": "fourth-pass-substeps-closed",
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
r = copy.deepcopy(base); r["format"] = "wst-closed-typeII4-v2"; forged.append(r)
r = copy.deepcopy(base); r["extra"] = 1; forged.append(r)
for rec in forged:
    ok(not check_record(rec))

print(f"verify_typeII_fourth_pass: {CHECKS} checks passed")

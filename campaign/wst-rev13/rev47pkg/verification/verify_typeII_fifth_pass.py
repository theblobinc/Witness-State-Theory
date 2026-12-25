"""Closed Type II steps M1-M6, fifth pass (Tier T7.4, from T6.4).

Section 11.5.8 and Proposition 11.5e.  Section 11.5.7 extended M1's
projector substep to the 5x5 grid and M3's cell substep to three
dimensions, extended M4's projected convergence to a second ratio
(q = 1/3), and separated M2 (cut functional), M5 (zero-mode
multiplicity) and M6 (truncation fixing).  This suite works those
forms a fifth time:

  (i) M1 projector substep EXTENDED to the 6x6 grid: P and
      G = (1+S)/2, S = diag((-1)^i), idempotent and commuting,
      P L0 = P L0bar, joint trace exactly 3 (states (0,0), (2,2),
      (4,4)); the trivial sign (-1)^(i+j) has joint trace 6 and
      the flipped sign joint trace 3 (states (1,1), (3,3), (5,5))
      -- at even grid size the flipped sign is no longer the
      smaller trace, so the GSO data remain data at every size.
  (ii) M2 separated further, by single-cut insufficiency: the
      path P4 and the star K1,3 have the same edge count 3 and
      the same cut sum 2 across the partition {0,3}|{1,2}, yet
      their cut sums across {0,1}|{2,3} are 1 and 2 -- agreement
      at one partition's cut does not determine the cut data at
      another partition, so M2's remaining content is the full
      partition-by-partition cut data, not any single cut.
  (iii) M3 cell substep EXTENDED to four dimensions: the exact
      integral of x^2 y^2 z^2 w^2 over the unit 4-cube is 1/81,
      reproduced as a sum of exact cell integrals for every
      N x N x N x N subdivision with N = 1..4.
  (iv) M4 projected convergence EXTENDED to a third ratio:
      at q = 1/4 the unprojected sewing series sums to 4/3 while
      the level-matched series sums to 2 ln(5/3), so the
      separation is 4/3 - 2 ln(5/3) with
      3/10 < 4/3 - 2 ln(5/3) < 1/3 -- a third distinct gap, so
      the closed substep is ratio-by-ratio data at three ratios.
  (v) M5 separated further, by zero-mode regulator ratio: for
      L = diag(0, 0, 1, 2) the regulated propagators with
      regulators (m, m) and (m, 2m) both satisfy D_m L_m = I,
      share the nonzero block (1, 1/2) and tr P_zero = 2, yet
      their zero-mode entries are (1/m, 1/m) and (1/m, 1/(2m))
      -- even multiplicity plus the nonzero block do not fix
      the zero sector's regulator ratio, a further datum.
  (vi) M6 separated further, by truncation at a second ratio:
      matching the unprojected to the projected partial sums at
      q = 1/3 gives lambda_S = 1, 9/7, 585/421, 4725/3316 at
      S = 0, 1, 2, 3 -- all distinct, strictly increasing, and
      every one strictly below the limit value 1/ln 2 -- so the
      truncation dependence of Section 11.5.7 is itself
      ratio-dependent, and no finite-stage fixing at either
      ratio recovers its limit fixing.

A `wst-closed-typeII5-v1` record may assert this fifth pass only
with status "fifth-pass-substeps-closed", the step registry
{m1: "projector-substep-extended-6x6", m2:
"separated-single-cut-insufficiency", m3: "cell-substep-closed-4d",
m4: "projected-convergence-third-ratio", m5:
"separated-zero-mode-regulator-ratio", m6:
"separated-truncation-fixing-second-ratio"}, and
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

# ---- (i) M1: projector substep on the 6x6 grid ----------------------
n = 6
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
ok(sp.trace(P * Gt) == 6)         # trivial sign: invisible on diagonal
ok(sp.trace(P * Gf) == 3)         # flipped sign: states (1,1), (3,3), (5,5)
surv = {(i, j) for i in range(n) for j in range(n)
        if (P * G)[idx(i, j), idx(i, j)] == 1}
ok(surv == {(0, 0), (2, 2), (4, 4)})
survf = {(i, j) for i in range(n) for j in range(n)
         if (P * Gf)[idx(i, j), idx(i, j)] == 1}
ok(survf == {(1, 1), (3, 3), (5, 5)})

# ---- (ii) M2: a single cut does not determine the other cuts --------
def cut_sum(edges, side):
    return sum(1 for (a, b) in edges if (a in side) != (b in side))
path = [(0, 1), (1, 2), (2, 3)]
star = [(0, 1), (0, 2), (0, 3)]
ok(len(path) == len(star) == 3)               # same edge count
ok(cut_sum(path, {0, 3}) == 2)
ok(cut_sum(star, {0, 3}) == 2)                # agreement at this cut
ok(cut_sum(path, {0, 1}) == 1)
ok(cut_sum(star, {0, 1}) == 2)                # disagreement at another
# over all partitions: the totals agree everywhere, the cut vectors
# agree somewhere and differ somewhere -- neither extreme holds
agree = differ = 0
for r in range(1, 4):
    for combo in itertools.combinations(range(4), r):
        s = set(combo)
        if cut_sum(path, s) == cut_sum(star, s):
            agree += 1
        else:
            differ += 1
ok(agree > 0)
ok(differ > 0)

# ---- (iii) M3: cell substep in four dimensions ----------------------
for Nn in range(1, 5):
    total = Z
    for a in range(Nn):
        ca = (F(a + 1, Nn) ** 3 - F(a, Nn) ** 3) / 3
        for b in range(Nn):
            cb = (F(b + 1, Nn) ** 3 - F(b, Nn) ** 3) / 3
            for c in range(Nn):
                cc = (F(c + 1, Nn) ** 3 - F(c, Nn) ** 3) / 3
                for d in range(Nn):
                    cd = (F(d + 1, Nn) ** 3 - F(d, Nn) ** 3) / 3
                    total += ca * cb * cc * cd
    ok(total == F(1, 81))

# ---- (iv) M4: projected convergence at the third ratio q = 1/4 ------
q = F(1, 4)
for S in range(0, 12):
    partial = sum(q ** s for s in range(S + 1))
    ok(partial == (1 - q ** (S + 1)) / (1 - q))
ok(1 / (1 - q) == F(4, 3))
# projected: sum_k q^(2k)/(2k+1) = artanh(q)/q = 2 ln(5/3) at q = 1/4
LN53 = mp.log(mp.mpf(5) / 3)
proj_val = mp.nsum(lambda k: mp.mpf(1) / 4 ** (2 * k) / (2 * k + 1),
                   [0, mp.inf])
ok(abs(proj_val - 2 * LN53) < mp.mpf(10) ** -40)
LN53_LO = F(510825623765990, 10 ** 15)
LN53_HI = F(510825623765991, 10 ** 15)
ok(mp.mpf(LN53_LO.numerator) / LN53_LO.denominator < LN53
   < mp.mpf(LN53_HI.numerator) / LN53_HI.denominator)
ok(F(4, 3) - 2 * LN53_HI > F(3, 10))    # separation > 3/10
ok(F(4, 3) - 2 * LN53_LO < F(1, 3))     # and < 1/3: a third distinct gap
prev = Z
for K in range(0, 8):
    pk = sum(q ** (2 * k) / F(2 * k + 1) for k in range(K + 1))
    ok(pk > prev)
    ok(mp.mpf(pk.numerator) / pk.denominator < proj_val)
    prev = pk

# ---- (v) M5: zero-mode regulator ratio ------------------------------
L = sp.diag(0, 0, 1, 2)
D = sp.diag(0, 0, 1, sp.Rational(1, 2))
Pz = sp.diag(1, 1, 0, 0)
ok(D * L == sp.eye(4) - Pz)
ok(sp.trace(Pz) == 2)
for m in (sp.Rational(1), sp.Rational(1, 2), sp.Rational(1, 10)):
    Deq = sp.diag(1 / m, 1 / m, 1, sp.Rational(1, 2))
    Leq = sp.diag(m, m, 1, 2)
    ok(Deq * Leq == sp.eye(4))
    Drt = sp.diag(1 / m, 1 / (2 * m), 1, sp.Rational(1, 2))
    Lrt = sp.diag(m, 2 * m, 1, 2)
    ok(Drt * Lrt == sp.eye(4))
    ok(Deq[2:, 2:] == Drt[2:, 2:])          # same nonzero block
    ok(Deq[0, 0] == Drt[0, 0])              # first zero entry agrees
    ok(Deq[1, 1] != Drt[1, 1])              # second differs by factor 2
    ok(Drt[1, 1] * 2 == Deq[1, 1])

# ---- (vi) M6: truncation-dependent fixing at the second ratio -------
lam = []
for S in range(4):
    U = sum(F(1, 3) ** s for s in range(S + 1))
    Pk = sum(F(1, 3) ** (2 * k) / F(2 * k + 1) for k in range(S + 1))
    lam.append(U / Pk)
ok(lam == [F(1), F(9, 7), F(585, 421), F(4725, 3316)])
ok(len(set(lam)) == 4)                            # all distinct
ok(all(lam[k] < lam[k + 1] for k in range(3)))    # strictly increasing
limit_lam = 1 / mp.log(2)
ok(all(mp.mpf(x.numerator) / x.denominator < limit_lam for x in lam))
# distinct from the q = 1/2 truncation fixings of Section 11.5.7
ok(all(x not in (F(18, 13), F(420, 263), F(12600, 7379)) for x in lam[1:]))

# ---- records ---------------------------------------------------------
REGISTRY = {"m1": "projector-substep-extended-6x6",
            "m2": "separated-single-cut-insufficiency",
            "m3": "cell-substep-closed-4d",
            "m4": "projected-convergence-third-ratio",
            "m5": "separated-zero-mode-regulator-ratio",
            "m6": "separated-truncation-fixing-second-ratio"}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "full_step_closed",
                    "closed_typeII_derivation"}:
        return False
    if rec["format"] != "wst-closed-typeII5-v1":
        return False
    if rec["steps"] != REGISTRY:
        return False
    if rec["full_step_closed"] is not False:
        return False
    if rec["closed_typeII_derivation"] is not False:
        return False
    return rec["status"] == "fifth-pass-substeps-closed"

def honest_records():
    base = {"format": "wst-closed-typeII5-v1",
            "status": "fifth-pass-substeps-closed",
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
r = copy.deepcopy(base); r["format"] = "wst-closed-typeII5-v2"; forged.append(r)
r = copy.deepcopy(base); r["extra"] = 1; forged.append(r)
for rec in forged:
    ok(not check_record(rec))

print(f"verify_typeII_fifth_pass: {CHECKS} checks passed")

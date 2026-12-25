"""Closed Type II steps M1-M6, second pass (Tier T4.4, from T3.4).

Section 11.5.5 and Proposition 11.5b.  Section 11.5.4 closed M2's
algebraic tree substep in the finite retraction model and separated
the other steps.  This suite works the separated forms:

  (i) M1 substep CLOSED in the finite diagonal model: on the
      3x3 (L0, L0bar) state grid, the level-matching projector P
      (diagonal, 1 iff i = j) and the GSO projector G = (1+S)/2
      with S = diag((-1)^i) are both idempotent, they commute,
      the joint projector PG has trace exactly 2 (the states
      (0,0) and (2,2)), and P L0 = P L0bar exactly -- level
      matching and the GSO projection are simultaneously
      implementable in this model, at projector strength only.
  (ii) M5 substep CLOSED on the nonzero-mode subspace: for
      L0 = diag(0, 1, 2), the pseudoinverse propagator
      Delta = diag(0, 1, 1/2) satisfies Delta L0 = L0 Delta =
      1 - P_zero exactly, so the propagator-via-inverse
      construction works precisely after the zero mode is
      projected out (Section 11.5.4 located the obstruction at
      exactly this zero mode).
  (iii) M3 finite analogue CLOSED at cell strength: the exact
      integral of x^2 over [0,1] is 1/3, and its value computed
      as a sum of exact cell integrals is 1/3 for every
      subdivision into N = 1..12 equal cells -- subdivision
      invariance in one dimension is bookkeeping, which locates
      M3's difficulty in the continuum/moduli data, not in cell
      arithmetic.
  (iv) M4 separated further: sewing traces with and without the
      level-matching projector differ exactly -- at q = 1/2 with
      weights 1/(i+j+1), the unprojected trace and the projected
      trace are distinct rationals -- so a sewing computation
      that omits P computes a different number, not an
      approximation to the projected one.
  (v) M6 separated from M1/M5: the projector and propagator
      identities above are independent of the pairing
      normalisation lambda, while the residue lambda * R0
      (R0 = the projected trace, nonzero) takes distinct values
      at lambda = 1 and lambda = 2 -- closing the M1 and M5
      substeps cannot fix the normalisation.

A `wst-closed-typeII2-v1` record may assert this second pass only
with status "second-pass-two-substeps-closed", the step registry
{m1: "projector-substep-closed", m2: "algebraic-tree-substep-closed",
m3: "cell-substep-closed", m4: "separated", m5:
"nonzero-mode-substep-closed", m6: "separated"}, and
full_step_closed False and closed_typeII_derivation False.
"""
from fractions import Fraction as F
import copy

import sympy as sp

CHECKS = 0

def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond

# state grid (i, j), i,j in 0..2, index i*3+j
STATES = [(i, j) for i in range(3) for j in range(3)]
def diag_mat(vals):
    return sp.diag(*vals)

P = diag_mat([1 if i == j else 0 for (i, j) in STATES])
L0 = diag_mat([i for (i, j) in STATES])
L0b = diag_mat([j for (i, j) in STATES])
S = diag_mat([(-1) ** i for (i, j) in STATES])
I9 = sp.eye(9)
G = (I9 + S) / 2

# ---- (i) M1 joint projector substep ---------------------------------
ok(P * P == P)
ok(G * G == G)
ok(S * S == I9)
ok(P * G == G * P)
ok(P.trace() == 3)
ok(G.trace() == 6)  # six states with i even among nine
PG = P * G
ok(PG * PG == PG)
ok(PG.trace() == 2)  # (0,0) and (2,2)
ok(P * L0 == P * L0b)  # level matching on the range of P
ok(P * L0 == diag_mat([i if i == j else 0 for (i, j) in STATES]))
# the joint projector keeps exactly the two claimed states
kept = [(i, j) for (i, j) in STATES if PG[3 * i + j, 3 * i + j] == 1]
ok(kept == [(0, 0), (2, 2)])
# a GSO sign that is trivial on the diagonal: S' = diag((-1)^(i+j))
# equals +1 on every level-matched state (i + j = 2i is even), so
# its joint trace is 3 -- the choice of GSO data matters, and some
# choices are invisible after level matching
S2 = diag_mat([(-1) ** (i + j) for (i, j) in STATES])
G2 = (I9 + S2) / 2
ok((P * G2).trace() == 3)
# flipping the working GSO sign changes the joint count exactly:
# with S'' = diag((-1)^(i+1)) only (1,1) survives the joint projector
S3 = diag_mat([(-1) ** (i + 1) for (i, j) in STATES])
G3 = (I9 + S3) / 2
ok((P * G3).trace() == 1)  # only (1,1): the GSO choice is data

# ---- (ii) M5 nonzero-mode propagator substep ------------------------
L = sp.diag(0, 1, 2)
Delta = sp.diag(0, 1, sp.Rational(1, 2))
Pzero = sp.diag(1, 0, 0)
ok(Delta * L == sp.eye(3) - Pzero)
ok(L * Delta == sp.eye(3) - Pzero)
ok(Delta * L * Delta == Delta)  # pseudoinverse identity
# and no exact inverse exists: det L = 0
ok(L.det() == 0)

# ---- (iii) M3 cell subdivision invariance ---------------------------
for N in range(1, 13):
    total = sum(F((k + 1) ** 3 - k ** 3, 3 * N ** 3) for k in range(N))
    ok(total == F(1, 3))
    ok(sum(F(1, N) for _ in range(N)) == 1)  # cell lengths sum to 1

# ---- (iv) M4 projected vs unprojected sewing trace ------------------
q = F(1, 2)
def w(i, j):
    return F(1, i + j + 1)
unproj = sum(w(i, j) * q ** (i + j) for (i, j) in STATES)
proj = sum(w(i, i) * q ** (2 * i) for i in range(3))
ok(unproj == F(1) + F(1, 2) * F(1, 2) + F(1, 3) * F(1, 4)
   + F(1, 2) * F(1, 2) + F(1, 3) * F(1, 4) + F(1, 4) * F(1, 8)
   + F(1, 3) * F(1, 4) + F(1, 4) * F(1, 8) + F(1, 5) * F(1, 16))
ok(proj == F(1) + F(1, 3) * F(1, 4) + F(1, 5) * F(1, 16))
ok(proj == F(263, 240))
ok(unproj != proj)
ok(unproj - proj > 0)

# ---- (v) M6 normalisation separation --------------------------------
R0 = proj
ok(R0 != 0)
res = {lam: lam * R0 for lam in (F(1), F(2), F(1, 2))}
ok(len(set(res.values())) == 3)
# projector/propagator identities carry no lambda: they hold as
# stated for every lambda because lambda never enters them; the
# residue is the only lambda-bearing quantity in this model
for lam in (F(1), F(2), F(1, 2)):
    ok(lam * (Delta * L) == lam * (sp.eye(3) - Pzero))

# ---- records ---------------------------------------------------------
REGISTRY = {"m1": "projector-substep-closed",
            "m2": "algebraic-tree-substep-closed",
            "m3": "cell-substep-closed",
            "m4": "separated",
            "m5": "nonzero-mode-substep-closed",
            "m6": "separated"}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "full_step_closed",
                    "closed_typeII_derivation"}:
        return False
    if rec["format"] != "wst-closed-typeII2-v1":
        return False
    if rec["steps"] != REGISTRY:
        return False
    if rec["full_step_closed"] is not False:
        return False
    if rec["closed_typeII_derivation"] is not False:
        return False
    return rec["status"] == "second-pass-two-substeps-closed"

def honest_records():
    base = {"format": "wst-closed-typeII2-v1",
            "status": "second-pass-two-substeps-closed",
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
r = copy.deepcopy(base); r["steps"]["m4"] = "closed"; forged.append(r)
r = copy.deepcopy(base); r["steps"]["m6"] = "closed"; forged.append(r)
r = copy.deepcopy(base); r["steps"]["m1"] = "closed"; forged.append(r)
r = copy.deepcopy(base); del r["steps"]["m3"]; forged.append(r)
r = copy.deepcopy(base); r["format"] = "wst-closed-typeII2-v2"; forged.append(r)
r = copy.deepcopy(base); r["extra"] = 1; forged.append(r)
for rec in forged:
    ok(not check_record(rec))

print(f"verify_typeII_second_pass: {CHECKS} checks passed")

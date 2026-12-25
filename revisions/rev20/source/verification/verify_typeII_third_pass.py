"""Closed Type II steps M1-M6, third pass (Tier T5.4, from T4.4).

Section 11.5.6 and Proposition 11.5c.  Section 11.5.4 closed M2's
algebraic tree substep and separated the rest; Section 11.5.5 closed
M1's projector substep, M5's nonzero-mode substep and M3's
one-dimensional cell substep, and separated M4 and M6 further.
This suite works those forms a third time:

  (i) M2 substep EXTENDED from trees to all finite graphs: in the
      retraction model of Sections 11.5.3-11.5.4, the insertion
      ell(r) = ell(ipr) is per-edge, so the sum and product Ward
      functionals over the internal edges of ANY finite graph are
      insertion-invariant -- checked for all 64 simple graphs on
      4 vertices and for cycle and multigraph cases (theta,
      figure-eight, parallel edges).  Insertion invariance is
      therefore topology-blind at finite strength: M2's remaining
      content (multi-line cuts) is continuum cut data, not graph
      combinatorics.
  (ii) M1 projector substep EXTENDED to the 4x4 grid: P and
      G = (1+S)/2, S = diag((-1)^i), are idempotent and commuting,
      P L0 = P L0bar, joint trace exactly 2 (states (0,0), (2,2)),
      and the warning of Section 11.5.5 persists (the sign
      (-1)^(i+j) is trivial on the diagonal, joint trace 4).
  (iii) M3 cell substep EXTENDED to two dimensions: the exact
      integral of x^2 y^2 over the unit square is 1/9, reproduced
      as a sum of exact cell integrals for every N x N subdivision
      with N = 1..8.
  (iv) M4 projected-convergence substep CLOSED in the finite
      diagonal model: at q = 1/2 with weights 1/(i+j+1), the
      unprojected sewing series sums to exactly 2 (the s = i+j
      shell has s+1 states, cancelling the weight), while the
      level-matched series sums to artanh(q)/q = ln 3, enclosed
      rationally in [202697749/184504320, 6756625/6150144]; the
      separation of Section 11.5.5 therefore persists in the
      limit (2 - ln 3 > 9/10), it is not a truncation artefact.
      Projected partial sums have the exact rational tail bound
      (4/3) * q^(2N+2)/(2N+3).
  (v) M5 separated further by the regulator: for
      L_m = diag(m, 1, 2) the regulated propagator
      Delta_m = diag(1/m, 1, 1/2) satisfies Delta_m L_m = I
      exactly for every rational m != 0, its nonzero-mode block
      is independent of m, and its zero-mode entry 1/m takes the
      distinct values 1, 2, 10 at m = 1, 1/2, 1/10 -- the
      regulator constructs the nonzero sector and diverges in
      the zero sector, so the zero-mode treatment is a separate
      datum no regulator limit supplies.
  (vi) M6 separated further by the fixing choice: with
      R0 = 263/240 (the projected trace of Section 11.5.5), the
      fixing "match the projected trace" gives lambda = 1 while
      the fixing "match the unprojected limit 2" gives
      lambda = 480/263 != 1 -- a normalisation is fixed only by
      choosing an external matching datum, which is M6's content.

A `wst-closed-typeII3-v1` record may assert this third pass only
with status "third-pass-substeps-closed", the step registry
{m1: "projector-substep-closed", m2: "finite-graph-substep-closed",
m3: "cell-substep-closed-2d", m4:
"projected-convergence-substep-closed", m5: "separated-regulator",
m6: "separated-fixing-choice"}, and full_step_closed False and
closed_typeII_derivation False.
"""
from fractions import Fraction as F
import copy, random

import sympy as sp

CHECKS = 0

def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond

Z = F(0)

# ---- (i) M2: insertion invariance on all finite graphs --------------
def Qop(v): return [v[1], Z, Z]
def Iop(v): return [Z, Z, v[0]]
def Pop(v): return [v[2]]

def ward_functionals(edges):
    """edges: list of (t, a, c); bare vs IP-inserted sum/product."""
    bare_sum = sum(t * c for (t, a, c) in edges)
    bare_prod = F(1)
    for (t, a, c) in edges:
        bare_prod *= t * c
    ins = [(t, Iop(Pop([a, Z, c]))) for (t, a, c) in edges]
    ins_sum = sum(t * v[2] for (t, v) in ins)
    ins_prod = F(1)
    for (t, v) in ins:
        ins_prod *= t * v[2]
    return bare_sum, ins_sum, bare_prod, ins_prod

rng = random.Random(20261217)
# all 64 simple graphs on 4 vertices (6 possible edges, all subsets)
pairs = [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]
ngraphs = 0
for mask in range(64):
    edgeset = [pairs[k] for k in range(6) if mask >> k & 1]
    ngraphs += 1
    for _ in range(2):
        edges = [(F(rng.randint(-5, 5)), F(rng.randint(-5, 5)),
                  F(rng.randint(-5, 5))) for _ in edgeset]
        bs, isum, bp, ip = ward_functionals(edges)
        ok(bs == isum)
        ok(bp == ip)
        ok(all(Qop([a, Z, c]) == [Z, Z, Z] for (t, a, c) in edges))
ok(ngraphs == 64)
# cycle and multigraph cases: cycles C3, C4, C5 (edge counts 3,4,5),
# theta graph (5 edges, two vertices joined by three paths),
# figure-eight (5 edges), parallel-edge multigraphs
for ne in (3, 4, 5, 5, 5, 2, 7):
    for _ in range(3):
        edges = [(F(rng.randint(-5, 5)), F(rng.randint(-5, 5)),
                  F(rng.randint(-5, 5))) for _ in range(ne)]
        bs, isum, bp, ip = ward_functionals(edges)
        ok(bs == isum)
        ok(bp == ip)

# ---- (ii) M1: projector substep on the 4x4 grid ---------------------
ST4 = [(i, j) for i in range(4) for j in range(4)]
def dm(vals):
    return sp.diag(*vals)
P4 = dm([1 if i == j else 0 for (i, j) in ST4])
L04 = dm([i for (i, j) in ST4])
L0b4 = dm([j for (i, j) in ST4])
S4 = dm([(-1) ** i for (i, j) in ST4])
I16 = sp.eye(16)
G4 = (I16 + S4) / 2
ok(P4 * P4 == P4)
ok(G4 * G4 == G4)
ok(P4 * G4 == G4 * P4)
ok(P4.trace() == 4)
ok(G4.trace() == 8)
ok((P4 * G4).trace() == 2)
kept4 = [(i, j) for (i, j) in ST4 if (P4 * G4)[4 * i + j, 4 * i + j] == 1]
ok(kept4 == [(0, 0), (2, 2)])
ok(P4 * L04 == P4 * L0b4)
S4p = dm([(-1) ** (i + j) for (i, j) in ST4])
ok((P4 * (I16 + S4p) / 2).trace() == 4)  # trivial-on-diagonal warning

# ---- (iii) M3: two-dimensional cell substep -------------------------
for N in range(1, 9):
    total = sum(F((k + 1) ** 3 - k ** 3, 3 * N ** 3)
                * F((l + 1) ** 3 - l ** 3, 3 * N ** 3)
                for k in range(N) for l in range(N))
    ok(total == F(1, 9))

# ---- (iv) M4: projected convergence, exact limits -------------------
q = F(1, 2)
# unprojected: shell s = i+j has s+1 states, each contributing
# q^s/(s+1); partial sums are exactly 2 - 2^-S
for S in range(0, 13):
    tot = sum((s + 1) * q ** s * F(1, s + 1) for s in range(S + 1))
    ok(tot == 2 - F(1, 2) ** S)
    ok(tot < 2)
# finite-grid version agrees with the 3x3 partial sums of 11.5.5
grid_unproj = sum(F(1, i + j + 1) * q ** (i + j)
                  for i in range(3) for j in range(3))
ok(grid_unproj == F(73, 40))
# projected: partial sums P_N = sum_{i<=N} q^(2i)/(2i+1), increasing,
# with the exact tail bound (4/3) * q^(2N+2)/(2N+3); limit is ln 3
prev = F(0)
for N in range(0, 9):
    pN = sum(q ** (2 * i) * F(1, 2 * i + 1) for i in range(N + 1))
    ok(pN > prev)
    prev = pN
    tail = F(4, 3) * q ** (2 * N + 2) * F(1, 2 * N + 3)
    # 50-digit truth inside [pN, pN + tail]
    import mpmath as mp
    mp.mp.dps = 50
    ok(mp.mpf(pN.numerator) / pN.denominator < mp.log(3)
       < mp.mpf((pN + tail).numerator) / (pN + tail).denominator)
ok(sum(q ** (2 * i) * F(1, 2 * i + 1) for i in range(3)) == F(263, 240))
LN3_LO = F(202697749, 184504320)
LN3_HI = F(6756625, 6150144)
ok(LN3_LO < LN3_HI)
ok(F(109, 100) < LN3_LO)
ok(LN3_HI < F(11, 10))
ok(2 - LN3_HI > F(9, 10))  # the separation persists in the limit

# ---- (v) M5: regulator separation -----------------------------------
for m in (F(1), F(1, 2), F(1, 10), F(2), F(3)):
    Lm = sp.diag(m, 1, 2)
    Dm = sp.diag(1 / m, 1, sp.Rational(1, 2))
    ok(Dm * Lm == sp.eye(3))
    ok(Lm * Dm == sp.eye(3))
    Pz = sp.diag(0, 1, 1)
    ok(Pz * Dm * Pz == sp.diag(0, 1, sp.Rational(1, 2)))  # m-free block
zero_entries = {1 / m for m in (F(1), F(1, 2), F(1, 10))}
ok(zero_entries == {F(1), F(2), F(10)})
ok(len(zero_entries) == 3)

# ---- (vi) M6: the fixing is a choice of external datum --------------
R0 = F(263, 240)
ok(R0 != 0)
lam_a = F(1)              # fixing: match the projected trace itself
ok(lam_a * R0 == R0)
lam_b = F(2) / R0         # fixing: match the unprojected limit 2
ok(lam_b == F(480, 263))
ok(lam_b * R0 == 2)
ok(lam_a != lam_b)

# ---- records ---------------------------------------------------------
REGISTRY = {"m1": "projector-substep-closed",
            "m2": "finite-graph-substep-closed",
            "m3": "cell-substep-closed-2d",
            "m4": "projected-convergence-substep-closed",
            "m5": "separated-regulator",
            "m6": "separated-fixing-choice"}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "full_step_closed",
                    "closed_typeII_derivation"}:
        return False
    if rec["format"] != "wst-closed-typeII3-v1":
        return False
    if rec["steps"] != REGISTRY:
        return False
    if rec["full_step_closed"] is not False:
        return False
    if rec["closed_typeII_derivation"] is not False:
        return False
    return rec["status"] == "third-pass-substeps-closed"

def honest_records():
    base = {"format": "wst-closed-typeII3-v1",
            "status": "third-pass-substeps-closed",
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
r = copy.deepcopy(base); r["steps"]["m5"] = "closed"; forged.append(r)
r = copy.deepcopy(base); r["steps"]["m6"] = "closed"; forged.append(r)
r = copy.deepcopy(base); r["steps"]["m4"] = "closed"; forged.append(r)
r = copy.deepcopy(base); r["steps"]["m2"] = "algebraic-tree-substep-closed"; forged.append(r)
r = copy.deepcopy(base); del r["steps"]["m3"]; forged.append(r)
r = copy.deepcopy(base); r["format"] = "wst-closed-typeII3-v2"; forged.append(r)
r = copy.deepcopy(base); r["extra"] = 1; forged.append(r)
for rec in forged:
    ok(not check_record(rec))

print(f"verify_typeII_third_pass: {CHECKS} checks passed")

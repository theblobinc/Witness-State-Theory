#!/usr/bin/env python3
"""DUO Lab step 132 (2026-12-21, ANCHORED): permanent plateau.
For the concrete pivot-list stack rank (step 130), permanent
plateau at depth k is EQUIVALENT to every later pivot block being
empty; D_unresolved then freezes permanently. This discharges
step 131's named Lean target (permanent-plateau form) for the
defined rank. Idempotent; restored on failure. Core Lean 4.35.0."""
import os, json, subprocess, re
from fractions import Fraction
import random
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
MATH = "/datastore2/xavi-wg/math"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {}
def w(rel, text):
    p = os.path.join(LAB, rel); os.makedirs(os.path.dirname(p), exist_ok=True)
    open(p, "w").write(text)
def rd(rel): return open(os.path.join(LAB, rel)).read()
def lean_run(rel):
    r = subprocess.run([LEAN, rel], cwd=LAB, capture_output=True, text=True)
    return r.returncode, (r.stdout + r.stderr)
try:
    prev = json.loads(rd("results/step131_receipt.json"))
    R["step131_dim135_status_verified"] = prev.get("dim135_status")
    R["step131_wl131_status_verified"] = prev.get("wl131_status")
except Exception as e:
    R["step131_receipt_read_error"] = str(e)

DIM_ADD = r'''
-- Step 132: permanent plateau for the concrete pivot stack.
-- Rank frozen at every later depth iff every later pivot block
-- is empty; D_unresolved then freezes permanently.

-- Theorem 136a (all later blocks empty freeze the rank forever).
theorem stackRank_stable_all_of_empty (blocks : Nat -> List Nat)
    (k : Nat) (hall : forall j, k <= j -> blocks j = []) (m : Nat) :
    stackRank blocks (k + m) = stackRank blocks k := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hb : blocks (k + m) = [] := hall (k + m) (by omega)
    have hstep : stackRank blocks (k + m + 1) =
        stackRank blocks (k + m) :=
      stackRank_stable_of_empty blocks (k + m) hb
    have heq : k + (m + 1) = k + m + 1 := by omega
    rw [heq, hstep, ih]

-- Theorem 136b (permanent D freeze).
theorem stackRank_unresolved_stable_all_of_empty (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat)
    (hall : forall j, k <= j -> blocks j = []) (m : Nat) :
    dUnresolved n (stackRank blocks (k + m)) =
      dUnresolved n (stackRank blocks k) := by
  rw [stackRank_stable_all_of_empty blocks k hall m]

-- Theorem 136c (permanent plateau forces every later block empty).
theorem blocks_empty_of_stackRank_plateau (blocks : Nat -> List Nat)
    (k : Nat)
    (hplat : forall m, stackRank blocks (k + m) =
      stackRank blocks k) :
    forall j, k <= j -> blocks j = [] := by
  intro j hj
  have h1 : stackRank blocks (j + 1) = stackRank blocks k := by
    have hh := hplat (j - k + 1)
    rwa [show k + (j - k + 1) = j + 1 by omega] at hh
  have h2 : stackRank blocks j = stackRank blocks k := by
    have hh := hplat (j - k)
    rwa [show k + (j - k) = j by omega] at hh
  have hsucc : stackRank blocks (j + 1) =
      stackRank blocks j + (blocks j).length :=
    stackRank_succ blocks j
  rw [h1, h2] at hsucc
  have hlen : (blocks j).length = 0 := by omega
  cases hbj : blocks j with
  | nil => rfl
  | cons a l => rw [hbj] at hlen; simp at hlen

-- Theorem 136d (permanent plateau equivalence).
theorem stackRank_plateau_iff (blocks : Nat -> List Nat) (k : Nat) :
    (forall m, stackRank blocks (k + m) = stackRank blocks k) <->
      (forall j, k <= j -> blocks j = []) :=
  ⟨blocks_empty_of_stackRank_plateau blocks k,
   fun hall m => stackRank_stable_all_of_empty blocks k hall m⟩
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "stackRank_plateau_iff" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.stackRank_stable_all_of_empty
#print axioms DuoProj.stackRank_unresolved_stable_all_of_empty
#print axioms DuoProj.blocks_empty_of_stackRank_plateau
#print axioms DuoProj.stackRank_plateau_iff
"""
w("lean/AxiomCheck136.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck136.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim136_status"] = "FAILED-restored"
else:
    R["dim136_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:1000]
R["dim_lean_err"] = out[:900]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step132_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
-- WL132 permanent-plateau mirror.

-- WL132a (all later blocks empty freeze the Lie-side rank forever).
theorem wl132_stackRank_stable_all_of_empty
    (blocks : Nat -> List Nat) (k : Nat)
    (hall : forall j, k <= j -> blocks j = []) (m : Nat) :
    wlStackRank blocks (k + m) = wlStackRank blocks k := by
  induction m with
  | zero => simp [wlStackRank, wlPivotStack]
  | succ m ih =>
    have hb : blocks (k + m) = [] := hall (k + m) (by omega)
    have hstep : wlStackRank blocks (k + m + 1) =
        wlStackRank blocks (k + m) :=
      wl131_stackRank_stable_of_empty blocks (k + m) hb
    have heq : k + (m + 1) = k + m + 1 := by omega
    rw [heq, hstep, ih]

-- WL132b (permanent plateau equivalence, Lie side).
theorem wl132_plateau_iff (blocks : Nat -> List Nat) (k : Nat) :
    (forall m, wlStackRank blocks (k + m) =
      wlStackRank blocks k) <->
      (forall j, k <= j -> blocks j = []) := by
  constructor
  · intro hplat j hj
    have h1 : wlStackRank blocks (j + 1) = wlStackRank blocks k := by
      have hh := hplat (j - k + 1)
      rwa [show k + (j - k + 1) = j + 1 by omega] at hh
    have h2 : wlStackRank blocks j = wlStackRank blocks k := by
      have hh := hplat (j - k)
      rwa [show k + (j - k) = j by omega] at hh
    have hsucc : wlStackRank blocks (j + 1) =
        wlStackRank blocks j + (blocks j).length :=
      wl130_stackRank_succ blocks j
    rw [h1, h2] at hsucc
    have hlen : (blocks j).length = 0 := by omega
    cases hbj : blocks j with
    | nil => rfl
    | cons a l => rw [hbj] at hlen; simp at hlen
  · intro hall m
    exact wl132_stackRank_stable_all_of_empty blocks k hall m
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl132_plateau_iff" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl132_stackRank_stable_all_of_empty
#print axioms WitnessedLie.wl132_plateau_iff
"""
w("lean/WitnessedLie/AxiomCheckWL132.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL132.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl132_status"] = "FAILED-restored"
else:
    R["wl132_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:1000]
R["wl_lean_err"] = lout[:900]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step132_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
def echelon_pivots(rows, n):
    M = [row[:] for row in rows]; pivs = []; r_ = 0
    for c in range(n):
        piv = next((i for i in range(r_, len(M)) if M[i][c] != 0), None)
        if piv is None: continue
        M[r_], M[piv] = M[piv], M[r_]
        pv = M[r_][c]
        M[r_] = [v / pv for v in M[r_]]
        for i in range(len(M)):
            if i != r_ and M[i][c] != 0:
                f = M[i][c]; M[i] = [a - f * b for a, b in zip(M[i], M[r_])]
        pivs.append(c); r_ += 1
        if r_ == len(M): break
    return pivs
def stack_ranks_blocks(A, P, kmax):
    n = len(A)
    def mm(X, Y): return [[sum(X[i][t] * Y[t][j] for t in range(n)) for j in range(n)] for i in range(len(X))]
    rows = []; Ak = [[Fraction(1 if i == j else 0) for j in range(n)] for i in range(n)]
    blocks = []; ranks = [0]; prev = []
    for k in range(kmax):
        rows = rows + [row[:] for row in mm(P, Ak)]
        pivs = echelon_pivots(rows, n)
        blocks.append([c for c in pivs if c not in prev]); prev = pivs
        ranks.append(len(pivs)); Ak = mm(A, Ak)
    return ranks, blocks
F = Fraction
random.seed(132)
ok_fwd = ok_bwd = ok_D = ok_iff = True
for n in (2, 3, 4):
    for _ in range(8):
        A = [[F(random.randint(-2, 2)) for _ in range(n)] for _ in range(n)]
        P = [[F(1 if j == 0 else 0) for j in range(n)]]
        ranks, blocks = stack_ranks_blocks(A, P, 2 * n + 2)
        D = len(ranks) - 1
        for k in range(D):
            plateau = all(ranks[k + m] == ranks[k] for m in range(D - k))
            empty = all(len(blocks[j]) == 0 for j in range(k, D))
            if plateau != empty: ok_iff = False
            if empty and not plateau: ok_fwd = False
            if plateau and not empty: ok_bwd = False
            if plateau and any((n - ranks[k + m]) != (n - ranks[k]) for m in range(D - k)): ok_D = False
check("permanent plateau (1) plateau at k (all later depths in window) iff all later blocks empty, 24 random systems", ok_iff)
check("permanent plateau (2) all-later-empty implies rank frozen at every later depth", ok_fwd)
check("permanent plateau (3) permanent plateau implies every later block empty (converse)", ok_bwd)
check("permanent plateau (4) permanent plateau freezes D_unresolved at every later depth", ok_D)
sr, sb = stack_ranks_blocks([[F(0),F(1)],[F(1),F(0)]], [[F(1),F(0)]], 6)
check("permanent plateau (5) swap2: plateau from k=2, blocks empty from 2, D frozen at 0", sr[2:] == [2]*5 and all(len(b) == 0 for b in sb[2:]))
ir, ib = stack_ranks_blocks([[F(1 if i==j else 0) for j in range(3)] for i in range(3)], [[F(1),F(0),F(0)]], 6)
check("permanent plateau (6) identity3: plateau from k=1 below full rank, D frozen at 2 (unresolved plateau, not reconstruction)", ir[1:] == [1]*6 and (3 - ir[1]) == 2)
zr, zb = stack_ranks_blocks([[F(0),F(1),F(0)],[F(0),F(0),F(1)],[F(1),F(0),F(0)]], [[F(1),F(0),F(0)]], 6)
check("permanent plateau (7) 3-cycle: no plateau before k=3, permanent plateau at full rank from k=3", zr[:4] == [0,1,2,3] and zr[3:] == [3]*4)
# Negative control: a single empty block does NOT by itself give a
# permanent plateau in the abstract pivot model (blocks are data).
blocks_nc = [[0], [], [1], []]
ranks_nc = [0]
for b in blocks_nc: ranks_nc.append(ranks_nc[-1] + len(b))
check("permanent plateau (8) negative control: one empty block with a later nonempty block is not a permanent plateau (abstract model)", ranks_nc == [0,1,1,2,2] and not all(ranks_nc[1+m] == ranks_nc[1] for m in range(4)))
npass = sum(1 for _, c in tests if c)
R["step132_tests"] = {"pass": npass, "fail": len(tests) - npass, "detail": {n: c for n, c in tests}}
w("results/step132_checks.json", json.dumps(R["step132_tests"], indent=2))
w("tests/test_step132_checks.py",
  "# generated by duo_step132.py; counts in results/step132_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 129 (correction) — 2026-12-21 (step 132 correction: permanent plateau equivalence; WL132)
- Verdict: ANCHORED — priority temporal-reconstruction theorem:
  step 131's named Lean target, the permanent-plateau form for
  the concrete pivot-list stack rank, now discharged as an
  EQUIVALENCE (136d): rank frozen at every later depth iff
  every later pivot block is empty; the forward direction
  (136c) extracts block emptiness from plateau via
  stackRank_succ, the backward direction (136a) is induction
  on the depth offset; D_unresolved freezes permanently (136b).
  Scope honestly stated: for observability stacks, one empty
  block forcing all later blocks empty is the Cayley-Hamilton /
  row-space fact, verified computationally in step 131; in the
  abstract pivot model a single empty block does NOT suffice
  (negative control, check 8). (First step-132 run FAILED-restored
  on both files: List.length_eq_zero is not a core Lean 4.35.0
  constant; fixed by a cases argument on the block list.)
- Step-131 verification: dim135 {R.get('step131_dim135_status_verified')},
  wl131 {R.get('step131_wl131_status_verified')} (receipt read
  back at the start of this run).
- Dimensional Lean 136: stackRank_stable_all_of_empty +
  stackRank_unresolved_stable_all_of_empty +
  blocks_empty_of_stackRank_plateau + stackRank_plateau_iff.
  Status: {R['dim136_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL132: wl132_stackRank_stable_all_of_empty +
  wl132_plateau_iff. Status: {R['wl132_status']}; compile rc
  {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']}, sorry token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS (results/step132_checks.json)
  — plateau iff later-blocks-empty on 24 random systems;
  swap2 / identity3 (unresolved plateau, D frozen at 2) /
  3-cycle exact; abstract negative control. Computationally
  verified within stated bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: the abstract ideal form of the centre preimage, or a
  Lean Gaussian-elimination pivot construction (blocks from
  rows, so one empty block provably forces later emptiness);
  S54.1 still UNRESOLVED.
"""
if "step 132 correction: permanent plateau" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step132_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

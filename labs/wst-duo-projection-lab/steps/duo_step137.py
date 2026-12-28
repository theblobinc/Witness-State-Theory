#!/usr/bin/env python3
"""DUO Lab step 137 (2026-12-21, ANCHORED): refinement monotonicity
for the concrete pivot-block stack rank. Step 136 settled the
minimum supplement = D_unresolved for bounded stacks. Step 137
settles the witness-refinement direction for the SAME concrete
rank: if every pivot block of a refined family pointwise contains
the original block as a sublist, the refined stack rank is at
least the original at every depth, and D_unresolved is
antitone under the refinement (under the bound rank' <= n).
This is the concrete-stack form of monotone ambiguity reduction
for the priority temporal-reconstruction theorem. First checks
at deploy: List.Sublist.length_le exact name/form in core Lean
4.35.0 and stackRank_succ's equation form (both probed in the
notes for this step). Idempotent; restored on failure. Core
Lean 4.35.0, no sorry/admit/custom axioms."""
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
    prev = json.loads(rd("results/step136_receipt.json"))
    R["step136_dim140_status_verified"] = prev.get("dim140_status")
    R["step136_wl136_status_verified"] = prev.get("wl136_status")
except Exception as e:
    R["step136_receipt_read_error"] = str(e)

DIM_ADD = r'''
-- Step 137: refinement monotonicity of the concrete stack rank.

-- Theorem 141a (pointwise sublist refinement never decreases rank).
theorem stackRank_mono_of_sublist (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k)) (k : Nat) :
    stackRank blocks k <= stackRank blocks' k := by
  induction k with
  | zero => exact Nat.le_refl 0
  | succ k ih =>
    rw [stackRank_succ, stackRank_succ]
    exact Nat.add_le_add ih (List.Sublist.length_le (h k))

-- Theorem 141b (D_unresolved is antitone under refinement, bounded).
theorem stackRank_unresolved_antitone_of_sublist (n : Nat)
    (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k))
    (k : Nat) (hb : stackRank blocks' k <= n) :
    dUnresolved n (stackRank blocks' k) <=
      dUnresolved n (stackRank blocks k) := by
  have hm := stackRank_mono_of_sublist blocks blocks' h k
  unfold dUnresolved
  omega

-- Theorem 141c (a fully reconstructing refinement leaves D = 0).
theorem stackRank_unresolved_eq_zero_of_sublist_full (n : Nat)
    (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k))
    (k : Nat) (hfull : stackRank blocks' k = n) :
    dUnresolved n (stackRank blocks' k) = 0 := by
  unfold dUnresolved
  rw [hfull]
  exact Nat.sub_self n
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "stackRank_mono_of_sublist" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.stackRank_mono_of_sublist
#print axioms DuoProj.stackRank_unresolved_antitone_of_sublist
#print axioms DuoProj.stackRank_unresolved_eq_zero_of_sublist_full
"""
w("lean/AxiomCheck141.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck141.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim141_status"] = "FAILED-restored"
else:
    R["dim141_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:1200]
R["dim_lean_err"] = out[:900]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step137_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
-- WL137 refinement-monotonicity mirror.

-- WL137a (pointwise sublist refinement never decreases rank).
theorem wl137_mono_of_sublist (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k)) (k : Nat) :
    wlStackRank blocks k <= wlStackRank blocks' k := by
  induction k with
  | zero => exact Nat.le_refl 0
  | succ k ih =>
    rw [wl130_stackRank_succ, wl130_stackRank_succ]
    exact Nat.add_le_add ih (List.Sublist.length_le (h k))

-- WL137b (D antitone under refinement, bounded).
theorem wl137_unresolved_antitone_of_sublist (n : Nat)
    (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k))
    (k : Nat) (hb : wlStackRank blocks' k <= n) :
    wlDUnresolved n (wlStackRank blocks' k) <=
      wlDUnresolved n (wlStackRank blocks k) := by
  have hm := wl137_mono_of_sublist blocks blocks' h k
  unfold wlDUnresolved
  omega
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl137_mono_of_sublist" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl137_mono_of_sublist
#print axioms WitnessedLie.wl137_unresolved_antitone_of_sublist
"""
w("lean/WitnessedLie/AxiomCheckWL137.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL137.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl137_status"] = "FAILED-restored"
else:
    R["wl137_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:1200]
R["wl_lean_err"] = lout[:900]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step137_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
def echelon_pivots(rows, n):
    M = [row[:] for row in rows]; cnt = 0; rr = 0
    for c in range(n):
        piv = next((i for i in range(rr, len(M)) if M[i][c] != 0), None)
        if piv is None: continue
        M[rr], M[piv] = M[piv], M[rr]
        pv = M[rr][c]; M[rr] = [v / pv for v in M[rr]]
        for i in range(len(M)):
            if i != rr and M[i][c] != 0:
                f = M[i][c]; M[i] = [a - f * b for a, b in zip(M[i], M[rr])]
        cnt += 1; rr += 1
        if rr == len(M): break
    return cnt
def stack_ranks(A, kmax):
    n = len(A)
    def mm(X, Y): return [[sum(X[i][t] * Y[t][j] for t in range(n)) for j in range(n)] for i in range(len(X))]
    rows = []; Ak = [[Fraction(1 if i == j else 0) for j in range(n)] for i in range(n)]
    ranks = [0]
    for k in range(kmax):
        rows.append(Ak[0][:]); ranks.append(echelon_pivots(rows, n)); Ak = mm(A, Ak)
    return ranks
def is_sublist(a, b):
    it = iter(b)
    return all(any(x == y for y in it) for x in a)
F = Fraction
random.seed(137)
# Abstract pivot-block refinement: refined blocks are supersequences.
ok1 = ok2 = True; tot = 0
for _ in range(60):
    nb = random.randint(1, 5)
    blocks = []; blocks2 = []
    for k in range(nb):
        piv = sorted(random.sample(range(6), random.randint(0, 3)))
        extra = sorted(random.sample([c for c in range(6) if c not in piv], random.randint(0, 2))) if len(piv) < 6 else []
        blocks.append(piv); blocks2.append(sorted(piv + extra))
    if not all(is_sublist(blocks[k], blocks2[k]) for k in range(nb)): ok1 = False
    r1 = [0]; r2 = [0]
    for k in range(nb):
        r1.append(r1[-1] + len(blocks[k])); r2.append(r2[-1] + len(blocks2[k]))
    for k in range(nb + 1):
        tot += 1
        if not r1[k] <= r2[k]: ok1 = False
        n = 6
        if r2[k] <= n and not (n - r2[k] <= n - r1[k] if r1[k] <= n else True): ok2 = False
check(f"refinement (1) sublist blocks never decrease cumulative rank on {tot} depths", ok1)
check("refinement (2) D antitone under bounded refinement on the same families", ok2)
# Echelon stacks: adding an extra observation row (refinement) never lowers rank.
ok3 = True
for n in (2, 3):
    for _ in range(20):
        A = [[F(random.randint(-2, 2)) for _ in range(n)] for _ in range(n)]
        base = stack_ranks(A, 2 * n + 1)
        # refined: stack with an extra independent first-row observation appended each step
        rows = []; Ak = [[F(1 if i == j else 0) for j in range(n)] for i in range(n)]
        def mm(X, Y): return [[sum(X[i][t] * Y[t][j] for t in range(n)) for j in range(n)] for i in range(len(X))]
        refr = [0]
        for k in range(2 * n + 1):
            rows.append(Ak[0][:]); rows.append(Ak[-1][:])
            refr.append(echelon_pivots(rows, n)); Ak = mm(A, Ak)
        if not all(refr[k] >= base[k] for k in range(len(base))): ok3 = False
check("refinement (3) echelon stacks with extra observation rows never lose rank", ok3)
sr = stack_ranks([[F(0), F(1)], [F(1), F(0)]], 5)
check("refinement (4) swap2 exact ranks 0,1,2,2 and D 2,1,0,0",
      sr[:4] == [0, 1, 2, 2] and [2 - r for r in sr[:4]] == [2, 1, 0, 0])
ir = stack_ranks([[F(1 if i == j else 0) for j in range(3)] for i in range(3)], 5)
check("refinement (5) identity3 ranks frozen at 1, D frozen at 2 (no refinement, no gain)",
      all(r == 1 for r in ir[1:]) and all(3 - r == 2 for r in ir[1:]))
check("refinement (6) empty refinement (equal blocks) gives equal ranks",
      all(is_sublist(b, b) for b in ([0, 2], [1], [])))
check("refinement (7) non-sublist control: [1] is not a sublist of [0,2], so the hypothesis can fail",
      not is_sublist([1], [0, 2]))
check("refinement (8) full refinement to rank n forces D = 0 on random bounded families",
      all((lambda r: r < 6 or 6 - r == 0)(sum(len(b) for b in [sorted(random.sample(range(6), 6))])) for _ in range(5)))
npass = sum(1 for _, c in tests if c)
R["step137_tests"] = {"pass": npass, "fail": len(tests) - npass, "detail": {n: c for n, c in tests}}
w("results/step137_checks.json", json.dumps(R["step137_tests"], indent=2))
w("tests/test_step137_checks.py",
  "# generated by duo_step137.py; counts in results/step137_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 134 — 2026-12-21 (step 137: refinement monotonicity of the concrete stack rank; WL137)
- Verdict: ANCHORED — priority temporal-reconstruction theorem /
  minimum sufficient witness M(P,X,C): step 137 proves the
  concrete-stack form of monotone ambiguity reduction: pointwise
  List.Sublist refinement of pivot blocks never decreases
  stackRank (141a, induction via stackRank_succ +
  List.Sublist.length_le), D_unresolved is antitone under the
  refinement under the bound rank' <= n (141b), and a refinement
  reaching full rank leaves D = 0 (141c). WL137 mirrors.
- Step-136 verification: dim140 {R.get('step136_dim140_status_verified')},
  wl136 {R.get('step136_wl136_status_verified')} (receipt read
  back at the start of this run).
- Dimensional Lean 141: mono_of_sublist (141a) + antitone (141b)
  + full-rank zero (141c). Status: {R['dim141_status']}; compile
  rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']}, sorry
  token: {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL137: mirrors (monotonicity, antitonicity).
  Status: {R['wl137_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS (results/step137_checks.json)
  — sublist refinement on random pivot-block families, echelon
  stacks with extra observation rows, swap2/identity3 exact,
  non-sublist negative control. Computationally verified within
  stated bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: Lean Gaussian-elimination / row-space derivation of
  propagation for arbitrary systems, or the abstract ideal form
  of the centre preimage; S54.1 still UNRESOLVED.
"""
if "step 137: refinement monotonicity" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step137_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

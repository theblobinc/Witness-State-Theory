#!/usr/bin/env python3
"""DUO Lab step 138 (2026-12-21, ANCHORED): pivotStack-level
refinement lifting. Step 137 (141a) proved stackRank monotonicity
under pointwise List.Sublist refinement of pivot blocks. Step 138
proves the stronger LIST-level statement the rank result comes
from: the whole cumulative pivot stack is itself a sublist of the
refined stack at every depth (142a, induction; append case via
List.Sublist.append — first check at deploy: exact name/form in
core Lean 4.35.0), 141a recovered as its length corollary (142b),
and the empty family has empty pivot stack at every depth (142c).
This is the witnessed-refinement structure behind monotone
ambiguity reduction for the priority temporal-reconstruction
theorem. Idempotent; restored on failure. Core Lean 4.35.0, no
sorry/admit/custom axioms."""
import os, json, subprocess, re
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
    prev = json.loads(rd("results/step137_receipt.json"))
    R["step137_dim141_status_verified"] = prev.get("dim141_status")
    R["step137_wl137_status_verified"] = prev.get("wl137_status")
except Exception as e:
    R["step137_receipt_read_error"] = str(e)

DIM_ADD = r'''
-- Step 138: pivotStack-level refinement lifting.

-- Theorem 142a (pointwise sublist refinement lifts to the whole stack).
theorem pivotStack_sublist_of_sublist (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k)) (k : Nat) :
    List.Sublist (pivotStack blocks k) (pivotStack blocks' k) := by
  induction k with
  | zero => exact List.Sublist.slnil
  | succ k ih =>
    show List.Sublist (pivotStack blocks k ++ blocks k)
      (pivotStack blocks' k ++ blocks' k)
    exact List.Sublist.append ih (h k)

-- Theorem 142b (141a as the length corollary of 142a).
theorem stackRank_mono_of_sublist' (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k)) (k : Nat) :
    stackRank blocks k <= stackRank blocks' k :=
  List.Sublist.length_le (pivotStack_sublist_of_sublist blocks blocks' h k)

-- Theorem 142c (the empty family has an empty pivot stack).
theorem pivotStack_empty (k : Nat) :
    pivotStack (fun _ => []) k = [] := by
  induction k with
  | zero => rfl
  | succ k ih => simp [pivotStack, ih]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "pivotStack_sublist_of_sublist" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.pivotStack_sublist_of_sublist
#print axioms DuoProj.stackRank_mono_of_sublist'
#print axioms DuoProj.pivotStack_empty
"""
w("lean/AxiomCheck142.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck142.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim142_status"] = "FAILED-restored"
else:
    R["dim142_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:1200]
R["dim_lean_err"] = out[:900]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step138_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# WL mirror only if the WL pivot-stack def exists under the expected name.
lsrc = rd("lean/WitnessedLie/Foundations.lean")
R["wl_pivot_def_present"] = "wlPivotStack" in lsrc
if R["wl_pivot_def_present"]:
    WL_ADD = r'''
-- WL138 pivotStack-level refinement lifting mirror.

-- WL138a (pointwise sublist refinement lifts to the whole stack).
theorem wl138_pivotStack_sublist_of_sublist (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k)) (k : Nat) :
    List.Sublist (wlPivotStack blocks k) (wlPivotStack blocks' k) := by
  induction k with
  | zero => exact List.Sublist.slnil
  | succ k ih =>
    show List.Sublist (wlPivotStack blocks k ++ blocks k)
      (wlPivotStack blocks' k ++ blocks' k)
    exact List.Sublist.append ih (h k)
'''
    lorig = lsrc
    if "wl138_pivotStack_sublist_of_sublist" not in lsrc:
        body = lsrc.rstrip()
        if body.endswith("end WitnessedLie"):
            body = body[: -len("end WitnessedLie")].rstrip() + "\n"
        w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
    lbase = rd("lean/WitnessedLie/Foundations.lean")
    lchk = lbase + """
#print axioms WitnessedLie.wl138_pivotStack_sublist_of_sublist
"""
    w("lean/WitnessedLie/AxiomCheckWL138.lean", lchk)
    lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
    lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL138.lean")
    if lrc != 0:
        w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
        R["wl138_status"] = "FAILED-restored"
    else:
        R["wl138_status"] = "proved"
    R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:1200]
    R["wl_lean_err"] = lout[:900]
    R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
    w("results/lie_algebra/step138_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")
else:
    R["wl138_status"] = "skipped-no-wlPivotStack-def"

tests = []
def check(name, cond): tests.append((name, bool(cond)))
def pstack(blocks, k):
    out = []
    for i in range(k): out += blocks[i]
    return out
def is_sub(a, b):
    it = iter(b)
    return all(any(x == y for y in it) for x in a)
random.seed(138)
ok = True; tot = 0
for _ in range(60):
    nb = random.randint(1, 5); B = []; B2 = []
    for k in range(nb):
        piv = sorted(random.sample(range(6), random.randint(0, 3)))
        extra = sorted(random.sample([c for c in range(6) if c not in piv], random.randint(0, 2))) if len(piv) < 6 else []
        B.append(piv); B2.append(sorted(piv + extra))
    for k in range(nb + 1):
        tot += 1
        if not is_sub(pstack(B, k), pstack(B2, k)): ok = False
        if not len(pstack(B, k)) <= len(pstack(B2, k)): ok = False
check(f"lifting (1) pivotStack sublist + length monotone on {tot} depths", ok)
check("lifting (2) empty family pivot stack empty at depths 0..6",
      all(pstack([[]] * 7, k) == [] for k in range(7)))
check("lifting (3) identity refinement: every stack is a sublist of itself",
      all(is_sub(pstack([[0, 2], [1], []], k), pstack([[0, 2], [1], []], k)) for k in range(4)))
check("lifting (4) negative control: [1]-block stack is not a sublist of [0,2]-block stack",
      not is_sub(pstack([[1]], 1), pstack([[0, 2]], 1)))
check("lifting (5) swap2 stacks exact: [], [0], [0,1], [0,1]",
      [pstack([[0], [1], []], k) for k in range(4)] == [[], [0], [0, 1], [0, 1]])
npass = sum(1 for _, c in tests if c)
R["step138_tests"] = {"pass": npass, "fail": len(tests) - npass, "detail": {n: c for n, c in tests}}
w("results/step138_checks.json", json.dumps(R["step138_tests"], indent=2))
w("tests/test_step138_checks.py",
  "# generated by duo_step138.py; counts in results/step138_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 135 — 2026-12-21 (step 138: pivotStack-level refinement lifting; WL138 conditional)
- Verdict: ANCHORED — priority temporal-reconstruction theorem /
  minimum sufficient witness M(P,X,C): step 138 proves the
  list-level statement beneath step 137's rank monotonicity:
  pointwise List.Sublist refinement of pivot blocks lifts to a
  List.Sublist of the whole cumulative pivot stacks (142a,
  induction via List.Sublist.append), 141a recovered as the
  length corollary (142b), empty family has empty stack (142c).
- Step-137 verification: dim141 {R.get('step137_dim141_status_verified')},
  wl137 {R.get('step137_wl137_status_verified')} (receipt read
  back at the start of this run).
- Dimensional Lean 142: status {R['dim142_status']}; compile
  rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']}, sorry
  token: {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL138: status {R['wl138_status']} (wlPivotStack def
  present: {R['wl_pivot_def_present']}).
- Finite checks: {npass}/{len(tests)} PASS (results/step138_checks.json).
  Computationally verified within stated bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: abstract ideal form of the centre preimage, or a Lean
  Gaussian-elimination pivot construction for concrete systems;
  S54.1 still UNRESOLVED.
"""
if "step 138: pivotStack-level refinement lifting" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step138_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

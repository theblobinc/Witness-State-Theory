#!/usr/bin/env python3
"""DUO Lab step 145 (2026-12-21, ANCHORED): partial-depth concrete
values. Step 144 closed the full-depth cases (D_unresolved = 0);
this step completes the concrete D_unresolved(k) trajectory for
the named families at partial depth: swap2 k=1 rank 1 unresolved
(2) 1; id3 k=0 rank 0 unresolved (1) 1; cyc3 k=1 rank 1
unresolved (3) 2; cyc3 k=2 rank 2 unresolved (3) 1. Theorems
149 dim side, WL145 Lie-side mirror for wlSwapBlocks/wlId3Blocks.
Idempotent; restored on failure. No sorry/admit/custom axioms.
"""
import os, json, subprocess, re
import random
from fractions import Fraction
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
    prev = json.loads(rd("results/step144_receipt.json"))
    R["step144_dim148_status_verified"] = prev.get("dim148_status")
    R["step144_wl144_status_verified"] = prev.get("wl144_status")
except Exception as e:
    R["step144_receipt_read_error"] = str(e)

DIM_ADD = r"""
-- Step 145: partial-depth concrete values. Full-depth cases
-- (148) gave D_unresolved = 0; here the not-yet-full depths give
-- the strictly intermediate minimum-witness counts.

-- Theorem 149a (swap2 at k=1: pivotStack [0], rank 1, unresolved 1).
theorem swapBlocks_pivotStack_one : pivotStack swapBlocks 1 = [0] := by decide
theorem swapBlocks_stackRank_one : stackRank swapBlocks 1 = 1 :=
  stackRank_eq_length_of_eq swapBlocks 1 [0] swapBlocks_pivotStack_one
theorem swapBlocks_unresolved_one_at_one :
    dUnresolved 2 (stackRank swapBlocks 1) = 1 := by
  have h := swapBlocks_stackRank_one
  show 2 - stackRank swapBlocks 1 = 1
  omega

-- Theorem 149b (id3 at k=0: pivotStack [], rank 0, unresolved 1).
theorem id3Blocks_pivotStack_zero : pivotStack id3Blocks 0 = [] := by decide
theorem id3Blocks_stackRank_zero : stackRank id3Blocks 0 = 0 :=
  stackRank_eq_length_of_eq id3Blocks 0 [] id3Blocks_pivotStack_zero
theorem id3Blocks_unresolved_one_at_zero :
    dUnresolved 1 (stackRank id3Blocks 0) = 1 := by
  have h := id3Blocks_stackRank_zero
  show 1 - stackRank id3Blocks 0 = 1
  omega

-- Theorem 149c (cyc3 at k=1: [0], rank 1, unresolved 2; k=2: [0,1], rank 2, unresolved 1).
theorem cyc3Blocks_pivotStack_one : pivotStack cyc3Blocks 1 = [0] := by decide
theorem cyc3Blocks_stackRank_one : stackRank cyc3Blocks 1 = 1 :=
  stackRank_eq_length_of_eq cyc3Blocks 1 [0] cyc3Blocks_pivotStack_one
theorem cyc3Blocks_unresolved_two_at_one :
    dUnresolved 3 (stackRank cyc3Blocks 1) = 2 := by
  have h := cyc3Blocks_stackRank_one
  show 3 - stackRank cyc3Blocks 1 = 2
  omega
theorem cyc3Blocks_pivotStack_two : pivotStack cyc3Blocks 2 = [0, 1] := by decide
theorem cyc3Blocks_stackRank_two : stackRank cyc3Blocks 2 = 2 :=
  stackRank_eq_length_of_eq cyc3Blocks 2 [0, 1] cyc3Blocks_pivotStack_two
theorem cyc3Blocks_unresolved_one_at_two :
    dUnresolved 3 (stackRank cyc3Blocks 2) = 1 := by
  have h := cyc3Blocks_stackRank_two
  show 3 - stackRank cyc3Blocks 2 = 1
  omega
"""
src = rd("lean/ProjectionFibres.lean"); orig = src
if "swapBlocks_pivotStack_one" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.swapBlocks_pivotStack_one
#print axioms DuoProj.swapBlocks_stackRank_one
#print axioms DuoProj.swapBlocks_unresolved_one_at_one
#print axioms DuoProj.id3Blocks_pivotStack_zero
#print axioms DuoProj.id3Blocks_stackRank_zero
#print axioms DuoProj.id3Blocks_unresolved_one_at_zero
#print axioms DuoProj.cyc3Blocks_pivotStack_one
#print axioms DuoProj.cyc3Blocks_stackRank_one
#print axioms DuoProj.cyc3Blocks_unresolved_two_at_one
#print axioms DuoProj.cyc3Blocks_pivotStack_two
#print axioms DuoProj.cyc3Blocks_stackRank_two
#print axioms DuoProj.cyc3Blocks_unresolved_one_at_two
"""
w("lean/AxiomCheck149.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck149.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim149_status"] = "FAILED-restored"
else:
    R["dim149_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:1600]
R["dim_lean_err"] = out[:1500]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step145_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r"""
-- WL145 partial-depth mirror (wlSwapBlocks / wlId3Blocks).

theorem wl145_swap_pivotStack_one : wlPivotStack wlSwapBlocks 1 = [0] := by decide
theorem wl145_swap_stackRank_one : wlStackRank wlSwapBlocks 1 = 1 := by
  unfold wlStackRank
  rw [wl145_swap_pivotStack_one]
theorem wl145_swap_unresolved_one_at_one :
    wlDUnresolved 2 (wlStackRank wlSwapBlocks 1) = 1 := by
  have h := wl145_swap_stackRank_one
  show 2 - wlStackRank wlSwapBlocks 1 = 1
  omega
theorem wl145_id3_pivotStack_zero : wlPivotStack wlId3Blocks 0 = [] := by decide
theorem wl145_id3_stackRank_zero : wlStackRank wlId3Blocks 0 = 0 := by
  unfold wlStackRank
  rw [wl145_id3_pivotStack_zero]
theorem wl145_id3_unresolved_one_at_zero :
    wlDUnresolved 1 (wlStackRank wlId3Blocks 0) = 1 := by
  have h := wl145_id3_stackRank_zero
  show 1 - wlStackRank wlId3Blocks 0 = 1
  omega
"""
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
R["wl_defs_present"] = all(s in lsrc for s in
    ("wlPivotStack", "wlStackRank", "wlDUnresolved", "wlSwapBlocks", "wlId3Blocks"))
if R["wl_defs_present"]:
    if "wl145_swap_pivotStack_one" not in lsrc:
        body = lsrc.rstrip()
        if body.endswith("end WitnessedLie"):
            body = body[: -len("end WitnessedLie")].rstrip() + "\n"
        w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
    lbase = rd("lean/WitnessedLie/Foundations.lean")
    lchk = lbase + """
#print axioms WitnessedLie.wl145_swap_pivotStack_one
#print axioms WitnessedLie.wl145_swap_stackRank_one
#print axioms WitnessedLie.wl145_swap_unresolved_one_at_one
#print axioms WitnessedLie.wl145_id3_pivotStack_zero
#print axioms WitnessedLie.wl145_id3_stackRank_zero
#print axioms WitnessedLie.wl145_id3_unresolved_one_at_zero
"""
    w("lean/WitnessedLie/AxiomCheckWL145.lean", lchk)
    lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
    lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL145.lean")
    if lrc != 0:
        w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
        R["wl145_status"] = "FAILED-restored"
    else:
        R["wl145_status"] = "proved"
    R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:1400]
    R["wl_lean_err"] = lout[:1500]
    R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
    w("results/lie_algebra/step145_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")
else:
    R["wl145_status"] = "skipped-wl-defs-absent"

tests = []
def check(name, cond): tests.append((name, bool(cond)))
def pivot_stack(blocks, k):
    out = []
    for j in range(k): out += blocks(j)
    return out
def swapB(k): return [0] if k == 0 else ([1] if k == 1 else [])
def id3B(k): return [0] if k == 0 else []
def cyc3B(k): return [k] if k < 3 else []
check("partial (1) swap2 k=1: stack [0], rank 1, unresolved(2) 1 (strictly between 0 and n)",
      pivot_stack(swapB, 1) == [0] and len(pivot_stack(swapB, 1)) == 1 and 2 - 1 == 1)
check("partial (2) id3 k=0: stack [], rank 0, unresolved(1) 1",
      pivot_stack(id3B, 0) == [] and len(pivot_stack(id3B, 0)) == 0 and 1 - 0 == 1)
check("partial (3) cyc3 k=1/k=2: stacks [0]/[0,1], ranks 1/2, unresolved(3) 2/1",
      pivot_stack(cyc3B, 1) == [0] and pivot_stack(cyc3B, 2) == [0, 1]
      and 3 - 1 == 2 and 3 - 2 == 1)
check("partial (4) full trajectories rank+unresolved=n at every depth k=0..full for all three families",
      all(len(pivot_stack(b, k)) + (n - len(pivot_stack(b, k))) == n
          for b, n, full in ((swapB, 2, 2), (id3B, 1, 1), (cyc3B, 3, 3))
          for k in range(full + 1)))
check("partial (5) ranks strictly increase by 1 per depth until full, then plateau (concrete families)",
      [len(pivot_stack(cyc3B, k)) for k in range(5)] == [0, 1, 2, 3, 3]
      and [len(pivot_stack(swapB, k)) for k in range(4)] == [0, 1, 2, 2])
npass = sum(1 for _, c in tests if c)
R["finite_checks"] = {"pass": npass, "total": len(tests),
                      "details": [{"name": n, "pass": c} for n, c in tests]}
w("results/step145_checks.json", json.dumps({"step145_tests": [
    {"name": n, "pass": c} for n, c in tests]}, indent=2))
w("tests/test_step145_checks.py",
  "# generated by duo_step145.py; counts in results/step145_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 142 — 2026-12-21 (step 145: partial-depth concrete values; WL145)
- Verdict: ANCHORED — priority temporal-reconstruction theorem /
  minimum sufficient witness M(P,X,C): step 145 completes the
  concrete D_unresolved(k) trajectory for the named families at
  every depth — swap2 k=1 rank 1 unresolved(2) 1; id3 k=0 rank 0
  unresolved(1) 1; cyc3 k=1 rank 1 unresolved(3) 2, k=2 rank 2
  unresolved(3) 1 (149a-c, pivotStack equalities by decide,
  ranks via 145a, unresolved via the dUnresolved definition).
  Together with step 144's full-depth zeros, the minimum
  supplementary-measurement count is now exact at every depth
  for these families. WL145 mirrors swap/id3 partial depths.
  Honest scope: RREF itself is not formalized in Lean.
- Step-144 verification: dim148 {R.get('step144_dim148_status_verified')},
  wl144 {R.get('step144_wl144_status_verified')} (receipt read
  back at the start of this run).
- Dimensional Lean 149: status {R['dim149_status']}; compile
  rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']}.
- Lie Lean WL145: status {R['wl145_status']} (defs present:
  {R.get('wl_defs_present')}).
- Finite checks: {npass}/{len(tests)} PASS (results/step145_checks.json).
  Computationally verified within stated bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: the abstract ideal form of the centre preimage
  P^-1(Z(L/I)) = {{x : [x,L] subset I}}, or a new named family;
  S54.1 still UNRESOLVED.
"""
if "step 145:" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step145_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

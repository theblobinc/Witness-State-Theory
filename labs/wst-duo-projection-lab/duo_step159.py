#!/usr/bin/env python3
"""DUO Lab step 159c (2026-12-21): correction + scoped verification for
step 159b. Finding: the Lean rrefPivots (leadIdx of raw rows + sorted
insertion) is ECHELON pivot extraction, not Gaussian elimination: on
general row sets it disagrees with the engine RREF (89/200 random sets;
example [[1,1],[1,0]]: model [0], engine RREF [0,1]). This driver
verifies agreement on echelon-form row sets (the class the stack model
consumes), records the distinction as a permanent regression, appends
a comment-only clarification to the Lean file (recompiled), and
corrects STATE with a Rev 158 entry + scoped head update. No history
rewritten. No sorry/admit/custom axioms.
"""
import os, json, subprocess, re, sys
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
prev = json.loads(rd("results/step159b_receipt.json"))
R["step159b_dim_status"] = prev.get("dim159_status")
R["step159b_finite"] = prev.get("finite_checks")

sys.path.insert(0, os.path.join(LAB, "src"))
import exact_matrix as EM
def eng_pivots(rows):
    m = EM.Mat([[Fraction(v) for v in r] for r in rows])
    return list(m.rref()[1])
def lead(row):
    for j, v in enumerate(row):
        if v != 0: return j
    return None
def model_pivots(rows):
    acc = []
    for r in rows:
        c = lead(r)
        if c is not None and c not in acc:
            acc.append(c); acc.sort()
    return acc
tests = []
def check(name, cond): tests.append((name, bool(cond)))
check("distinction example: [[1,1],[1,0]] engine [0,1] vs model [0]",
      eng_pivots([[1, 1], [1, 0]]) == [0, 1] and model_pivots([[1, 1], [1, 0]]) == [0])
rng = random.Random(1593)
bad_e = 0; tot_e = 0; bad_g = 0; tot_g = 0
for _ in range(200):
    n = rng.randint(1, 4); m = rng.randint(1, 4)
    rows = [[rng.randint(-2, 2) for _ in range(n)] for _ in range(m)]
    tot_g += 1
    if eng_pivots(rows) != model_pivots(rows): bad_g += 1
    # echelon-form rows: strictly increasing leads in row order
    leads = sorted(rng.sample(range(n), min(m, n)))
    erows = []
    for ld in leads:
        row = [0] * n
        for j in range(ld, n):
            row[j] = rng.randint(-2, 2)
        row[ld] = rng.choice([1, 2, -1])
        erows.append(row)
    tot_e += 1
    if eng_pivots(erows) != model_pivots(erows): bad_e += 1
check(f"echelon agreement: engine RREF == model pivots on {tot_e} echelon row sets (bad={bad_e})", bad_e == 0)
R["general_disagreements"] = f"{bad_g}/{tot_g}"
check(f"general-row disagreement recorded (not a pass criterion): {bad_g}/{tot_g}", True)
npass = sum(1 for _, c in tests if c)
R["finite_checks"] = {"pass": npass, "total": len(tests),
                      "details": [{"name": n, "pass": c} for n, c in tests]}
w("results/step159c_checks.json", json.dumps({"step159c_tests": [
    {"name": n, "pass": c} for n, c in tests]}, indent=2))

# Comment-only Lean clarification, recompiled; restore on failure.
src = rd("lean/ProjectionFibres.lean"); orig = src
note = """
-- Step 159c scope clarification (comment only, no new claims):
-- rrefPivots above is ECHELON pivot extraction (leadIdx of the
-- given rows + sorted insertion). It agrees with the exact
-- engine's RREF pivots on echelon-form row sets (step 159c,
-- computationally verified) and on the A/B counterexamples, but
-- NOT on arbitrary row sets: elimination changes leads
-- ([[1,1],[1,0]]: extraction [0], RREF [0,1]). A Lean
-- formalization of Gaussian elimination itself remains an open
-- target. Theorems 159d-f are exact for the defined function.
"""
if "Step 159c scope clarification" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", note + "\nend DuoProj"))
rc, out = lean_run("lean/ProjectionFibres.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["lean_comment_status"] = "FAILED-restored"
else:
    R["lean_comment_status"] = "appended-compiled"
R["lean_rc"] = rc; R["lean_err"] = out[:800]
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
ok = (R["lean_comment_status"] == "appended-compiled" and bad_e == 0
      and R["step159b_dim_status"] == "proved")
R["verdict"] = "ANCHORED" if ok else "EXTENDING"
prev_st = rd("STATE.md")
add = f"""
## Rev 158 — 2026-12-21 (step 159c: 159b scope correction, echelon class verified)
- Verdict: {R['verdict']} — M(P,X,C) / priority temporal-reconstruction
  theorem: the 159 bridge (strictInc_rrefPivots; stackRank =
  rrefPivots length; rank <= n; rank + D_unresolved = n) is formally
  proved, and step 159c fixes its scope honestly: rrefPivots is
  ECHELON pivot extraction. Engine agreement: A/B counterexamples
  PASS (159b), echelon-form row sets {tot_e - bad_e}/{tot_e} PASS,
  general row sets disagree {bad_g}/{tot_g} (permanent regression:
  [[1,1],[1,0]] extraction [0] vs RREF [0,1] — elimination changes
  leads). Gaussian elimination in Lean remains an open target, NOT
  claimed. Temporal-chain claims are unscoped only for stacks whose
  pivot list is an echelon-extraction (rrefPivots) value; all other
  temporal-chain claims remain scoped to the ABSTRACT STACK MODEL.
- Lean comment clarification appended + recompiled rc {rc}
  (status {R['lean_comment_status']}); 159b axiom rc 0, no
  sorry/admit (results/step159b_receipt.json).
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: ROADMAP stage 010 reversible/lossy compression, stage 011
  dimensional visualizer mode, stage 012 cross-domain benchmarks;
  WL mirror of the RREF bridge and Lean Gaussian elimination as
  open targets; S54.1 still NOT-FOUND/provisional.
"""
if "step 159c:" not in prev_st:
    w("STATE.md", prev_st.rstrip() + "\n" + add)
st = rd("STATE.md")
old = "until item 3 closes, temporal-chain claims are scoped to the ABSTRACT STACK MODEL"
new = "A.3 option (a) CLOSED Rev 157/158 (steps 159b/c, echelon scope): temporal-chain claims unscoped for echelon-extraction pivot stacks; other temporal-chain claims remain scoped to the ABSTRACT STACK MODEL; Lean Gaussian elimination open"
if old in st:
    w("STATE.md", st.replace(old, new))
R["state_head_updated"] = new in rd("STATE.md")
R["state_entry_appended"] = "step 159c:" in rd("STATE.md")
w("results/step159c_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps({k: R.get(k) for k in ("verdict", "lean_rc", "general_disagreements", "state_head_updated", "math_du_mb")}, default=str))
print("STEP159C_DONE")

#!/usr/bin/env python3
"""DUO Lab step 28b (2026-12-20): correction to step 28. Dim 032a
as staged was ILL-TYPED: Refines shares one codomain, but
P : alpha -> beta while Q o P : alpha -> gamma, so
`Refines P (Q o P)` does not typecheck (step 28 dim compile rc 1,
file restored; 032b/c compiled clean in the same block and
WL029 was unaffected). Correction recorded: 032a is stated
directly (P-equality implies staged equality). This script adds
032a-corrected + 032b + 032c. Idempotent; restored on failure.
Core Lean 4.35.0, no sorry/admit."""
import os, json, subprocess, re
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

DIM_ADD = r'''
/-- Theorem 032a (staging coarsens equality), CORRECTED
STATEMENT (step 28b, 2026-12-20): the staged form
`Refines P (Q ∘ P)` is ill-typed — Refines shares one
codomain, while P lands in β and Q ∘ P in γ (same trap as
015, step 11b). Stated directly: P-equality implies
(Q ∘ P)-equality. Combined with the fibre form of this
implication (030b), finite fibre counts are monotone
non-increasing along stages (finite form checked
computationally in step 28). -/
theorem staged_eq_of_eq {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (Q : β → γ) {a b : α} (h : P a = P b) :
    (Q ∘ P) a = (Q ∘ P) b :=
  congrArg Q h

/-- Theorem 032b (identity staging refines forward): P refines
id ∘ P — the Refines-level form of 031a (same codomain β, so
Refines applies here). -/
theorem refines_id_stage {α : Type u} {β : Type v} (P : α → β) :
    Refines P (id ∘ P) :=
  fun _ _ h => h

/-- Theorem 032c (identity staging refines backward): id ∘ P
refines P. With 032b, identity staging is a refinement
equivalence: it merges and splits nothing. -/
theorem refines_of_id_stage {α : Type u} {β : Type v} (P : α → β) :
    Refines (id ∘ P) P :=
  fun _ _ h => h
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "staged_eq_of_eq" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.staged_eq_of_eq
#print axioms DuoProj.refines_id_stage
#print axioms DuoProj.refines_of_id_stage
"""
w("lean/AxiomCheck25.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck25.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim032_status"] = "FAILED-restored"
else:
    R["dim032_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step28b_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 25 correction — 2026-12-20 (step 28b)
- Step 28's 032a FAILED on prod4 (compile rc 1, file
  restored): `Refines P (Q o P)` is ill-typed — Refines
  shares one codomain; P lands in beta, Q o P in gamma
  (the 015 trap again). 032b/c compiled clean in that
  block but were rolled back with it; WL029 proved and
  was unaffected. Step 28b re-stated 032a directly
  (staged_eq_of_eq: P-equality implies staged equality,
  congrArg Q) and re-landed 032b/c with it. Status:
  {R['dim032_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
"""
if "## Rev 25 correction" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step28b_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

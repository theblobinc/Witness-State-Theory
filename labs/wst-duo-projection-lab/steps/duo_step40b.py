#!/usr/bin/env python3
"""DUO Lab step 40b (2026-12-20): fix for step 40 dim Lean 044.
Step 40's DIM_ADD raw string carried literal backslash-u escape
text (generator bug), so Lean saw unexpected backslash tokens and
the block was restored. This script inserts the SAME theorems with
real unicode characters, compiles, checks axioms, and appends a
Rev 37 correction entry to STATE.md. WL041 already landed in
step 40. Idempotent; file restored on compile failure."""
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
/-- Theorem 044a (witnessed equality iff component
equality): witnessed projections agree iff both the
projection and the witness agree. -/
theorem witnessed_eq_iff_proj_and_wit {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (x z : α) :
    Witnessed P W x = Witnessed P W z ↔
      P x = P z ∧ W x = W z :=
  ⟨fun h => ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩,
   fun h => by show (P x, W x) = (P z, W z); rw [h.1, h.2]⟩

/-- Theorem 044b (refined fibre iff witnessed label):
membership in the refined fibre over (y, w₀) is exactly
the witnessed projection equalling the label pair. -/
theorem refined_iff_witnessed_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x : α} :
    RefinedFibre P W y w₀ x ↔ Witnessed P W x = (y, w₀) :=
  ⟨fun hx => by show (P x, W x) = (y, w₀); rw [hx.1, hx.2],
   fun h => ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩⟩

/-- Theorem 044c (distinct labels separate): states
whose witnessed projections equal two distinct label
pairs have distinct witnessed projections. -/
theorem witnessed_ne_of_label_ne {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ)
    {y₁ y₂ : β} {w₁ w₂ : γ} {x z : α}
    (hx : Witnessed P W x = (y₁, w₁))
    (hz : Witnessed P W z = (y₂, w₂))
    (hne : (y₁, w₁) ≠ (y₂, w₂)) :
    Witnessed P W x ≠ Witnessed P W z :=
  fun h => hne (hx.symm.trans (h.trans hz))
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "witnessed_eq_iff_proj_and_wit" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.witnessed_eq_iff_proj_and_wit
#print axioms DuoProj.refined_iff_witnessed_eq
#print axioms DuoProj.witnessed_ne_of_label_ne
"""
w("lean/AxiomCheck36.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck36.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim044_status"] = "FAILED-restored"
else:
    R["dim044_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step40b_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 37 correction \u2014 2026-12-20 (step 40b)
- Step 40's dim block failed on first deploy: the generator
  wrote literal backslash-u escape text into the raw Lean
  string (unexpected backslash tokens); the block was
  restored and Rev 37 recorded FAILED-restored for dim 044.
  WL041 landed proved in step 40 itself.
- This fix inserts the identical theorems with real unicode
  characters. Dimensional Lean 044 status now:
  {R['dim044_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
"""
if "## Rev 37 correction " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step40b_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

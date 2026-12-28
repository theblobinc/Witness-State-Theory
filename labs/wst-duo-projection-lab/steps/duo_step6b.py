#!/usr/bin/env python3
"""DUO Lab step 6b fix (2026-12-20): repair the two failed proofs from
step 6. (1) reversible_composition: after the D2 rewrite the goal is
D1 (P x, W x) = x, which is hD1 x up to definitional unfolding of
Witnessed — close with `exact hD1 x` instead of `rw [hD1 x]` (rw needs a
syntactic match). (2) wl006_f2_H_central: core Lean has no Decidable
instance for a Pi type over Bool triples (no Fintype) — replace `decide`
with explicit case splits. Also corrects step 6's naive substring
sorry-flag (it matched the word 'admits' in a comment). Idempotent."""
import os, json, subprocess

LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
MATH = "/datastore2/xavi-wg/math"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {}

def w(rel, text):
    p = os.path.join(LAB, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w") as f: f.write(text)

def rd(rel):
    return open(os.path.join(LAB, rel)).read()

# --- Patch 1: ProjectionFibres.lean ---
src = rd("lean/ProjectionFibres.lean")
old1 = """    rw [show D₂ (Q (P x), V (P x)) = P x from hD₂ (P x), hD₁ x]⟩"""
new1 = """    rw [show D₂ (Q (P x), V (P x)) = P x from hD₂ (P x)]
    exact hD₁ x⟩"""
if old1 in src:
    src = src.replace(old1, new1)
    w("lean/ProjectionFibres.lean", src)
    R["patch1"] = "applied"
else:
    R["patch1"] = "already applied or pattern absent"
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.reversible_composition
"""
w("lean/AxiomCheck3.lean", chk)
r = subprocess.run([LEAN, "lean/ProjectionFibres.lean"], cwd=LAB, capture_output=True, text=True)
R["dim_lean_rc"] = r.returncode; R["dim_lean_out"] = (r.stdout + r.stderr)[:600]
r2 = subprocess.run([LEAN, "lean/AxiomCheck3.lean"], cwd=LAB, capture_output=True, text=True)
R["dim_axiom_rc"] = r2.returncode; R["dim_axiom_out"] = (r2.stdout + r2.stderr)[:900]
import re
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step6b_dim_lean_output.txt",
  f"compile rc={r.returncode}\n{r.stdout}{r.stderr}\n--- axioms rc={r2.returncode}\n{r2.stdout}{r2.stderr}\n")

# --- Patch 2: Commutator.lean ---
wl = rd("lean/WitnessedLie/Commutator.lean")
old2 = """    sl2BracketF2 v (false, false, true) = (false, false, false) := by
  decide"""
new2 = """    sl2BracketF2 v (false, false, true) = (false, false, false) := by
  intro ⟨a, b, c⟩
  cases a <;> cases b <;> cases c <;> exact ⟨rfl, rfl⟩"""
if old2 in wl:
    wl = wl.replace(old2, new2)
    w("lean/WitnessedLie/Commutator.lean", wl)
    R["patch2"] = "applied"
else:
    R["patch2"] = "already applied or pattern absent"
wl = rd("lean/WitnessedLie/Commutator.lean")
wchk = wl + """
#print axioms WitnessedLie.wl006_f2_H_central
"""
w("lean/WitnessedLie/AxiomCheck2.lean", wchk)
r = subprocess.run([LEAN, "lean/WitnessedLie/Commutator.lean"], cwd=LAB, capture_output=True, text=True)
R["wl_lean_rc"] = r.returncode; R["wl_lean_out"] = (r.stdout + r.stderr)[:600]
r2 = subprocess.run([LEAN, "lean/WitnessedLie/AxiomCheck2.lean"], cwd=LAB, capture_output=True, text=True)
R["wl_axiom_rc"] = r2.returncode; R["wl_axiom_out"] = (r2.stdout + r2.stderr)[:900]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", wl))
w("results/lie_algebra/step6b_wl_lean_output.txt",
  f"compile rc={r.returncode}\n{r.stdout}{r.stderr}\n--- axioms rc={r2.returncode}\n{r2.stdout}{r2.stderr}\n")

# --- STATE correction entry ---
prev = rd("STATE.md")
add = f"""
## Rev 03 correction — 2026-12-20 ~09:12 PCT (run 6, step 6b)
- Step 6 as first run had TWO Lean failures, now FIXED: (1)
  reversible_composition (008) — rw could not match `D1 (Witnessed P W x)`
  against the unfolded goal `D1 (P x, W x) = x`; closed by `exact hD1 x`
  (definitional unfolding). Recompile rc {R['dim_lean_rc']}, axiom rc
  {R['dim_axiom_rc']}: {R['dim_axiom_out'][:200]}
- (2) wl006_f2_H_central — `decide` has no Decidable instance for a Pi
  type over Bool triples in core Lean; replaced by explicit case splits
  (8 cases, rfl). Recompile rc {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']}:
  {R['wl_axiom_out'][:200]}
- Step 6's dim_sorry flag was a false positive of the naive substring
  check (it matched 'admits' in a comment); word-boundary check now:
  dim {R['dim_sorry_token']}, WL {R['wl_sorry_token']}. WL004/WL005 depend
  on the standard axioms [propext, Quot.sound] via omega (as WL001/2);
  007 family and WL006 depend on NO axioms.
"""
if "Rev 03 correction" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step6b_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:800])

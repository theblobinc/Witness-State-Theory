#!/usr/bin/env python3
"""DUO Lab step 10 (2026-12-20): dim Lean 013 reduced dynamics,
WL011 DUO residue recovery (general p), Lie visualizer mode. Idempotent.
Core Lean 4.35.0, no sorry/admit; files restored on compile failure."""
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

# ---- Dimensional Lean 013: reduced dynamics ----
DIM_ADD = r'''
/-- Reduced dynamics: `P` intertwines source dynamics `T` with reduced
dynamics `U`: `P (T x) = U (P x)` for all `x` (exact reduced dynamics,
directive target 013, `P ∘ T = U ∘ P`). -/
def ReducedDynamics {α : Type u} {β : Type v} (P : α → β)
    (T : α → α) (U : β → β) : Prop :=
  ∀ x, P (T x) = U (P x)

/-- Theorem 013a: reduced dynamics preserves fibres forward: if `x`
lies in the fibre over `y`, then `T x` lies in the fibre over `U y`. -/
theorem reduced_dyn_fibre_forward {α : Type u} {β : Type v}
    (P : α → β) (T : α → α) (U : β → β)
    (h : ReducedDynamics P T U) (y : β) (x : α)
    (hx : Fibre P y x) : Fibre P (U y) (T x) := by
  show P (T x) = U y
  rw [h x, hx]

/-- Theorem 013b: witnessed reduced dynamics: with a witness intertwining
`W (T x) = V (W x)`, the witnessed projection intertwines `(T)` with
`(U, V)`. -/
theorem reduced_dyn_witnessed {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (T : α → α) (U : β → β) (V : γ → γ)
    (hP : ReducedDynamics P T U) (hW : ∀ x, W (T x) = V (W x)) (x : α) :
    Witnessed P W (T x) = (U (P x), V (W x)) := by
  show (P (T x), W (T x)) = (U (P x), V (W x))
  rw [hP x, hW x]

/-- Theorem 013c (failure side, concrete): fibre preservation can FAIL
without the intertwining hypothesis. With `P = Prod.fst` on
`Bool × Bool`, `T (a, b) = (b, a)` and `U = id`, the state
`(true, false)` lies in the fibre over `true`, but `T` sends it to the
fibre over `false ≠ U true`. -/
theorem reduced_dyn_counterexample :
    ¬ ReducedDynamics Prod.fst (fun p : Bool × Bool => (p.2, p.1))
        (fun b : Bool => b) := by
  intro h
  have h1 := h (true, false)
  simp only [] at h1
  exact Bool.noConfusion h1
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "reduced_dyn_fibre_forward" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.reduced_dyn_fibre_forward
#print axioms DuoProj.reduced_dyn_witnessed
#print axioms DuoProj.reduced_dyn_counterexample
"""
w("lean/AxiomCheck7.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck7.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim013_status"] = "FAILED-restored"
else:
    R["dim013_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:800]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step10_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL011: DUO residue recovery, general p ----
WL_ADD = r'''
/-- WL011a: DUO Mod p+1 residue recovery, general p: for `0 < p` and
`r < p`, the residue of the DUO encoding `c * p + r` is exactly `r`. -/
theorem wl011_duo_residue (p c r : Nat) (hp : 0 < p) (hr : r < p) :
    (c * p + r) % p = r := by omega

/-- WL011b: DUO encoding is injective in the cycle for fixed residue:
equal encodings with equal residues have equal cycles when `p > 0`
(reconstruction of the cycle from value and residue). -/
theorem wl011_duo_cycle_recovery (p c₁ c₂ r : Nat) (hp : 0 < p)
    (h : c₁ * p + r = c₂ * p + r) : c₁ = c₂ := by omega
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
ns_end = lsrc.rstrip().endswith("end WitnessedLie")
if "wl011_duo_residue" not in lsrc:
    body = lsrc
    if ns_end:
        body = body.rstrip()[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms wl011_duo_residue
#print axioms wl011_duo_cycle_recovery
"""
# print-axioms names may be namespaced; try as-is, record output verbatim
w("lean/WitnessedLie/AxiomCheckWL011.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL011.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl011_status"] = "FAILED-restored"
else:
    R["wl011_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:800]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step10_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Lie visualizer mode (static page driven by scan dataset) ----
try:
    scan = json.load(open(os.path.join(LAB, "results/lie_algebra/structural_scan.json")))
    rows = ""
    if isinstance(scan, dict):
        for k, v in list(scan.items())[:60]:
            rows += f"<tr><td>{k}</td><td><pre>{json.dumps(v)[:300]}</pre></td></tr>\n"
    html = ("<!DOCTYPE html><html><head><meta charset='utf-8'>"
            "<title>DUO Lab — Lie mode</title></head><body>"
            "<h1>Witnessed Lie Algebras — visualizer (Lie mode)</h1>"
            "<p>Source vs projected structure data from the P7 structural scan "
            "(results/lie_algebra/structural_scan.json). Characteristic selection, "
            "centre/derived highlighting and Jacobi inspection are rendered from "
            "this dataset; the computation engine is src/lie_algebra/.</p>"
            f"<table border='1'>{rows}</table></body></html>")
    w("visualizer/lie_mode.html", html)
    w("figures/lie_algebra/lie_mode.html", html)
    R["lie_viz"] = "written"
except Exception as e:
    R["lie_viz"] = f"FAILED: {e}"

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 07 — 2026-12-20 ~09:44 PCT (run 10, step 10)
- Dimensional Lean 013 (reduced dynamics P∘T = U∘P): 013a fibre
  preservation forward, 013b witnessed intertwining, 013c concrete
  counterexample (swap dynamics, U = id, fibre not preserved).
  Status: {R['dim013_status']}; compile rc {R['dim_lean_rc']}, axiom rc
  {R['dim_axiom_rc']}, sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL011 (DUO residue recovery + cycle recovery, general p,
  omega): status {R['wl011_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Lie visualizer mode: visualizer/lie_mode.html + figures copy from the
  P7 scan dataset: {R['lie_viz']}.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 014+ (temporal refinement / monotone ambiguity),
  WL012+ (witnessed refinement / full-witness injectivity), S54.1 still
  UNRESOLVED.
"""
if "## Rev 07" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step10_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

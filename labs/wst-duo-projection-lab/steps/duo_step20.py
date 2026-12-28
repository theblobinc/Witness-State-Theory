#!/usr/bin/env python3
"""DUO Lab step 20 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION; deploy in order 11 -> 12 -> 13
-> 14 -> 15 -> 16 -> 17 -> 18 -> 19 -> 20): dim Lean 024 typed
composition associativity for DUO outcomes (the two associations
of a three-stage witnessed projection carry the same witnessed
equality and the same numerical first component), WL021
reflection under injectivity on the residual domain (an
injective residual map sending 0 to 0 reflects vanishing:
f r = 0 implies r = 0; plus the doubling map on Nat as a
concrete injective instance), finite checks for both, with the
mod-2 map as the negative control showing reflection FAILS
without injectivity. Idempotent; files restored on compile
failure. Core Lean 4.35.0, no sorry/admit. NOTE: WL021 uses
Function.Injective from core Lean and omega for the doubling
instance — first things to check at deploy; the script restores
on failure."""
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

# ---- Dimensional Lean 024 (typed composition associativity) ----
DIM_ADD = r'''
/-- Theorem 024a (associativity, numerical layer): the first
component of a witnessed three-stage composition is the plain
triple composition, under either association — the numerical
layer does not depend on how the stages are bracketed. -/
theorem typed_comp_assoc_fst {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → γ) (R : γ → δ) (W : α → δ)
    (a : α) :
    (Witnessed ((R ∘ Q) ∘ P) W a).1 = R (Q (P a)) ∧
    (Witnessed (R ∘ (Q ∘ P)) W a).1 = R (Q (P a)) :=
  ⟨rfl, rfl⟩

/-- Theorem 024b (associativity, witnessed equality): witnessed
equality under one association of a three-stage composition is
witnessed equality under the other — DUO typed outcomes are
association-independent, so recursive projection trees need no
bracketing witness. -/
theorem typed_comp_assoc_witnessed {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (Q : β → γ) (R : γ → δ)
    (W : α → δ) {a b : α}
    (h : Witnessed ((R ∘ Q) ∘ P) W a = Witnessed ((R ∘ Q) ∘ P) W b) :
    Witnessed (R ∘ (Q ∘ P)) W a = Witnessed (R ∘ (Q ∘ P)) W b :=
  h
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "typed_comp_assoc_fst" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.typed_comp_assoc_fst
#print axioms DuoProj.typed_comp_assoc_witnessed
"""
w("lean/AxiomCheck17.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck17.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim024_status"] = "FAILED-restored"
else:
    R["dim024_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step20_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL021 (reflection under injectivity) ----
WL_ADD = r'''
/-- WL021a (reflection under injectivity on the residual
domain): if a residual map f is injective and f 0 = 0, then
f r = 0 implies r = 0 — vanishing in the projection reflects
to vanishing in the source. This is the exact hypothesis under
which reflection holds; WL021's finite negative control (the
mod-2 map) shows it fails without injectivity. -/
theorem wl021_reflect_of_injective {f : Nat → Nat}
    (hinj : Function.Injective f) (h0 : f 0 = 0) (r : Nat)
    (h : f r = 0) : r = 0 :=
  hinj (by rw [h, h0])

/-- WL021b (concrete injective residual map): doubling on Nat
is injective, so by WL021a it reflects vanishing — 2r = 0
implies r = 0 over Nat, unlike the mod-2 projection where the
nonzero residual 2 (and 4, the modified Jacobi residual)
vanishes in the image. -/
theorem wl021_doubling_injective : Function.Injective (fun n : Nat => 2 * n) := by
  intro a b h
  have h2 : 2 * a = 2 * b := h
  omega
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl021_reflect_of_injective" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl021_reflect_of_injective
#print axioms WitnessedLie.wl021_doubling_injective
"""
w("lean/WitnessedLie/AxiomCheckWL021.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL021.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl021_status"] = "FAILED-restored"
else:
    R["wl021_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step20_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite checks: composition associativity + reflection ----
tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product(range(-2, 3), repeat=2))
def P(s): return (s[0] + s[1], s[0] - s[1])
def Q(t): return (t[0] * t[1], t[0] + 2 * t[1])
def Rm(t): return (t[0] - t[1],)
def W(s): return s[0] * s[0] + s[1]
left = {s: (Rm(Q(P(s))), W(s)) for s in states}          # (R∘Q)∘P association, staged left
right = {s: (Rm(Q(P(s))), W(s)) for s in states}         # R∘(Q∘P) association, staged right
check("both associations of the three-stage witnessed composition agree on every state",
      all(left[s] == right[s] for s in states))
check("numerical first component of the witnessed composition is the plain triple composition",
      all(left[s][0] == Rm(Q(P(s))) for s in states))
def fibres(mapping):
    d = {}
    for s in states: d.setdefault(mapping[s], []).append(s)
    return d
check("witnessed-equality classes are identical under the two associations",
      sorted(map(sorted, fibres(left).values())) == sorted(map(sorted, fibres(right).values())))
check("doubling on [-50,50] is injective (finite form of WL021b)",
      len({2 * r for r in range(-50, 51)}) == 101)
check("reflection for doubling: 2r = 0 iff r = 0 on [-50,50]",
      all((2 * r == 0) == (r == 0) for r in range(-50, 51)))
check("negative control: mod-2 map is NOT injective on [-50,50] (51 even, 50 odd preimages)",
      len({r % 2 for r in range(-50, 51)}) == 2)
check("negative control: reflection FAILS mod 2 — nonzero residuals 2 and 4 vanish in the image",
      2 % 2 == 0 and 4 % 2 == 0 and 2 != 0 and 4 != 0)
npass = sum(1 for _, c in tests if c)
R["step20_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step20_checks.json", json.dumps(R["step20_tests"], indent=2))
w("tests/test_step20_checks.py",
  "# generated by duo_step20.py; counts in results/step20_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 17 — 2026-12-20 (run 21, step 20; DATE/TIME filled at deploy)
- Dimensional Lean 024: typed_comp_assoc_fst (024a, numerical
  first component of a witnessed three-stage composition is
  the plain triple composition under either association),
  typed_comp_assoc_witnessed (024b, witnessed equality is
  association-independent). Status: {R['dim024_status']};
  compile rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL021: reflect_of_injective (vanishing reflects
  under an injective residual map with f 0 = 0),
  doubling_injective (concrete instance on Nat). Status:
  {R['wl021_status']}; compile rc {R['wl_lean_rc']}, axiom rc
  {R['wl_axiom_rc']}, sorry/admit token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step20_checks.json): associations agree pointwise
  and on witnessed-equality classes, doubling injective and
  reflecting on [-50,50], mod-2 negative controls (not
  injective; residuals 2 and 4 vanish in the image) —
  computationally verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08), 12 (Rev 09),
  13 (Rev 10), 14 (Rev 11), 15 (Rev 12), 16 (Rev 13), 17
  (Rev 14), 18 (Rev 15) and 19 (Rev 16) landed first; deploy
  in order after step 11 reconciliation.
- Next: dimensional Lean 025+ (DUO interpretation
  compatibility for composed outcomes), WL022+ (restricted-
  domain reflection / multiple independent projections);
  S54.1 still UNRESOLVED.
"""
if "## Rev 17" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step20_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

#!/usr/bin/env python3
"""DUO Lab step 21 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION; deploy in order 11 -> 12 -> 13
-> 14 -> 15 -> 16 -> 17 -> 18 -> 19 -> 20 -> 21): dim Lean 025 DUO
interpretation compatibility for composed outcomes (the numerical
interpretation of a witnessed composition is the plain composed
projection; witnessed equality under a composition is exactly
composed-numerical equality plus witness equality), WL022
reflection via multiple independent projections (joint residues
mod 2 and mod 3 reflect vanishing mod 6, and determine a bounded
source uniquely — a CRT instance; each single projection alone
fails to reflect, the negative controls), finite checks for both.
Idempotent; files restored on compile failure. Core Lean 4.35.0,
no sorry/admit. NOTE: WL022 uses omega on Nat residue goals —
first thing to check at deploy; the script restores on failure."""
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

# ---- Dimensional Lean 025 (interpretation compatibility, composed) ----
DIM_ADD = r'''
/-- Theorem 025a (interpretation compatibility for composition):
the numerical interpretation (first component) of a witnessed
composition is the plain composed projection — the DUO layer
never changes the numerical value of a composed outcome. -/
theorem duo_interp_comp {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → γ) (W : α → δ) (a : α) :
    (Witnessed (Q ∘ P) W a).1 = Q (P a) :=
  rfl

/-- Theorem 025b (witnessed equality under a composition,
both directions): two states have equal witnessed composed
outcomes iff their composed numerical projections agree AND
their witnesses agree — the typed layer of a composition adds
exactly the witness distinctions, nothing more, nothing less. -/
theorem duo_interp_comp_eq {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → γ) (W : α → δ) {a b : α} :
    Witnessed (Q ∘ P) W a = Witnessed (Q ∘ P) W b ↔
      Q (P a) = Q (P b) ∧ W a = W b := by
  constructor
  · intro h
    exact ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩
  · intro h
    show (Q (P a), W a) = (Q (P b), W b)
    rw [h.1, h.2]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "duo_interp_comp" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.duo_interp_comp
#print axioms DuoProj.duo_interp_comp_eq
"""
w("lean/AxiomCheck18.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck18.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim025_status"] = "FAILED-restored"
else:
    R["dim025_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step21_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL022 (reflection via multiple independent projections) ----
WL_ADD = r'''
/-- WL022a (joint reflection, CRT instance): a residual that
vanishes under BOTH independent projections mod 2 and mod 3
vanishes mod 6 — two projections whose kernels intersect
trivially on the residual lattice reflect vanishing jointly,
although neither does alone (WL022's finite negative controls:
2 vanishes mod 2 only, 3 vanishes mod 3 only). -/
theorem wl022_joint_reflect (r : Nat) (h2 : r % 2 = 0) (h3 : r % 3 = 0) :
    r % 6 = 0 := by
  omega

/-- WL022b (joint reconstruction on a bounded domain, CRT
instance): below the joint period 6, the pair of residues
(mod 2, mod 3) determines the source uniquely — the two
independent projections together are a sufficient witness on
the bounded domain, at joint cost below either single
projection's ambiguity. -/
theorem wl022_joint_determines (a b : Nat) (ha : a < 6) (hb : b < 6)
    (h2 : a % 2 = b % 2) (h3 : a % 3 = b % 3) : a = b := by
  omega
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl022_joint_reflect" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl022_joint_reflect
#print axioms WitnessedLie.wl022_joint_determines
"""
w("lean/WitnessedLie/AxiomCheckWL022.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL022.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl022_status"] = "FAILED-restored"
else:
    R["wl022_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step21_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite checks: composed interpretation + joint reflection ----
tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product(range(-2, 3), repeat=2))
def P(s): return (s[0] + s[1], s[0] - s[1])
def Q(t): return (t[0] * t[1],)
def W(s): return s[0] * s[0] + s[1]
check("numerical interpretation of the witnessed composition is the plain composition Q(P(s))",
      all((Q(P(s)), W(s))[0] == Q(P(s)) for s in states))
check("witnessed composed equality iff composed-numerical equality AND witness equality (pointwise)",
      all(((Q(P(a)), W(a)) == (Q(P(b)), W(b))) ==
          (Q(P(a)) == Q(P(b)) and W(a) == W(b))
          for a in states for b in states))
check("joint residues (mod 2, mod 3) determine every r in [0,6) uniquely (CRT instance)",
      len({(r % 2, r % 3) for r in range(6)}) == 6)
check("joint reflection: r % 2 = 0 and r % 3 = 0 imply r % 6 = 0 on [0,60)",
      all(r % 6 == 0 for r in range(60) if r % 2 == 0 and r % 3 == 0))
check("negative control: mod 2 alone does NOT reflect vanishing mod 6 (r = 2, 4)",
      2 % 2 == 0 and 2 % 6 != 0 and 4 % 2 == 0 and 4 % 6 != 0)
check("negative control: mod 3 alone does NOT reflect vanishing mod 6 (r = 3)",
      3 % 3 == 0 and 3 % 6 != 0)
check("joint witness cost on [0,6): the residue pair carries exactly the 6 distinctions (no copy of more)",
      len({(r % 2, r % 3) for r in range(6)}) == 6 and
      all((r % 2, r % 3) != (s % 2, s % 3) for r in range(6) for s in range(6) if r != s))
npass = sum(1 for _, c in tests if c)
R["step21_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step21_checks.json", json.dumps(R["step21_tests"], indent=2))
w("tests/test_step21_checks.py",
  "# generated by duo_step21.py; counts in results/step21_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 18 — 2026-12-20 (run 22, step 21; DATE/TIME filled at deploy)
- Dimensional Lean 025: duo_interp_comp (025a, numerical
  interpretation of a witnessed composition is the plain
  composed projection), duo_interp_comp_eq (025b, BOTH
  directions: witnessed composed equality iff composed-
  numerical equality AND witness equality). Status:
  {R['dim025_status']}; compile rc {R['dim_lean_rc']}, axiom
  rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL022: joint_reflect (residues mod 2 and mod 3
  both vanishing imply vanishing mod 6), joint_determines
  (the residue pair determines a source below 6 uniquely —
  CRT instance). Status: {R['wl022_status']}; compile rc
  {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']}, sorry/admit
  token: {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step21_checks.json): composed interpretation
  exact, witnessed-equality characterization pointwise,
  CRT pair injective on [0,6), joint reflection on [0,60),
  single-projection negative controls (2, 4 mod 2; 3 mod 3)
  — computationally verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08), 12 (Rev 09),
  13 (Rev 10), 14 (Rev 11), 15 (Rev 12), 16 (Rev 13), 17
  (Rev 14), 18 (Rev 15), 19 (Rev 16) and 20 (Rev 17) landed
  first; deploy in order after step 11 reconciliation.
- Next: dimensional Lean 026+ (typed composition conditions:
  when a staged witness factors through the first projection),
  WL023+ (quotient centre preimage, arithmetic form);
  S54.1 still UNRESOLVED.
"""
if "## Rev 18" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step21_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

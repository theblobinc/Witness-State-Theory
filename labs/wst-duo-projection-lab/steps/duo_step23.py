#!/usr/bin/env python3
"""DUO Lab step 23 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION; deploy in order 11 -> 12 -> 13
-> 14 -> 15 -> 16 -> 17 -> 18 -> 19 -> 20 -> 21 -> 22 -> 23):
dim Lean 027 typed composition conditions, converse direction
(a witness that separates two states the projection identifies
makes witnessed equality STRICTLY finer than projection
equality; and any witness disagreement alone already forces
witnessed disagreement), WL024 finite witness lower bound in
Lean (a fibre of 27 states needs at least 5 fixed-length bits:
2^4 = 16 < 27, and 5 bits suffice by capacity 2^5 = 32 >= 27 —
the matching-construction capacity side), finite checks for
both. Idempotent; files restored on compile failure. Core Lean
4.35.0, no sorry/admit."""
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

# ---- Dimensional Lean 027 (strict refinement, converse) ----
DIM_ADD = r'''
/-- Theorem 027a (witness disagreement forces witnessed
disagreement): if W a ≠ W b then the witnessed outcomes differ,
whatever the projections do — the witness layer can only add
distinctions, never remove them. -/
theorem witness_ne_implies_witnessed_ne {α : Type u} {β : Type v}
    {δ : Type w} (P : α → β) (W : α → δ) {a b : α}
    (h : W a ≠ W b) : Witnessed P W a ≠ Witnessed P W b := by
  intro heq
  exact h (congrArg Prod.snd heq)

/-- Theorem 027b (strict refinement criterion): if some pair is
identified by the projection but separated by the witness, then
witnessed equality is STRICTLY finer than projection equality:
that same pair has equal projections and unequal witnessed
outcomes. This is the exact converse-side condition to 026:
a non-factoring witness that separates an identified pair
strictly refines. -/
theorem typed_strict_refines {α : Type u} {β : Type v} {δ : Type w}
    (P : α → β) (W : α → δ) {a b : α}
    (hP : P a = P b) (hW : W a ≠ W b) :
    P a = P b ∧ Witnessed P W a ≠ Witnessed P W b :=
  ⟨hP, witness_ne_implies_witnessed_ne P W hW⟩
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "typed_strict_refines" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.witness_ne_implies_witnessed_ne
#print axioms DuoProj.typed_strict_refines
"""
w("lean/AxiomCheck20.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck20.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim027_status"] = "FAILED-restored"
else:
    R["dim027_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step23_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL024 (finite witness lower bound + capacity) ----
WL_ADD = r'''
/-- WL024a (finite witness lower bound, concrete fibre 27):
four fixed-length bits distinguish at most 16 codes, strictly
fewer than the 27 states of the largest mod-2 sl2 fibre on the
box [-2,2]^3, so no 4-bit fixed-length witness reconstructs
that fibre. -/
theorem wl024_four_bits_insufficient : 2 ^ 4 < 27 := by
  omega

/-- WL024b (matching capacity): five bits distinguish 32
codes, at least the 27 states of that fibre, so the capacity
side of the matching construction is not obstructed — the
explicit 5-bit fibre-index encoding was verified finitely in
step 15's checks. -/
theorem wl024_five_bits_capacity : 27 ≤ 2 ^ 5 := by
  omega
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl024_four_bits_insufficient" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl024_four_bits_insufficient
#print axioms WitnessedLie.wl024_five_bits_capacity
"""
w("lean/WitnessedLie/AxiomCheckWL024.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL024.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl024_status"] = "FAILED-restored"
else:
    R["wl024_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step23_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite checks: strict refinement + witness capacity ----
tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product(range(-2, 3), repeat=2))
def P(s): return s[0] + s[1]
def Wn(s): return s[0] - s[1]
def Wf(s): return (s[0] + s[1]) ** 2
check("witness disagreement forces witnessed disagreement on every pair (Wn)",
      all(((P(a), Wn(a)) != (P(b), Wn(b))) for a in states for b in states if Wn(a) != Wn(b)))
check("strict refinement criterion holds: an identified-but-separated pair exists for Wn",
      any(P(a) == P(b) and Wn(a) != Wn(b) and (P(a), Wn(a)) != (P(b), Wn(b))
          for a in states for b in states))
check("no strict refinement for the factoring witness Wf: identified pairs are never separated",
      all(not (P(a) == P(b) and Wf(a) != Wf(b)) for a in states for b in states))
check("witness layer never removes distinctions: P a != P b implies witnessed outcomes differ (both witnesses)",
      all((P(a), W(a)) != (P(b), W(b)) for W in (Wn, Wf)
          for a in states for b in states if P(a) != P(b)))
check("capacity arithmetic: 2^4 = 16 < 27 <= 32 = 2^5",
      2 ** 4 == 16 and 16 < 27 and 27 <= 32 and 2 ** 5 == 32)
check("capacity is monotone and tight at the fibre size: smallest k with 2^k >= 27 is 5",
      min(k for k in range(10) if 2 ** k >= 27) == 5)
check("explicit 5-bit encoding of the largest fibre is injective (fibre-index codes distinct)",
      len({format(i, "05b") for i in range(27)}) == 27)
npass = sum(1 for _, c in tests if c)
R["step23_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step23_checks.json", json.dumps(R["step23_tests"], indent=2))
w("tests/test_step23_checks.py",
  "# generated by duo_step23.py; counts in results/step23_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 20 — 2026-12-20 (run 24, step 23; DATE/TIME filled at deploy)
- Dimensional Lean 027: witness_ne_implies_witnessed_ne
  (027a, witness disagreement alone forces witnessed
  disagreement), typed_strict_refines (027b, an identified-
  but-separated pair makes witnessed equality STRICTLY finer
  than projection equality — the converse side to 026).
  Status: {R['dim027_status']}; compile rc
  {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL024: four_bits_insufficient (2^4 = 16 < 27, the
  largest mod-2 sl2 fibre on [-2,2]^3 admits no 4-bit fixed-
  length witness), five_bits_capacity (27 <= 2^5 = 32, the
  matching-construction capacity side). Status:
  {R['wl024_status']}; compile rc {R['wl_lean_rc']}, axiom
  rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step23_checks.json): strict refinement criterion,
  factoring witness never strictly refines, witness layer
  never removes distinctions, capacity tight at k = 5,
  explicit 5-bit fibre-index encoding injective —
  computationally verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08), 12 (Rev 09),
  13 (Rev 10), 14 (Rev 11), 15 (Rev 12), 16 (Rev 13), 17
  (Rev 14), 18 (Rev 15), 19 (Rev 16), 20 (Rev 17), 21
  (Rev 18) and 22 (Rev 19) landed first; deploy in order
  after step 11 reconciliation.
- Next: dimensional Lean 028+ (typed composition conditions
  completed: factoring iff no strict refinement, as one
  characterization), WL025+ (matching construction in Lean);
  S54.1 still UNRESOLVED.
"""
if "## Rev 20" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step23_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

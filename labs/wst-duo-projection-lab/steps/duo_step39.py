#!/usr/bin/env python3
"""DUO Lab step 39 (2026-12-20): dim Lean 043 witnessed
label pairs (equal labels give equal witnessed
projections; witnessed equality is label-pair equality;
a refined member's witnessed projection is its label);
WL040 duoCode arithmetic (neg-add decode, neg-add
reconstruction, sub-neg determination). Idempotent; files restored on
compile failure. Core Lean 4.35.0, no sorry/admit."""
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
/-- Theorem 043a (equal labels, equal witnessed):
states with the same witnessed-projection label pair
have equal witnessed projections. -/
theorem witnessed_eq_of_label_pair {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : (P x, W x) = (y, w₀))
    (hz : (P z, W z) = (y, w₀)) :
    Witnessed P W x = Witnessed P W z := by
  show (P x, W x) = (P z, W z)
  rw [hx, hz]

/-- Theorem 043b (witnessed equality is label-pair
equality): the witnessed projections agree iff the
label pairs agree. -/
theorem witnessed_eq_iff_label_pair {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (x z : α) :
    Witnessed P W x = Witnessed P W z ↔
      (P x, W x) = (P z, W z) :=
  ⟨fun h => h, fun h => h⟩

/-- Theorem 043c (refined member's witnessed projection
is its label): a refined-fibre member's witnessed
projection equals the fibre label pair. -/
theorem refined_witnessed_eq_label {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x : α} (hx : RefinedFibre P W y w₀ x) :
    Witnessed P W x = (y, w₀) :=
  refined_label_pair P W hx
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "witnessed_eq_of_label_pair" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.witnessed_eq_of_label_pair
#print axioms DuoProj.witnessed_eq_iff_label_pair
#print axioms DuoProj.refined_witnessed_eq_label
"""
w("lean/AxiomCheck35.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck35.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim043_status"] = "FAILED-restored"
else:
    R["dim043_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step39_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL040a (decode of the code of -a + b): the signed
DUO code of a negated sum decodes back exactly. -/
theorem wl040_decode_code_neg_add (a b p : Int) :
    duoDecode p (duoCode p (-a + b)) = -a + b :=
  wl032_decode_encode (-a + b) p

/-- WL040b (neg-add reconstruction): the cycle
component times p plus the residue component of the
code of -a + b is exactly -a + b. -/
theorem wl040_neg_add_reconstruct (a b p : Int) :
    p * (duoCode p (-a + b)).1 + (duoCode p (-a + b)).2
      = -a + b := by
  show duoDecode p (duoCode p (-a + b)) = -a + b
  exact wl032_decode_encode (-a + b) p

/-- WL040c (sub-neg determination): equal codes of
a - -b and c - -d force a - -b = c - -d (via WL032c). -/
theorem wl040_code_sub_neg_determines (a b c d p : Int)
    (h : duoCode p (a - -b) = duoCode p (c - -d)) :
    a - -b = c - -d :=
  wl032_encode_injective (a - -b) (c - -d) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl040_decode_code_neg_add" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl040_decode_code_neg_add
#print axioms WitnessedLie.wl040_neg_add_reconstruct
#print axioms WitnessedLie.wl040_code_sub_neg_determines
"""
w("lean/WitnessedLie/AxiomCheckWL040.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL040.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl040_status"] = "FAILED-restored"
else:
    R["wl040_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step39_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
def Wit(s): return (P(s), W(s))
fib = {}
for s in states: fib.setdefault((P(s), W(s)), set()).add(s)
check("043a instance: states sharing a label pair have equal witnessed projections on the cube",
      all(Wit(x) == Wit(z) for k, v in fib.items() for x in v for z in v))
check("043b instance: witnessed equality iff label-pair equality on all cube pairs",
      all((Wit(x) == Wit(z)) == ((P(x), W(x)) == (P(z), W(z))) for x in states for z in states))
check("043c instance: a refined member's witnessed projection is its fibre label on the cube",
      all(Wit(s) == k for k, v in fib.items() for s in v))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL040a instance: decode(encode(-a + b)) = -a + b on [-40,40] pairs, p in {2,3,5,7}",
      all(dec(p, enc(p, -a + b)) == -a + b for p in (2, 3, 5, 7) for a in range(-40, 41) for b in range(-40, 41)))
check("WL040b instance: p*cycle + residue of encode(-a + b) = -a + b on [-40,40] pairs",
      all(p * enc(p, -a + b)[0] + enc(p, -a + b)[1] == -a + b for p in (2, 3, 5, 7) for a in range(-40, 41) for b in range(-40, 41)))
check("WL040c instance: equal codes of a - -b and c - -d force equality on [-15,15] quadruples, p=3",
      all((enc(3, a - -b) != enc(3, c - -d)) or (a - -b == c - -d)
          for a in range(-15, 16) for b in range(-15, 16) for c in range(-15, 16) for d in range(-15, 16)))
check("WL040 negative control: residue alone does not determine -a + b (classes many-to-one)",
      any(len({(-a + b) for a in range(-40, 41) for b in range(-40, 41) if (-a + b) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step39_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step39_checks.json", json.dumps(R["step39_tests"], indent=2))
w("tests/test_step39_checks.py",
  "# generated by duo_step39.py; counts in results/step39_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 36 — 2026-12-20 (step 39)
- Dimensional Lean 043: witnessed_eq_of_label_pair (043a) +
  witnessed_eq_iff_label_pair (043b) + refined_witnessed_eq_label
  (043c) — equal labels give equal witnessed projections,
  witnessed equality is label-pair equality, and a refined
  member's witnessed projection is its label. Status:
  {R['dim043_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL040: wl040_decode_code_neg_add +
  wl040_neg_add_reconstruct + wl040_code_sub_neg_determines —
  duoCode neg-add decode, neg-add reconstruction and
  sub-neg determination at function level. Status:
  {R['wl040_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step39_checks.json) — computationally verified
  within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 044+ (observability rank form in
  Lean, or list-based fibre counting), WL041+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 36 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step39_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

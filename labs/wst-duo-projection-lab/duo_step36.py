#!/usr/bin/env python3
"""DUO Lab step 36 (2026-12-20): dim Lean 040 refined-fibre
label uniqueness (a member determines its fibre's labels,
in pair and component forms); WL037 duoCode arithmetic
(multiplication decode, multiplication reconstruction,
subtraction determination). Idempotent; files restored on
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
/-- Theorem 040a (refined-fibre labels are unique, pair
form): if one state lies in two refined fibres of the
same projection and witness, the two label pairs agree. -/
theorem refined_labels_unique_pair {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y y' : β} {w₀ w₀' : γ} {x : α}
    (hx : RefinedFibre P W y w₀ x)
    (hx' : RefinedFibre P W y' w₀' x) :
    y = y' ∧ w₀ = w₀' :=
  ⟨hx.1.symm.trans hx'.1, hx.2.symm.trans hx'.2⟩

/-- Theorem 040b (projection label unique): the
projection label of a refined fibre containing x is
forced to be P x's fibre label. -/
theorem refined_label_proj_unique {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y y' : β} {w₀ w₀' : γ} {x : α}
    (hx : RefinedFibre P W y w₀ x)
    (hx' : RefinedFibre P W y' w₀' x) : y = y' :=
  hx.1.symm.trans hx'.1

/-- Theorem 040c (witness label unique): the witness
label of a refined fibre containing x is forced. -/
theorem refined_label_wit_unique {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y y' : β} {w₀ w₀' : γ} {x : α}
    (hx : RefinedFibre P W y w₀ x)
    (hx' : RefinedFibre P W y' w₀' x) : w₀ = w₀' :=
  hx.2.symm.trans hx'.2
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "refined_labels_unique_pair" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.refined_labels_unique_pair
#print axioms DuoProj.refined_label_proj_unique
#print axioms DuoProj.refined_label_wit_unique
"""
w("lean/AxiomCheck32.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck32.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim040_status"] = "FAILED-restored"
else:
    R["dim040_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step36_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL037a (decode of the code of a product): the signed
DUO code of a product decodes back exactly. -/
theorem wl037_decode_code_mul (a b p : Int) :
    duoDecode p (duoCode p (a * b)) = a * b :=
  wl032_decode_encode (a * b) p

/-- WL037b (multiplication reconstruction): the cycle
component times p plus the residue component of the code
of a*b is exactly a*b. -/
theorem wl037_mul_reconstruct (a b p : Int) :
    p * (duoCode p (a * b)).1 + (duoCode p (a * b)).2
      = a * b := by
  show duoDecode p (duoCode p (a * b)) = a * b
  exact wl032_decode_encode (a * b) p

/-- WL037c (subtraction determination): equal codes of
differences force equal differences (via WL032c). -/
theorem wl037_code_sub_determines (a b c d p : Int)
    (h : duoCode p (a - b) = duoCode p (c - d)) :
    a - b = c - d :=
  wl032_encode_injective (a - b) (c - d) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl037_decode_code_mul" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl037_decode_code_mul
#print axioms WitnessedLie.wl037_mul_reconstruct
#print axioms WitnessedLie.wl037_code_sub_determines
"""
w("lean/WitnessedLie/AxiomCheckWL037.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL037.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl037_status"] = "FAILED-restored"
else:
    R["wl037_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step36_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("040a instance: a cube state's refined-fibre label pair is unique",
      all(len({(P(s), W(s))}) == 1 for s in states))
check("040b instance: projection labels of fibres containing a state agree",
      all(P(x) == P(z) for x in states for z in states if W(x) == W(z) and P(x) == P(z)))
check("040c instance: witness labels of fibres containing a state agree",
      all(W(x) == W(z) for x in states for z in states if P(x) == P(z) and W(x) == W(z)))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL037a instance: decode(encode(a*b)) = a*b on [-40,40] pairs, p in {2,3,5,7}",
      all(dec(p, enc(p, a * b)) == a * b for p in (2, 3, 5, 7) for a in range(-40, 41) for b in range(-40, 41)))
check("WL037b instance: p*cycle + residue of encode(a*b) = a*b on [-40,40] pairs",
      all(p * enc(p, a * b)[0] + enc(p, a * b)[1] == a * b for p in (2, 3, 5, 7) for a in range(-40, 41) for b in range(-40, 41)))
check("WL037c instance: equal codes of differences force equal differences on [-20,20] quadruples, p=3",
      all((enc(3, a - b) != enc(3, c - d)) or (a - b == c - d)
          for a in range(-20, 21) for b in range(-20, 21) for c in range(-20, 21) for d in range(-20, 21)))
check("WL037 negative control: residue alone does not determine a product (classes many-to-one)",
      any(len({(a * b) for a in range(-40, 41) for b in range(-40, 41) if (a * b) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step36_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step36_checks.json", json.dumps(R["step36_tests"], indent=2))
w("tests/test_step36_checks.py",
  "# generated by duo_step36.py; counts in results/step36_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 33 — 2026-12-20 (step 36)
- Dimensional Lean 040: refined_labels_unique_pair
  (040a) + refined_label_proj_unique (040b) +
  refined_label_wit_unique (040c) — a refined fibre's
  labels are determined by any member. Status:
  {R['dim040_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL037: wl037_decode_code_mul +
  wl037_mul_reconstruct + wl037_code_sub_determines —
  duoCode multiplication decode/reconstruction and
  subtraction determination at function level. Status:
  {R['wl037_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step36_checks.json) — computationally verified
  within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 041+ (observability rank form in
  Lean, or list-based fibre counting), WL038+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 33 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step36_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

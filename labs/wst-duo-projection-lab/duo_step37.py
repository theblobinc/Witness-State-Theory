#!/usr/bin/env python3
"""DUO Lab step 37 (2026-12-20): dim Lean 041 refined-fibre
construction and co-membership transitivity (fibre+witness
build a refined membership; chains of co-membership
determine projection and witness); WL038 duoCode
arithmetic (add-neg decode, neg-product reconstruction,
add-sub determination). Idempotent; files restored on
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
/-- Theorem 041a (refined membership from components):
a state in the plain fibre whose witness matches the
label lies in the refined fibre. -/
theorem refined_of_fibre_and_witness {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y : β} {w₀ : γ} {x : α} (hx : Fibre P y x)
    (hw : W x = w₀) : RefinedFibre P W y w₀ x :=
  ⟨hx, hw⟩

/-- Theorem 041b (co-membership chain, projection):
co-membership is transitive for the projection
component across a chain x, z, t in one refined fibre. -/
theorem refined_chain_proj {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z t : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z)
    (ht : RefinedFibre P W y w₀ t) : P x = P t :=
  (refined_determines_proj P W hx hz).trans
    (refined_determines_proj P W hz ht)

/-- Theorem 041c (co-membership chain, witness):
co-membership is transitive for the witness component
across a chain x, z, t in one refined fibre. -/
theorem refined_chain_witness {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z t : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z)
    (ht : RefinedFibre P W y w₀ t) : W x = W t :=
  (refined_determines_witness P W hx hz).trans
    (refined_determines_witness P W hz ht)
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "refined_of_fibre_and_witness" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.refined_of_fibre_and_witness
#print axioms DuoProj.refined_chain_proj
#print axioms DuoProj.refined_chain_witness
"""
w("lean/AxiomCheck33.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck33.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim041_status"] = "FAILED-restored"
else:
    R["dim041_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step37_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL038a (decode of the code of a + -b): the signed
DUO code of a sum with a negation decodes back exactly. -/
theorem wl038_decode_code_add_neg (a b p : Int) :
    duoDecode p (duoCode p (a + -b)) = a + -b :=
  wl032_decode_encode (a + -b) p

/-- WL038b (negated-product reconstruction): the cycle
component times p plus the residue component of the
code of a * -b is exactly a * -b. -/
theorem wl038_neg_mul_reconstruct (a b p : Int) :
    p * (duoCode p (a * -b)).1 + (duoCode p (a * -b)).2
      = a * -b := by
  show duoDecode p (duoCode p (a * -b)) = a * -b
  exact wl032_decode_encode (a * -b) p

/-- WL038c (add-sub determination): equal codes of
(a + b) - c expressions force equal values (via WL032c). -/
theorem wl038_code_add_sub_determines (a b c d e f p : Int)
    (h : duoCode p ((a + b) - c) = duoCode p ((d + e) - f)) :
    (a + b) - c = (d + e) - f :=
  wl032_encode_injective ((a + b) - c) ((d + e) - f) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl038_decode_code_add_neg" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl038_decode_code_add_neg
#print axioms WitnessedLie.wl038_neg_mul_reconstruct
#print axioms WitnessedLie.wl038_code_add_sub_determines
"""
w("lean/WitnessedLie/AxiomCheckWL038.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL038.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl038_status"] = "FAILED-restored"
else:
    R["wl038_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step37_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
fib = {}
for s in states: fib.setdefault((P(s), W(s)), set()).add(s)
check("041a instance: fibre membership + witness match build refined membership on the cube",
      all(s in fib[(P(s), W(s))] for s in states))
check("041b instance: co-membership chains determine the projection on the cube",
      all(P(x) == P(t) for v in fib.values() for x in v for z in v for t in v))
check("041c instance: co-membership chains determine the witness on the cube",
      all(W(x) == W(t) for v in fib.values() for x in v for z in v for t in v))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL038a instance: decode(encode(a + -b)) = a + -b on [-40,40] pairs, p in {2,3,5,7}",
      all(dec(p, enc(p, a + -b)) == a + -b for p in (2, 3, 5, 7) for a in range(-40, 41) for b in range(-40, 41)))
check("WL038b instance: p*cycle + residue of encode(a * -b) = a * -b on [-40,40] pairs",
      all(p * enc(p, a * -b)[0] + enc(p, a * -b)[1] == a * -b for p in (2, 3, 5, 7) for a in range(-40, 41) for b in range(-40, 41)))
check("WL038c instance: equal codes of (a+b)-c force equal values on [-7,7] sextuples, p=3",
      all((enc(3, (a + b) - c) != enc(3, (d + e) - f)) or ((a + b) - c == (d + e) - f)
          for a in range(-7, 8) for b in range(-7, 8) for c in range(-7, 8)
          for d in range(-7, 8) for e in range(-7, 8) for f in range(-7, 8)))
check("WL038 negative control: residue alone does not determine a + -b (classes many-to-one)",
      any(len({(a + -b) for a in range(-40, 41) for b in range(-40, 41) if (a + -b) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step37_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step37_checks.json", json.dumps(R["step37_tests"], indent=2))
w("tests/test_step37_checks.py",
  "# generated by duo_step37.py; counts in results/step37_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 34 — 2026-12-20 (step 37)
- Dimensional Lean 041: refined_of_fibre_and_witness
  (041a) + refined_chain_proj (041b) +
  refined_chain_witness (041c) — refined membership is
  built from fibre + witness components, and
  co-membership chains determine both components. Status:
  {R['dim041_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL038: wl038_decode_code_add_neg +
  wl038_neg_mul_reconstruct + wl038_code_add_sub_determines —
  duoCode add-neg decode, negated-product reconstruction
  and add-sub determination at function level. Status:
  {R['wl038_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step37_checks.json) — computationally verified
  within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 042+ (observability rank form in
  Lean, or list-based fibre counting), WL039+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 34 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step37_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

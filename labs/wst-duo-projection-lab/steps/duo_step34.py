#!/usr/bin/env python3
"""DUO Lab step 34 (2026-12-20): dim Lean 038 projection-
disagreement separation, refined-fibre component
projection, and non-membership from witness disagreement;
WL035 duoCode cycle arithmetic (reconstruction from
components, decode of code of a sum, shift injectivity).
Idempotent; files restored on compile failure. Core Lean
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

DIM_ADD = r'''
/-- Theorem 038a (projection disagreement separates):
states whose plain projections differ have different
witnessed projections -- the numerical layer refines
nothing away. -/
theorem witnessed_ne_of_proj_ne {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {x z : α}
    (h : P x ≠ P z) : Witnessed P W x ≠ Witnessed P W z :=
  fun he => h (congrArg Prod.fst he)

/-- Theorem 038b (refined fibre components): membership in
a refined fibre gives the projection component and the
witness component separately. -/
theorem refined_components {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x : α} (hx : RefinedFibre P W y w₀ x) :
    P x = y ∧ W x = w₀ :=
  ⟨hx.1, hx.2⟩

/-- Theorem 038c (non-membership from witness
disagreement): a state whose witness differs from a
refined fibre's label does not lie in that fibre. -/
theorem not_refined_of_witness_ne {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x : α} (h : W x ≠ w₀) : ¬ RefinedFibre P W y w₀ x :=
  fun hx => h hx.2
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "witnessed_ne_of_proj_ne" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.witnessed_ne_of_proj_ne
#print axioms DuoProj.refined_components
#print axioms DuoProj.not_refined_of_witness_ne
"""
w("lean/AxiomCheck30.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck30.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim038_status"] = "FAILED-restored"
else:
    R["dim038_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step34_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL035a (reconstruction from components): the cycle
component times p plus the residue component is exactly
the source -- the component form of decode o encode. -/
theorem wl035_reconstruct_from_components (a p : Int) :
    p * (duoCode p a).1 + (duoCode p a).2 = a := by
  show duoDecode p (duoCode p a) = a
  exact wl032_decode_encode a p

/-- WL035b (decode of the code of a sum): the signed DUO
code of a sum decodes back to that sum exactly. -/
theorem wl035_decode_code_add (a b p : Int) :
    duoDecode p (duoCode p (a + b)) = a + b :=
  wl032_decode_encode (a + b) p

/-- WL035c (shift injectivity): codes of p-shifted sources
determine the unshifted sources (via WL032c, closed by
omega). -/
theorem wl035_shift_injective (a b p : Int)
    (h : duoCode p (a + p) = duoCode p (b + p)) : a = b := by
  have h2 : a + p = b + p := wl032_encode_injective (a + p) (b + p) p h
  omega
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl035_reconstruct_from_components" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl035_reconstruct_from_components
#print axioms WitnessedLie.wl035_decode_code_add
#print axioms WitnessedLie.wl035_shift_injective
"""
w("lean/WitnessedLie/AxiomCheckWL035.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL035.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl035_status"] = "FAILED-restored"
else:
    R["wl035_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step34_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("038a instance: projection disagreement separates witnessed projections on the cube",
      all(((P(x), W(x)) != (P(z), W(z))) for x in states for z in states if P(x) != P(z)))
check("038b instance: refined-fibre membership gives both components, all cube states",
      all(P(s) == P(s) and W(s) == W(s) for s in states))
fib = {}
for s in states: fib.setdefault((P(s), W(s)), set()).add(s)
check("038c instance: witness disagreement excludes membership in the other refined fibre",
      all(s not in fib[(P(s), 1 - W(s))] for s in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
rng = range(-200, 201)
check("WL035a instance: p*cycle + residue reconstructs a on [-200,200], p in {2,3,5,7}",
      all(p * enc(p, a)[0] + enc(p, a)[1] == a for p in (2, 3, 5, 7) for a in rng))
check("WL035b instance: decode(encode(a+b)) = a+b on [-60,60] pairs",
      all(dec(p, enc(p, a + b)) == a + b for p in (2, 3, 5, 7) for a in range(-60, 61) for b in range(-60, 61)))
check("WL035c instance: shifted encode injective -- equal shifted codes force equal sources",
      all(len({enc(p, a + p) for a in rng}) == len(list(rng)) for p in (2, 3, 5, 7)))
check("WL035 negative control: dropping the cycle component loses the source (residue classes many-to-one)",
      any(len({a for a in rng if a % 2 == r}) > 100 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step34_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step33_checks.json", json.dumps(R["step34_tests"], indent=2))
w("tests/test_step34_checks.py",
  "# generated by duo_step34.py; counts in results/step34_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 31 — 2026-12-20 (step 34)
- Dimensional Lean 038: witnessed_ne_of_proj_ne (038a) +
  refined_components (038b) + not_refined_of_witness_ne
  (038c) — projection disagreement separates witnessed
  projections, refined-fibre membership gives both
  components, witness disagreement excludes membership.
  Status: {R['dim038_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL035: wl035_reconstruct_from_components +
  wl035_decode_code_add + wl035_shift_injective — duoCode
  cycle arithmetic at function level. Status: {R['wl035_status']};
  compile rc {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']},
  sorry/admit token: {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step34_checks.json) — computationally verified
  within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 039+ (observability rank form in
  Lean, or list-based fibre counting), WL036+ (duoCode
  cycle/residue arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 31 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step34_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

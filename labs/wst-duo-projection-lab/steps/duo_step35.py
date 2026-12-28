#!/usr/bin/env python3
"""DUO Lab step 35 (2026-12-20): dim Lean 039 refined-fibre
determination (non-membership from projection disagreement,
co-membership determines projection and witness);
WL036 duoCode arithmetic (subtraction decode, negation
reconstruction, add-determination). Idempotent; files
restored on compile failure. Core Lean 4.35.0, no
sorry/admit."""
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
/-- Theorem 039a (non-membership from projection
disagreement): a state whose projection differs from a
refined fibre's projection value does not lie in it. -/
theorem not_refined_of_proj_ne {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x : α} (h : P x ≠ y) : ¬ RefinedFibre P W y w₀ x :=
  fun hx => h hx.1

/-- Theorem 039b (co-membership determines projection):
two states in the same refined fibre have equal plain
projections. -/
theorem refined_determines_proj {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) : P x = P z :=
  hx.1.trans hz.1.symm

/-- Theorem 039c (co-membership determines witness):
two states in the same refined fibre have equal
witnesses. -/
theorem refined_determines_witness {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y : β} {w₀ : γ} {x z : α}
    (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) : W x = W z :=
  hx.2.trans hz.2.symm
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "not_refined_of_proj_ne" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.not_refined_of_proj_ne
#print axioms DuoProj.refined_determines_proj
#print axioms DuoProj.refined_determines_witness
"""
w("lean/AxiomCheck31.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck31.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim039_status"] = "FAILED-restored"
else:
    R["dim039_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step35_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL036a (decode of the code of a difference): the
signed DUO code of a difference decodes back exactly. -/
theorem wl036_decode_code_sub (a b p : Int) :
    duoDecode p (duoCode p (a - b)) = a - b :=
  wl032_decode_encode (a - b) p

/-- WL036b (negation reconstruction): the cycle component
times p plus the residue component of the code of -a is
exactly -a. -/
theorem wl036_neg_reconstruct (a p : Int) :
    p * (duoCode p (-a)).1 + (duoCode p (-a)).2 = -a := by
  show duoDecode p (duoCode p (-a)) = -a
  exact wl032_decode_encode (-a) p

/-- WL036c (add-determination): equal codes of sums force
equal sums (via WL032c injectivity). -/
theorem wl036_code_add_determines (a b c d p : Int)
    (h : duoCode p (a + b) = duoCode p (c + d)) :
    a + b = c + d :=
  wl032_encode_injective (a + b) (c + d) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl036_decode_code_sub" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl036_decode_code_sub
#print axioms WitnessedLie.wl036_neg_reconstruct
#print axioms WitnessedLie.wl036_code_add_determines
"""
w("lean/WitnessedLie/AxiomCheckWL036.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL036.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl036_status"] = "FAILED-restored"
else:
    R["wl036_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step35_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
fib = {}
for s in states: fib.setdefault((P(s), W(s)), set()).add(s)
check("039a instance: projection disagreement excludes refined-fibre membership on the cube",
      all(s not in fib[(1 - P(s), W(s))] for s in states))
check("039b instance: co-members of a refined fibre share the projection",
      all(P(x) == P(z) for v in fib.values() for x in v for z in v))
check("039c instance: co-members of a refined fibre share the witness",
      all(W(x) == W(z) for v in fib.values() for x in v for z in v))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
rng = range(-200, 201)
check("WL036a instance: decode(encode(a-b)) = a-b on [-60,60] pairs, p in {2,3,5,7}",
      all(dec(p, enc(p, a - b)) == a - b for p in (2, 3, 5, 7) for a in range(-60, 61) for b in range(-60, 61)))
check("WL036b instance: p*cycle + residue of encode(-a) = -a on [-200,200]",
      all(p * enc(p, -a)[0] + enc(p, -a)[1] == -a for p in (2, 3, 5, 7) for a in rng))
check("WL036c instance: equal codes of sums force equal sums on [-25,25] quadruples, p=3",
      all((enc(3, a + b) != enc(3, c + d)) or (a + b == c + d)
          for a in range(-25, 26) for b in range(-25, 26) for c in range(-25, 26) for d in range(-25, 26)))
check("WL036 negative control: residue alone does not determine a difference (classes many-to-one)",
      any(len({(a - b) for a in range(-60, 61) for b in range(-60, 61) if (a - b) % 2 == r}) > 50 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step35_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step35_checks.json", json.dumps(R["step35_tests"], indent=2))
w("tests/test_step35_checks.py",
  "# generated by duo_step35.py; counts in results/step35_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 32 — 2026-12-20 (step 35)
- Dimensional Lean 039: not_refined_of_proj_ne (039a) +
  refined_determines_proj (039b) +
  refined_determines_witness (039c) — projection
  disagreement excludes refined-fibre membership;
  co-membership determines both components. Status:
  {R['dim039_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL036: wl036_decode_code_sub +
  wl036_neg_reconstruct + wl036_code_add_determines —
  duoCode subtraction/negation/add-determination at
  function level. Status: {R['wl036_status']}; compile
  rc {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']},
  sorry/admit token: {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step35_checks.json) — computationally verified
  within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 040+ (observability rank form in
  Lean, or list-based fibre counting), WL037+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 32 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step35_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

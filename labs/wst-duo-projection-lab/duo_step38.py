#!/usr/bin/env python3
"""DUO Lab step 38 (2026-12-20): dim Lean 042 refined-fibre
label pairs (a refined membership determines the label
pair (P x, W x) = (y, w0); co-members share one label
pair; a label-pair equality builds refined membership);
WL039 duoCode arithmetic (sub-neg decode, subtraction
reconstruction, multiplication determination). Idempotent; files restored on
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
/-- Theorem 042a (refined label pair): a refined-fibre
member's witnessed projection, as a pair, is exactly
the fibre label. -/
theorem refined_label_pair {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x : α} (hx : RefinedFibre P W y w₀ x) :
    (P x, W x) = (y, w₀) :=
  Prod.ext hx.1 hx.2

/-- Theorem 042b (co-members share the label pair):
two members of one refined fibre have the same
witnessed-projection pair. -/
theorem refined_pair_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) :
    (P x, W x) = (P z, W z) :=
  Prod.ext (refined_determines_proj P W hx hz)
    (refined_determines_witness P W hx hz)

/-- Theorem 042c (label pair builds membership): if a
state's witnessed-projection pair equals the label,
the state lies in the refined fibre. -/
theorem refined_of_label_pair {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x : α} (h : (P x, W x) = (y, w₀)) :
    RefinedFibre P W y w₀ x :=
  ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "refined_label_pair" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.refined_label_pair
#print axioms DuoProj.refined_pair_eq
#print axioms DuoProj.refined_of_label_pair
"""
w("lean/AxiomCheck34.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck34.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim042_status"] = "FAILED-restored"
else:
    R["dim042_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step38_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL039a (decode of the code of a - -b): the signed
DUO code of a difference with a negation decodes back
exactly. -/
theorem wl039_decode_code_sub_neg (a b p : Int) :
    duoDecode p (duoCode p (a - -b)) = a - -b :=
  wl032_decode_encode (a - -b) p

/-- WL039b (subtraction reconstruction): the cycle
component times p plus the residue component of the
code of a - b is exactly a - b. -/
theorem wl039_sub_reconstruct (a b p : Int) :
    p * (duoCode p (a - b)).1 + (duoCode p (a - b)).2
      = a - b := by
  show duoDecode p (duoCode p (a - b)) = a - b
  exact wl032_decode_encode (a - b) p

/-- WL039c (multiplication determination): equal codes
of products force equal products (via WL032c). -/
theorem wl039_code_mul_determines (a b c d p : Int)
    (h : duoCode p (a * b) = duoCode p (c * d)) :
    a * b = c * d :=
  wl032_encode_injective (a * b) (c * d) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl039_decode_code_sub_neg" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl039_decode_code_sub_neg
#print axioms WitnessedLie.wl039_sub_reconstruct
#print axioms WitnessedLie.wl039_code_mul_determines
"""
w("lean/WitnessedLie/AxiomCheckWL039.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL039.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl039_status"] = "FAILED-restored"
else:
    R["wl039_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step38_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
fib = {}
for s in states: fib.setdefault((P(s), W(s)), set()).add(s)
check("042a instance: a refined member's (P, W) pair is its fibre label on the cube",
      all((P(s), W(s)) == k for k, v in fib.items() for s in v))
check("042b instance: co-members share one (P, W) label pair on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for v in fib.values() for x in v for z in v))
check("042c instance: label-pair equality places a state in the refined fibre on the cube",
      all(s in fib[(P(s), W(s))] for s in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL039a instance: decode(encode(a - -b)) = a - -b on [-40,40] pairs, p in {2,3,5,7}",
      all(dec(p, enc(p, a - -b)) == a - -b for p in (2, 3, 5, 7) for a in range(-40, 41) for b in range(-40, 41)))
check("WL039b instance: p*cycle + residue of encode(a - b) = a - b on [-40,40] pairs",
      all(p * enc(p, a - b)[0] + enc(p, a - b)[1] == a - b for p in (2, 3, 5, 7) for a in range(-40, 41) for b in range(-40, 41)))
check("WL039c instance: equal codes of products force equal products on [-15,15] quadruples, p=3",
      all((enc(3, a * b) != enc(3, c * d)) or (a * b == c * d)
          for a in range(-15, 16) for b in range(-15, 16) for c in range(-15, 16) for d in range(-15, 16)))
check("WL039 negative control: residue alone does not determine a - b (classes many-to-one)",
      any(len({(a - b) for a in range(-40, 41) for b in range(-40, 41) if (a - b) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step38_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step38_checks.json", json.dumps(R["step38_tests"], indent=2))
w("tests/test_step38_checks.py",
  "# generated by duo_step37.py; counts in results/step38_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 35 — 2026-12-20 (step 38)
- Dimensional Lean 042: refined_label_pair (042a) +
  refined_pair_eq (042b) + refined_of_label_pair
  (042c) — a refined membership determines the label
  pair, co-members share one label pair, and a
  label-pair equality builds refined membership. Status:
  {R['dim042_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL039: wl039_decode_code_sub_neg +
  wl039_sub_reconstruct + wl039_code_mul_determines —
  duoCode sub-neg decode, subtraction reconstruction
  and multiplication determination at function level. Status:
  {R['wl039_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step38_checks.json) — computationally verified
  within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 043+ (observability rank form in
  Lean, or list-based fibre counting), WL040+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 35 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step38_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

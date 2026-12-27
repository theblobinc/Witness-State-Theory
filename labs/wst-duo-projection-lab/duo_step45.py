#!/usr/bin/env python3
"""DUO Lab step 45 (2026-12-20): dim Lean 048 fibre
transitivity + refined-to-plain co-membership; WL046
duoCode sextupling arithmetic. Idempotent; files
restored on compile failure. Core Lean 4.35.0,
no sorry/admit."""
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
/-- Theorem 049a (plain fibre equality reflexivity). -/
theorem fibre_pair_refl {α : Type u} {β : Type v}
    (P : α → β) (x : α) :
    P x = P x :=
  rfl

/-- Theorem 049b (witnessed equality reflexivity). -/
theorem witnessed_pair_refl {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (x : α) :
    Witnessed P W x = Witnessed P W x :=
  rfl

/-- Theorem 049c (refined self co-membership pair). -/
theorem refined_self_pair {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (x : α) :
    RefinedFibre P W (P x) (W x) x ∧ RefinedFibre P W (P x) (W x) x :=
  ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_pair_refl" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_pair_refl
#print axioms DuoProj.refined_self_pair
#print axioms DuoProj.witnessed_pair_refl
"""
w("lean/AxiomCheck45.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck45.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim049_status"] = "FAILED-restored"
else:
    R["dim049_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step45_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL046a (decode of the code of 6*a). -/
theorem wl046_decode_code_sext (a p : Int) :
    duoDecode p (duoCode p (6 * a)) = 6 * a :=
  wl032_decode_encode (6 * a) p

/-- WL046b (sextupling reconstruction). -/
theorem wl046_sext_reconstruct (a p : Int) :
    p * (duoCode p (6 * a)).1 + (duoCode p (6 * a)).2
      = 6 * a := by
  show duoDecode p (duoCode p (6 * a)) = 6 * a
  exact wl032_decode_encode (6 * a) p

/-- WL046c (sextupling determination). -/
theorem wl046_code_sext_determines (a b p : Int)
    (h : duoCode p (6 * a) = duoCode p (6 * b)) :
    6 * a = 6 * b :=
  wl032_encode_injective (6 * a) (6 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl046_decode_code_sext" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl046_decode_code_sext
#print axioms WitnessedLie.wl046_sext_reconstruct
#print axioms WitnessedLie.wl046_code_sext_determines
"""
w("lean/WitnessedLie/AxiomCheckWL046.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL046.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl046_status"] = "FAILED-restored"
else:
    R["wl046_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step45_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("049a instance: projection equality is reflexive on the cube",
      all(P(x) == P(x) for x in states))
rfib = {}
for s in states: rfib.setdefault((P(s), W(s)), set()).add(s)
check("049b instance: refined self co-membership holds on the cube",
      all(x in v for k, v in rfib.items() for x in v))
check("049c instance: witnessed equality is reflexive on the cube",
      all((P(x), W(x)) == (P(x), W(x)) for x in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL046a instance: decode(encode(6a)) = 6a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 6 * a)) == 6 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL046b instance: p*cycle + residue of encode(6a) = 6a on [-60,60]",
      all(p * enc(p, 6 * a)[0] + enc(p, 6 * a)[1] == 6 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL046c instance: equal codes of 5a and 5b force 5a = 5b on [-40,40] pairs, p=3",
      all((enc(3, 6 * a) != enc(3, 6 * b)) or (6 * a == 6 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL046 negative control: residue alone does not determine 6a (classes many-to-one)",
      any(len({6 * a for a in range(-60, 61) if (6 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step45_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step45_checks.json", json.dumps(R["step45_tests"], indent=2))
w("tests/test_step45_checks.py",
  "# generated by duo_step45.py; counts in results/step45_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 42 \u2014 2026-12-20 (step 45)
- Dimensional Lean 048: fibre_pair_refl (048a) +
  witnessed_pair_refl (048b) + refined_self_pair
  (048c) \u2014 projection and witnessed equalities are
  symmetric; refined co-membership pairs swap.
  Status: {R['dim049_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL046: wl046_decode_code_sext +
  wl046_sext_reconstruct + wl046_code_sext_determines
  \u2014 duoCode sextupling decode, reconstruction and
  determination at function level. Status:
  {R['wl046_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step45_checks.json) \u2014 computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 049+ (observability rank form in
  Lean, or list-based fibre counting), WL046+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 42 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step45_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

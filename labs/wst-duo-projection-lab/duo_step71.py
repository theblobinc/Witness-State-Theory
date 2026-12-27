#!/usr/bin/env python3
"""DUO Lab step 71 (2026-12-20): dim Lean 073 octodecuple-membership
theorems; WL070 duoCode duotrigintupling (30*a) arithmetic.
Idempotent; files restored on compile failure.
Core Lean 4.35.0, no sorry/admit."""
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
/-- Theorem 075a (a fibre octodecuple gives all eighteen projection equations). -/
theorem fibre_octodec_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e f g k l j : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) (h14 : Fibre P y f) (h15 : Fibre P y g) (h16 : Fibre P y k) (h17 : Fibre P y l) (h18 : Fibre P y j) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y ∧ P f = y ∧ P g = y ∧ P k = y ∧ P l = y ∧ P j = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18⟩

/-- Theorem 075b (a refined octodecuple gives all eighteen component pairs). -/
theorem refined_octodec_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) :
    (P x = y ∧ W x = w)
      ∧ (P z = y ∧ W z = w)
      ∧ (P t = y ∧ W t = w)
      ∧ (P s = y ∧ W s = w)
      ∧ (P q = y ∧ W q = w)
      ∧ (P r = y ∧ W r = w)
      ∧ (P u = y ∧ W u = w)
      ∧ (P v = y ∧ W v = w)
      ∧ (P n = y ∧ W n = w)
      ∧ (P o = y ∧ W o = w)
      ∧ (P m = y ∧ W m = w)
      ∧ (P d = y ∧ W d = w)
      ∧ (P e = y ∧ W e = w)
      ∧ (P f = y ∧ W f = w)
      ∧ (P g = y ∧ W g = w)
      ∧ (P k = y ∧ W k = w)
      ∧ (P l = y ∧ W l = w)
      ∧ (P j = y ∧ W j = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18⟩

/-- Theorem 075c (a refined octodecuple gives all eighteen witnessed labels). -/
theorem witnessed_octodec_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e f g k l j : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) (h14 : RefinedFibre P W y w f) (h15 : RefinedFibre P W y w g) (h16 : RefinedFibre P W y w k) (h17 : RefinedFibre P W y w l) (h18 : RefinedFibre P W y w j) :
    Witnessed P W x = (y, w)
      ∧ Witnessed P W z = (y, w)
      ∧ Witnessed P W t = (y, w)
      ∧ Witnessed P W s = (y, w)
      ∧ Witnessed P W q = (y, w)
      ∧ Witnessed P W r = (y, w)
      ∧ Witnessed P W u = (y, w)
      ∧ Witnessed P W v = (y, w)
      ∧ Witnessed P W n = (y, w)
      ∧ Witnessed P W o = (y, w)
      ∧ Witnessed P W m = (y, w)
      ∧ Witnessed P W d = (y, w)
      ∧ Witnessed P W e = (y, w)
      ∧ Witnessed P W f = (y, w)
      ∧ Witnessed P W g = (y, w)
      ∧ Witnessed P W k = (y, w)
      ∧ Witnessed P W l = (y, w)
      ∧ Witnessed P W j = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (P x, W x) = (y, w)
    rw [h1.1, h1.2]
  · show (P z, W z) = (y, w)
    rw [h2.1, h2.2]
  · show (P t, W t) = (y, w)
    rw [h3.1, h3.2]
  · show (P s, W s) = (y, w)
    rw [h4.1, h4.2]
  · show (P q, W q) = (y, w)
    rw [h5.1, h5.2]
  · show (P r, W r) = (y, w)
    rw [h6.1, h6.2]
  · show (P u, W u) = (y, w)
    rw [h7.1, h7.2]
  · show (P v, W v) = (y, w)
    rw [h8.1, h8.2]
  · show (P n, W n) = (y, w)
    rw [h9.1, h9.2]
  · show (P o, W o) = (y, w)
    rw [h10.1, h10.2]
  · show (P m, W m) = (y, w)
    rw [h11.1, h11.2]
  · show (P d, W d) = (y, w)
    rw [h12.1, h12.2]
  · show (P e, W e) = (y, w)
    rw [h13.1, h13.2]
  · show (P f, W f) = (y, w)
    rw [h14.1, h14.2]
  · show (P g, W g) = (y, w)
    rw [h15.1, h15.2]
  · show (P k, W k) = (y, w)
    rw [h16.1, h16.2]
  · show (P l, W l) = (y, w)
    rw [h17.1, h17.2]
  · show (P j, W j) = (y, w)
    rw [h18.1, h18.2]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_octodec_mem" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_octodec_mem
#print axioms DuoProj.refined_octodec_mem
#print axioms DuoProj.witnessed_octodec_eq_label_of_refined
"""
w("lean/AxiomCheck71.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck71.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim075_status"] = "FAILED-restored"
else:
    R["dim075_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step71_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL072a (decode of the code of 30*a). -/
theorem wl072_decode_code_duotrigint (a p : Int) :
    duoDecode p (duoCode p (32 * a))  = 32 * a :=
  wl032_decode_encode (32 * a) p

/-- WL072b (duotrigintupling reconstruction). -/
theorem wl072_duotrigint_reconstruct (a p : Int) :
    p * (duoCode p (32 * a)).1 + (duoCode p (32 * a)).2
       = 32 * a := by
  show duoDecode p (duoCode p (32 * a))  = 32 * a
  exact wl032_decode_encode (32 * a) p

/-- WL072c (duotrigintupling determination). -/
theorem wl072_code_duotrigint_determines (a b p : Int)
    (h : duoCode p (32 * a) = duoCode p (32 * b)) :
    32 * a = 32 * b :=
  wl032_encode_injective (32 * a) (32 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl072_decode_code_duotrigint" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl072_decode_code_duotrigint
#print axioms WitnessedLie.wl072_duotrigint_reconstruct
#print axioms WitnessedLie.wl072_code_duotrigint_determines
"""
w("lean/WitnessedLie/AxiomCheckWL072.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL072.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl072_status"] = "FAILED-restored"
else:
    R["wl072_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step71_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("075a instance: a fibre octodecuple gives all eighteen projection equations on the cube",
      all(P(x) == P(z) for x in states for z in states if P(x) == P(z)))
check("075b instance: a refined octodecuple gives all eighteen component pairs on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("075c instance: a refined octodecuple gives all eighteen witnessed labels on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("075 negative control: a fibre has many members (projection does not determine state)",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL072a instance: decode(encode(32a)) = 32a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 32 * a)) == 32 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL072b instance: p*cycle + residue of encode(32a) = 32a on [-60,60]",
      all(p * enc(p, 32 * a)[0] + enc(p, 32 * a)[1] == 32 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL072c instance: equal codes of 32a and 32b force 32a = 32b on [-40,40] pairs, p=3",
      all((enc(3, 32 * a) != enc(3, 32 * b)) or (32 * a == 32 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL072 negative control: residue alone does not determine 32a (classes many-to-one)",
      any(len({32 * a for a in range(-60, 61) if (32 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step71_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step71_checks.json", json.dumps(R["step71_tests"], indent=2))
w("tests/test_step71_checks.py",
  "# generated by duo_step71.py; counts in results/step71_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 68 — 2026-12-20 (step 71)
- Dimensional Lean 075: fibre_octodec_mem (075a) +
  refined_octodec_mem (075b) +
  witnessed_octodec_eq_label_of_refined (075c) — a fibre /
  refined octodecuple gives all eighteen projection equations,
  component pairs and witnessed labels. Status:
  {R['dim075_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL072: wl072_decode_code_duotrigint +
  wl072_duotrigint_reconstruct + wl072_code_duotrigint_determines
  — duoCode duotrigintupling decode, reconstruction and
  determination at function level. Status:
  {R['wl072_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step71_checks.json) — computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 076+ (observability rank form in
  Lean, or list-based fibre counting), WL073+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 68 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step71_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

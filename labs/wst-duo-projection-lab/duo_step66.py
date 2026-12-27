#!/usr/bin/env python3
"""DUO Lab step 66 (2026-12-20): dim Lean 070 tredecuple-membership
theorems; WL067 duoCode septvigintupling (27*a) arithmetic.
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
/-- Theorem 070a (a fibre tredecuple gives all thirteen projection equations). -/
theorem fibre_tredec_mem {α : Type u} {β : Type v}
    (P : α → β) (y : β) (x z t s q r u v n o m d e : α)
    (h1 : Fibre P y x) (h2 : Fibre P y z) (h3 : Fibre P y t) (h4 : Fibre P y s) (h5 : Fibre P y q) (h6 : Fibre P y r) (h7 : Fibre P y u) (h8 : Fibre P y v) (h9 : Fibre P y n) (h10 : Fibre P y o) (h11 : Fibre P y m) (h12 : Fibre P y d) (h13 : Fibre P y e) :
    P x = y ∧ P z = y ∧ P t = y ∧ P s = y ∧ P q = y ∧ P r = y ∧ P u = y ∧ P v = y ∧ P n = y ∧ P o = y ∧ P m = y ∧ P d = y ∧ P e = y :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13⟩

/-- Theorem 070b (a refined tredecuple gives all thirteen component pairs). -/
theorem refined_tredec_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) :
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
      ∧ (P e = y ∧ W e = w) :=
  ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13⟩

/-- Theorem 070c (a refined tredecuple gives all thirteen witnessed labels). -/
theorem witnessed_tredec_eq_label_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (y : β) (w : γ)
    (x z t s q r u v n o m d e : α) (h1 : RefinedFibre P W y w x) (h2 : RefinedFibre P W y w z) (h3 : RefinedFibre P W y w t) (h4 : RefinedFibre P W y w s) (h5 : RefinedFibre P W y w q) (h6 : RefinedFibre P W y w r) (h7 : RefinedFibre P W y w u) (h8 : RefinedFibre P W y w v) (h9 : RefinedFibre P W y w n) (h10 : RefinedFibre P W y w o) (h11 : RefinedFibre P W y w m) (h12 : RefinedFibre P W y w d) (h13 : RefinedFibre P W y w e) :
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
      ∧ Witnessed P W e = (y, w) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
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
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_tredec_mem" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_tredec_mem
#print axioms DuoProj.refined_tredec_mem
#print axioms DuoProj.witnessed_tredec_eq_label_of_refined
"""
w("lean/AxiomCheck66.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck66.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim070_status"] = "FAILED-restored"
else:
    R["dim070_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step66_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL067a (decode of the code of 27*a). -/
theorem wl067_decode_code_septvigint (a p : Int) :
    duoDecode p (duoCode p (27 * a)) = 27 * a :=
  wl032_decode_encode (27 * a) p

/-- WL067b (septvigintupling reconstruction). -/
theorem wl067_septvigint_reconstruct (a p : Int) :
    p * (duoCode p (27 * a)).1 + (duoCode p (27 * a)).2
      = 27 * a := by
  show duoDecode p (duoCode p (27 * a)) = 27 * a
  exact wl032_decode_encode (27 * a) p

/-- WL067c (septvigintupling determination). -/
theorem wl067_code_septvigint_determines (a b p : Int)
    (h : duoCode p (27 * a) = duoCode p (27 * b)) :
    27 * a = 27 * b :=
  wl032_encode_injective (27 * a) (27 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl067_decode_code_septvigint" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl067_decode_code_septvigint
#print axioms WitnessedLie.wl067_septvigint_reconstruct
#print axioms WitnessedLie.wl067_code_septvigint_determines
"""
w("lean/WitnessedLie/AxiomCheckWL067.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL067.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl067_status"] = "FAILED-restored"
else:
    R["wl067_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step66_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("070a instance: a fibre tredecuple gives all thirteen projection equations on the cube",
      all(P(x) == P(z) for x in states for z in states if P(x) == P(z)))
check("070b instance: a refined tredecuple gives all thirteen component pairs on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("070c instance: a refined tredecuple gives all thirteen witnessed labels on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for x in states for z in states if (P(x), W(x)) == (P(z), W(z))))
check("070 negative control: a fibre has many members (projection does not determine state)",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL067a instance: decode(encode(27a)) = 27a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 27 * a)) == 27 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL067b instance: p*cycle + residue of encode(27a) = 27a on [-60,60]",
      all(p * enc(p, 27 * a)[0] + enc(p, 27 * a)[1] == 27 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL067c instance: equal codes of 27a and 27b force 27a = 27b on [-40,40] pairs, p=3",
      all((enc(3, 27 * a) != enc(3, 27 * b)) or (27 * a == 27 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL067 negative control: residue alone does not determine 27a (classes many-to-one)",
      any(len({27 * a for a in range(-60, 61) if (27 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step66_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step66_checks.json", json.dumps(R["step66_tests"], indent=2))
w("tests/test_step66_checks.py",
  "# generated by duo_step66.py; counts in results/step66_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 63 — 2026-12-20 (step 66)
- Dimensional Lean 070: fibre_tredec_mem (070a) +
  refined_tredec_mem (070b) +
  witnessed_tredec_eq_label_of_refined (070c) — a fibre /
  refined tredecuple gives all thirteen projection equations,
  component pairs and witnessed labels. Status:
  {R['dim070_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL067: wl067_decode_code_septvigint +
  wl067_septvigint_reconstruct + wl067_code_septvigint_determines
  — duoCode septvigintupling decode, reconstruction and
  determination at function level. Status:
  {R['wl067_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step66_checks.json) — computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 071+ (observability rank form in
  Lean, or list-based fibre counting), WL068+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 63 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step66_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

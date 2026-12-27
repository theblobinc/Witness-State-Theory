#!/usr/bin/env python3
"""DUO Lab step 52 (2026-12-20): dim Lean 056 label-determination
theorems; WL053 duoCode tredecimpling arithmetic.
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
/-- Theorem 056a (a fibre label is determined by any member). -/
theorem fibre_label_determined_by_member {α : Type u} {β : Type v}
    (P : α → β) {y y' : β} {x : α}
    (hx : Fibre P y x) (hx' : Fibre P y' x) :
    y = y' :=
  hx.symm.trans hx'

/-- Theorem 056b (a refined label pair is determined by any member). -/
theorem refined_label_determined_by_member {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y y' : β} {w w' : γ} {x : α}
    (hx : RefinedFibre P W y w x) (hx' : RefinedFibre P W y' w' x) :
    y = y' ∧ w = w' :=
  ⟨hx.1.symm.trans hx'.1, hx.2.symm.trans hx'.2⟩

/-- Theorem 056c (a refined member's witnessed projection is its label pair). -/
theorem witnessed_of_refined_member {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w : γ} {x : α}
    (hx : RefinedFibre P W y w x) :
    Witnessed P W x = (y, w) :=
  Prod.ext hx.1 hx.2
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_label_determined_by_member" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_label_determined_by_member
#print axioms DuoProj.refined_label_determined_by_member
#print axioms DuoProj.witnessed_of_refined_member
"""
w("lean/AxiomCheck51.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck51.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim056_status"] = "FAILED-restored"
else:
    R["dim056_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step52_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL053a (decode of the code of 11*a). -/
theorem wl053_decode_code_tredec (a p : Int) :
    duoDecode p (duoCode p (13 * a)) = 13 * a :=
  wl032_decode_encode (13 * a) p

/-- WL053b (tredecimpling reconstruction). -/
theorem wl053_tredec_reconstruct (a p : Int) :
    p * (duoCode p (13 * a)).1 + (duoCode p (13 * a)).2
      = 13 * a := by
  show duoDecode p (duoCode p (13 * a)) = 13 * a
  exact wl032_decode_encode (13 * a) p

/-- WL053c (tredecimpling determination). -/
theorem wl053_code_tredec_determines (a b p : Int)
    (h : duoCode p (13 * a) = duoCode p (13 * b)) :
    13 * a = 13 * b :=
  wl032_encode_injective (13 * a) (13 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl053_decode_code_tredec" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl053_decode_code_tredec
#print axioms WitnessedLie.wl053_tredec_reconstruct
#print axioms WitnessedLie.wl053_code_tredec_determines
"""
w("lean/WitnessedLie/AxiomCheckWL053.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL053.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl053_status"] = "FAILED-restored"
else:
    R["wl053_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step52_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
fib = {}
for s_ in states: fib.setdefault(P(s_), []).append(s_)
check("056a instance: fibre label determined by any member on the cube",
      all(len({P(x) for x in grp}) == 1 for grp in fib.values()))
rfib = {}
for s_ in states: rfib.setdefault((P(s_), W(s_)), []).append(s_)
check("056b instance: refined label pair determined by any member on the cube",
      all(len({(P(x), W(x)) for x in grp}) == 1 for grp in rfib.values()))
check("056c instance: a refined member witnessed projection is its label pair on the cube",
      all((P(x), W(x)) == lbl for lbl, grp in rfib.items() for x in grp))
check("056 negative control: one label has many members (label does not determine state)",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL053a instance: decode(encode(13a)) = 13a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 13 * a)) == 13 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL053b instance: p*cycle + residue of encode(13a) = 13a on [-60,60]",
      all(p * enc(p, 13 * a)[0] + enc(p, 13 * a)[1] == 13 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL053c instance: equal codes of 13a and 13b force 13a = 13b on [-40,40] pairs, p=3",
      all((enc(3, 13 * a) != enc(3, 13 * b)) or (13 * a == 13 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL053 negative control: residue alone does not determine 13a (classes many-to-one)",
      any(len({13 * a for a in range(-60, 61) if (13 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step52_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step52_checks.json", json.dumps(R["step52_tests"], indent=2))
w("tests/test_step52_checks.py",
  "# generated by duo_step51.py; counts in results/step52_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 49 \u2014 2026-12-20 (step 52)
- Dimensional Lean 056: fibre_label_determined_by_member (056a) +
  refined_label_determined_by_member (056b) +
  witnessed_of_refined_member (056c) \u2014 fibre and refined
  labels are determined by any member; a refined member's
  witnessed projection is its label pair
  (converse fails: 056 negative control). Status: {R['dim056_status']};
  compile rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL053: wl053_decode_code_tredec +
  wl053_tredec_reconstruct + wl053_code_tredec_determines
  \u2014 duoCode tredecimpling decode, reconstruction and
  determination at function level. Status:
  {R['wl053_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step52_checks.json) \u2014 computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 056+ (observability rank form in
  Lean, or list-based fibre counting), WL053+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 49 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step52_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

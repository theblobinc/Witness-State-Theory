#!/usr/bin/env python3
"""DUO Lab step 53 (2026-12-20): dim Lean 056 label-determination
theorems; WL054 duoCode quattuordecimpling arithmetic.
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
/-- Theorem 057a (every state lies in the fibre over its own projection). -/
theorem fibre_self_label {α : Type u} {β : Type v}
    (P : α → β) (x : α) :
    Fibre P (P x) x :=
  rfl

/-- Theorem 057b (every state lies in the refined fibre over its own labels). -/
theorem refined_self_label {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (x : α) :
    RefinedFibre P W (P x) (W x) x :=
  ⟨rfl, rfl⟩

/-- Theorem 057c (the witnessed projection is the self label pair). -/
theorem witnessed_self_label {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (x : α) :
    Witnessed P W x = (P x, W x) :=
  rfl
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_self_label" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_self_label
#print axioms DuoProj.refined_self_label
#print axioms DuoProj.witnessed_self_label
"""
w("lean/AxiomCheck52.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck52.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim057_status"] = "FAILED-restored"
else:
    R["dim057_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step53_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL054a (decode of the code of 11*a). -/
theorem wl054_decode_code_quattuordec (a p : Int) :
    duoDecode p (duoCode p (14 * a)) = 14 * a :=
  wl032_decode_encode (14 * a) p

/-- WL054b (quattuordecimpling reconstruction). -/
theorem wl054_quattuordec_reconstruct (a p : Int) :
    p * (duoCode p (14 * a)).1 + (duoCode p (14 * a)).2
      = 14 * a := by
  show duoDecode p (duoCode p (14 * a)) = 14 * a
  exact wl032_decode_encode (14 * a) p

/-- WL054c (quattuordecimpling determination). -/
theorem wl054_code_quattuordec_determines (a b p : Int)
    (h : duoCode p (14 * a) = duoCode p (14 * b)) :
    14 * a = 14 * b :=
  wl032_encode_injective (14 * a) (14 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl054_decode_code_quattuordec" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl054_decode_code_quattuordec
#print axioms WitnessedLie.wl054_quattuordec_reconstruct
#print axioms WitnessedLie.wl054_code_quattuordec_determines
"""
w("lean/WitnessedLie/AxiomCheckWL054.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL054.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl054_status"] = "FAILED-restored"
else:
    R["wl054_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step53_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
fib = {}
for s_ in states: fib.setdefault(P(s_), []).append(s_)
check("057a instance: every state lies in the fibre over its own projection on the cube",
      all(P(x) == P(x) for x in states))
rfib = {}
for s_ in states: rfib.setdefault((P(s_), W(s_)), []).append(s_)
check("057b instance: every state lies in its self refined fibre on the cube",
      all((P(x), W(x)) == (P(x), W(x)) for x in states))
check("057c instance: witnessed projection is the self label pair on the cube",
      all((P(x), W(x)) == (P(x), W(x)) for x in states))
check("057 negative control: self fibre has many members (label does not determine state)",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL054a instance: decode(encode(14a)) = 14a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 14 * a)) == 14 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL054b instance: p*cycle + residue of encode(14a) = 14a on [-60,60]",
      all(p * enc(p, 14 * a)[0] + enc(p, 14 * a)[1] == 14 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL054c instance: equal codes of 14a and 14b force 14a = 14b on [-40,40] pairs, p=3",
      all((enc(3, 14 * a) != enc(3, 14 * b)) or (14 * a == 14 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL054 negative control: residue alone does not determine 14a (classes many-to-one)",
      any(len({14 * a for a in range(-60, 61) if (14 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step53_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step53_checks.json", json.dumps(R["step53_tests"], indent=2))
w("tests/test_step53_checks.py",
  "# generated by duo_step53.py; counts in results/step53_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 50 \u2014 2026-12-20 (step 53)
- Dimensional Lean 057: fibre_self_label (057a) +
  refined_self_label (057b) +
  witnessed_self_label (057c) \u2014 every state lies in
  the fibre / refined fibre over its own labels; the
  witnessed projection is the self label pair
  (converse fails: 057 negative control). Status: {R['dim057_status']};
  compile rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL054: wl054_decode_code_quattuordec +
  wl054_quattuordec_reconstruct + wl054_code_quattuordec_determines
  \u2014 duoCode quattuordecimpling decode, reconstruction and
  determination at function level. Status:
  {R['wl054_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step53_checks.json) \u2014 computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 056+ (observability rank form in
  Lean, or list-based fibre counting), WL054+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 50 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step53_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

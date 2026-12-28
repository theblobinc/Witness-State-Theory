#!/usr/bin/env python3
"""DUO Lab step 33 (2026-12-20): dim Lean 037 refined-fibre
separation (witness disagreement separates witnessed
projections; refined fibres with different witness labels
are disjoint; a refined fibre's label IS the witnessed
projection of any member); WL034 duoCode/duoDecode
component arithmetic (decode on a literal pair, code
components are ediv/emod, decode of the component pair
recovers the source). Idempotent; files restored on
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
/-- Theorem 037a (witness disagreement separates): states
whose witnesses differ have different witnessed projections
-- the witness layer genuinely refines. -/
theorem witnessed_ne_of_witness_ne {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {x z : α}
    (h : W x ≠ W z) : Witnessed P W x ≠ Witnessed P W z :=
  fun he => h (congrArg Prod.snd he)

/-- Theorem 037b (refined fibres with different witness
labels are disjoint): a state cannot lie in two refined
fibres over the same projection value with different
witness labels. -/
theorem refined_disjoint_of_witness_ne {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y : β} {w₀ w₀' : γ} (hne : w₀ ≠ w₀') {x z : α}
    (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀' z) : x ≠ z := by
  intro hxz
  apply hne
  subst hxz
  exact refined_witness_unique_of_shared P W hx hz

/-- Theorem 037c (refined label is the witnessed
projection): the label of a refined fibre containing x is
exactly the witnessed projection of x. -/
theorem refined_label_eq_witnessed {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y : β} {w₀ : γ} {x : α}
    (hx : RefinedFibre P W y w₀ x) :
    (y, w₀) = Witnessed P W x := by
  show (y, w₀) = (P x, W x)
  rw [hx.1, hx.2]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "witnessed_ne_of_witness_ne" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.witnessed_ne_of_witness_ne
#print axioms DuoProj.refined_disjoint_of_witness_ne
#print axioms DuoProj.refined_label_eq_witnessed
"""
w("lean/AxiomCheck29.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck29.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim037_status"] = "FAILED-restored"
else:
    R["dim037_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step33_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL034a (decode on a literal pair): decoding the pair
(c, r) is p * c + r by definition -- the decode formula at
component level. -/
theorem wl034_decode_pair (p c r : Int) :
    duoDecode p (c, r) = p * c + r :=
  rfl

/-- WL034b (code components): the cycle component of the
signed DUO code is Euclidean division and the residue
component is Euclidean remainder, by definition. -/
theorem wl034_code_components (p a : Int) :
    (duoCode p a).1 = a / p ∧ (duoCode p a).2 = a % p :=
  ⟨rfl, rfl⟩

/-- WL034c (decode of the component pair): decoding the
pair formed from a code's own two components recovers the
source exactly -- component extraction loses nothing. -/
theorem wl034_decode_components (a p : Int) :
    duoDecode p ((duoCode p a).1, (duoCode p a).2) = a := by
  show duoDecode p (duoCode p a) = a
  exact wl032_decode_encode a p
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl034_decode_pair" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl034_decode_pair
#print axioms WitnessedLie.wl034_code_components
#print axioms WitnessedLie.wl034_decode_components
"""
w("lean/WitnessedLie/AxiomCheckWL034.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL034.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl034_status"] = "FAILED-restored"
else:
    R["wl034_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step33_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("037a instance: witness disagreement separates witnessed projections on the cube",
      all(((P(x), W(x)) != (P(z), W(z))) for x in states for z in states if W(x) != W(z)))
fib = {}
for s in states: fib.setdefault((P(s), W(s)), set()).add(s)
check("037b instance: refined fibres with different witness labels are disjoint",
      all(not (fib[(y, a)] & fib[(y, b)]) for y in (0, 1)
          for a in (0, 1) for b in (0, 1) if a != b))
check("037c instance: refined label equals the witnessed projection of every member",
      all(all((y, wv) == (P(s), W(s)) for s in ss) for (y, wv), ss in fib.items()))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
rng = range(-200, 201)
check("WL034a instance: decode of a literal pair is p*c+r on [-200,200] components",
      all(dec(p, (c, r)) == p * c + r for p in (2, 3, 5, 7) for c in range(-30, 31) for r in range(0, 7)))
check("WL034b instance: code components are (a//p, a%p) on [-200,200]",
      all(enc(p, a) == (a // p, a % p) for p in (2, 3, 5, 7) for a in rng))
check("WL034c instance: decode of the component pair recovers a on [-200,200]",
      all(dec(p, enc(p, a)) == a for p in (2, 3, 5, 7) for a in rng))
check("WL034 negative control: residue alone does not recover a (components both needed)",
      any(len({a for a in rng if a % 2 == r}) > 1 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step33_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step33_checks.json", json.dumps(R["step33_tests"], indent=2))
w("tests/test_step33_checks.py",
  "# generated by duo_step33.py; counts in results/step33_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 30 — 2026-12-20 (step 33)
- Dimensional Lean 037: witnessed_ne_of_witness_ne (037a) +
  refined_disjoint_of_witness_ne (037b) +
  refined_label_eq_witnessed (037c) — witness disagreement
  separates witnessed projections, refined fibres with
  different witness labels are disjoint, and a refined
  fibre's label is the witnessed projection of any member.
  Status: {R['dim037_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL034: wl034_decode_pair + wl034_code_components
  + wl034_decode_components — duoCode/duoDecode component
  arithmetic at function level. Status: {R['wl034_status']};
  compile rc {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']},
  sorry/admit token: {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step33_checks.json) — computationally verified
  within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 038+ (observability rank form in
  Lean, or list-based fibre counting), WL035+ (duoCode
  cycle arithmetic); S54.1 still UNRESOLVED.
"""
if "## Rev 30 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step33_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

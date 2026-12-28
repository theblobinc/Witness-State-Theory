#!/usr/bin/env python3
"""DUO Lab step 32 (2026-12-20): dim Lean 036 refined-fibre
self-membership, label uniqueness and disjointness (distinct
refined fibres are disjoint: a state determines its refined
fibre label (P a, W a) uniquely); WL033 signed DUO negation
and shift applications of WL032 (decode of negated code,
negation injectivity of the code, shift decode). The
Int.neg_emod complement formula is NOT taken into Lean
(probe run 31: if/natAbs form); shift-residue invariance is
finite-verified only and recorded as a target.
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
/-- Theorem 036a (refined fibre self-membership): every state
lies in its own refined fibre. -/
theorem refined_self_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) (a : α) :
    RefinedFibre P W (P a) (W a) a :=
  ⟨rfl, rfl⟩

/-- Theorem 036b (refined fibre label uniqueness): a state
lying in two refined fibres forces their labels equal --
the refined fibre containing a state is labelled by that
state's own witnessed projection. -/
theorem refined_label_unique {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y y' : β}
    {w₀ w₀' : γ} {x : α}
    (hx : RefinedFibre P W y w₀ x)
    (hx' : RefinedFibre P W y' w₀' x) :
    y = y' ∧ w₀ = w₀' :=
  ⟨hx.1.symm.trans hx'.1, hx.2.symm.trans hx'.2⟩

/-- Theorem 036c (refined fibres disjoint or equal): if two
refined fibres share a state and their projection labels
agree, their witness labels agree too -- distinct refined
fibres over the same projection value are separated by the
witness alone. -/
theorem refined_witness_unique_of_shared {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y : β} {w₀ w₀' : γ} {x : α}
    (hx : RefinedFibre P W y w₀ x)
    (hx' : RefinedFibre P W y w₀' x) :
    w₀ = w₀' :=
  hx.2.symm.trans hx'.2
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "refined_self_mem" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.refined_self_mem
#print axioms DuoProj.refined_label_unique
#print axioms DuoProj.refined_witness_unique_of_shared
"""
w("lean/AxiomCheck28.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck28.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim036_status"] = "FAILED-restored"
else:
    R["dim036_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step32_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL033a (decode of the negated code): the signed DUO code
of a negated integer decodes back to that negation -- the
signed extension is negation-coherent at function level. -/
theorem wl033_decode_neg (a p : Int) :
    duoDecode p (duoCode p (-a)) = -a :=
  wl032_decode_encode (-a) p

/-- WL033b (negation injectivity of the code): equal codes
of negated sources force equal sources (via WL032c and
negation injectivity on Int, closed by omega). -/
theorem wl033_neg_encode_injective (a b p : Int)
    (h : duoCode p (-a) = duoCode p (-b)) : a = b := by
  have h2 : -a = -b := wl032_encode_injective (-a) (-b) p h
  omega

/-- WL033c (shift decode): the code of a p-shifted integer
decodes back to the shifted integer exactly -- shifting by
one full cycle changes the cycle component, never the
decoded value. -/
theorem wl033_decode_shift (a p : Int) :
    duoDecode p (duoCode p (a + p)) = a + p :=
  wl032_decode_encode (a + p) p
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl033_decode_neg" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl033_decode_neg
#print axioms WitnessedLie.wl033_neg_encode_injective
#print axioms WitnessedLie.wl033_decode_shift
"""
w("lean/WitnessedLie/AxiomCheckWL033.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL033.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl033_status"] = "FAILED-restored"
else:
    R["wl033_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step32_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("036a instance: every cube state in its own refined fibre",
      all(P(s) == P(s) and W(s) == W(s) for s in states))
labs = {}
for s in states: labs.setdefault((P(s), W(s)), set()).add(s)
check("036b instance: refined-fibre labels unique -- 4 labels, partition of the cube",
      len(labs) == 4 and sum(len(v) for v in labs.values()) == 8)
check("036c instance: fibres over same P separated by W alone (2 witness values per P value)",
      all(len({W(s) for s in states if P(s) == y}) == 2 for y in (0, 1)))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
rng = range(-200, 201)
check("WL033a instance: decode(encode(-a)) = -a on [-200,200], p in {2,3,5,7}",
      all(dec(p, enc(p, -a)) == -a for p in (2, 3, 5, 7) for a in rng))
check("WL033b instance: negated encode injective on [-200,200]",
      all(len({enc(p, -a) for a in rng}) == len(list(rng)) for p in (2, 3, 5, 7)))
check("WL033c instance: decode(encode(a+p)) = a+p on [-200,200]",
      all(dec(p, enc(p, a + p)) == a + p for p in (2, 3, 5, 7) for a in rng))
check("WL033 finite-only target: shift-residue invariance (a+p)%p = a%p on [-200,200] (NOT in Lean)",
      all((a + p) % p == a % p for p in (2, 3, 5, 7) for a in rng))
npass = sum(1 for _, c in tests if c)
R["step32_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step32_checks.json", json.dumps(R["step32_tests"], indent=2))
w("tests/test_step32_checks.py",
  "# generated by duo_step32.py; counts in results/step32_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 29 — 2026-12-20 (step 32)
- Dimensional Lean 036: refined_self_mem (036a) +
  refined_label_unique (036b) + refined_witness_unique_of_shared
  (036c) — a state lies in its own refined fibre, refined-fibre
  labels are unique, and fibres over one projection value are
  separated by the witness alone. Status: {R['dim036_status']};
  compile rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL033: wl033_decode_neg + wl033_neg_encode_injective
  + wl033_decode_shift — signed DUO negation/shift coherence at
  function level, from WL032. Status: {R['wl033_status']};
  compile rc {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']},
  sorry/admit token: {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step32_checks.json) — computationally verified
  within these finite bounds. Shift-residue invariance is
  finite-verified ONLY (Int.neg_emod complement form not taken
  into Lean; recorded target).
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 037+ (observability rank form in
  Lean, or list-based fibre counting), WL034+ (duoCode
  component arithmetic); S54.1 still UNRESOLVED.
"""
if "## Rev 29 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step32_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

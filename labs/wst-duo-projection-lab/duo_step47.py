#!/usr/bin/env python3
"""DUO Lab step 47 (2026-12-20): dim Lean 051 fibre-pair
theorems; WL048 duoCode octupling arithmetic.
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
/-- Theorem 051a (two members of one plain fibre share a projection). -/
theorem fibre_pair_of_mem_pair {α : Type u} {β : Type v}
    (P : α → β) {y : β} {x z : α}
    (hx : Fibre P y x) (hz : Fibre P y z) :
    P x = P z :=
  ((fibre_mem P y x).mp hx).trans ((fibre_mem P y z).mp hz).symm

/-- Theorem 051b (two members of one refined fibre share a witnessed projection). -/
theorem witnessed_eq_of_refined_pair {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w : γ} {x z : α}
    (hx : RefinedFibre P W y w x) (hz : RefinedFibre P W y w z) :
    Witnessed P W x = Witnessed P W z := by
  show (P x, W x) = (P z, W z)
  rw [hx.1, hx.2, hz.1, hz.2]

/-- Theorem 051c (refined co-membership relabelled at a member). -/
theorem refined_pair_of_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w : γ} {x z : α}
    (hx : RefinedFibre P W y w x) (hz : RefinedFibre P W y w z) :
    RefinedFibre P W (P x) (W x) z :=
  ⟨hz.1.trans hx.1.symm, hz.2.trans hx.2.symm⟩
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_pair_of_mem_pair" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_pair_of_mem_pair
#print axioms DuoProj.witnessed_eq_of_refined_pair
#print axioms DuoProj.refined_pair_of_mem
"""
w("lean/AxiomCheck47.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck47.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim051_status"] = "FAILED-restored"
else:
    R["dim051_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step47_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL048a (decode of the code of 8*a). -/
theorem wl048_decode_code_oct (a p : Int) :
    duoDecode p (duoCode p (8 * a)) = 8 * a :=
  wl032_decode_encode (8 * a) p

/-- WL048b (octupling reconstruction). -/
theorem wl048_oct_reconstruct (a p : Int) :
    p * (duoCode p (8 * a)).1 + (duoCode p (8 * a)).2
      = 8 * a := by
  show duoDecode p (duoCode p (8 * a)) = 8 * a
  exact wl032_decode_encode (8 * a) p

/-- WL048c (octupling determination). -/
theorem wl048_code_oct_determines (a b p : Int)
    (h : duoCode p (8 * a) = duoCode p (8 * b)) :
    8 * a = 8 * b :=
  wl032_encode_injective (8 * a) (8 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl048_decode_code_oct" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl048_decode_code_oct
#print axioms WitnessedLie.wl048_oct_reconstruct
#print axioms WitnessedLie.wl048_code_oct_determines
"""
w("lean/WitnessedLie/AxiomCheckWL048.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL048.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl048_status"] = "FAILED-restored"
else:
    R["wl048_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step47_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
fib = {}
for s_ in states: fib.setdefault(P(s_), []).append(s_)
check("051a instance: members of one plain fibre share a projection on the cube",
      all(P(x) == P(z) for grp in fib.values() for x in grp for z in grp))
rfib = {}
for s_ in states: rfib.setdefault((P(s_), W(s_)), []).append(s_)
check("051b instance: members of one refined fibre share a witnessed projection on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for grp in rfib.values() for x in grp for z in grp))
check("051c instance: refined co-membership relabels at a member on the cube",
      all((P(z), W(z)) == (P(x), W(x)) for grp in rfib.values() for x in grp for z in grp))
check("051 negative control: plain fibre members need not be equal states",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL048a instance: decode(encode(8a)) = 8a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 8 * a)) == 8 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL048b instance: p*cycle + residue of encode(8a) = 8a on [-60,60]",
      all(p * enc(p, 8 * a)[0] + enc(p, 8 * a)[1] == 8 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL048c instance: equal codes of 8a and 8b force 8a = 8b on [-40,40] pairs, p=3",
      all((enc(3, 8 * a) != enc(3, 8 * b)) or (8 * a == 8 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL048 negative control: residue alone does not determine 8a (classes many-to-one)",
      any(len({8 * a for a in range(-60, 61) if (8 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step47_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step47_checks.json", json.dumps(R["step47_tests"], indent=2))
w("tests/test_step47_checks.py",
  "# generated by duo_step47.py; counts in results/step47_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 44 \u2014 2026-12-20 (step 47)
- Dimensional Lean 051: fibre_pair_of_mem_pair (051a) +
  witnessed_eq_of_refined_pair (051b) + refined_pair_of_mem
  (051c) \u2014 members of one plain/refined fibre share
  projections and witnessed projections; refined
  co-membership relabels at a member (converse fails:
  051 negative control). Status: {R['dim051_status']};
  compile rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL048: wl048_decode_code_oct +
  wl048_oct_reconstruct + wl048_code_oct_determines
  \u2014 duoCode octupling decode, reconstruction and
  determination at function level. Status:
  {R['wl048_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step47_checks.json) \u2014 computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 052+ (observability rank form in
  Lean, or list-based fibre counting), WL049+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 44 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step47_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

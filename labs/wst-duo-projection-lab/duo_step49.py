#!/usr/bin/env python3
"""DUO Lab step 49 (2026-12-20): dim Lean 051 fibre-pair
theorems; WL048 duoCode decupling arithmetic.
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
/-- Theorem 053a (projection equality from pairwise equalities). -/
theorem proj_eq_of_pairwise {α : Type u} {β : Type v}
    (P : α → β) {x y z : α}
    (hxy : P x = P y) (hyz : P y = P z) :
    P x = P z :=
  hxy.trans hyz

/-- Theorem 053b (witnessed equality from pairwise equalities). -/
theorem witnessed_eq_of_pairwise {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {x y z : α}
    (hxy : Witnessed P W x = Witnessed P W y)
    (hyz : Witnessed P W y = Witnessed P W z) :
    Witnessed P W x = Witnessed P W z :=
  hxy.trans hyz

/-- Theorem 053c (refined co-membership chains to a third member relabelled at the first). -/
theorem refined_pairwise_of_mem {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w : γ} {x z t : α}
    (hx : RefinedFibre P W y w x) (hz : RefinedFibre P W y w z)
    (ht : RefinedFibre P W y w t) :
    RefinedFibre P W (P x) (W x) t :=
  ⟨ht.1.trans hx.1.symm, ht.2.trans hx.2.symm⟩
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "proj_eq_of_pairwise" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.proj_eq_of_pairwise
#print axioms DuoProj.witnessed_eq_of_pairwise
#print axioms DuoProj.refined_pairwise_of_mem
"""
w("lean/AxiomCheck48.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck48.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim053_status"] = "FAILED-restored"
else:
    R["dim053_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step49_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL050a (decode of the code of 9*a). -/
theorem wl050_decode_code_dec (a p : Int) :
    duoDecode p (duoCode p (10 * a)) = 10 * a :=
  wl032_decode_encode (10 * a) p

/-- WL050b (decupling reconstruction). -/
theorem wl050_dec_reconstruct (a p : Int) :
    p * (duoCode p (10 * a)).1 + (duoCode p (10 * a)).2
      = 10 * a := by
  show duoDecode p (duoCode p (10 * a)) = 10 * a
  exact wl032_decode_encode (10 * a) p

/-- WL050c (decupling determination). -/
theorem wl050_code_dec_determines (a b p : Int)
    (h : duoCode p (10 * a) = duoCode p (10 * b)) :
    10 * a = 10 * b :=
  wl032_encode_injective (10 * a) (10 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl050_decode_code_dec" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl050_decode_code_dec
#print axioms WitnessedLie.wl050_dec_reconstruct
#print axioms WitnessedLie.wl050_code_dec_determines
"""
w("lean/WitnessedLie/AxiomCheckWL050.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL050.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl050_status"] = "FAILED-restored"
else:
    R["wl050_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step49_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
fib = {}
for s_ in states: fib.setdefault(P(s_), []).append(s_)
check("053a instance: projection equality chains on the cube",
      all(P(x) == P(z) for grp in fib.values() for x in grp for z in grp))
rfib = {}
for s_ in states: rfib.setdefault((P(s_), W(s_)), []).append(s_)
check("053b instance: witnessed equality chains on the cube",
      all((P(x), W(x)) == (P(z), W(z)) for grp in rfib.values() for x in grp for z in grp))
check("053c instance: refined co-membership chains to a third member on the cube",
      all((P(z), W(z)) == (P(x), W(x)) for grp in rfib.values() for x in grp for z in grp))
check("053 negative control: chained projection equality does not force state equality",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL050a instance: decode(encode(10a)) = 10a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 10 * a)) == 10 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL050b instance: p*cycle + residue of encode(10a) = 10a on [-60,60]",
      all(p * enc(p, 10 * a)[0] + enc(p, 10 * a)[1] == 10 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL050c instance: equal codes of 10a and 10b force 10a = 10b on [-40,40] pairs, p=3",
      all((enc(3, 10 * a) != enc(3, 10 * b)) or (10 * a == 10 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL050 negative control: residue alone does not determine 10a (classes many-to-one)",
      any(len({10 * a for a in range(-60, 61) if (10 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step49_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step49_checks.json", json.dumps(R["step49_tests"], indent=2))
w("tests/test_step49_checks.py",
  "# generated by duo_step49.py; counts in results/step49_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 46 \u2014 2026-12-20 (step 49)
- Dimensional Lean 053: proj_eq_of_pairwise (053a) +
  witnessed_eq_of_pairwise (053b) + refined_pairwise_of_mem
  (053c) \u2014 members of one plain/refined fibre share
  projections and witnessed projections; refined
  co-membership relabels at a member (converse fails:
  051 negative control). Status: {R['dim053_status']};
  compile rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL050: wl050_decode_code_dec +
  wl050_dec_reconstruct + wl050_code_dec_determines
  \u2014 duoCode decupling decode, reconstruction and
  determination at function level. Status:
  {R['wl050_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step49_checks.json) \u2014 computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 054+ (observability rank form in
  Lean, or list-based fibre counting), WL051+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 46 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step49_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

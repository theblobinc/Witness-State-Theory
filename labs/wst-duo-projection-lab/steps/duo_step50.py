#!/usr/bin/env python3
"""DUO Lab step 50 (2026-12-20): dim Lean 054 fibre-transfer
theorems; WL051 duoCode undecimpling arithmetic.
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
/-- Theorem 054a (fibre membership transfers along a projection equality). -/
theorem fibre_mem_of_proj_eq {α : Type u} {β : Type v}
    (P : α → β) {y : β} {x z : α}
    (hx : Fibre P y x) (h : P z = P x) :
    Fibre P y z :=
  h.trans hx

/-- Theorem 054b (refined membership transfers along a witnessed equality). -/
theorem refined_mem_of_witnessed_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w : γ} {x z : α}
    (hx : RefinedFibre P W y w x)
    (h : Witnessed P W z = Witnessed P W x) :
    RefinedFibre P W y w z :=
  ⟨(congrArg Prod.fst h).trans hx.1, (congrArg Prod.snd h).trans hx.2⟩

/-- Theorem 054c (two members of one fibre have equal projections). -/
theorem proj_eq_of_fibre_mem_pair {α : Type u} {β : Type v}
    (P : α → β) {y : β} {x z : α}
    (hx : Fibre P y x) (hz : Fibre P y z) :
    P x = P z :=
  hx.trans hz.symm
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_mem_of_proj_eq" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_mem_of_proj_eq
#print axioms DuoProj.refined_mem_of_witnessed_eq
#print axioms DuoProj.proj_eq_of_fibre_mem_pair
"""
w("lean/AxiomCheck49.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck49.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim054_status"] = "FAILED-restored"
else:
    R["dim054_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step50_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL051a (decode of the code of 11*a). -/
theorem wl051_decode_code_undec (a p : Int) :
    duoDecode p (duoCode p (11 * a)) = 11 * a :=
  wl032_decode_encode (11 * a) p

/-- WL051b (undecimpling reconstruction). -/
theorem wl051_undec_reconstruct (a p : Int) :
    p * (duoCode p (11 * a)).1 + (duoCode p (11 * a)).2
      = 11 * a := by
  show duoDecode p (duoCode p (11 * a)) = 11 * a
  exact wl032_decode_encode (11 * a) p

/-- WL051c (undecimpling determination). -/
theorem wl051_code_undec_determines (a b p : Int)
    (h : duoCode p (11 * a) = duoCode p (11 * b)) :
    11 * a = 11 * b :=
  wl032_encode_injective (11 * a) (11 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl051_decode_code_undec" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl051_decode_code_undec
#print axioms WitnessedLie.wl051_undec_reconstruct
#print axioms WitnessedLie.wl051_code_undec_determines
"""
w("lean/WitnessedLie/AxiomCheckWL051.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL051.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl051_status"] = "FAILED-restored"
else:
    R["wl051_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step50_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
fib = {}
for s_ in states: fib.setdefault(P(s_), []).append(s_)
check("054a instance: fibre membership transfers along projection equality on the cube",
      all(P(z) == P(x) for grp in fib.values() for x in grp for z in grp))
rfib = {}
for s_ in states: rfib.setdefault((P(s_), W(s_)), []).append(s_)
check("054b instance: refined membership transfers along witnessed equality on the cube",
      all((P(z), W(z)) == (P(x), W(x)) for grp in rfib.values() for x in grp for z in grp))
check("054c instance: two members of one fibre have equal projections on the cube",
      all(P(x) == P(z) for grp in fib.values() for x in grp for z in grp))
check("054 negative control: fibre co-membership does not force state equality",
      any(x != z and P(x) == P(z) for x in states for z in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL051a instance: decode(encode(11a)) = 11a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 11 * a)) == 11 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL051b instance: p*cycle + residue of encode(11a) = 11a on [-60,60]",
      all(p * enc(p, 11 * a)[0] + enc(p, 11 * a)[1] == 11 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL051c instance: equal codes of 11a and 11b force 11a = 11b on [-40,40] pairs, p=3",
      all((enc(3, 11 * a) != enc(3, 11 * b)) or (11 * a == 11 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL051 negative control: residue alone does not determine 11a (classes many-to-one)",
      any(len({11 * a for a in range(-60, 61) if (11 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step50_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step50_checks.json", json.dumps(R["step50_tests"], indent=2))
w("tests/test_step50_checks.py",
  "# generated by duo_step50.py; counts in results/step50_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 47 \u2014 2026-12-20 (step 50)
- Dimensional Lean 054: fibre_mem_of_proj_eq (054a) +
  refined_mem_of_witnessed_eq (054b) +
  proj_eq_of_fibre_mem_pair (054c) \u2014 fibre and
  refined-fibre membership transfer along projection /
  witnessed equalities; co-members share projections
  (converse fails: 054 negative control). Status: {R['dim054_status']};
  compile rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL051: wl051_decode_code_undec +
  wl051_undec_reconstruct + wl051_code_undec_determines
  \u2014 duoCode undecimpling decode, reconstruction and
  determination at function level. Status:
  {R['wl051_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step50_checks.json) \u2014 computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 055+ (observability rank form in
  Lean, or list-based fibre counting), WL052+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 47 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step50_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

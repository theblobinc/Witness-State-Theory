#!/usr/bin/env python3
"""DUO Lab step 43 (2026-12-20): dim Lean 047 fibre
transitivity + refined-to-plain co-membership; WL044
duoCode quadrupling arithmetic. Idempotent; files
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
/-- Theorem 047a (plain fibre equality transitivity):
projection equalities chain. -/
theorem fibre_pair_trans {α : Type u} {β : Type v}
    (P : α → β) {x z v : α}
    (h1 : P x = P z) (h2 : P z = P v) :
    P x = P v :=
  Eq.trans h1 h2

/-- Theorem 047b (refined co-members lie in one plain
fibre): refined co-membership gives plain fibre
membership for both states. -/
theorem refined_pair_in_fibre {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {y : β} {w₀ : γ}
    {x z : α} (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) :
    Fibre P y x ∧ Fibre P y z :=
  ⟨hx.1, hz.1⟩

/-- Theorem 047c (witnessed equality transitivity):
witnessed projection equalities chain. -/
theorem witnessed_pair_trans {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {x z v : α}
    (h1 : Witnessed P W x = Witnessed P W z)
    (h2 : Witnessed P W z = Witnessed P W v) :
    Witnessed P W x = Witnessed P W v :=
  Eq.trans h1 h2
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "fibre_pair_trans" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_pair_trans
#print axioms DuoProj.refined_pair_in_fibre
#print axioms DuoProj.witnessed_pair_trans
"""
w("lean/AxiomCheck43.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck43.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim047_status"] = "FAILED-restored"
else:
    R["dim047_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step43_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL044a (decode of the code of 4*a). -/
theorem wl044_decode_code_quad (a p : Int) :
    duoDecode p (duoCode p (4 * a)) = 4 * a :=
  wl032_decode_encode (4 * a) p

/-- WL044b (quadrupling reconstruction). -/
theorem wl044_quad_reconstruct (a p : Int) :
    p * (duoCode p (4 * a)).1 + (duoCode p (4 * a)).2
      = 4 * a := by
  show duoDecode p (duoCode p (4 * a)) = 4 * a
  exact wl032_decode_encode (4 * a) p

/-- WL044c (quadrupling determination). -/
theorem wl044_code_quad_determines (a b p : Int)
    (h : duoCode p (4 * a) = duoCode p (4 * b)) :
    4 * a = 4 * b :=
  wl032_encode_injective (4 * a) (4 * b) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl044_decode_code_quad" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl044_decode_code_quad
#print axioms WitnessedLie.wl044_quad_reconstruct
#print axioms WitnessedLie.wl044_code_quad_determines
"""
w("lean/WitnessedLie/AxiomCheckWL044.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL044.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl044_status"] = "FAILED-restored"
else:
    R["wl044_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step43_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
check("047a instance: projection equality is transitive on the cube",
      all((P(x) != P(z) or P(z) != P(v) or P(x) == P(v)) for x in states for z in states for v in states))
rfib = {}
for s in states: rfib.setdefault((P(s), W(s)), set()).add(s)
check("047b instance: refined co-members lie in the same plain fibre on the cube",
      all(P(x) == k[0] and P(z) == k[0] for k, v in rfib.items() for x in v for z in v))
check("047c instance: witnessed equality is transitive on the cube",
      all(((P(x), W(x)) != (P(z), W(z)) or (P(z), W(z)) != (P(v), W(v)) or (P(x), W(x)) == (P(v), W(v)))
          for x in states for z in states for v in states))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL044a instance: decode(encode(4a)) = 4a on [-60,60], p in {2,3,5,7}",
      all(dec(p, enc(p, 4 * a)) == 4 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL044b instance: p*cycle + residue of encode(4a) = 4a on [-60,60]",
      all(p * enc(p, 4 * a)[0] + enc(p, 4 * a)[1] == 4 * a for p in (2, 3, 5, 7) for a in range(-60, 61)))
check("WL044c instance: equal codes of 4a and 4b force 4a = 4b on [-40,40] pairs, p=3",
      all((enc(3, 4 * a) != enc(3, 4 * b)) or (4 * a == 4 * b)
          for a in range(-40, 41) for b in range(-40, 41)))
check("WL044 negative control: residue alone does not determine 4a (classes many-to-one)",
      any(len({4 * a for a in range(-60, 61) if (4 * a) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step43_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step43_checks.json", json.dumps(R["step43_tests"], indent=2))
w("tests/test_step43_checks.py",
  "# generated by duo_step43.py; counts in results/step43_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 40 \u2014 2026-12-20 (step 43)
- Dimensional Lean 047: fibre_pair_trans (047a) +
  refined_pair_in_fibre (047b) + witnessed_pair_trans
  (047c) \u2014 projection and witnessed equalities are
  transitive; refined co-members lie in one plain fibre.
  Status: {R['dim047_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL044: wl044_decode_code_quad +
  wl044_quad_reconstruct + wl044_code_quad_determines
  \u2014 duoCode quadrupling decode, reconstruction and
  determination at function level. Status:
  {R['wl044_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step43_checks.json) \u2014 computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 048+ (observability rank form in
  Lean, or list-based fibre counting), WL045+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 40 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step43_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

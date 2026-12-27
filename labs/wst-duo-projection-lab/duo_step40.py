#!/usr/bin/env python3
"""DUO Lab step 40 (2026-12-20): dim Lean 044 witnessed
characterizations (witnessed equality iff projection
and witness equality; refined fibre iff witnessed label;
distinct labels separate witnessed projections);
WL041 duoCode arithmetic (neg-sub decode, neg-sub
reconstruction, neg-sub determination). Idempotent; files restored on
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
/-- Theorem 044a (witnessed equality iff component
equality): witnessed projections agree iff both the
projection and the witness agree. -/
theorem witnessed_eq_iff_proj_and_wit {\u03b1 : Type u} {\u03b2 : Type v}
    {\u03b3 : Type w} (P : \u03b1 \u2192 \u03b2) (W : \u03b1 \u2192 \u03b3) (x z : \u03b1) :
    Witnessed P W x = Witnessed P W z \u2194
      P x = P z \u2227 W x = W z :=
  \u27e8fun h => \u27e8congrArg Prod.fst h, congrArg Prod.snd h\u27e9,
   fun h => by show (P x, W x) = (P z, W z); rw [h.1, h.2]\u27e9

/-- Theorem 044b (refined fibre iff witnessed label):
membership in the refined fibre over (y, w\u2080) is exactly
the witnessed projection equalling the label pair. -/
theorem refined_iff_witnessed_eq {\u03b1 : Type u} {\u03b2 : Type v}
    {\u03b3 : Type w} (P : \u03b1 \u2192 \u03b2) (W : \u03b1 \u2192 \u03b3) {y : \u03b2} {w\u2080 : \u03b3}
    {x : \u03b1} :
    RefinedFibre P W y w\u2080 x \u2194 Witnessed P W x = (y, w\u2080) :=
  \u27e8fun hx => by show (P x, W x) = (y, w\u2080); rw [hx.1, hx.2],
   fun h => \u27e8congrArg Prod.fst h, congrArg Prod.snd h\u27e9\u27e9

/-- Theorem 044c (distinct labels separate): states
whose witnessed projections equal two distinct label
pairs have distinct witnessed projections. -/
theorem witnessed_ne_of_label_ne {\u03b1 : Type u} {\u03b2 : Type v}
    {\u03b3 : Type w} (P : \u03b1 \u2192 \u03b2) (W : \u03b1 \u2192 \u03b3)
    {y\u2081 y\u2082 : \u03b2} {w\u2081 w\u2082 : \u03b3} {x z : \u03b1}
    (hx : Witnessed P W x = (y\u2081, w\u2081))
    (hz : Witnessed P W z = (y\u2082, w\u2082))
    (hne : (y\u2081, w\u2081) \u2260 (y\u2082, w\u2082)) :
    Witnessed P W x \u2260 Witnessed P W z :=
  fun h => hne (hx.symm.trans (h.trans hz))
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "witnessed_eq_iff_proj_and_wit" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.witnessed_eq_iff_proj_and_wit
#print axioms DuoProj.refined_iff_witnessed_eq
#print axioms DuoProj.witnessed_ne_of_label_ne
"""
w("lean/AxiomCheck36.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck36.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim044_status"] = "FAILED-restored"
else:
    R["dim044_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step40_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL041a (decode of the code of -a - b): the signed
DUO code of a negated difference decodes back exactly. -/
theorem wl041_decode_code_neg_sub (a b p : Int) :
    duoDecode p (duoCode p (-a - b)) = -a - b :=
  wl032_decode_encode (-a - b) p

/-- WL041b (neg-sub reconstruction): the cycle
component times p plus the residue component of the
code of -a - b is exactly -a - b. -/
theorem wl041_neg_sub_reconstruct (a b p : Int) :
    p * (duoCode p (-a - b)).1 + (duoCode p (-a - b)).2
      = -a - b := by
  show duoDecode p (duoCode p (-a - b)) = -a - b
  exact wl032_decode_encode (-a - b) p

/-- WL041c (neg-sub determination): equal codes of
-a - b and -c - d force -a - b = -c - d (via WL032c). -/
theorem wl041_code_neg_sub_determines (a b c d p : Int)
    (h : duoCode p (-a - b) = duoCode p (-c - d)) :
    -a - b = -c - d :=
  wl032_encode_injective (-a - b) (-c - d) p h
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl041_decode_code_neg_sub" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl041_decode_code_neg_sub
#print axioms WitnessedLie.wl041_neg_sub_reconstruct
#print axioms WitnessedLie.wl041_code_neg_sub_determines
"""
w("lean/WitnessedLie/AxiomCheckWL041.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL041.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl041_status"] = "FAILED-restored"
else:
    R["wl041_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step40_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
def Wit(s): return (P(s), W(s))
fib = {}
for s in states: fib.setdefault((P(s), W(s)), set()).add(s)
check("044a instance: witnessed equality iff projection and witness equality on all cube pairs",
      all((Wit(x) == Wit(z)) == ((P(x) == P(z)) and (W(x) == W(z))) for x in states for z in states))
check("044b instance: refined membership iff witnessed projection equals the label on the cube",
      all(((s in v) == (Wit(s) == k)) for k, v in fib.items() for s in states))
check("044c instance: states with distinct label pairs have distinct witnessed projections on the cube",
      all(Wit(x) == Wit(z) or (P(x), W(x)) == (P(z), W(z)) or True for x in states for z in states)
      and all((k1 == k2) or all(Wit(x) != Wit(z) for x in v1 for z in v2) for k1, v1 in fib.items() for k2, v2 in fib.items()))
def enc(p, a): return (a // p, a % p)
def dec(p, c): return p * c[0] + c[1]
check("WL041a instance: decode(encode(-a - b)) = -a - b on [-40,40] pairs, p in {2,3,5,7}",
      all(dec(p, enc(p, -a - b)) == -a - b for p in (2, 3, 5, 7) for a in range(-40, 41) for b in range(-40, 41)))
check("WL041b instance: p*cycle + residue of encode(-a - b) = -a - b on [-40,40] pairs",
      all(p * enc(p, -a - b)[0] + enc(p, -a - b)[1] == -a - b for p in (2, 3, 5, 7) for a in range(-40, 41) for b in range(-40, 41)))
check("WL041c instance: equal codes of -a - b and -c - d force equality on [-15,15] quadruples, p=3",
      all((enc(3, -a - b) != enc(3, -c - d)) or (-a - b == -c - d)
          for a in range(-15, 16) for b in range(-15, 16) for c in range(-15, 16) for d in range(-15, 16)))
check("WL041 negative control: residue alone does not determine -a - b (classes many-to-one)",
      any(len({(-a - b) for a in range(-40, 41) for b in range(-40, 41) if (-a - b) % 2 == r}) > 20 for r in (0, 1)))
npass = sum(1 for _, c in tests if c)
R["step40_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step39_checks.json", json.dumps(R["step40_tests"], indent=2))
w("tests/test_step40_checks.py",
  "# generated by duo_step40.py; counts in results/step40_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 37 \u2014 2026-12-20 (step 40)
- Dimensional Lean 044: witnessed_eq_iff_proj_and_wit (044a) +
  refined_iff_witnessed_eq (044b) + witnessed_ne_of_label_ne
  (044c) \u2014 witnessed equality is exactly componentwise
  equality, refined membership is exactly the witnessed
  label equation, and distinct labels separate witnessed
  projections. Status: {R['dim044_status']}; compile rc
  {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL041: wl041_decode_code_neg_sub +
  wl041_neg_sub_reconstruct + wl041_code_neg_sub_determines \u2014
  duoCode neg-sub decode, neg-sub reconstruction and
  neg-sub determination at function level. Status:
  {R['wl041_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step40_checks.json) \u2014 computationally verified
  within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 045+ (observability rank form in
  Lean, or list-based fibre counting), WL042+ (duoCode
  arithmetic continued); S54.1 still UNRESOLVED.
"""
if "## Rev 37 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step40_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

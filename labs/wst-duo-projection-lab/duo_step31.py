#!/usr/bin/env python3
"""DUO Lab step 31 (2026-12-20): dim Lean 035 witnessed
equality <=> refined-fibre co-membership (the counting basis
for witnessed fibres, building on 034); WL032 signed DUO
encode/decode as defined Lean functions with decode o encode
= id for every integer (from WL031's Int.mul_ediv_add_emod),
canonical-residue bounds, and encode injectivity.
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
/-- Theorem 035a (witnessed equality from refined fibre):
co-membership in one refined fibre forces equal witnessed
projections. Proof by unfolding Witnessed and rewriting both
components (the step-9b pattern). -/
theorem witnessed_eq_of_refined {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {a x : α}
    (hx : RefinedFibre P W (P a) (W a) x) :
    Witnessed P W x = Witnessed P W a := by
  show (P x, W x) = (P a, W a)
  rw [hx.1, hx.2]

/-- Theorem 035b (refined fibre from witnessed equality):
equal witnessed projections put x in a's refined fibre
(congrArg on both components). -/
theorem refined_of_witnessed_eq {α : Type u} {β : Type v}
    {γ : Type w} (P : α → β) (W : α → γ) {a x : α}
    (h : Witnessed P W x = Witnessed P W a) :
    RefinedFibre P W (P a) (W a) x :=
  ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩

/-- Theorem 035c (refined fibres are witnessed classes):
two states in the same refined fibre have equal witnessed
projections — refined fibres refine the witnessed-equality
partition and are contained in its classes. -/
theorem witnessed_eq_of_same_refined {α : Type u}
    {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    {y : β} {w₀ : γ} {x z : α}
    (hx : RefinedFibre P W y w₀ x)
    (hz : RefinedFibre P W y w₀ z) :
    Witnessed P W x = Witnessed P W z := by
  show (P x, W x) = (P z, W z)
  rw [hx.1, hx.2, hz.1, hz.2]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "witnessed_eq_of_refined" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.witnessed_eq_of_refined
#print axioms DuoProj.refined_of_witnessed_eq
#print axioms DuoProj.witnessed_eq_of_same_refined
"""
w("lean/AxiomCheck27.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck27.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim035_status"] = "FAILED-restored"
else:
    R["dim035_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step31_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL032 defs (signed DUO Mod p+1 code as Lean functions):
duoCode p a = (cycle a / p, residue a % p) with Euclidean
division; duoDecode p (c, r) = p * c + r. These are the
lab's signed DUO encoding (duo-signed-v0.1, step 5) as
functions; the witnessed representation is a code for the
integer, never claimed to BE the field F_p. -/
def duoCode (p a : Int) : Int × Int := (a / p, a % p)

def duoDecode (p : Int) (c : Int × Int) : Int := p * c.1 + c.2

/-- WL032a (decode o encode = id): every integer, positive
or negative, is recovered exactly from its signed DUO code
— the function-level form of WL031a. -/
theorem wl032_decode_encode (a p : Int) :
    duoDecode p (duoCode p a) = a :=
  Int.mul_ediv_add_emod a p

/-- WL032b (canonical residue): the residue component of
every code lies in [0, p) for p > 0, negative sources
included — codes are canonical. -/
theorem wl032_code_residue_bounds (a p : Int) (hp : 0 < p) :
    0 ≤ (duoCode p a).2 ∧ (duoCode p a).2 < p :=
  wl031_residue_bounds a p hp

/-- WL032c (encode injective): equal codes force equal
sources — the code loses nothing; distinguishing cost is
exactly the code's own size, accounted, never hidden. -/
theorem wl032_encode_injective (a b p : Int)
    (h : duoCode p a = duoCode p b) : a = b :=
  (wl032_decode_encode a p).symm.trans
    ((congrArg (duoDecode p) h).trans (wl032_decode_encode b p))
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl032_decode_encode" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl032_decode_encode
#print axioms WitnessedLie.wl032_code_residue_bounds
#print axioms WitnessedLie.wl032_encode_injective
"""
w("lean/WitnessedLie/AxiomCheckWL032.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL032.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl032_status"] = "FAILED-restored"
else:
    R["wl032_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step31_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
# dim 035 finite instance: binary cube, P = t, W = x
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return s[1]
def wit(s): return (P(s), W(s))
ok = all((wit(x) == wit(a)) == (P(x) == P(a) and W(x) == W(a))
         for x in states for a in states)
check("035a/b instance: witnessed equality iff refined-fibre co-membership, all pairs of the binary cube", ok)
classes = {}
for s in states: classes.setdefault(wit(s), []).append(s)
check("035c instance: refined fibres are exactly the witnessed classes (4 classes of 2 on the cube)",
      len(classes) == 4 and all(len(v) == 2 for v in classes.values()))
plain = {}
for s in states: plain.setdefault(P(s), []).append(s)
check("035 counting: witnessed class sizes sum to plain fibre sizes (2+2 = 4 per fibre)",
      all(sum(len(v) for v in classes.values() if v[0][0] == y) == len(ss)
          for y, ss in plain.items()))
# WL032 finite instance: signed DUO encode/decode over Z
def enc(p, a): return (a // p if p > 0 else None, a % p)
def dec(p, c): return p * c[0] + c[1]
rng = range(-200, 201)
check("WL032a instance: decode(encode(a)) = a for a in [-200,200], p in {2,3,5,7}",
      all(dec(p, enc(p, a)) == a for p in (2, 3, 5, 7) for a in rng))
check("WL032b instance: residue component canonical in [0,p), negatives included",
      all(0 <= enc(p, a)[1] < p for p in (2, 3, 5, 7) for a in rng))
check("WL032c instance: encode injective on [-200,200] for p in {2,3,5,7}",
      all(len({enc(p, a) for a in rng}) == len(list(rng)) for p in (2, 3, 5, 7)))
check("WL032 negative control: residue alone (W0) is NOT injective — cost of the cycle component is real",
      len({enc(2, a)[1] for a in rng}) == 2)
npass = sum(1 for _, c in tests if c)
R["step31_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step31_checks.json", json.dumps(R["step31_tests"], indent=2))
w("tests/test_step31_checks.py",
  "# generated by duo_step31.py; counts in results/step31_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 28 — 2026-12-20 (step 31)
- Dimensional Lean 035: witnessed_eq_of_refined (035a) +
  refined_of_witnessed_eq (035b) + witnessed_eq_of_same_refined
  (035c) — witnessed equality is exactly refined-fibre
  co-membership; refined fibres are the witnessed classes
  (counting basis). Status: {R['dim035_status']}; compile rc
  {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL032: duoCode/duoDecode as defined functions;
  wl032_decode_encode (decode o encode = id for every
  integer, from WL031), wl032_code_residue_bounds (canonical
  residues, negatives included), wl032_encode_injective
  (equal codes force equal sources). Status:
  {R['wl032_status']}; compile rc {R['wl_lean_rc']}, axiom
  rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step31_checks.json) — computationally verified
  within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 036+ (observability rank form in
  Lean, or list-based fibre counting), WL033+ (negative-
  residue complement via Int.neg_emod case split); S54.1
  still UNRESOLVED.
"""
if "## Rev 28 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step31_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])

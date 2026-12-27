#!/usr/bin/env python3
"""DUO Lab step 6 (2026-12-20): dimensional Lean 007-008 (witnessed
composition, reversible composition); Lie Lean WL004-WL006 (commutator
bilinearity/alternation/Jacobi abstractly, sl2 over Z concrete, sl2 mod 2
concrete); Lie P4 witnessed bracket + Jacobi verifier modules with the
modified-Jacobi experiment. Idempotent. Core Lean 4.35.0, no sorry/admit."""
import os, json, subprocess

LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
MATH = "/datastore2/xavi-wg/math"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {}

def w(rel, text):
    p = os.path.join(LAB, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w") as f: f.write(text)

def rd(rel):
    return open(os.path.join(LAB, rel)).read()

# ---------- Dimensional Lean 007-008 ----------
ADD = r'''
/-- Staged witness for the composition `Q ∘ P`: the first-stage witness
together with the second-stage witness evaluated at the projected state. -/
def StagedWitness {α : Type u} {β : Type v} {γ : Type w} {δ : Type w}
    (P : α → β) (W : α → γ) (V : β → δ) (x : α) : γ × δ :=
  (W x, V (P x))

/-- Theorem 007 (witnessed composition): the witnessed projection of the
composition with the staged witness is the pair of the composed
projection and the staged witness, definitionally. -/
theorem staged_witnessed_eq {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → δ) (W : α → γ) (V : β → δ) (x : α) :
    Witnessed (Q ∘ P) (StagedWitness P W V) x =
      (Q (P x), (W x, V (P x))) :=
  rfl

/-- Theorem 007b: a state in the staged refined fibre lies in the
first-stage refined fibre (at its own projected value): staging refines,
it never coarsens the first stage. -/
theorem staged_refined_fibre_to_first {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} (P : α → β) (Q : β → δ) (W : α → γ)
    (V : β → δ) (z : δ) (wv : γ × δ) (x : α)
    (hx : RefinedFibre (Q ∘ P) (StagedWitness P W V) z wv x) :
    RefinedFibre P W (P x) wv.1 x :=
  ⟨rfl, congrArg Prod.fst hx.2⟩

/-- Theorem 007c: staged witnessed equality implies staged-witness
equality and composed-projection equality. (It does NOT imply
first-stage projection equality `P a = P b` — only `Q (P a) = Q (P b)`;
that correction is recorded here rather than claiming the stronger,
false statement.) -/
theorem staged_eq_implies_first_eq {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → δ) (W : α → γ) (V : β → δ)
    {a b : α}
    (h : Witnessed (Q ∘ P) (StagedWitness P W V) a =
         Witnessed (Q ∘ P) (StagedWitness P W V) b) :
    StagedWitness P W V a = StagedWitness P W V b ∧ Q (P a) = Q (P b) :=
  ⟨congrArg Prod.snd h, congrArg Prod.fst h⟩

/-- Theorem 008 (reversible composition): if `(P, W)` admits a decoder
`D₁` and `(Q, V)` admits a decoder `D₂`, then the staged witnessed
projection of `Q ∘ P` admits the composed decoder
`p ↦ D₁ (D₂ (p.1, p.2.2), p.2.1)`. Exact reconstruction composes. -/
theorem reversible_composition {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → δ) (W : α → γ) (V : β → δ)
    (D₁ : β × γ → α) (D₂ : δ × δ → β)
    (hD₁ : ∀ x, D₁ (Witnessed P W x) = x)
    (hD₂ : ∀ y, D₂ (Witnessed Q V y) = y) :
    ∃ D : δ × (γ × δ) → α,
      ∀ x, D (Witnessed (Q ∘ P) (StagedWitness P W V) x) = x :=
  ⟨fun p => D₁ (D₂ (p.1, p.2.2), p.2.1), fun x => by
    show D₁ (D₂ (Q (P x), V (P x)), W x) = x
    rw [show D₂ (Q (P x), V (P x)) = P x from hD₂ (P x), hD₁ x]⟩
'''
src = rd("lean/ProjectionFibres.lean")
if "staged_witnessed_eq" not in src:
    src = src.replace("\nend DuoProj", ADD + "\nend DuoProj")
    w("lean/ProjectionFibres.lean", src)
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.staged_witnessed_eq
#print axioms DuoProj.staged_refined_fibre_to_first
#print axioms DuoProj.staged_eq_implies_first_eq
#print axioms DuoProj.reversible_composition
"""
w("lean/AxiomCheck3.lean", chk)
r = subprocess.run([LEAN, "lean/ProjectionFibres.lean"], cwd=LAB, capture_output=True, text=True)
R["dim_lean_rc"] = r.returncode; R["dim_lean_out"] = (r.stdout + r.stderr)[:700]
r2 = subprocess.run([LEAN, "lean/AxiomCheck3.lean"], cwd=LAB, capture_output=True, text=True)
R["dim_axiom_rc"] = r2.returncode; R["dim_axiom_out"] = (r2.stdout + r2.stderr)[:900]
R["dim_sorry"] = ("sorry" in base) or ("admit" in base)
w("results/step6_dim_lean_output.txt",
  f"compile rc={r.returncode}\n{r.stdout}{r.stderr}\n--- axioms rc={r2.returncode}\n{r2.stdout}{r2.stderr}\n")

# ---------- Lie Lean WL004-WL006 ----------
WL = r'''/-
Witnessed Lie Algebras — WL004-WL006.
Core Lean 4.35.0 only; no Mathlib, no unproved axioms, no placeholders.
WL004/WL005 are stated abstractly for a product `B` on Int with explicit
bilinearity / subtraction-linearity / associativity hypotheses (the
commutator bracket inherits exactly what the hypotheses give — nothing
is assumed beyond them). WL006 is concrete: sl2 bracket on coefficient
triples (E,F,H) over Z by its structure-constant formula, and its mod-2
reduction over Bool, checked by kernel computation / decide.
-/

namespace WitnessedLie

/-- Commutator bracket of a product `B`. -/
def comm (B : Int → Int → Int) (x y : Int) : Int := B x y - B y x

/-- WL004a: the commutator is additive in the first argument whenever
`B` is. -/
theorem wl004_comm_add_left (B : Int → Int → Int)
    (hadd_left : ∀ x y z, B (x + y) z = B x z + B y z)
    (hadd_right : ∀ x y z, B x (y + z) = B x y + B x z)
    (x y z : Int) : comm B (x + y) z = comm B x z + comm B y z := by
  show B (x + y) z - B z (x + y) = (B x z - B z x) + (B y z - B z y)
  rw [hadd_left, hadd_right]
  omega

/-- WL004b: the commutator is alternating, for ANY product `B`
(no hypotheses at all). -/
theorem wl004_comm_alternating (B : Int → Int → Int) (x : Int) :
    comm B x x = 0 := by
  show B x x - B x x = 0
  omega

/-- WL004c: the commutator is skew-symmetric, for ANY product `B`. -/
theorem wl004_comm_skew (B : Int → Int → Int) (x y : Int) :
    comm B x y = - comm B y x := by
  show B x y - B y x = - (B y x - B x y)
  omega

/-- Expansion of a nested commutator under bilinearity of `B`
(including subtraction-linearity in each argument). -/
theorem wl005_comm_expand (B : Int → Int → Int)
    (hsub_left : ∀ x y z, B (x - y) z = B x z - B y z)
    (hsub_right : ∀ x y z, B x (y - z) = B x y - B x z)
    (x y z : Int) :
    comm B x (comm B y z) =
      B x (B y z) - B x (B z y) - B (B y z) x + B (B z y) x := by
  show B x (B y z - B z y) - B (B y z - B z y) x =
    B x (B y z) - B x (B z y) - B (B y z) x + B (B z y) x
  rw [hsub_right, hsub_left]
  omega

/-- WL005: Jacobi identity for the commutator of an ASSOCIATIVE
bilinear product `B`. Associativity is an explicit hypothesis: without
it the identity fails in general, and the proof below uses it to
identify the two associations of every triple product. -/
theorem wl005_comm_jacobi (B : Int → Int → Int)
    (hsub_left : ∀ x y z, B (x - y) z = B x z - B y z)
    (hsub_right : ∀ x y z, B x (y - z) = B x y - B x z)
    (hassoc : ∀ a b c, B (B a b) c = B a (B b c))
    (x y z : Int) :
    comm B x (comm B y z) + comm B y (comm B z x) +
      comm B z (comm B x y) = 0 := by
  rw [wl005_comm_expand B hsub_left hsub_right x y z,
      wl005_comm_expand B hsub_left hsub_right y z x,
      wl005_comm_expand B hsub_left hsub_right z x y,
      hassoc y z x, hassoc z y x, hassoc z x y,
      hassoc x z y, hassoc x y z, hassoc y x z]
  omega

/-- sl2 bracket on coefficient triples `(e, f, h)` for basis `(E, F, H)`
over Z, from the structure constants `[H,E]=2E`, `[H,F]=-2F`, `[E,F]=H`:
E-comp `2(hx*ey - ex*hy)`, F-comp `-2(hx*fy - fx*hy)`,
H-comp `ex*fy - fx*ey`. -/
def sl2Bracket (x y : Int × Int × Int) : Int × Int × Int :=
  (2 * (x.2.2 * y.1 - x.1 * y.2.2),
   -2 * (x.2.2 * y.2.1 - x.2.1 * y.2.2),
   x.1 * y.2.1 - x.2.1 * y.1)

/-- WL006a: the integer sl2 relations, by kernel computation. -/
theorem wl006_sl2_HE : sl2Bracket (0, 0, 1) (1, 0, 0) = (2, 0, 0) := rfl
theorem wl006_sl2_HF : sl2Bracket (0, 0, 1) (0, 1, 0) = (0, -2, 0) := rfl
theorem wl006_sl2_EF : sl2Bracket (1, 0, 0) (0, 1, 0) = (0, 0, 1) := rfl
theorem wl006_sl2_EE : sl2Bracket (1, 0, 0) (1, 0, 0) = (0, 0, 0) := rfl

/-- sl2 bracket mod 2 on Bool triples `(e, f, h)`: the E and F components
carry a factor 2 and vanish mod 2 (characteristic annihilation); the H
component is `ex*fy XOR fx*ey`. This is the Heisenberg table over F2. -/
def sl2BracketF2 (x y : Bool × Bool × Bool) : Bool × Bool × Bool :=
  (false, false, (x.1 && y.2.1) ^^ (x.2.1 && y.1))

/-- WL006b: mod-2 relations `[H,E]=0`, `[H,F]=0`, `[E,F]=H`. -/
theorem wl006_f2_HE :
    sl2BracketF2 (false, false, true) (true, false, false) =
      (false, false, false) := rfl
theorem wl006_f2_HF :
    sl2BracketF2 (false, false, true) (false, true, false) =
      (false, false, false) := rfl
theorem wl006_f2_EF :
    sl2BracketF2 (true, false, false) (false, true, false) =
      (false, false, true) := rfl

/-- WL006c: `H` is central in the mod-2 algebra, for ALL elements
(finite check over Bool triples, discharged by decide). -/
theorem wl006_f2_H_central : ∀ v : Bool × Bool × Bool,
    sl2BracketF2 (false, false, true) v = (false, false, false) ∧
    sl2BracketF2 v (false, false, true) = (false, false, false) := by
  decide

end WitnessedLie
'''
w("lean/WitnessedLie/Commutator.lean", WL)
wchk = WL + """
#print axioms WitnessedLie.wl004_comm_add_left
#print axioms WitnessedLie.wl004_comm_alternating
#print axioms WitnessedLie.wl005_comm_jacobi
#print axioms WitnessedLie.wl006_sl2_HE
#print axioms WitnessedLie.wl006_f2_H_central
"""
w("lean/WitnessedLie/AxiomCheck2.lean", wchk)
r = subprocess.run([LEAN, "lean/WitnessedLie/Commutator.lean"], cwd=LAB, capture_output=True, text=True)
R["wl_lean_rc"] = r.returncode; R["wl_lean_out"] = (r.stdout + r.stderr)[:900]
r2 = subprocess.run([LEAN, "lean/WitnessedLie/AxiomCheck2.lean"], cwd=LAB, capture_output=True, text=True)
R["wl_axiom_rc"] = r2.returncode; R["wl_axiom_out"] = (r2.stdout + r2.stderr)[:900]
R["wl_sorry"] = ("sorry" in WL) or ("admit" in WL)
w("results/lie_algebra/step6_wl_lean_output.txt",
  f"compile rc={r.returncode}\n{r.stdout}{r.stderr}\n--- axioms rc={r2.returncode}\n{r2.stdout}{r2.stderr}\n")

# ---------- Lie P4: witnessed bracket + Jacobi verifier ----------
WB = r'''"""Witnessed bracket: a bracket value together with its typed vanishing
classifications (structured result; multiple classifications may apply —
never one forced enumeration). Classifications used here:
AlternatingSelfBracket, CommutingPair, CharacteristicAnnihilation,
StructuralZero (no table entry and inputs distinct basis elements are
handled by the caller context), JacobiCancellation (residual-level, in
jacobi_verifier). The numerical interpretation is the bracket value
itself; soundness is checked in tests: every classification asserted is
re-derived from the data."""
import sys
sys.path.insert(0, "src")
from lie_algebra.conventional import Fp

def witnessed_bracket(alg, x, y, source_alg=None, sx=None, sy=None):
    """Bracket in `alg`; if `source_alg` + source elements are given,
    also compare against the source bracket to detect characteristic
    annihilation (source nonzero, projected zero)."""
    val = alg.bracket(x, y)
    zero = alg.zero()
    cls = []
    if val == zero:
        cls.append("CommutingPair")
        if x == y:
            cls.append("AlternatingSelfBracket")
        if source_alg is not None and sx is not None:
            if source_alg.bracket(sx, sy) != source_alg.zero():
                cls.append("CharacteristicAnnihilation")
    return {"value": val, "is_zero": val == zero, "classifications": cls}

def reduce_witnessed(alg_z, p, x, y):
    """Witnessed characteristic projection of a bracket: reduce the
    integer algebra mod p and bracket there, with the source bracket
    retained as the witness context."""
    from lie_algebra.conventional import reduce_mod
    ap = reduce_mod(alg_z, p)
    xp = tuple(v % p for v in x); yp = tuple(v % p for v in y)
    return witnessed_bracket(ap, xp, yp, source_alg=alg_z, sx=x, sy=y)
'''
w("src/lie_algebra/witnessed_bracket.py", WB)

JV = r'''"""Jacobi verifier with witnessed residuals. General target (directive):
the projected Jacobi residual vanishes iff the source residual lies in
the projection kernel. For reduction mod p the kernel condition is
componentwise divisibility by p; `residual_in_kernel_modp` checks exactly
that, and tests verify the iff on the standard and modified sl2 triples
plus negative controls."""
import sys
sys.path.insert(0, "src")
from lie_algebra.conventional import reduce_mod

def jacobi_witnessed(alg, x, y, z):
    terms = alg.jacobi_terms(x, y, z)
    res = terms[0]
    for t in terms[1:]:
        res = alg.add(res, t)
    cls = []
    if res == alg.zero():
        cls.append("JacobiCancellation")
    return {"terms": terms, "residual": res, "is_zero": res == alg.zero(),
            "classifications": cls}

def residual_in_kernel_modp(residual, p):
    return all(c % p == 0 for c in residual)

def projected_residual_vanishes(alg_z, p, x, y, z):
    ap = reduce_mod(alg_z, p)
    xp = tuple(v % p for v in x); yp = tuple(v % p for v in y); zp = tuple(v % p for v in z)
    return jacobi_witnessed(ap, xp, yp, zp)["is_zero"]
'''
w("src/lie_algebra/jacobi_verifier.py", JV)

TEST6 = r'''import sys
sys.path.insert(0, "src")
from lie_algebra.conventional import Z, Fp, sl2, reduce_mod
from lie_algebra.witnessed_bracket import witnessed_bracket, reduce_witnessed
from lie_algebra.jacobi_verifier import (jacobi_witnessed,
    residual_in_kernel_modp, projected_residual_vanishes)
fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

A = sl2(Z); E, F, H = A.basis(0), A.basis(1), A.basis(2)
M = sl2(Z, modified=True)

# Modified Jacobi experiment (P4): residual 4H over Z, terms recorded
jw = jacobi_witnessed(M, H, E, F)
check("modified residual = 4H over Z", jw["residual"] == M.smul(4, H) and not jw["is_zero"])
check("modified terms sum to residual",
      M.add(M.add(jw["terms"][0], jw["terms"][1]), jw["terms"][2]) == jw["residual"])
js = jacobi_witnessed(A, H, E, F)
check("standard residual = 0 with terms 0,2H,-2H and JacobiCancellation class",
      js["is_zero"] and js["terms"] == (A.zero(), A.smul(2, H), A.smul(-2, H))
      and "JacobiCancellation" in js["classifications"])

# Projection-kernel criterion: projected residual vanishes iff source
# residual in ker (componentwise divisible by p) — standard + modified,
# plus negative control (residual E is not in ker mod 2).
for alg, nm in ((A, "standard"), (M, "modified")):
    res = jacobi_witnessed(alg, H, E, F)["residual"]
    check(f"kernel criterion mod 2 ({nm}): vanishes iff in kernel",
          projected_residual_vanishes(alg, 2, H, E, F) == residual_in_kernel_modp(res, 2))
check("negative control: residual (1,0,0) not in ker mod 2, criterion says so",
      not residual_in_kernel_modp((1, 0, 0), 2) and residual_in_kernel_modp((4, 0, 0), 2))

# Witnessed bracket classifications
wb = witnessed_bracket(A, E, E)
check("[E,E] over Z: AlternatingSelfBracket + CommutingPair",
      wb["is_zero"] and "AlternatingSelfBracket" in wb["classifications"]
      and "CommutingPair" in wb["classifications"])
wb2 = reduce_witnessed(A, 2, H, E)
check("[H,E] mod 2: CharacteristicAnnihilation (source 2E nonzero)",
      wb2["is_zero"] and "CharacteristicAnnihilation" in wb2["classifications"])
wb3 = reduce_witnessed(A, 2, E, F)
check("[E,F] mod 2 = H nonzero: no vanishing classification",
      not wb3["is_zero"] and wb3["classifications"] == [])
wb4 = reduce_witnessed(A, 3, H, E)
check("[H,E] mod 3 = 2E nonzero: no annihilation claimed",
      not wb4["is_zero"] and "CharacteristicAnnihilation" not in wb4["classifications"])
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
'''
os.makedirs(os.path.join(LAB, "tests/lie_algebra"), exist_ok=True)
w("tests/lie_algebra/test_witnessed_jacobi.py", TEST6)
r = subprocess.run(["python3", "tests/lie_algebra/test_witnessed_jacobi.py"], cwd=LAB,
                   capture_output=True, text=True)
R["p4_tests_rc"] = r.returncode
R["p4_pass"] = r.stdout.count("PASS "); R["p4_fail"] = r.stdout.count("FAIL ")
w("results/lie_algebra/step6_p4_output.txt", r.stdout + r.stderr)
os.makedirs(os.path.join(LAB, "experiments/lie_algebra"), exist_ok=True)
w("experiments/lie_algebra/modified_jacobi.md",
  "# Modified Jacobi experiment (P4, 2026-12-20)\n\n"
  "Standard sl2/Z: J(H,E,F) = 0 with terms (0, 2H, -2H). Modified candidate "
  "([H,E] := -2E, reversed consistently): J_modified(H,E,F) = 4H over Z "
  "(violates Jacobi); mod 2 the tables coincide and the reduced residual "
  "vanishes. Kernel criterion verified on both: projected residual "
  "vanishes iff source residual is componentwise divisible by p. "
  "Evidence: tests/lie_algebra/test_witnessed_jacobi.py, "
  "results/lie_algebra/step6_p4_output.txt. Classification: "
  "computationally verified within stated bounds.\n")

# ---------- STATE Rev 03 + CHANGELOG ----------
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 03 — 2026-12-20 ~09:03 PCT (run 6, step 6)
- Dimensional Lean 007-008 appended: staged_witnessed_eq (007),
  staged_refined_fibre_to_first (007b), staged_eq_implies_first_eq (007c),
  reversible_composition (008: decoders compose exactly). Compile rc
  {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']}, sorry/admit: {R['dim_sorry']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL004-WL006 in lean/WitnessedLie/Commutator.lean: WL004
  commutator bilinearity (first argument) + alternation + skew for an
  arbitrary product (no hypotheses for the latter two); WL005 commutator
  Jacobi under explicit associativity + subtraction-linearity hypotheses;
  WL006 sl2 relations over Z by kernel computation and mod-2 relations +
  H centrality over Bool triples (Heisenberg table). Compile rc
  {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']}, sorry/admit: {R['wl_sorry']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Lie P4: src/lie_algebra/witnessed_bracket.py + jacobi_verifier.py;
  modified-Jacobi experiment recorded (experiments/lie_algebra/
  modified_jacobi.md). Tests: {R['p4_pass']} PASS / {R['p4_fail']} FAIL,
  rc {R['p4_tests_rc']}. Computationally verified within stated bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 009+ (rank-nullity needs a Mathlib-free linear
  encoding — statement correction to be recorded), WL007+ (mod-p operation
  compatibility, DUO decomposition in Lean), Lie chapter draft (P6).
  S54.1 still UNRESOLVED.
"""
if "Rev 03" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
cl = rd("CHANGELOG.md")
if "Rev 03" not in cl:
    w("CHANGELOG.md", cl.rstrip() + "\n\n## Rev 03 — 2026-12-20\nDimensional Lean 007-008; Lie Lean WL004-WL006; Lie P4 witnessed bracket/Jacobi verifier + modified-Jacobi experiment (step 6 receipts).\n")
w("results/step6_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:800])

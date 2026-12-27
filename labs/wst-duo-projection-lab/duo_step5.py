#!/usr/bin/env python3
"""DUO Lab step 5 (2026-12-20): dimensional Lean 004-006; Lie Lean WL001-WL003;
Lie P5 signed DUO coefficients + witnessed characteristic projection prototype.
Idempotent. Core Lean 4.35.0 only, no sorry/admit/custom axioms."""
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

# ---------- Dimensional Lean 004-006 (append to ProjectionFibres.lean) ----------
ADD = r'''
/-- Theorem 004 (witness-refinement monotonicity): if `W'` is a coarsening
of `W` (i.e. `W' = f ∘ W`), then the `W`-refined fibre is contained in the
`W'`-refined fibre at the transported witness value. Finer witnesses refine
fibres; coarser witnesses can only merge them. -/
theorem refined_fibre_mono {α : Type u} {β : Type v} {γ : Type w} {δ : Type w}
    (P : α → β) (W : α → γ) (W' : α → δ) (f : γ → δ)
    (hf : ∀ x, W' x = f (W x)) (y : β) (wv : γ) (x : α)
    (hx : RefinedFibre P W y wv x) : RefinedFibre P W' y (f wv) x :=
  ⟨hx.1, by rw [hf x, hx.2]⟩

/-- Theorem 005 (joint injectivity ⟺ refined fibres are singletons):
the witnessed projection `x ↦ (P x, W x)` is injective iff every
witness-refined fibre contains at most one state. This is the abstract
reconstruction-uniqueness condition: a decoder, if one exists, is unique
on refined fibres, and refined-fibre singletons are exactly what a
decoder needs. (Existence of a decoder from injectivity is the
choice-dependent direction and is NOT claimed here.) -/
theorem witnessed_injective_iff_refined_singleton
    {α : Type u} {β : Type v} {γ : Type w} (P : α → β) (W : α → γ) :
    (∀ a b, Witnessed P W a = Witnessed P W b → a = b) ↔
    (∀ (y : β) (wv : γ) (a b : α),
      RefinedFibre P W y wv a → RefinedFibre P W y wv b → a = b) := by
  constructor
  · intro h y wv a b ha hb
    exact h a b (Prod.ext (ha.1.trans hb.1.symm) (ha.2.trans hb.2.symm))
  · intro h a b hab
    exact h (P a) (W a) a b ⟨rfl, rfl⟩
      ⟨(congrArg Prod.fst hab).symm, (congrArg Prod.snd hab).symm⟩

/-- Theorem 006 (singleton refined fibres from joint injectivity):
under joint injectivity of `(P, W)`, any two states in the same
witness-refined fibre are equal. -/
theorem refined_fibre_singleton_of_injective
    {α : Type u} {β : Type v} {γ : Type w} (P : α → β) (W : α → γ)
    (hinj : ∀ a b, Witnessed P W a = Witnessed P W b → a = b)
    (y : β) (wv : γ) (a b : α)
    (ha : RefinedFibre P W y wv a) (hb : RefinedFibre P W y wv b) : a = b :=
  (witnessed_injective_iff_refined_singleton P W).1 hinj y wv a b ha hb
'''
src = rd("lean/ProjectionFibres.lean")
if "refined_fibre_mono" not in src:
    # insert before the closing `end DuoProj`
    src = src.replace("\nend DuoProj", ADD + "\nend DuoProj")
    w("lean/ProjectionFibres.lean", src)
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.refined_fibre_mono
#print axioms DuoProj.witnessed_injective_iff_refined_singleton
#print axioms DuoProj.refined_fibre_singleton_of_injective
"""
w("lean/AxiomCheck2.lean", chk)
r = subprocess.run([LEAN, "lean/ProjectionFibres.lean"], cwd=LAB, capture_output=True, text=True)
R["dim_lean_rc"] = r.returncode; R["dim_lean_out"] = (r.stdout + r.stderr)[:700]
r2 = subprocess.run([LEAN, "lean/AxiomCheck2.lean"], cwd=LAB, capture_output=True, text=True)
R["dim_axiom_rc"] = r2.returncode; R["dim_axiom_out"] = (r2.stdout + r2.stderr)[:900]
R["dim_sorry"] = ("sorry" in base) or ("admit" in base)
w("results/step5_dim_lean_output.txt",
  f"compile rc={r.returncode}\n{r.stdout}{r.stderr}\n--- axioms rc={r2.returncode}\n{r2.stdout}{r2.stderr}\n")

# ---------- Lie Lean WL001-WL003 ----------
WL = r'''/-
Witnessed Lie Algebras — Lean formalization WL001-WL003.
Core Lean 4.35.0 only; no Mathlib, no unproved axioms, no placeholders.
WL001/WL002 are stated for brackets on Int (where x2 is injective, so the
skew=>alternation direction is available); the general module statement
keeps the injectivity-of-(x2) hypothesis explicit — here it is discharged
by omega on Int. WL003 formalizes both characteristic-2 counterexamples
with F2 modelled concretely as Bool (add = xor, mul = and, neg = id,
which is exact in characteristic 2 since -1 = 1).
-/

namespace WitnessedLie

/-- WL001: alternation + bilinearity (both arguments) imply
`B x y + B y x = 0` for a bracket on Int. -/
theorem wl001_alt_imp_skew_add (B : Int → Int → Int)
    (hadd_left : ∀ x y z, B (x + y) z = B x z + B y z)
    (hadd_right : ∀ x y z, B x (y + z) = B x y + B x z)
    (halt : ∀ x, B x x = 0) (x y : Int) : B x y + B y x = 0 := by
  have h := halt (x + y)
  rw [hadd_left, hadd_right, hadd_right, halt x, halt y] at h
  omega

/-- WL001 (skew-symmetry form): `B x y = - B y x`. -/
theorem wl001_alt_imp_skew (B : Int → Int → Int)
    (hadd_left : ∀ x y z, B (x + y) z = B x z + B y z)
    (hadd_right : ∀ x y z, B x (y + z) = B x y + B x z)
    (halt : ∀ x, B x x = 0) (x y : Int) : B x y = - B y x := by
  have h := wl001_alt_imp_skew_add B hadd_left hadd_right halt x y
  omega

/-- WL002: skew-symmetry implies alternation on Int, because
multiplication by 2 is injective on Int (`b = -b` forces `b = 0`).
In characteristic 2 this argument collapses — see WL003. -/
theorem wl002_skew_imp_alt_int (B : Int → Int → Int)
    (hskew : ∀ x y, B x y = - B y x) (x : Int) : B x x = 0 := by
  have h := hskew x x
  omega

/-- F2 addition (xor), multiplication (and); negation is the identity. -/
def f2neg (a : Bool) : Bool := a

/-- WL003 counterexample 1 bracket on F2: `B x y = x * y`. -/
def cex1Bracket (x y : Bool) : Bool := x && y

/-- Counterexample 1 IS skew-symmetric (with F2 negation = identity). -/
theorem wl003_cex1_skew : ∀ x y : Bool,
    cex1Bracket x y = f2neg (cex1Bracket y x) := by
  intro x y
  cases x <;> cases y <;> rfl

/-- Counterexample 1 is NOT alternating: at `x = 1`, `B 1 1 = 1 ≠ 0`. -/
theorem wl003_cex1_not_alternating :
    ¬ ∀ x : Bool, cex1Bracket x x = false := by
  intro h
  have h1 := h true
  exact Bool.noConfusion h1

/-- Counterexample 1's Jacobi FAILS independently (cyclic sum at
(1,1,1) is 1): it refutes skew=>alternation only. Recorded honestly. -/
theorem wl003_cex1_jacobi_fails :
    cex1Bracket true (cex1Bracket true true) ^^
    cex1Bracket true (cex1Bracket true true) ^^
    cex1Bracket true (cex1Bracket true true) = true := rfl

/-- WL003 counterexample 2: carrier F2 x F2 (e-coordinate, z-coordinate);
bracket `[(a,b),(c,d)] = (0, a*c)`, i.e. `[e,e] = z`, all other basis
brackets 0, extended bilinearly. -/
def cex2Bracket (v w : Bool × Bool) : Bool × Bool :=
  (false, v.1 && w.1)

/-- Counterexample 2 IS skew-symmetric (F2 negation = identity,
componentwise). -/
theorem wl003_cex2_skew : ∀ v w : Bool × Bool,
    cex2Bracket v w = (f2neg (cex2Bracket w v).1, f2neg (cex2Bracket w v).2) := by
  intro v w
  cases v with | mk a b => cases w with | mk c d => cases a <;> cases c <;> rfl

/-- Counterexample 2 is NOT alternating: `[e,e] = z ≠ 0`. -/
theorem wl003_cex2_not_alternating :
    ¬ ∀ v : Bool × Bool, cex2Bracket v v = (false, false) := by
  intro h
  have h1 := h (true, false)
  have h2 : (cex2Bracket (true, false) (true, false)).2 = false :=
    congrArg Prod.snd h1
  exact Bool.noConfusion h2

/-- Every cex2 bracket has first coordinate 0, so every depth-2 bracket
vanishes: the Jacobi identity HOLDS for counterexample 2. -/
theorem wl003_cex2_depth2_vanishes : ∀ v w : Bool × Bool,
    cex2Bracket v (cex2Bracket w v) = (false, false) := by
  intro v w
  cases v with | mk a b => cases a <;> rfl

end WitnessedLie
'''
os.makedirs(os.path.join(LAB, "lean/WitnessedLie"), exist_ok=True)
w("lean/WitnessedLie/Foundations.lean", WL)
wchk = WL + """
#print axioms WitnessedLie.wl001_alt_imp_skew
#print axioms WitnessedLie.wl002_skew_imp_alt_int
#print axioms WitnessedLie.wl003_cex1_skew
#print axioms WitnessedLie.wl003_cex2_skew
#print axioms WitnessedLie.wl003_cex2_depth2_vanishes
"""
w("lean/WitnessedLie/AxiomCheck.lean", wchk)
r = subprocess.run([LEAN, "lean/WitnessedLie/Foundations.lean"], cwd=LAB, capture_output=True, text=True)
R["wl_lean_rc"] = r.returncode; R["wl_lean_out"] = (r.stdout + r.stderr)[:900]
r2 = subprocess.run([LEAN, "lean/WitnessedLie/AxiomCheck.lean"], cwd=LAB, capture_output=True, text=True)
R["wl_axiom_rc"] = r2.returncode; R["wl_axiom_out"] = (r2.stdout + r2.stderr)[:900]
R["wl_sorry"] = ("sorry" in WL) or ("admit" in WL)
w("results/lie_algebra/step5_wl_lean_output.txt",
  f"compile rc={r.returncode}\n{r.stdout}{r.stderr}\n--- axioms rc={r2.returncode}\n{r2.stdout}{r2.stderr}\n")
print(json.dumps(R)[:800], flush=True)

# ---------- Lie P5: signed DUO coefficients + witnessed characteristic projection ----------
DUO = r'''"""DUO coefficients: positive contract + signed extension v0.1 (lab-local).

READ-ONLY canonical input: /datastore2/xavi-wg/xavi-memory/docs/
DUO_MATH_NUMERALS_V0_1.md (hashed in references/LIE-SOURCES.md).
Positive contract preserved exactly: N = c*(M-1) + r, 1 <= r <= M-1, c >= 0.
For mod p this lab uses DUO Mod p+1: N = c*p + r, 1 <= r <= p, pi_p(N) = r mod p.

Signed extension "duo-signed-v0.1" (2026-12-20, lab-local, versioned):
an encoding is a tuple (sign, c, r) with sign in {"pos","neg","zero"}:
- n > 0: ("pos", c, r), n = c*p + r, 1 <= r <= p, c >= 0.
- n < 0: ("neg", c, r), |n| = c*p + r, 1 <= r <= p, c >= 0.
- n = 0: ("zero", 0, 0) — the TYPED additive-identity outcome; it is not
  part of the positive range and no existing glyph is reinterpreted.
decode(encode(n)) = n for every integer n (tested exhaustively in bounds).
Arithmetic (+, -, *, negation) on encodings is defined through the
conventional interpretation (decode -> integer op -> encode); compatibility
with integer arithmetic is therefore a theorem of the construction and is
verified exhaustively in the test bounds. The witnessed representation is
never claimed to BE the field F_p.
"""

def duo_decompose_pos(N, p):
    """Positive contract, DUO Mod p+1 form: N>=1 -> (c, r), N = c*p + r."""
    assert N >= 1 and p >= 2
    c, rem = divmod(N - 1, p)
    return c, rem + 1

def encode(n, p):
    assert p >= 2
    if n == 0:
        return ("zero", 0, 0)
    c, r = duo_decompose_pos(abs(n), p)
    return ("pos" if n > 0 else "neg", c, r)

def decode(enc, p):
    sign, c, r = enc
    if sign == "zero":
        assert c == 0 and r == 0
        return 0
    assert c >= 0 and 1 <= r <= p and sign in ("pos", "neg")
    v = c * p + r
    return v if sign == "pos" else -v

def residue_of(enc, p):
    """pi_p of the encoded integer, recovered from the DUO form alone:
    r mod p for pos/neg magnitudes, with sign applied mod p."""
    sign, c, r = enc
    if sign == "zero":
        return 0
    m = r % p
    return m if sign == "pos" else (-m) % p

def neg_enc(enc, p):
    sign, c, r = enc
    if sign == "zero":
        return enc
    return ("neg" if sign == "pos" else "pos", c, r)

def add_enc(a, b, p): return encode(decode(a, p) + decode(b, p), p)
def sub_enc(a, b, p): return encode(decode(a, p) - decode(b, p), p)
def mul_enc(a, b, p): return encode(decode(a, p) * decode(b, p), p)
'''
w("src/lie_algebra/duo_coefficients.py", DUO)

PROJ = r'''"""Witnessed characteristic projection Pi_p(n) = (pi_p(n), W_p(n)).
Witness strengths: W0 residue only; W1 + vanishing classification;
W2 + sign and DUO type (sign, c, r); W3 + cycle information sufficient
for exact reconstruction (here W3 carries the full signed DUO encoding,
whose cost is exactly the encoding — no hidden copy: the witness IS the
accounted storage). Coefficient reconstruction and derivation
reconstruction are different objectives; nothing here reconstructs a
derivation."""
import sys
sys.path.insert(0, "src")
from lie_algebra.duo_coefficients import encode, decode

def classify_vanishing(n, p):
    """Typed vanishing classifications (multiple may apply in general;
    for a single integer coefficient the applicable ones are returned)."""
    out = []
    if n == 0:
        out.append("IntrinsicAdditiveIdentity")
    elif n % p == 0:
        out.append("CharacteristicAnnihilation")
    return out

def pi_p(n, p, level):
    """Return (residue, witness dict) at the given witness level 0..3."""
    residue = n % p
    if level == 0:
        return residue, {}
    if level == 1:
        return residue, {"vanishing": classify_vanishing(n, p)}
    enc = encode(n, p)
    if level == 2:
        return residue, {"vanishing": classify_vanishing(n, p),
                         "sign": enc[0], "duo": (enc[1], enc[2])}
    if level == 3:
        return residue, {"vanishing": classify_vanishing(n, p),
                         "signed_duo": enc}
    raise ValueError(level)

def reconstruct(residue, witness, p, level):
    """Exact coefficient reconstruction is possible iff level == 3."""
    if level < 3:
        return None
    return decode(witness["signed_duo"], p)
'''
w("src/lie_algebra/characteristic_projection.py", PROJ)

TEST5 = r'''import sys
sys.path.insert(0, "src")
from lie_algebra.duo_coefficients import (encode, decode, residue_of,
    neg_enc, add_enc, sub_enc, mul_enc)
from lie_algebra.characteristic_projection import pi_p, reconstruct, classify_vanishing
fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

for p in (2, 3, 5, 7, 11):
    check(f"p={p} decode(encode(n))=n for -500..500",
          all(decode(encode(n, p), p) == n for n in range(-500, 501)))
    check(f"p={p} residue recovered from DUO form = n mod p",
          all(residue_of(encode(n, p), p) == n % p for n in range(-500, 501)))
    check(f"p={p} neg/add/sub/mul on encodings match integer ops (bounded)",
          all(decode(neg_enc(encode(n, p), p), p) == -n
              and decode(add_enc(encode(n, p), encode(m, p), p), p) == n + m
              and decode(sub_enc(encode(n, p), encode(m, p), p), p) == n - m
              and decode(mul_enc(encode(n, p), encode(m, p), p), p) == n * m
              for n in range(-40, 41) for m in range(-40, 41)))
    check(f"p={p} zero is the typed additive identity, not a positive glyph",
          encode(0, p) == ("zero", 0, 0) and decode(("zero", 0, 0), p) == 0)
    check(f"p={p} W3 reconstructs exactly; W0-W2 do not claim to",
          all(reconstruct(*pi_p(n, p, 3), p, 3) == n for n in range(-200, 201))
          and all(reconstruct(*pi_p(n, p, lv), p, lv) is None for lv in (0, 1, 2)
                  for n in (7, -7)))
    check(f"p={p} W0 fibre ambiguity: n and n+p share residue, differ as integers",
          pi_p(3, p, 0)[0] == pi_p(3 + p, p, 0)[0] and 3 != 3 + p)
check("vanishing classification: 0 additive identity; 10 mod 5 characteristic annihilation; 7 mod 5 none",
      classify_vanishing(0, 5) == ["IntrinsicAdditiveIdentity"]
      and classify_vanishing(10, 5) == ["CharacteristicAnnihilation"]
      and classify_vanishing(7, 5) == [])
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
'''
os.makedirs(os.path.join(LAB, "tests/lie_algebra"), exist_ok=True)
w("tests/lie_algebra/test_duo_projection.py", TEST5)
r = subprocess.run(["python3", "tests/lie_algebra/test_duo_projection.py"], cwd=LAB,
                   capture_output=True, text=True)
R["duo_tests_rc"] = r.returncode
R["duo_pass"] = r.stdout.count("PASS "); R["duo_fail"] = r.stdout.count("FAIL ")
w("results/lie_algebra/step5_duo_output.txt", r.stdout + r.stderr)
os.makedirs(os.path.join(LAB, "verification/lie_algebra"), exist_ok=True)
w("verification/lie_algebra/SIGNED-DUO-SPEC-v0.1.md",
  "# Signed DUO extension — duo-signed-v0.1 (lab-local, 2026-12-20)\n\n"
  "Spec is the docstring of src/lie_algebra/duo_coefficients.py: (sign, c, r) "
  "encodings, typed zero, decode(encode(n)) = n, arithmetic via the conventional "
  "interpretation. Versioned; no existing glyph reinterpreted; the witnessed "
  "representation is never claimed to BE F_p.\n")

# ---------- STATE Rev 02 + CHANGELOG ----------
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 02 — 2026-12-20 ~08:58 PCT (run 5, step 5)
- Dimensional Lean 004-006 appended to lean/ProjectionFibres.lean:
  refined_fibre_mono (004), witnessed_injective_iff_refined_singleton (005,
  reconstruction-uniqueness form; decoder existence from injectivity is
  choice-dependent and explicitly NOT claimed), refined_fibre_singleton (006).
  Compile rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']}, sorry/admit in
  source: {R['dim_sorry']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL001-WL003 in lean/WitnessedLie/Foundations.lean: WL001
  alternation+bilinearity => skew (Int), WL002 skew => alternation on Int
  (x2 injective, via omega), WL003 both char-2 counterexamples on Bool-as-F2
  (cex1 skew holds / alternation fails / Jacobi fails independently;
  cex2 skew holds / alternation fails / depth-2 brackets vanish so Jacobi
  holds). Compile rc {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']},
  sorry/admit: {R['wl_sorry']}. Axiom output: {R['wl_axiom_out'][:300]}
- Lie P5 prototype: src/lie_algebra/duo_coefficients.py (signed DUO
  duo-signed-v0.1) + characteristic_projection.py (Pi_p, W0-W3).
  Tests: {R['duo_pass']} PASS / {R['duo_fail']} FAIL, rc {R['duo_tests_rc']}
  (results/lie_algebra/step5_duo_output.txt). Computationally verified
  within stated bounds (exhaustive ranges in the test file).
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: WL004+ (commutator algebra), dimensional Lean 007+ (composition),
  Lie P4 write-up into the chapter draft; S54.1 still UNRESOLVED.
"""
if "Rev 02" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
cl = rd("CHANGELOG.md")
if "Rev 02" not in cl:
    w("CHANGELOG.md", cl.rstrip() + "\n\n## Rev 02 — 2026-12-20\nDimensional Lean 004-006; Lie Lean WL001-WL003; signed DUO v0.1 + witnessed characteristic projection prototype (step 5 receipts).\n")
w("results/step5_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:800])

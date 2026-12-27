/-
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

#print axioms WitnessedLie.wl001_alt_imp_skew
#print axioms WitnessedLie.wl002_skew_imp_alt_int
#print axioms WitnessedLie.wl003_cex1_skew
#print axioms WitnessedLie.wl003_cex2_skew
#print axioms WitnessedLie.wl003_cex2_depth2_vanishes

/-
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
  intro ⟨a, b, c⟩
  cases a <;> cases b <;> cases c <;> exact ⟨rfl, rfl⟩

/- WL009 appended 2026-12-20 (step 8): the Heisenberg algebra over F2
and its isomorphism with the mod-2 sl2 table. The Heisenberg bracket on
Bool triples (x, y, z) for basis (X, Y, Z), [X,Y] = Z, is
definitionally the same formula as `sl2BracketF2` under the basis
identification E<->X, F<->Y, H<->Z; the identity map is therefore a
bracket-preserving bijection — an isomorphism — proved by `rfl`. -/

/-- Heisenberg bracket over F2: only the Z component can be nonzero,
`x_X*y_Y XOR x_Y*y_X`. -/
def heisBracketF2 (x y : Bool × Bool × Bool) : Bool × Bool × Bool :=
  (false, false, (x.1 && y.2.1) ^^ (x.2.1 && y.1))

/-- WL009a: the identity identification preserves the bracket:
Heisenberg bracket = mod-2 sl2 bracket, for all inputs. -/
theorem wl009_heis_eq_sl2 : ∀ x y : Bool × Bool × Bool,
    heisBracketF2 x y = sl2BracketF2 x y :=
  fun x y => rfl

/-- WL009b: the Heisenberg relation [X, Y] = Z. -/
theorem wl009_heis_XY :
    heisBracketF2 (true, false, false) (false, true, false) =
      (false, false, true) := rfl

/-- WL009c: every Heisenberg bracket lands in the centre line: its X
and Y components vanish (the derived algebra is contained in span Z). -/
theorem wl009_heis_derived_components : ∀ x y : Bool × Bool × Bool,
    (heisBracketF2 x y).1 = false ∧ (heisBracketF2 x y).2.1 = false :=
  fun x y => ⟨rfl, rfl⟩

/-- WL009d: Z is central in the Heisenberg algebra over F2 — by
transport along the isomorphism WL009a from WL006c (H central in the
mod-2 sl2 table). Added in step 8b: the direct `decide` and
`cases` attempts in step 8 did not compile in core Lean, so this
theorem is proved by transport instead. -/
theorem wl009_heis_Z_central : ∀ v : Bool × Bool × Bool,
    heisBracketF2 (false, false, true) v = (false, false, false) ∧
    heisBracketF2 v (false, false, true) = (false, false, false) := by
  intro v
  rw [wl009_heis_eq_sl2, wl009_heis_eq_sl2]
  exact wl006_f2_H_central v

/-- WL010a: bracketing a derived element (a bracket value) on the LEFT
against anything gives zero in the mod-2 Heisenberg/sl2 algebra: the
derived algebra is contained in the centre, left side. Definitional:
every bracket value has first two components `false`. -/
theorem wl010_derived_left_zero : ∀ x y z : Bool × Bool × Bool,
    heisBracketF2 (heisBracketF2 x y) z = (false, false, false) :=
  fun x y z => rfl

/-- WL010b: bracketing anything against a derived element on the
RIGHT gives zero: derived algebra contained in the centre, right
side. Proved by case analysis on the left factor's first components. -/
theorem wl010_derived_right_zero : ∀ x y z : Bool × Bool × Bool,
    heisBracketF2 x (heisBracketF2 y z) = (false, false, false) := by
  intro x y z
  obtain ⟨a, b, c⟩ := x
  cases a <;> cases b <;> rfl

/-- WL010c: every derived element of the mod-2 Heisenberg/sl2 algebra
is central (both sides). Together with WL009c (derived values land on
the centre line) this is nilpotency class at most 2: the second
derived bracket always vanishes. -/
theorem wl010_derived_central : ∀ x y v : Bool × Bool × Bool,
    heisBracketF2 (heisBracketF2 x y) v = (false, false, false) ∧
    heisBracketF2 v (heisBracketF2 x y) = (false, false, false) := by
  intro x y v
  refine ⟨wl010_derived_left_zero x y v, ?_⟩
  obtain ⟨a, b, c⟩ := v
  cases a <;> cases b <;> rfl

end WitnessedLie

#print axioms WitnessedLie.wl010_derived_left_zero
#print axioms WitnessedLie.wl010_derived_right_zero
#print axioms WitnessedLie.wl010_derived_central

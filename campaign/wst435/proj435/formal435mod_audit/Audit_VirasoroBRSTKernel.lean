/-
Virasoro / BRST kernel for WST Rev 40 (Tier T29.4).
Lean 4 + Mathlib. Build with `lake env lean VirasoroBRSTKernel.lean`
in the pinned project (Lean 4.35.0, Mathlib 56a00585).
See STATUS.md for actual compilation status.

Scope, stated exactly: this file formalizes, for the FREE theory, the
algebraic layer named in Tier T29.4 of the campaign roadmap:
  (1) the Virasoro mode algebra as a relation on abstract mode
      operators, with its proved consequences -- the L_0 grading
      commutator, the vanishing of the central term at m in {-1, 0, 1},
      commutator antisymmetry, and the grading action of L_n on
      L_0-eigenvectors (the weight-shifting lemma);
  (2) BRST nilpotency for an abstract differential Q: boundaries are
      cycles, the cycle/boundary equivalence is an equivalence
      relation, and Q descends to cycles modulo boundaries.
The Virasoro relation and Q^2 = 0 enter as hypotheses on the abstract
carriers, exactly as the germ-operation hypotheses do in
ZeroTypeKernel.lean: the theorems proved here are the consequences
the book uses, not a construction of the string field theory carrier.
No `sorry` placeholders are used.
-/
import Mathlib.Tactic

namespace WitnessStateTheory

universe u

section Virasoro

variable {V : Type u} [AddCommGroup V] [Module ℚ V]

/-- Commutator of two plain endofunctions of the carrier. -/
def vcomm (f g : V → V) (x : V) : V := f (g x) - g (f x)

/-- The Virasoro central coefficient (rational form): the central term
of `[L_m, L_n]` is `virCentral c m n • x`, supported on `m + n = 0`. -/
def virCentral (c : ℚ) (m n : ℤ) : ℚ :=
  if m + n = 0 then c / 12 * ((m : ℚ) ^ 3 - m) else 0

/-- The Virasoro relation, as a hypothesis on abstract modes `L`
with central charge `c` (scalar action over ℚ). -/
def VirasoroRel (L : ℤ → V → V) (c : ℚ) : Prop :=
  ∀ m n : ℤ, ∀ x : V,
    vcomm (L m) (L n) x =
      ((m : ℚ) - n) • L (m + n) x + virCentral c m n • x

theorem vcomm_self (f : V → V) (x : V) : vcomm f f x = 0 := by
  simp [vcomm]

theorem vcomm_antisymm (f g : V → V) (x : V) :
    vcomm f g x = - vcomm g f x := by
  simp [vcomm, neg_sub]

/-- The central coefficient vanishes at `m = 0`, for every `n`. -/
theorem virCentral_zero_left (c : ℚ) (n : ℤ) : virCentral c 0 n = 0 := by
  unfold virCentral
  split_ifs with h
  · simp
  · rfl

/-- The central coefficient vanishes at `m = 1` and `m = -1`:
`m^3 - m = 0` at all three of `m ∈ {-1, 0, 1}`. -/
theorem virCentral_one (c : ℚ) (n : ℤ) : virCentral c 1 n = 0 := by
  unfold virCentral
  split_ifs with h
  · norm_num
  · rfl

theorem virCentral_neg_one (c : ℚ) (n : ℤ) : virCentral c (-1) n = 0 := by
  unfold virCentral
  split_ifs with h
  · norm_num
  · rfl

/-- The `L_0` grading commutator: `[L_0, L_n] = -(n : ℚ) • L_n`,
with NO central contribution, for every mode `n`. This is the
algebraic content of "L_0 measures weight". -/
theorem virasoro_zero_mode {L : ℤ → V → V} {c : ℚ}
    (hrel : VirasoroRel L c) (n : ℤ) (x : V) :
    vcomm (L 0) (L n) x = (-(n : ℚ)) • L n x := by
  have h := hrel 0 n x
  rw [virCentral_zero_left] at h
  simp only [Int.cast_zero, zero_sub, zero_add, zero_smul, add_zero] at h
  exact h

/-- Weight shifting: if `x` is an `L_0`-eigenvector of weight `k`
(and each mode is ℚ-linear in the scalar sense stated), then
`L_n x` is an `L_0`-eigenvector of weight `k - n`. -/
theorem virasoro_weight_shift {L : ℤ → V → V} {c : ℚ}
    (hrel : VirasoroRel L c)
    (hsmul : ∀ (n : ℤ) (q : ℚ) (x : V), L n (q • x) = q • L n x)
    (hadd : ∀ (n : ℤ) (x y : V), L n (x + y) = L n x + L n y)
    {k : ℚ} {x : V} (hx : L 0 x = k • x) (n : ℤ) :
    L 0 (L n x) = (k - (n : ℚ)) • L n x := by
  have hcomm := virasoro_zero_mode hrel n x
  unfold vcomm at hcomm
  -- From [L_0, L_n] x = -(n : ℚ) • L_n x, rearranged.
  have h1 : L 0 (L n x) = L n (L 0 x) + (-(n : ℚ)) • L n x := by
    have h2 := eq_add_of_sub_eq hcomm
    rw [h2, add_comm]
  rw [h1, hx, hsmul n k x, sub_smul]
  simp [sub_eq_add_neg, neg_smul]

end Virasoro

section BRST

variable {V : Type u} [AddCommGroup V]

/-- A BRST cycle for the abstract differential `Q`. -/
def BRSTCycle (Q : V → V) (x : V) : Prop := Q x = 0

/-- A BRST boundary for the abstract differential `Q`. -/
def BRSTBoundary (Q : V → V) (x : V) : Prop := ∃ y : V, Q y = x

/-- Nilpotency hypothesis. -/
def BRSTNilpotent (Q : V → V) : Prop := ∀ x : V, Q (Q x) = 0

/-- Every boundary is a cycle, from nilpotency alone. -/
theorem boundary_is_cycle {Q : V → V} (hQ : BRSTNilpotent Q)
    {x : V} (hx : BRSTBoundary Q x) : BRSTCycle Q x := by
  obtain ⟨y, hy⟩ := hx
  unfold BRSTCycle
  rw [← hy]
  exact hQ y

/-- The zero vector is a cycle and a boundary (given `Q 0 = 0`). -/
theorem zero_cycle {Q : V → V} (h0 : Q 0 = 0) : BRSTCycle Q (0 : V) := h0

theorem zero_boundary {Q : V → V} (h0 : Q 0 = 0) : BRSTBoundary Q (0 : V) :=
  ⟨0, h0⟩

/-- Cohomological equivalence: `x` and `y` differ by a boundary. -/
def BRSTEquiv (Q : V → V) (x y : V) : Prop := BRSTBoundary Q (x - y)

theorem brstEquiv_refl {Q : V → V} (h0 : Q 0 = 0) (x : V) :
    BRSTEquiv Q x x := by
  unfold BRSTEquiv
  rw [sub_self]
  exact zero_boundary h0

theorem brstEquiv_symm {Q : V → V}
    (hneg : ∀ x : V, Q (-x) = - Q x)
    {x y : V} (h : BRSTEquiv Q x y) : BRSTEquiv Q y x := by
  obtain ⟨z, hz⟩ := h
  refine ⟨-z, ?_⟩
  rw [hneg, hz]
  exact neg_sub x y

theorem brstEquiv_trans {Q : V → V}
    (hadd : ∀ x y : V, Q (x + y) = Q x + Q y)
    {x y z : V} (h1 : BRSTEquiv Q x y) (h2 : BRSTEquiv Q y z) :
    BRSTEquiv Q x z := by
  obtain ⟨a, ha⟩ := h1
  obtain ⟨b, hb⟩ := h2
  refine ⟨a + b, ?_⟩
  rw [hadd, ha, hb]
  abel

/-- `BRSTEquiv` is an equivalence relation (under the stated
linearity hypotheses on `Q`). -/
theorem brstEquiv_equivalence {Q : V → V}
    (h0 : Q 0 = 0) (hneg : ∀ x : V, Q (-x) = - Q x)
    (hadd : ∀ x y : V, Q (x + y) = Q x + Q y) :
    Equivalence (BRSTEquiv Q) :=
  ⟨brstEquiv_refl h0, fun h => brstEquiv_symm hneg h,
   fun h1 h2 => brstEquiv_trans hadd h1 h2⟩

/-- Descent: cohomologous cycles are cycles together. If `x` is a
cycle and `x` is cohomologous to `y`, then `y` is a cycle -- so
"being a cycle" is a property of the cohomology class, and `Q`
descends to the cycle/boundary quotient in exactly this sense. -/
theorem cycle_of_equiv_cycle {Q : V → V} (hQ : BRSTNilpotent Q)
    (hadd : ∀ x y : V, Q (x + y) = Q x + Q y)
    (hneg : ∀ x : V, Q (-x) = - Q x)
    {x y : V} (hx : BRSTCycle Q x) (h : BRSTEquiv Q x y) :
    BRSTCycle Q y := by
  obtain ⟨z, hz⟩ := h
  have hsub : ∀ a b : V, Q (a - b) = Q a - Q b := by
    intro a b
    rw [sub_eq_add_neg, hadd, hneg, ← sub_eq_add_neg]
  -- `x - y` is a boundary, hence a cycle by nilpotency.
  have hcyc : Q (x - y) = 0 := boundary_is_cycle hQ ⟨z, hz⟩
  rw [hsub, hx] at hcyc
  -- hcyc : 0 - Q y = 0
  unfold BRSTCycle
  simpa using hcyc

end BRST

end WitnessStateTheory
#print axioms WitnessStateTheory.vcomm_self
#print axioms WitnessStateTheory.vcomm_antisymm
#print axioms WitnessStateTheory.virCentral_zero_left
#print axioms WitnessStateTheory.virCentral_one
#print axioms WitnessStateTheory.virCentral_neg_one
#print axioms WitnessStateTheory.virasoro_zero_mode
#print axioms WitnessStateTheory.virasoro_weight_shift
#print axioms WitnessStateTheory.boundary_is_cycle
#print axioms WitnessStateTheory.zero_cycle
#print axioms WitnessStateTheory.zero_boundary
#print axioms WitnessStateTheory.brstEquiv_refl
#print axioms WitnessStateTheory.brstEquiv_symm
#print axioms WitnessStateTheory.brstEquiv_trans
#print axioms WitnessStateTheory.brstEquiv_equivalence
#print axioms WitnessStateTheory.cycle_of_equiv_cycle

import Mathlib

/-!
# Two distinguished Tate slots: finite index and dimension bookkeeping

This module isolates a finite combinatorial component of the `H2` hypothesis
in `wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1`.

For an `m`-fold tensor power, choose `i` distinguished positions, choose one
of two labels (`e` or `t`) at each selected position, and choose one residual
basis vector from a space of dimension `u (m-i)`. The total index has size

  sum_i choose(m,i) * 2^i * u(m-i).

Give `true` the weight `+1` and `false` the weight `-1`. The words of total
weight `-1` or `0` have size `choose(i, i/2)`. Consequently the central index
has size

  sum_i choose(m,i) * choose(i, floor(i/2)) * u(m-i).

This is exact finite combinatorics. It does not construct the geometric Hodge
summands or the raising/lowering operators `D` and `U`; those remain separate
obligations in `H2`.
-/

set_option autoImplicit false

namespace CycleHesse.TwoTateSlotCounting

/-- The selected positions carrying the positive (`t`) label. -/
def positivePositions (i : ℕ) (w : Fin i → Bool) : Finset (Fin i) :=
  Finset.univ.filter (fun j => w j = true)

/-- Weight `#t - #e`, expressed as `2 * #t - i`. -/
def wordWeight (i : ℕ) (w : Fin i → Bool) : ℤ :=
  (2 : ℤ) * (positivePositions i w).card - (i : ℤ)

lemma positivePositions_card_le (i : ℕ) (w : Fin i → Bool) :
    (positivePositions i w).card ≤ i := by
  simpa [positivePositions] using
    Finset.card_le_card (Finset.filter_subset (fun j : Fin i => w j = true) (Finset.univ : Finset (Fin i)))

/-- The condition `-2 < weight ≤ 0` is equivalent to choosing exactly
`floor(i/2)` positive positions. Since the weight has the same parity as `i`,
its only possible values in this interval are `-1` and `0`. -/
theorem wordWeight_central_iff (i : ℕ) (w : Fin i → Bool) :
    (-2 : ℤ) < wordWeight i w ∧ wordWeight i w ≤ 0 ↔
      (positivePositions i w).card = i / 2 := by
  unfold wordWeight
  have hle := positivePositions_card_le i w
  omega

/-- Boolean words are equivalent to subsets of their positive positions. -/
def boolWordFinsetEquiv (i : ℕ) : (Fin i → Bool) ≃ Finset (Fin i) where
  toFun := positivePositions i
  invFun := fun s j => decide (j ∈ s)
  left_inv := by
    intro w
    funext j
    cases h : w j <;> simp [positivePositions, h]
  right_inv := by
    intro s
    ext j
    simp [positivePositions]

/-- Boolean words of central weight (`-1` or `0`). -/
abbrev CentralBoolWord (i : ℕ) :=
  {w : Fin i → Bool // (-2 : ℤ) < wordWeight i w ∧ wordWeight i w ≤ 0}

/-- Subsets of `Fin i` of central size. -/
abbrev CentralFinset (i : ℕ) :=
  {s : Finset (Fin i) // s.card = i / 2}

/-- The central-weight Boolean words are exactly the subsets of size
`floor(i/2)`. -/
def centralWordEquivFinset (i : ℕ) : CentralBoolWord i ≃ CentralFinset i where
  toFun w := ⟨boolWordFinsetEquiv i w.1,
    (wordWeight_central_iff i w.1).mp w.2⟩
  invFun s := ⟨(boolWordFinsetEquiv i).symm s.1,
    (wordWeight_central_iff i _).mpr (by
      change (boolWordFinsetEquiv i ((boolWordFinsetEquiv i).symm s.1)).card = i / 2
      rw [Equiv.apply_symm_apply]
      exact s.2)⟩
  left_inv := by
    intro w
    apply Subtype.ext
    exact (boolWordFinsetEquiv i).left_inv w.1
  right_inv := by
    intro s
    apply Subtype.ext
    exact (boolWordFinsetEquiv i).right_inv s.1

/-- Exact central binomial count for the middle-weight words. -/
theorem centralBoolWord_card (i : ℕ) :
    Fintype.card (CentralBoolWord i) = Nat.choose i (i / 2) := by
  classical
  calc
    Fintype.card (CentralBoolWord i) = Fintype.card (CentralFinset i) :=
      Fintype.card_congr (centralWordEquivFinset i)
    _ = Nat.choose i (i / 2) := by
      simpa [CentralFinset] using
        (Fintype.card_finset_len (α := Fin i) (k := i / 2))

/-- Full two-slot word index: choose the selected positions, assign one of
two Tate labels at each selected position, and choose a residual label. -/
abbrev FullSlotIndex (m : ℕ) (u : ℕ → ℕ) : Type :=
  Σ i : Fin (m + 1),
    (Fin (Nat.choose m i.1) ×
      ((Fin i.1 → Bool) × Fin (u (m - i.1))))

/-- Central-weight sub-index of `FullSlotIndex`. -/
abbrev CentralSlotIndex (m : ℕ) (u : ℕ → ℕ) : Type :=
  Σ i : Fin (m + 1),
    (Fin (Nat.choose m i.1) ×
      (CentralBoolWord i.1 × Fin (u (m - i.1))))

/-- The two labels in each selected slot give exactly `2^i` choices. -/
theorem binary_word_card (i : ℕ) : Fintype.card (Fin i → Bool) = 2 ^ i := by
  classical
  simp

/-- Exact cardinality of the full two-Tate-slot index. -/
theorem fullSlotIndex_card (m : ℕ) (u : ℕ → ℕ) :
    Fintype.card (FullSlotIndex m u) =
      ∑ i : Fin (m + 1),
        Nat.choose m i.1 * 2 ^ i.1 * u (m - i.1) := by
  classical
  simp [FullSlotIndex, Fintype.card_sigma, Fintype.card_prod,
    Fintype.card_fun, Nat.mul_assoc]

/-- Exact cardinality of the central-weight index. -/
theorem centralSlotIndex_card (m : ℕ) (u : ℕ → ℕ) :
    Fintype.card (CentralSlotIndex m u) =
      ∑ i : Fin (m + 1),
        Nat.choose m i.1 * Nat.choose i.1 (i.1 / 2) * u (m - i.1) := by
  classical
  simp [CentralSlotIndex, centralBoolWord_card, Fintype.card_sigma,
    Fintype.card_prod, Nat.mul_assoc]

/-- The total dimension in the two-slot decomposition, represented by a
finite index cardinality. -/
def totalDimension (m : ℕ) (u : ℕ → ℕ) : ℕ :=
  Fintype.card (FullSlotIndex m u)

/-- The central-weight dimension, represented by a finite index cardinality. -/
def centralDimension (m : ℕ) (u : ℕ → ℕ) : ℕ :=
  Fintype.card (CentralSlotIndex m u)

theorem totalDimension_eq (m : ℕ) (u : ℕ → ℕ) :
    totalDimension m u =
      ∑ i : Fin (m + 1),
        Nat.choose m i.1 * 2 ^ i.1 * u (m - i.1) :=
  fullSlotIndex_card m u

theorem centralDimension_eq (m : ℕ) (u : ℕ → ℕ) :
    centralDimension m u =
      ∑ i : Fin (m + 1),
        Nat.choose m i.1 * Nat.choose i.1 (i.1 / 2) * u (m - i.1) :=
  centralSlotIndex_card m u

#print axioms wordWeight_central_iff
#print axioms centralBoolWord_card
#print axioms fullSlotIndex_card
#print axioms centralSlotIndex_card
#print axioms totalDimension_eq
#print axioms centralDimension_eq

end CycleHesse.TwoTateSlotCounting

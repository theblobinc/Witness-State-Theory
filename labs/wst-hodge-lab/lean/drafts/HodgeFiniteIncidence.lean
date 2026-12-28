import Mathlib.Algebra.Module.BigOperators
import Mathlib.Data.Int.Basic

/-! Pure finite incidence identities extracted from the finite
triangulation orientation draft. This module does not assert any
triangulation, topology, orientation or fundamental class. -/
namespace WST.Hodge.FiniteIncidence
open scoped BigOperators

theorem sum_by_incidence {I J M : Type*} [Fintype I] [Fintype J]
    [DecidableEq J] [AddCommGroup M]
    (inc : I → J) (w : I → ℤ) (v : J → M) :
    (∑ i, w i • v (inc i)) =
      ∑ j, (∑ i, if inc i = j then w i else 0) • v j := by
  classical
  calc
    (∑ i, w i • v (inc i)) =
        ∑ i, ∑ j, (if inc i = j then w i else 0) • v j := by
      apply Finset.sum_congr rfl
      intro i _
      symm
      rw [Finset.sum_eq_single (inc i)]
      · simp
      · intro j _ hj
        simp [Ne.symm hj]
      · simp
    _ = ∑ j, ∑ i, (if inc i = j then w i else 0) • v j := Finset.sum_comm
    _ = ∑ j, (∑ i, if inc i = j then w i else 0) • v j := by
      simp only [Finset.sum_smul]

-- Pairing occurrences by a permutation preserving their face and
-- reversing their signed weight makes EACH face coefficient zero.
-- There is no division by two; the argument uses torsion-freeness of Z.
theorem paired_incidence_zero {I J : Type*} [Fintype I]
    [DecidableEq J] (inc : I → J) (w : I → ℤ) (mate : Equiv.Perm I)
    (sameFace : ∀ i, inc (mate i) = inc i)
    (oppositeWeight : ∀ i, w (mate i) = -w i) (j : J) :
    (∑ i, if inc i = j then w i else 0) = 0 := by
  have h :
      (∑ i, if inc i = j then w i else 0) =
      -(∑ i, if inc i = j then w i else 0) := by
    calc
      (∑ i, if inc i = j then w i else 0) =
          ∑ i, if inc (mate i) = j then w (mate i) else 0 :=
        (Equiv.sum_comp mate (fun i => if inc i = j then w i else 0)).symm
      _ = ∑ i, -(if inc i = j then w i else 0) := by
        apply Finset.sum_congr rfl
        intro i _
        rw [sameFace, oppositeWeight]
        by_cases hi : inc i = j <;> simp [hi]
      _ = -(∑ i, if inc i = j then w i else 0) := by
        simp only [Finset.sum_neg_distrib]
  omega


#print axioms sum_by_incidence
#print axioms paired_incidence_zero
end WST.Hodge.FiniteIncidence

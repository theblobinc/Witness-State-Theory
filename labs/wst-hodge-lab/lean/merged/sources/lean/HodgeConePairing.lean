import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-! Candidate arithmetic lemma for the cone Fourier pairing calculation.
The geometric identification of the summands and Pham presentation are
separate obligations, not encoded by this lemma. -/
namespace WST.Hodge.ConePairing

open scoped BigOperators

theorem repeated_negative_pairing {ι : Type*} [Fintype ι]
    (k : ℕ) (s : ι → ℚ) (c : ι → Fin k → ℚ)
    (h : ∀ i t, c i t = -s i) :
    (∑ i, ∑ t, c i t) = -(k : ℚ) * ∑ i, s i := by
  simp_rw [h]
  calc
    (∑ i, ∑ _t : Fin k, -s i) =
        ∑ i, (-(k : ℚ)) * s i := by
      apply Finset.sum_congr rfl
      intro i hi
      simp [Finset.sum_const, nsmul_eq_mul]
      <;> ring
    _ = -(k : ℚ) * ∑ i, s i := by
      rw [Finset.mul_sum]

theorem sextic_norm : (-5 : ℤ) * (-234) = 1170 := by decide
#print axioms repeated_negative_pairing
#print axioms sextic_norm

end WST.Hodge.ConePairing

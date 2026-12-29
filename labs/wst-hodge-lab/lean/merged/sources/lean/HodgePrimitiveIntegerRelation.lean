import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.ByContra
import Mathlib.Data.Int.Basic
import Std

/-! Unqualified draft. This isolates the p-normalization step needed
to turn modular independence into rational independence in the tame
rank-to-cover adapter. No direct-sum or determinant computation. -/
namespace WST.Hodge.PrimitiveIntegerRelation
open scoped BigOperators
variable {I J : Type*} [Fintype I]

def Relation (v : I → J → ℤ) (c : I → ℤ) : Prop :=
  ∀ j : J, ∑ i, c i * v i j = 0

-- A modular independence witness gives divisible: every integral
-- relation has all coefficients zero mod p. Over integral coordinates
-- this already implies no nonzero relation, by descent on the absolute
-- value of just the coefficient being tested.
theorem relation_coeff_zero (v : I → J → ℤ) (p : ℤ) (hp : 1 < p)
    (divisible : ∀ c : I → ℤ, Relation v c → ∀ i : I, p ∣ c i) :
    ∀ c : I → ℤ, Relation v c → ∀ i : I, c i = 0 := by
  classical
  have hp0 : p ≠ 0 := by omega
  have hpabs : 1 < p.natAbs := by
    have h : (p.natAbs : ℤ) = p := Int.natAbs_of_nonneg (by omega)
    omega
  have aux : ∀ n : ℕ, ∀ (c : I → ℤ) (i : I),
      (c i).natAbs = n → Relation v c → c i = 0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro c i hsize hc
      by_contra hci
      let d : I → ℤ := fun j => Classical.choose (divisible c hc j)
      have hd : ∀ j : I, c j = p*d j :=
        fun j => Classical.choose_spec (divisible c hc j)
      have rd : Relation v d := by
        intro j
        have hh := hc j
        simp_rw [hd] at hh
        have hmul : p * (∑ k, d k * v k j) = 0 := by
          rw [Finset.mul_sum]
          simpa only [mul_assoc] using hh
        exact (mul_eq_zero.mp hmul).resolve_left hp0
      have hdi : d i ≠ 0 := by
        intro hz
        exact hci (by rw [hd i, hz, mul_zero])
      have hdp : 0 < (d i).natAbs := Int.natAbs_pos.mpr hdi
      have heq : p.natAbs * (d i).natAbs = n := by
        rw [← Int.natAbs_mul, ← hd i, hsize]
      have hlt' := Nat.mul_lt_mul_of_pos_right hpabs hdp
      have hlt : (d i).natAbs < n := by simpa [heq] using hlt'
      have hz := ih (d i).natAbs hlt d i rfl rd
      exact hdi hz
  intro c hc i
  exact aux (c i).natAbs c i rfl hc

#print axioms relation_coeff_zero
end WST.Hodge.PrimitiveIntegerRelation

import Mathlib

/-! A generic polynomial-product avoidance argument for the OMA SmallSupport
hyperplanes. For the kit sextic section use A with the four surviving coordinates
and B with the two parameter coordinates. This is the no-common-zero algebra,
not the complete OMA ProjAlg/SmallSupport equivalence or chain realization. -/

namespace HodgeKitSegreAvoidance

open Polynomial

noncomputable section

def coordPolynomial {n : ℕ} (x : Fin n → ℂ) : Polynomial ℂ :=
  ∑ i : Fin n, C (x i) * X ^ (i : ℕ)

theorem coordPolynomial_coeff {n : ℕ} (x : Fin n → ℂ) (i : Fin n) :
    (coordPolynomial x).coeff (i : ℕ) = x i := by
  classical
  simp [coordPolynomial, finset_sum_coeff, coeff_C_mul, coeff_X_pow, Fin.val_inj]

theorem coordPolynomial_ne_zero {n : ℕ} (x : Fin n → ℂ) (hx : x ≠ 0) :
    coordPolynomial x ≠ 0 := by
  intro h
  apply hx
  funext i
  have hi := coordPolynomial_coeff x i
  rw [h, coeff_zero] at hi
  exact hi.symm

theorem some_product_coefficient_ne_zero {m n : ℕ}
    (x : Fin m → ℂ) (y : Fin n → ℂ) (hx : x ≠ 0) (hy : y ≠ 0) :
    ∃ k : ℕ, (coordPolynomial x * coordPolynomial y).coeff k ≠ 0 := by
  by_contra h
  push_neg at h
  apply (mul_ne_zero (coordPolynomial_ne_zero x hx) (coordPolynomial_ne_zero y hy))
  ext k
  simpa using h k

end HodgeKitSegreAvoidance

#print axioms HodgeKitSegreAvoidance.some_product_coefficient_ne_zero

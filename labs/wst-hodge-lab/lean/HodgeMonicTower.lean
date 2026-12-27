import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Tactic.Ring

/-! Candidate: one-step free-module and nonzerodivisor lemmas for the
triangular seed presentations. No claim of a formal Proj/dimension theorem. -/
namespace WST.Hodge.MonicTower
open Polynomial

variable {R : Type*} [CommRing R]

noncomputable def stepPolynomial (a : R) (n : ℕ) : Polynomial R :=
  X ^ n - C a

theorem step_monic (a : R) {n : ℕ} (hn : n ≠ 0) :
    (stepPolynomial a n).Monic := by
  unfold stepPolynomial
  exact monic_X_pow_sub_C a hn

noncomputable def stepBasis (a : R) {n : ℕ} (hn : n ≠ 0) :
    Module.Basis (Fin (stepPolynomial a n).natDegree) R
      (AdjoinRoot (stepPolynomial a n)) :=
  AdjoinRoot.powerBasisAux' (step_monic a hn)

-- This applies over each preceding quotient, not just a field.
theorem step_free (a : R) {n : ℕ} (hn : n ≠ 0) :
    Module.Free R (AdjoinRoot (stepPolynomial a n)) :=
  (step_monic a hn).free_adjoinRoot

theorem step_nonzero_divisor (a : R) {n : ℕ} (hn : n ≠ 0) :
    stepPolynomial a n ∈ nonZeroDivisors (Polynomial R) :=
  (step_monic a hn).mem_nonZeroDivisors

-- Exact arithmetic of the three relative monic degrees.
theorem seed_ranks : (1:ℕ)*1*1 = 1 ∧ 2*3*1 = 6 ∧ 3*2*2 = 12 := by decide

-- Unit normalization of the two cubic equations.
theorem cubic_normalization (i s d : R) (hi : i*i = -1) :
    (-i)*(s+i*d^3) = d^3-i*s := by
  calc
    _ = -(i*i)*d^3-i*s := by ring
    _ = _ := by rw [hi]; ring

#print axioms step_monic
#print axioms stepBasis
#print axioms step_free
#print axioms step_nonzero_divisor
#print axioms seed_ranks
#print axioms cubic_normalization
end WST.Hodge.MonicTower

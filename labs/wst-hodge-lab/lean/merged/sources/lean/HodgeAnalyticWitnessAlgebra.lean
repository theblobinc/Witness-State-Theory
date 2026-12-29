import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring

/-! Finite reindexing and the algebraic endpoint of the all-order Hurwitz
split. Absolute convergence, the limiting series, and the special-function
identification remain separate analytic obligations. -/
namespace WST.Hodge.AnalyticWitnessAlgebra
open scoped BigOperators

theorem even_odd_partial {R : Type*} [AddCommMonoid R] (f : Nat → R) (n : Nat) :
    (∑ k ∈ Finset.range (2*n), f k) =
      (∑ k ∈ Finset.range n, f (2*k)) + ∑ k ∈ Finset.range n, f (2*k+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show 2*(n+1)=2*n+1+1 by omega]
    rw [Finset.sum_range_succ, Finset.sum_range_succ, ih]
    rw [Finset.sum_range_succ, Finset.sum_range_succ]
    ac_rfl

theorem duplication_from_splits {R : Type*} [CommRing R] (a b c d q : R)
    (h1 : a+c=q*b) (h2 : b+d=q*c) : a-d=(q+1)*(b-c) := by
  calc
    a-d = (a+c)-(b+d)+(b-c) := by ring
    _ = (q+1)*(b-c) := by rw [h1,h2]; ring

-- No transcendence or algebraic cycle claim is implicit in this identity.
theorem order_weight (m : Nat) (a b c d : ℚ)
    (h1 : a+c=(2:ℚ)^(m+1)*b) (h2 : b+d=(2:ℚ)^(m+1)*c) :
    a-d=((2:ℚ)^(m+1)+1)*(b-c) :=
  duplication_from_splits a b c d _ h1 h2

#print axioms even_odd_partial
#print axioms duplication_from_splits
#print axioms order_weight
end WST.Hodge.AnalyticWitnessAlgebra

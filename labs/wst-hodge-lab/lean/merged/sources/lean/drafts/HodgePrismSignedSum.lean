import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Tactic.Abel

/-! Signed prism cancellation algebra, independent of singular representatives.
The hypotheses are the exact signed face identities and the conclusion is
the all-degree finite-sum cancellation. -/
namespace WST.Hodge.PrismSignedSum
open scoped BigOperators
open Finset
variable {G : Type*} [AddCommGroup G]

theorem row_split (f : ℕ → G) (n k : ℕ) (hk : k ≤ n) :
    ∑ i ∈ range (n+2), f i =
      (∑ i ∈ range k, f i) + f k + f (k+1) +
        ∑ j ∈ range (n-k), f (k+2+j) := by
  have h : k+2+(n-k) = n+2 := by omega
  rw [← h, sum_range_add, sum_range_succ, sum_range_succ]

theorem signed_face_cancellation (n : ℕ) (F S : ℕ → ℕ → G) (g f : G)
    (htop : F 0 0 = g) (hbottom : F n (n+1) = -f)
    (hdiag : ∀ k < n, F (k+1) (k+1) = -F k (k+1))
    (hleft : ∀ k ≤ n, ∀ i < k, F k i = -S i (k-1))
    (hright : ∀ k ≤ n, ∀ i < n+2, k+1 < i → F k i = -S (i-1) k) :
    (∑ k ∈ range (n+1), ∑ i ∈ range (n+2), F k i) +
      (∑ i ∈ range (n+1), ∑ k ∈ range n, S i k) = g-f := by
  have hrow : ∀ k < n+1,
      ∑ i ∈ range (n+2), F k i =
        (∑ i ∈ range k, -S i (k-1)) + F k k + F k (k+1) +
          ∑ j ∈ range (n-k), -S (k+1+j) k := by
    intro k hk
    have hk' : k ≤ n := by omega
    rw [row_split (F k) n k hk']
    have hL : (∑ i ∈ range k, F k i) = ∑ i ∈ range k, -S i (k-1) := by
      apply sum_congr rfl
      intro i hi
      exact hleft k hk' i (mem_range.mp hi)
    have hR : (∑ j ∈ range (n-k), F k (k+2+j)) =
        ∑ j ∈ range (n-k), -S (k+1+j) k := by
      apply sum_congr rfl
      intro j hj
      have hj' := mem_range.mp hj
      have he : k+2+j-1 = k+1+j := by omega
      rw [hright k hk' (k+2+j) (by omega) (by omega),he]
    rw [hL,hR]
  have hbig :
      (∑ k ∈ range (n+1), ∑ i ∈ range (n+2), F k i) =
        (∑ k ∈ range (n+1), ∑ i ∈ range k, -S i (k-1)) +
        (∑ k ∈ range (n+1), F k k) +
        (∑ k ∈ range (n+1), F k (k+1)) +
        (∑ k ∈ range (n+1), ∑ j ∈ range (n-k), -S (k+1+j) k) := by
    rw [← sum_add_distrib,← sum_add_distrib,← sum_add_distrib]
    apply sum_congr rfl
    intro k hk
    exact hrow k (mem_range.mp hk)
  have hL :
      (∑ k ∈ range (n+1), ∑ i ∈ range k, -S i (k-1)) =
      ∑ k ∈ range n, ∑ i ∈ range (k+1), -S i k := by
    rw [sum_range_succ']
    simp
  have hR :
      (∑ k ∈ range (n+1), ∑ j ∈ range (n-k), -S (k+1+j) k) =
      ∑ k ∈ range n, ∑ j ∈ range (n-k), -S (k+1+j) k := by
    rw [sum_range_succ]
    simp
  have hD1 : (∑ k ∈ range (n+1), F k k) =
      (∑ k ∈ range n, -F k (k+1)) + g := by
    rw [sum_range_succ', htop]
    congr 1
    apply sum_congr rfl
    intro k hk
    exact hdiag k (mem_range.mp hk)
  have hD2 : (∑ k ∈ range (n+1), F k (k+1)) =
      (∑ k ∈ range n, F k (k+1)) - f := by
    rw [sum_range_succ,hbottom,sub_eq_add_neg]
  have hSides :
      (∑ k ∈ range n, ∑ i ∈ range (k+1), -S i k) +
      (∑ k ∈ range n, ∑ j ∈ range (n-k), -S (k+1+j) k) =
        -(∑ i ∈ range (n+1), ∑ k ∈ range n, S i k) := by
    rw [← sum_add_distrib]
    calc
      _ = ∑ k ∈ range n, ∑ i ∈ range (n+1), -S i k := by
        apply sum_congr rfl
        intro k hk
        have hk' := mem_range.mp hk
        have h : k+1+(n-k) = n+1 := by omega
        symm
        rw [← h]
        conv_lhs => rw [sum_range_add]
      _ = -(∑ i ∈ range (n+1), ∑ k ∈ range n, S i k) := by
        simp only [sum_neg_distrib]
        congr 1
        exact sum_comm
  rw [hbig,hL,hR,hD1,hD2,sum_neg_distrib]
  calc
    _ = ((∑ k ∈ range n, ∑ i ∈ range (k+1), -S i k) +
          (∑ k ∈ range n, ∑ j ∈ range (n-k), -S (k+1+j) k)) +
          (∑ i ∈ range (n+1), ∑ k ∈ range n, S i k) + (g-f) := by abel
    _ = _ := by rw [hSides]; abel

#print axioms row_split
#print axioms signed_face_cancellation
end WST.Hodge.PrismSignedSum

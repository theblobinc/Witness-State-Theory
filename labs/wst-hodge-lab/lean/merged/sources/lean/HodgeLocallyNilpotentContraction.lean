import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Tactic.Abel

/-! Direct locally nilpotent subdivision contraction. Explicit nilpotence of
each element and adjacent homotopy/chain-map equations are hypotheses.
No projectivity, global uniform bound, geometric mesh or actual quotient
nilpotence is assumed proved here. -/
noncomputable section
namespace WST.Hodge.LocallyNilpotentContraction

section Single
variable {M N : Type*} [AddCommGroup M] [AddCommGroup N]

/-- Iterated additive endomorphism (successor composes one more copy on the left). -/
def iter (S : M →+ M) : ℕ → M →+ M
  | 0 => AddMonoidHom.id M
  | k+1 => S.comp (iter S k)

theorem killed_more (S : M →+ M) (x : M) {a b : ℕ}
    (ha : iter S a x = 0) (hab : a ≤ b) : iter S b x = 0 := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hab
  clear hab
  induction k with
  | zero => exact ha
  | succ k ih =>
    rw [Nat.add_succ]
    change S (iter S (a+k) x) = 0
    rw [ih, map_zero]

/-- Negative finite sum of the T∘S^j terms: additive recursion is the
finite-range sum without needing to choose a global cutoff. -/
def partialH (S : M →+ M) (T : M →+ N) : ℕ → M →+ N
  | 0 => 0
  | k+1 => partialH S T k - T.comp (iter S k)

theorem partial_stable (S : M →+ M) (T : M →+ N) (x : M) {a b : ℕ}
    (ha : iter S a x = 0) (hab : a ≤ b) :
    partialH S T b x = partialH S T a x := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hab
  clear hab
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [Nat.add_succ]
    change partialH S T (a+k) x - T (iter S (a+k) x) = _
    rw [killed_more S x ha (Nat.le_add_right a k), map_zero, sub_zero, ih]

def value (S : M →+ M) (T : M →+ N)
    (nil : ∀ x, ∃ k, iter S k x = 0) (x : M) : N :=
  partialH S T (Classical.choose (nil x)) x

/-- Independence of the chosen finite cutoff, even without minimality:
compare both killing cutoffs at their common maximum. -/
theorem value_eq_partial (S : M →+ M) (T : M →+ N)
    (nil : ∀ x, ∃ k, iter S k x = 0) (x : M) (k : ℕ)
    (hk : iter S k x = 0) : value S T nil x = partialH S T k x := by
  let a := Classical.choose (nil x)
  have ha : iter S a x = 0 := Classical.choose_spec (nil x)
  change partialH S T a x = partialH S T k x
  exact (partial_stable S T x ha (Nat.le_max_left a k)).symm.trans
    (partial_stable S T x hk (Nat.le_max_right a k))

/-- A single additive homomorphism: linearity follows by a common killing
cutoff for two elements and their sum, not from a uniform nilpotence index. -/
def localH (S : M →+ M) (T : M →+ N)
    (nil : ∀ x, ∃ k, iter S k x = 0) : M →+ N where
  toFun := value S T nil
  map_zero' := by
    rw [value_eq_partial S T nil 0 0 (by rfl)]
    rfl
  map_add' x y := by
    let k := max (Classical.choose (nil x)) (Classical.choose (nil y))
    have hx : iter S k x = 0 := killed_more S x (Classical.choose_spec (nil x))
      (Nat.le_max_left _ _)
    have hy : iter S k y = 0 := killed_more S y (Classical.choose_spec (nil y))
      (Nat.le_max_right _ _)
    have hxy : iter S k (x+y) = 0 := by rw [map_add,hx,hy,add_zero]
    rw [value_eq_partial S T nil (x+y) k hxy,
      value_eq_partial S T nil x k hx, value_eq_partial S T nil y k hy, map_add]

theorem localH_eq_partial (S : M →+ M) (T : M →+ N)
    (nil : ∀ x, ∃ k, iter S k x = 0) (x : M) (k : ℕ)
    (hk : iter S k x = 0) : localH S T nil x = partialH S T k x :=
  value_eq_partial S T nil x k hk

end Single

section Degrees

variable (C : ℕ → Type*) [∀ n, AddCommGroup (C n)]
  (d : ∀ n, C (n+1) →+ C n) (S : ∀ n, C n →+ C n)
  (T : ∀ n, C n →+ C (n+1))
  (hS : ∀ n x, d n (S (n+1) x) = S n (d n x))
  (h0 : ∀ x, d 0 (T 0 x) = S 0 x - x)
  (hT : ∀ n x, d (n+1) (T (n+1) x) + T n (d n x) = S (n+1) x - x)
  (nil : ∀ n (x : C n), ∃ k, iter (S n) k x = 0)

include hS in
theorem iter_d_comm (n k : ℕ) (x : C (n+1)) :
    d n (iter (S (n+1)) k x) = iter (S n) k (d n x) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change d n (S (n+1) (iter (S (n+1)) k x)) = S n (iter (S n) k (d n x))
    rw [hS, ih]

include h0 in
theorem partial_bottom (k : ℕ) (x : C 0) :
    d 0 (partialH (S 0) (T 0) k x) = x - iter (S 0) k x := by
  induction k with
  | zero => change d 0 0 = x-x; rw [map_zero,sub_self]
  | succ k ih =>
    change d 0 (partialH (S 0) (T 0) k x - T 0 (iter (S 0) k x)) =
      x - S 0 (iter (S 0) k x)
    rw [map_sub, ih, h0]
    abel

include hS hT in
theorem partial_positive (n k : ℕ) (x : C (n+1)) :
    d (n+1) (partialH (S (n+1)) (T (n+1)) k x) +
      partialH (S n) (T n) k (d n x) = x - iter (S (n+1)) k x := by
  induction k with
  | zero =>
    change d (n+1) 0 + 0 = x-x
    rw [map_zero,add_zero,sub_self]
  | succ k ih =>
    change d (n+1) (partialH (S (n+1)) (T (n+1)) k x -
      T (n+1) (iter (S (n+1)) k x)) +
      (partialH (S n) (T n) k (d n x) - T n (iter (S n) k (d n x))) =
      x - S (n+1) (iter (S (n+1)) k x)
    rw [map_sub, ← iter_d_comm C d S hS n k x]
    calc
      _ = (d (n+1) (partialH (S (n+1)) (T (n+1)) k x) +
        partialH (S n) (T n) k (d n x)) -
        (d (n+1) (T (n+1) (iter (S (n+1)) k x)) +
          T n (d n (iter (S (n+1)) k x))) := by abel
      _ = _ := by rw [ih,hT]; abel

def contraction (n : ℕ) : C n →+ C (n+1) := localH (S n) (T n) (nil n)

include h0 in
theorem contraction_bottom (x : C 0) : d 0 (contraction C S T nil 0 x) = x := by
  obtain ⟨k,hk⟩ := nil 0 x
  change d 0 (localH (S 0) (T 0) (nil 0) x) = x
  rw [localH_eq_partial _ _ _ _ k hk, partial_bottom C d S T h0, hk, sub_zero]

include hS hT in
theorem contraction_positive (n : ℕ) (x : C (n+1)) :
    d (n+1) (contraction C S T nil (n+1) x) +
      contraction C S T nil n (d n x) = x := by
  obtain ⟨k,hk⟩ := nil (n+1) x
  have hdk : iter (S n) k (d n x) = 0 := by
    rw [← iter_d_comm C d S hS n k x, hk, map_zero]
  change d (n+1) (localH (S (n+1)) (T (n+1)) (nil (n+1)) x) +
    localH (S n) (T n) (nil n) (d n x) = x
  rw [localH_eq_partial _ _ _ _ k hk, localH_eq_partial _ _ _ _ k hdk,
    partial_positive C d S T hS hT, hk, sub_zero]

end Degrees

#print axioms killed_more
#print axioms partial_stable
#print axioms value_eq_partial
#print axioms localH
#print axioms localH_eq_partial
#print axioms iter_d_comm
#print axioms partial_bottom
#print axioms partial_positive
#print axioms contraction
#print axioms contraction_bottom
#print axioms contraction_positive
end WST.Hodge.LocallyNilpotentContraction

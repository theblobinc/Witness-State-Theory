import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-! Conditional integral closure without quotient or determinant machinery.
The hypotheses are precisely integral lifting modulo 2 and 3 and a
bad-prime annihilator. An embedding into integer period coordinates
also gives cancellation of a nonzero integer multiplier. No geometry
is asserted by the abstract subgroup or embedding. -/
namespace WST.Hodge.IntegralSpanningBridge

variable {A : Type*} [AddCommGroup A]

theorem lift_prime_power (L : AddSubgroup A) (p n : ℕ)
    (h : ∀ x : A, ∃ y : A, x - p • y ∈ L) :
    ∀ x : A, ∃ y : A, x - p^n • y ∈ L := by
  induction n with
  | zero =>
    intro x
    exact ⟨x, by simp⟩
  | succ n ih =>
    intro x
    obtain ⟨y,hy⟩ := h x
    obtain ⟨z,hz⟩ := ih y
    refine ⟨z, ?_⟩
    have hmem := L.nsmul_mem hz p
    rw [nsmul_sub, ← mul_nsmul, Nat.mul_comm p (p^n)] at hmem
    have hsum := L.add_mem hy hmem
    rw [pow_succ]
    convert hsum using 1 <;> abel

theorem integral_spanning (L : AddSubgroup A) (a b : ℕ)
    (kill : ∀ x : A, (2^a*3^b : ℕ) • x ∈ L)
    (lift2 : ∀ x : A, ∃ y : A, x - (2 : ℕ) • y ∈ L)
    (lift3 : ∀ x : A, ∃ y : A, x - (3 : ℕ) • y ∈ L) :
    L = ⊤ := by
  apply top_unique
  intro x _
  obtain ⟨y,hy⟩ := lift_prime_power L 2 a lift2 x
  obtain ⟨z,hz⟩ := lift_prime_power L 3 b lift3 y
  have hm := L.nsmul_mem hz (2^a)
  rw [nsmul_sub, ← mul_nsmul] at hm
  have hs := L.add_mem (L.add_mem hy hm) (kill z)
  convert hs using 1 <;> abel

theorem cancel_three_by_integral_coordinates {ι : Type*}
    (f : A →+ (ι → ℤ)) (hf : Function.Injective f) (x y : A)
    (h : (3 : ℕ) • x = (3 : ℕ) • y) : x = y := by
  apply hf
  funext i
  have hi := congrFun (congrArg f h) i
  simp only [map_nsmul, Pi.nsmul_apply, nsmul_eq_mul, Nat.cast_ofNat] at hi
  omega

#print axioms lift_prime_power
#print axioms integral_spanning
#print axioms cancel_three_by_integral_coordinates
end WST.Hodge.IntegralSpanningBridge

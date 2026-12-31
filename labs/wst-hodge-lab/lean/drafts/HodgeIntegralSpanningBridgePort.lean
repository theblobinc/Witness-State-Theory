/- Ported 2026-12-31 (work_id hodge-integralspanningbridge-port-20261231).
Statement-preserving port of the peer draft `HodgeIntegralSpanningBridge.lean`
(sha256 31db5e5b90923608dc044f2918efccb66e970e2988949a33bf53f87abdac5dad),
which fails under the pinned Mathlib (56a00585) as drift. The peer file is
unchanged; this copy differs only in proof scripts:
1. `lift_prime_power` zero case: the drifted `by simp` is replaced by
   `rw [pow_zero, one_nsmul, sub_self]; exact L.zero_mem`.
2. `lift_prime_power` succ case: the stale rewrite step
   `Nat.mul_comm p (p ^ n)` is dropped — current `mul_nsmul` already
   produces the `p ^ n * p` scalar order that `pow_succ` yields on the goal.
3. `integral_spanning`: `Nat.mul_comm (3 ^ b) (2 ^ a)` is added to the
   `hm` rewrite so the collapsed scalar matches the annihilator
   hypothesis's `2 ^ a * 3 ^ b` order (`abel` does not normalize nsmul
   coefficients).
4. `cancel_three_by_integral_coordinates`: `Pi.nsmul_apply`, which no
   longer exists, is replaced by `Pi.smul_apply`.
Verified on prod3 (podman wst-lean:v4.35.0, direct lean): rc 0;
`lift_prime_power` [propext], `integral_spanning`
[propext, Classical.choice, Quot.sound],
`cancel_three_by_integral_coordinates` [propext, Quot.sound];
sorryAx absent. -/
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
    refine ⟨x, ?_⟩
    rw [pow_zero, one_nsmul, sub_self]
    exact L.zero_mem
  | succ n ih =>
    intro x
    obtain ⟨y,hy⟩ := h x
    obtain ⟨z,hz⟩ := ih y
    refine ⟨z, ?_⟩
    have hmem := L.nsmul_mem hz p
    rw [nsmul_sub, ← mul_nsmul] at hmem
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
  rw [nsmul_sub, ← mul_nsmul, Nat.mul_comm (3 ^ b) (2 ^ a)] at hm
  have hs := L.add_mem (L.add_mem hy hm) (kill z)
  convert hs using 1 <;> abel

theorem cancel_three_by_integral_coordinates {ι : Type*}
    (f : A →+ (ι → ℤ)) (hf : Function.Injective f) (x y : A)
    (h : (3 : ℕ) • x = (3 : ℕ) • y) : x = y := by
  apply hf
  funext i
  have hi := congrFun (congrArg f h) i
  simp only [map_nsmul, Pi.smul_apply, nsmul_eq_mul, Nat.cast_ofNat] at hi
  omega

#print axioms lift_prime_power
#print axioms integral_spanning
#print axioms cancel_three_by_integral_coordinates
end WST.Hodge.IntegralSpanningBridge

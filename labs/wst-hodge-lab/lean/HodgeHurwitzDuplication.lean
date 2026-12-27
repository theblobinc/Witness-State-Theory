import HodgeAnalyticWitnessAlgebra
import Mathlib.Analysis.PSeries
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Tactic.NormNum

/-! Convergent real Hurwitz series at positive sextic fractions.
No numerical interval, transcendence or geometric cycle assumption. -/
namespace WST.Hodge.HurwitzDuplication
open WST.Hodge.AnalyticWitnessAlgebra

noncomputable def term (s : Nat) (a : ℝ) (k : Nat) : ℝ := 1 / (a + (k : ℝ))^s
noncomputable def H (s : Nat) (a : ℝ) : ℝ := ∑' k : Nat, term s a k

theorem term_even (s : Nat) (a : ℝ) (k : Nat) :
    term s (2*a) (2*k) = ((2:ℝ)^s)⁻¹ * term s a k := by
  unfold term
  push_cast
  rw [show 2*a+2*(k:ℝ)=2*(a+(k:ℝ)) by ring, mul_pow]
  simp [one_div, mul_inv_rev, mul_comm]

theorem term_odd (s : Nat) (a : ℝ) (k : Nat) :
    term s (2*a) (2*k+1) = ((2:ℝ)^s)⁻¹ * term s (a+1/2) k := by
  unfold term
  push_cast
  rw [show 2*a+(2*(k:ℝ)+1)=2*(a+1/2+(k:ℝ)) by ring, mul_pow]
  simp [one_div, mul_inv_rev, mul_comm]

theorem hurwitz_split (s : Nat) (a : ℝ)
    (he : Summable (term s a)) (ho : Summable (term s (a+1/2))) :
    H s a + H s (a+1/2) = (2:ℝ)^s * H s (2*a) := by
  have he' : HasSum (fun k : Nat => term s (2*a) (2*k))
      (((2:ℝ)^s)⁻¹ * H s a) := by
    simpa only [term_even, H] using he.hasSum.mul_left (((2:ℝ)^s)⁻¹)
  have ho' : HasSum (fun k : Nat => term s (2*a) (2*k+1))
      (((2:ℝ)^s)⁻¹ * H s (a+1/2)) := by
    simpa only [term_odd, H] using ho.hasSum.mul_left (((2:ℝ)^s)⁻¹)
  have h : H s (2*a) = ((2:ℝ)^s)⁻¹ * H s a +
      ((2:ℝ)^s)⁻¹ * H s (a+1/2) := (he'.even_add_odd ho').tsum_eq
  rw [h]
  simp [mul_add, ← mul_assoc, pow_ne_zero s (by norm_num : (2:ℝ) ≠ 0)]

-- Positive sextic fractions are scaled subsequences of the convergent p-series.
theorem sextic_summable (s r : Nat) (hs : 1 < s) :
    Summable (term s ((r:ℝ)/6)) := by
  have hb : Summable (fun k : Nat => ((k:ℝ)^s)⁻¹) :=
    Real.summable_nat_pow_inv.mpr hs
  have hi : Function.Injective (fun k : Nat => 6*k+r) := by
    intro x y h
    change 6*x+r = 6*y+r at h
    omega
  have hsub := (hb.comp_injective hi).mul_left ((6:ℝ)^s)
  convert hsub using 1
  funext k
  unfold term
  push_cast
  rw [show (r:ℝ)/6+k = (6*(k:ℝ)+(r:ℝ))/6 by ring, div_pow]
  simp [one_div, div_eq_mul_inv, mul_inv_rev, mul_comm]

theorem sextic_duplication (s : Nat) (hs : 1 < s) :
    H s (1/6) - H s (5/6) =
      ((2:ℝ)^s+1) * (H s (1/3) - H s (2/3)) := by
  have ha : Summable (term s (1/6)) := by
    simpa using sextic_summable s 1 hs
  have hb : Summable (term s (1/3)) := by
    convert sextic_summable s 2 hs using 1 <;> norm_num
  have hc : Summable (term s (2/3)) := by
    convert sextic_summable s 4 hs using 1 <;> norm_num
  have hd : Summable (term s (5/6)) := by
    simpa using sextic_summable s 5 hs
  have h1 := hurwitz_split s (1/6) ha (by convert hc using 1 <;> norm_num)
  have h2 := hurwitz_split s (1/3) hb (by convert hd using 1 <;> norm_num)
  rw [show (1:ℝ)/6+1/2=2/3 by norm_num, show 2*((1:ℝ)/6)=1/3 by norm_num] at h1
  rw [show (1:ℝ)/3+1/2=5/6 by norm_num, show 2*((1:ℝ)/3)=2/3 by norm_num] at h2
  exact duplication_from_splits _ _ _ _ _ h1 h2

#print axioms term_even
#print axioms term_odd
#print axioms hurwitz_split
#print axioms sextic_summable
#print axioms sextic_duplication
end WST.Hodge.HurwitzDuplication

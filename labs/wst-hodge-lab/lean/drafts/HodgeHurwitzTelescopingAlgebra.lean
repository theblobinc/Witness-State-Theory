import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! Algebraic positivity for the integer-order discrete Hurwitz enclosure.
The binomial coefficient identification and infinite limit are separate. -/
namespace WST.Hodge.HurwitzTelescopingAlgebra

def T (m k : ℝ) : ℝ :=
  (m-8)*(m+3)*k^2 + (19*m^2+25*m+24)*k + 60*m*(m+1)

theorem low_order_rewrite (m k : ℝ) :
    T m k = (8-m)*(m+3)*k*(m+1-k) + m*(m^2+15*m-4)*k + 60*m*(m+1) := by
  unfold T
  ring

theorem T_nonneg (m k : ℝ) (hm : 1 ≤ m) (hk : 0 ≤ k)
    (hkm : k ≤ m+1) : 0 ≤ T m k := by
  have hm0 : 0 ≤ m := by linarith
  have hmp : 0 ≤ m+3 := by linarith
  have hm1 : 0 ≤ m+1 := by linarith
  by_cases h : 8 ≤ m
  · unfold T
    have h1 : 0 ≤ m-8 := sub_nonneg.mpr h
    positivity
  · rw [low_order_rewrite]
    have h1 : 0 ≤ 8-m := by linarith
    have h2 : 0 ≤ m+1-k := sub_nonneg.mpr hkm
    have h3 : 0 ≤ m^2+15*m-4 := by nlinarith [sq_nonneg m]
    positivity

theorem upper_factor (m j : ℝ) :
    12*j*(j-1)-6*m*j*(m+4-j)+m*(m+1)*(m+3-j)*(m+4-j) =
      (j-m)*(j-m-1)*(m+3)*(m+4) := by ring

theorem lower_factor (m j : ℝ) :
    -720*j*(j-1)*(j-2)*(j-3)
    +360*m*j*(j-1)*(j-2)*(m+8-j)
    -60*m*(m+1)*j*(j-1)*(m+7-j)*(m+8-j)
    +m*(m+1)*(m+2)*(m+3)*(m+5-j)*(m+6-j)*(m+7-j)*(m+8-j)
    = (m+5)*(m+6)*(j-m-3)*(j-m-2)*T m (m+1-j) := by
  unfold T
  ring

#print axioms low_order_rewrite
#print axioms T_nonneg
#print axioms upper_factor
#print axioms lower_factor
end WST.Hodge.HurwitzTelescopingAlgebra

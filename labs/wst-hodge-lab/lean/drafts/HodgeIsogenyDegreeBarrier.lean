import Mathlib

/-! Arithmetic core only. NS intersection, effective pushforward and
Bézout are geometric inputs proved classically in the companion note. -/
namespace WST.HodgeIsogenyDegreeBarrier

theorem detector_degree_lower_bound
    (a b ell d : ℚ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hdeg : 6 * (a + b) ≤ d) (hiso : ell ≤ a*b) :
    144 * ell ≤ d^2 := by
  have hs : 0 ≤ 6 * (a + b) := by linarith
  have hd : 0 ≤ d := le_trans hs hdeg
  have hm := mul_nonneg (show 0 ≤ d - 6*(a+b) by linarith)
    (show 0 ≤ d + 6*(a+b) by linarith)
  nlinarith [sq_nonneg (a-b)]

theorem equation_bound_exclusion
    (a b ell d B : ℚ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hB : 0 ≤ B) (hdeg : 6*(a+b) ≤ d) (hiso : ell ≤ a*b)
    (hcap : d ≤ 216*B^2) (hlarge : 324*B^4 < ell) : False := by
  have hlow := detector_degree_lower_bound a b ell d ha hb hdeg hiso
  have hd : 0 ≤ d := by linarith
  have hm := mul_nonneg (show 0 ≤ 216*B^2-d by linarith)
    (show 0 ≤ 216*B^2+d by positivity)
  nlinarith

theorem residual_square_positive (ell : ℚ) (h : 0 < ell) :
    (-2*ell)*(-2) > 0 := by linarith

#print axioms detector_degree_lower_bound
#print axioms equation_bound_exclusion
#print axioms residual_square_positive

end WST.HodgeIsogenyDegreeBarrier

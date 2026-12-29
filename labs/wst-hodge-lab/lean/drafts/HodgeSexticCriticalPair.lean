import Mathlib

/-! Algebraic part only of the mod-seven mixed-sextic certificate. -/
namespace HodgeSexticCriticalPair

theorem pair_zero {K : Type*} [Field K] (a b : K)
    (h5 : (5 : K) ≠ 0) (h6 : (6 : K) ≠ 0)
    (hU : 5 * a^4 * b = 0) (hV : a^5 + 6 * b^5 = 0) :
    a = 0 ∧ b = 0 := by
  by_cases ha : a = 0
  · refine ⟨ha, ?_⟩
    by_contra hb
    exact (mul_ne_zero h6 (pow_ne_zero 5 hb)) (by simpa [ha] using hV)
  · have hb : b = 0 :=
      (mul_eq_zero.mp hU).resolve_left (mul_ne_zero h5 (pow_ne_zero 4 ha))
    exact False.elim ((pow_ne_zero 5 ha) (by simpa [hb] using hV))

theorem sextic_critical_zero {K : Type*} [Field K] (a b c d e f : K)
    (h5 : (5 : K) ≠ 0) (h6 : (6 : K) ≠ 0) (h7 : (7 : K) = 0)
    (h0 : 5*a^4*d + 4*7*a^3*e*f = 0)
    (h1 : 5*b^4*e = 0) (h2 : 5*c^4*f = 0)
    (h3 : a^5+6*d^5 = 0)
    (h4 : b^5+6*e^5+7*a^4*f = 0)
    (h5' : c^5+6*f^5+7*a^4*e = 0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 := by
  have u : 5*a^4*d = 0 := by simpa [h7] using h0
  have v : b^5+6*e^5 = 0 := by simpa [h7] using h4
  have w : c^5+6*f^5 = 0 := by simpa [h7] using h5'
  have p := pair_zero a d h5 h6 u h3
  have q := pair_zero b e h5 h6 h1 v
  have r := pair_zero c f h5 h6 h2 w
  exact ⟨p.1,q.1,r.1,p.2,q.2,r.2⟩

theorem primitive_square_arithmetic : (6^2 - 3*6 + 3 : ℚ) - 1/6 = 125/6 := by
  norm_num

end HodgeSexticCriticalPair

import Mathlib.Tactic.Ring

/-! Algebraic consequences of the classical blow-up intersection formula.
The hypotheses explicitly carry the projective bundle, excess
intersection and blow-up cohomology identifications. This is not their
formalization. -/
namespace WST.Hodge.BlowupPairing

theorem full_pairing (s d e A T : ℚ)
    (hchart : A = -5*s) (hblowup : A = T-d*e) :
    T = -5*s+d*e := by
  calc
    T = (T-d*e)+d*e := by ring
    _ = A+d*e := by rw [hblowup]
    _ = _ := by rw [hchart]

theorem primitive_pairing (s d e T : ℚ)
    (h : T = -5*s+d*e) :
    T-d*e/6 = -5*(s-d*e/6) := by
  rw [h]
  ring

theorem divisor_square : (-5 : ℤ)*(-234)=1170 := by decide

theorem degree_six_curve_square : (-5 : ℤ)*(-6)+6*6=66 := by decide

theorem sextic_rr (d q : ℤ) :
    2*11+q-2*d = 22+q-2*d := by ring

theorem reduced_curve_rr : (2 : ℤ)*2 = 2*11 + (-6) - 2*6 := by decide

theorem linear_twist_rr (k : ℤ) :
    2*11+(-234+6*k^2)-2*(6*k) = 6*k^2-12*k-212 := by ring

#print axioms full_pairing
#print axioms primitive_pairing
#print axioms divisor_square
#print axioms degree_six_curve_square
#print axioms sextic_rr
#print axioms reduced_curve_rr
#print axioms linear_twist_rr
end WST.Hodge.BlowupPairing

theorem last_step_ge_two565 (Pp Dp : Int) (hP : 0 < Pp) (hsub : Dp <= Pp) :
    2 * Dp < 3 * Pp := by omega
theorem drop_two_dvd565 (R S P D : Int) (h : R * (D - P) - S = 2 * D) :
    (R - 2) * (D - P) = S + 2 * P := by
  have h2 : R * (D - P) = S + 2 * D := by omega
  calc (R - 2) * (D - P) = R * (D - P) - 2 * (D - P) := Int.sub_mul R 2 (D - P)
    _ = (S + 2 * D) - (2 * D - 2 * P) := by rw [h2, Int.mul_sub]
    _ = S + 2 * P := by omega
theorem drop_two_pos565 (R S P D : Int) (hP : 0 < P) (hS : 0 <= S)
    (h : R * (D - P) - S = 2 * D) : 0 < (R - 2) * (D - P) := by
  have h1 : (R - 2) * (D - P) = S + 2 * P := drop_two_dvd565 R S P D h
  omega

#print axioms last_step_ge_two565
#print axioms drop_two_dvd565
#print axioms drop_two_pos565

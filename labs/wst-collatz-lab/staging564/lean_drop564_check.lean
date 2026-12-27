theorem drop_two_rearr564 (Rd S P D A : Int) (hLB : Rd * (D - P) - S = 2 * 2 ^ A) :
    Rd * (D - P) = S + 2 * 2 ^ A := by omega
theorem drop_two_pos564 (Rd S P D A : Int) (hA : (0 : Int) < 2 ^ A)
    (hLB : Rd * (D - P) - S = 2 * 2 ^ A) : 0 < Rd * (D - P) - S := by
  rw [hLB]; omega

#print axioms drop_two_rearr564
#print axioms drop_two_pos564

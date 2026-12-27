theorem drop_two_rearr564 (Rd S P D M : Int) (hLB : Rd * (D - P) - S = 2 * M) :
    Rd * (D - P) = S + 2 * M := by omega
theorem drop_two_pos564 (Rd S P D M : Int) (hM : 0 < M)
    (hLB : Rd * (D - P) - S = 2 * M) : 0 < Rd * (D - P) - S := by
  rw [hLB]; omega

#print axioms drop_two_rearr564
#print axioms drop_two_pos564

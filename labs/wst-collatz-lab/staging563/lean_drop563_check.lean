theorem drop_two_lb563 (Rd S P D M : Int) (hM : 0 < M)
    (hLB : Rd * (D - P) - S = 2 * M) : 0 < Rd * (D - P) - S := by
  rw [hLB]; omega
theorem drop_pos_lb563 (Rd S P D M drop : Int) (hM : 0 < M) (hdrop : 2 <= drop)
    (hLB : Rd * (D - P) - S = drop * M) : 2 * M <= Rd * (D - P) - S := by
  rw [hLB]
  have h : (2 : Int) * M <= drop * M := by
    have := Int.mul_le_mul_of_nonneg_right hdrop (Int.le_of_lt hM)
    simpa using this
  exact h

#print axioms drop_two_lb563
#print axioms drop_pos_lb563

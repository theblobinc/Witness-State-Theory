theorem margin_mono561 (Rd S P D M t : Int) (hD : P < D) (hM : 0 < M) (ht : 0 <= t)
    (hpos : 0 < Rd * (D - P) - S) :
    0 < (Rd + t * M) * (D - P) - S := by
  have h1 : 0 <= t * M * (D - P) := by
    apply mul_nonneg
    · exact mul_nonneg ht hM.le
    · linarith
  have h2 : (Rd + t * M) * (D - P) - S = (Rd * (D - P) - S) + t * M * (D - P) := by ring
  rw [h2]; linarith

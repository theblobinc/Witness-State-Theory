theorem margin_mono562v3 (Rd S P D M t : Int) (hD : P < D) (hM : 0 < M) (ht : 0 <= t)
    (hpos : 0 < Rd * (D - P) - S) :
    0 < (Rd + t * M) * (D - P) - S := by
  have hDP : 0 <= D - P := by omega
  have hMle : 0 <= M := by omega
  have htm : 0 <= t * M := Int.mul_nonneg ht hMle
  have h1 : 0 <= t * M * (D - P) := Int.mul_nonneg htm hDP
  have h2 : (Rd + t * M) * (D - P) - S = (Rd * (D - P) - S) + t * M * (D - P) := by rw [add_mul]
  rw [h2]
  omega

#print axioms margin_mono562v3

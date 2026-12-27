theorem key567 (R S P D drop : Int) (h : R * (D - P) - S = drop * D) :
    S + 2 * P = (R - drop) * (D - P) + (2 - drop) * P := by
  have hS : S = R * (D - P) - drop * D := by omega
  have e1 : (R - drop) * (D - P) = R * (D - P) - drop * (D - P) := Int.sub_mul R drop (D - P)
  have e2 : drop * (D - P) = drop * D - drop * P := Int.mul_sub drop D P
  have e4 : (2 - drop) * P = 2 * P - drop * P := Int.sub_mul 2 drop P
  rw [hS, e1, e2, e4]; omega
theorem dvd_iff567 (R S P D drop : Int) (h : R * (D - P) - S = drop * D) :
    (D - P) ∣ (S + 2 * P) ↔ (D - P) ∣ ((2 - drop) * P) := by
  have hk := key567 R S P D drop h
  constructor
  · intro hd
    obtain ⟨c, hc⟩ := hd
    refine ⟨c - (R - drop), ?_⟩
    calc (2 - drop) * P = (S + 2 * P) - (R - drop) * (D - P) := by rw [hk]; omega
      _ = (D - P) * c - (R - drop) * (D - P) := by rw [hc]
      _ = (D - P) * (c - (R - drop)) := by rw [← Int.mul_comm (R - drop) (D - P), ← Int.mul_sub]
  · intro hd
    obtain ⟨c, hc⟩ := hd
    refine ⟨(R - drop) + c, ?_⟩
    calc S + 2 * P = (R - drop) * (D - P) + (2 - drop) * P := hk
      _ = (D - P) * (R - drop) + (D - P) * c := by rw [Int.mul_comm (R - drop) (D - P), hc]
      _ = (D - P) * ((R - drop) + c) := by rw [Int.mul_add]

#print axioms key567
#print axioms dvd_iff567

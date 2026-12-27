theorem key567 (R S P D drop : Int) (h : R * (D - P) - S = drop * D) :
    S + 2 * P = (R - drop) * (D - P) + (2 - drop) * P := by
  have hS : S = R * (D - P) - drop * D := by omega
  have e1 : (R - drop) * (D - P) = R * (D - P) - drop * (D - P) := Int.sub_mul R drop (D - P)
  have e2 : drop * (D - P) = drop * D - drop * P := Int.mul_sub drop D P
  rw [hS, e1, e2]; omega
theorem dvd_iff567 (R S P D drop : Int) (h : R * (D - P) - S = drop * D) :
    (D - P) ∣ (S + 2 * P) ↔ (D - P) ∣ ((2 - drop) * P) := by
  have hk := key567 R S P D drop h
  constructor
  · intro hd
    obtain ⟨c, hc⟩ := hd
    refine ⟨c - (R - drop), ?_⟩
    have e1 : (D - P) * (c - (R - drop)) = (D - P) * c - (D - P) * (R - drop) := Int.mul_sub _ _ _
    have e2 : (D - P) * (R - drop) = (R - drop) * (D - P) := Int.mul_comm _ _
    rw [e1, e2, hc, hk]; omega
  · intro hd
    obtain ⟨c, hc⟩ := hd
    refine ⟨(R - drop) + c, ?_⟩
    have e1 : (D - P) * ((R - drop) + c) = (D - P) * (R - drop) + (D - P) * c := Int.mul_add _ _ _
    have e2 : (D - P) * (R - drop) = (R - drop) * (D - P) := Int.mul_comm _ _
    have e3 : (D - P) * c = (2 - drop) * P := hc
    rw [hk, e1, e2, e3]; omega

#print axioms key567
#print axioms dvd_iff567

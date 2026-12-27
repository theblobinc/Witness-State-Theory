theorem bridge566 (R nd D P S drop q : Int) (hS : S + 2 * P = q * (D - P))
    (hnd : nd * D = P * R + S) (hdrop : drop = R - nd) :
    (R - 2 - q) * (D - P) = (drop - 2) * D := by
  have hRP : R * P = nd * D - S := by
    have hcomm : R * P = P * R := Int.mul_comm R P
    omega
  have h2 : drop * D = R * D - nd * D := by rw [hdrop, Int.sub_mul]
  have h1 : R * (D - P) = drop * D + S := by
    calc R * (D - P) = R * D - R * P := Int.mul_sub R D P
      _ = R * D - (nd * D - S) := by rw [hRP]
      _ = drop * D + S := by omega
  calc (R - 2 - q) * (D - P) = (R - 2) * (D - P) - q * (D - P) := by rw [Int.sub_mul]
    _ = (R * (D - P) - 2 * (D - P)) - q * (D - P) := by rw [Int.sub_mul]
    _ = (drop * D + S - (2 * D - 2 * P)) - (S + 2 * P) := by rw [h1, Int.mul_sub, hS]
    _ = (drop - 2) * D := by rw [Int.sub_mul]; omega
theorem dvd566 (R S P D : Int) (h : R * (D - P) - S = 2 * D) :
    (D - P) ∣ (S + 2 * P) := by
  have h2 : R * (D - P) = S + 2 * D := by omega
  refine ⟨R - 2, ?_⟩
  calc S + 2 * P = (R - 2) * (D - P) := by
        rw [Int.sub_mul, h2, Int.mul_sub]; omega
    _ = (D - P) * (R - 2) := Int.mul_comm _ _

#print axioms bridge566
#print axioms dvd566

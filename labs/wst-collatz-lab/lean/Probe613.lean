
def stepA609 (a n : Nat) : Nat := (3 * n + 1) / 2^a
theorem stepA_eq_of_exact609 : forall a n, 2^a ∣ 3 * n + 1 -> 3 * n + 1 = 2^a * stepA609 a n := by
  intro a n h
  unfold stepA609
  exact (Nat.mul_div_cancel' h).symm
theorem pow2_add611 : forall a b : Nat, (2:Nat)^(a + b) = 2^a * 2^b := by
  intro a b
  exact Nat.pow_add 2 a b
theorem stepA_twostep_closed611 : forall a b n, 2^a ∣ 3 * n + 1 -> 2^b ∣ 3 * stepA609 a n + 1 -> 9 * n + 3 + 2^a = 2^(a + b) * stepA609 b (stepA609 a n) := by
  intro a b n ha hb
  have h1 := stepA_eq_of_exact609 a n ha
  have h2 := stepA_eq_of_exact609 b (stepA609 a n) hb
  have e1 : 2^a * (3 * stepA609 a n) = 3 * (2^a * stepA609 a n) := by
    rw [← Nat.mul_assoc, Nat.mul_comm (2^a) 3, Nat.mul_assoc]
  calc 9 * n + 3 + 2^a = 3 * (3 * n + 1) + 2^a := by omega
    _ = 3 * (2^a * stepA609 a n) + 2^a := by rw [h1]
    _ = 2^a * (3 * stepA609 a n + 1) := by rw [Nat.mul_add, Nat.mul_one, e1]
    _ = 2^a * (2^b * stepA609 b (stepA609 a n)) := by rw [h2]
    _ = (2^a * 2^b) * stepA609 b (stepA609 a n) := by rw [Nat.mul_assoc]
    _ = 2^(a + b) * stepA609 b (stepA609 a n) := by rw [pow2_add611]
theorem stepA_threestep_closed612 : forall a b c n, 2^a ∣ 3 * n + 1 -> 2^b ∣ 3 * stepA609 a n + 1 -> 2^c ∣ 3 * stepA609 b (stepA609 a n) + 1 -> 27 * n + 9 + 3 * 2^a + 2^(a + b) = 2^(a + b + c) * stepA609 c (stepA609 b (stepA609 a n)) := by
  intro a b c n ha hb hc
  have hAB := stepA_twostep_closed611 a b n ha hb
  have h3 := stepA_eq_of_exact609 c (stepA609 b (stepA609 a n)) hc
  have e3 : 2^(a + b) * (3 * stepA609 b (stepA609 a n)) = 3 * (2^(a + b) * stepA609 b (stepA609 a n)) := by
    rw [← Nat.mul_assoc, Nat.mul_comm (2^(a + b)) 3, Nat.mul_assoc]
  have e1 : 2^(a + b + c) * stepA609 c (stepA609 b (stepA609 a n)) = 2^(a + b) * (3 * stepA609 b (stepA609 a n) + 1) := by
    calc 2^(a + b + c) * stepA609 c (stepA609 b (stepA609 a n)) = (2^(a + b) * 2^c) * stepA609 c (stepA609 b (stepA609 a n)) := by rw [pow2_add611]
      _ = 2^(a + b) * (2^c * stepA609 c (stepA609 b (stepA609 a n))) := by rw [Nat.mul_assoc]
      _ = 2^(a + b) * (3 * stepA609 b (stepA609 a n) + 1) := by rw [← h3]
  have e2 : 2^(a + b) * (3 * stepA609 b (stepA609 a n) + 1) = 27 * n + 9 + 3 * 2^a + 2^(a + b) := by
    calc 2^(a + b) * (3 * stepA609 b (stepA609 a n) + 1) = 2^(a + b) * (3 * stepA609 b (stepA609 a n)) + 2^(a + b) := by rw [Nat.mul_add, Nat.mul_one]
      _ = 3 * (2^(a + b) * stepA609 b (stepA609 a n)) + 2^(a + b) := by rw [e3]
      _ = 3 * (9 * n + 3 + 2^a) + 2^(a + b) := by rw [hAB]
      _ = 27 * n + 9 + 3 * 2^a + 2^(a + b) := by omega
  exact e2.symm.trans e1.symm
theorem stepA_fourstep_closed613 : forall a b c d n, 2^a ∣ 3 * n + 1 -> 2^b ∣ 3 * stepA609 a n + 1 -> 2^c ∣ 3 * stepA609 b (stepA609 a n) + 1 -> 2^d ∣ 3 * stepA609 c (stepA609 b (stepA609 a n)) + 1 -> 81 * n + 27 + 9 * 2^a + 3 * 2^(a + b) + 2^(a + b + c) = 2^(a + b + c + d) * stepA609 d (stepA609 c (stepA609 b (stepA609 a n))) := by
  intro a b c d n ha hb hc hd
  have hABC := stepA_threestep_closed612 a b c n ha hb hc
  have h4 := stepA_eq_of_exact609 d (stepA609 c (stepA609 b (stepA609 a n))) hd
  have e3 : 2^(a + b + c) * (3 * stepA609 c (stepA609 b (stepA609 a n))) = 3 * (2^(a + b + c) * stepA609 c (stepA609 b (stepA609 a n))) := by
    rw [← Nat.mul_assoc, Nat.mul_comm (2^(a + b + c)) 3, Nat.mul_assoc]
  have e1 : 2^(a + b + c + d) * stepA609 d (stepA609 c (stepA609 b (stepA609 a n))) = 2^(a + b + c) * (3 * stepA609 c (stepA609 b (stepA609 a n)) + 1) := by
    calc 2^(a + b + c + d) * stepA609 d (stepA609 c (stepA609 b (stepA609 a n))) = (2^(a + b + c) * 2^d) * stepA609 d (stepA609 c (stepA609 b (stepA609 a n))) := by rw [pow2_add611]
      _ = 2^(a + b + c) * (2^d * stepA609 d (stepA609 c (stepA609 b (stepA609 a n)))) := by rw [Nat.mul_assoc]
      _ = 2^(a + b + c) * (3 * stepA609 c (stepA609 b (stepA609 a n)) + 1) := by rw [← h4]
  have e2 : 2^(a + b + c) * (3 * stepA609 c (stepA609 b (stepA609 a n)) + 1) = 81 * n + 27 + 9 * 2^a + 3 * 2^(a + b) + 2^(a + b + c) := by
    calc 2^(a + b + c) * (3 * stepA609 c (stepA609 b (stepA609 a n)) + 1) = 2^(a + b + c) * (3 * stepA609 c (stepA609 b (stepA609 a n))) + 2^(a + b + c) := by rw [Nat.mul_add, Nat.mul_one]
      _ = 3 * (2^(a + b + c) * stepA609 c (stepA609 b (stepA609 a n))) + 2^(a + b + c) := by rw [e3]
      _ = 3 * (27 * n + 9 + 3 * 2^a + 2^(a + b)) + 2^(a + b + c) := by rw [hABC]
      _ = 81 * n + 27 + 9 * 2^a + 3 * 2^(a + b) + 2^(a + b + c) := by omega
  exact e2.symm.trans e1.symm

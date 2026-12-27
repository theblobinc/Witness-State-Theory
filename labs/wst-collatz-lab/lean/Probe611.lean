
def stepA609 (a n : Nat) : Nat := (3 * n + 1) / 2^a
theorem stepA_eq_of_exact609 : forall a n, 2^a ∣ 3 * n + 1 -> 3 * n + 1 = 2^a * stepA609 a n := by
  intro a n h
  unfold stepA609
  exact (Nat.mul_div_cancel' h).symm
theorem stepA_comp221_611 : forall v, stepA609 1 (stepA609 2 (stepA609 2 (32 * v + 1))) = 27 * v + 2 := by
  intro v
  unfold stepA609
  have e2 : (2:Nat)^2 = 4 := by decide
  have e1 : (2:Nat)^1 = 2 := by decide
  rw [e2, e1]
  omega
theorem stepA_comp121_611 : forall v, stepA609 1 (stepA609 2 (stepA609 1 (16 * v + 11))) = 27 * v + 20 := by
  intro v
  unfold stepA609
  have e2 : (2:Nat)^2 = 4 := by decide
  have e1 : (2:Nat)^1 = 2 := by decide
  rw [e2, e1]
  omega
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

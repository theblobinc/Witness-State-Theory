
def stepA609 (a n : Nat) : Nat := (3 * n + 1) / 2^a
theorem stepA_eq_of_exact609 : forall a n, 2^a ∣ 3 * n + 1 -> 3 * n + 1 = 2^a * stepA609 a n := by
  intro a n h
  unfold stepA609
  exact (Nat.mul_div_cancel' h).symm
theorem step2_shift609 : forall t, stepA609 2 (4 * t + 1) = 3 * t + 1 := by
  intro t
  unfold stepA609
  have e : (2:Nat)^2 = 4 := by decide
  rw [e]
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
theorem stepA_comp221_611 : forall v, stepA609 1 (stepA609 2 (stepA609 2 (32 * v + 1))) = 27 * v + 2 := by
  intro v
  unfold stepA609
  have e2 : (2:Nat)^2 = 4 := by decide
  have e1 : (2:Nat)^1 = 2 := by decide
  rw [e2, e1]
  omega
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
theorem stepA_comp221_via_closed612 : forall v, 27 * (32 * v + 1) + 9 + 3 * (2:Nat)^2 + 2^(2 + 2) = 2^(2 + 2 + 1) * (27 * v + 2) := by
  intro v
  have s1 : stepA609 2 (32 * v + 1) = 24 * v + 1 := by
    have e : 32 * v + 1 = 4 * (8 * v) + 1 := by omega
    rw [e, step2_shift609]
    omega
  have s2 : stepA609 2 (stepA609 2 (32 * v + 1)) = 18 * v + 1 := by
    have e : 24 * v + 1 = 4 * (6 * v) + 1 := by omega
    rw [s1, e, step2_shift609]
    omega
  have h1 : (2:Nat)^2 ∣ 3 * (32 * v + 1) + 1 := by
    refine ⟨24 * v + 1, ?_⟩
    have e : (2:Nat)^2 = 4 := by decide
    rw [e]
    omega
  have h2 : (2:Nat)^2 ∣ 3 * stepA609 2 (32 * v + 1) + 1 := by
    refine ⟨18 * v + 1, ?_⟩
    have e : (2:Nat)^2 = 4 := by decide
    rw [s1, e]
    omega
  have h3 : (2:Nat)^1 ∣ 3 * stepA609 2 (stepA609 2 (32 * v + 1)) + 1 := by
    refine ⟨27 * v + 2, ?_⟩
    have e : (2:Nat)^1 = 2 := by decide
    rw [s2, e]
    omega
  have h := stepA_threestep_closed612 2 2 1 (32 * v + 1) h1 h2 h3
  rw [stepA_comp221_611] at h
  exact h

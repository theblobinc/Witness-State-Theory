
def stepA609 (a n : Nat) : Nat := (3 * n + 1) / 2^a
theorem stepA_eq_of_exact609 : forall a n, 2^a ∣ 3 * n + 1 -> 3 * n + 1 = 2^a * stepA609 a n := by
  intro a n h
  unfold stepA609
  exact (Nat.mul_div_cancel' h).symm
theorem stepA_comp21_610 : forall u, stepA609 1 (stepA609 2 (8 * u + 1)) = 9 * u + 2 := by
  intro u
  unfold stepA609
  have e2 : (2:Nat)^2 = 4 := by decide
  have e1 : (2:Nat)^1 = 2 := by decide
  rw [e2, e1]
  omega
theorem stepA_comp12_610 : forall u, stepA609 2 (stepA609 1 (8 * u + 3)) = 9 * u + 4 := by
  intro u
  unfold stepA609
  have e2 : (2:Nat)^2 = 4 := by decide
  have e1 : (2:Nat)^1 = 2 := by decide
  rw [e2, e1]
  omega
theorem stepA_comp_eq610 : forall a b n, 2^a ∣ 3 * n + 1 -> 2^b ∣ 3 * stepA609 a n + 1 -> 3 * stepA609 a n + 1 = 2^b * stepA609 b (stepA609 a n) := by
  intro a b n ha hb
  exact stepA_eq_of_exact609 b (stepA609 a n) hb

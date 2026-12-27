
def stepA609 (a n : Nat) : Nat := (3 * n + 1) / 2^a
theorem step2_shift609 : forall t, stepA609 2 (4 * t + 1) = 3 * t + 1 := by
  intro t
  unfold stepA609
  have e : (2:Nat)^2 = 4 := by decide
  rw [e]
  omega
theorem exactA_two_iff609 : forall n, (4 : Nat) ∣ 3 * n + 1 <-> n % 4 = 1 := by
  intro n
  constructor
  · intro h
    obtain ⟨c, hc⟩ := h
    omega
  · intro h
    have h4 : n % 4 = 1 := h
    have : (3 * n + 1) % 4 = 0 := by omega
    exact Nat.dvd_of_mod_eq_zero this
theorem exactA_one_iff609 : forall n, (2 : Nat) ∣ 3 * n + 1 <-> n % 2 = 1 := by
  intro n
  constructor
  · intro h
    obtain ⟨c, hc⟩ := h
    omega
  · intro h
    have : (3 * n + 1) % 2 = 0 := by omega
    exact Nat.dvd_of_mod_eq_zero this
theorem stepA_eq_of_exact609 : forall a n, 2^a ∣ 3 * n + 1 -> 3 * n + 1 = 2^a * stepA609 a n := by
  intro a n h
  unfold stepA609
  exact (Nat.mul_div_cancel' h).symm

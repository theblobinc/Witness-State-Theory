
def stepA609 (a n : Nat) : Nat := (3 * n + 1) / 2^a
theorem stepA_eq_of_exact609 : forall a n, 2^a ∣ 3 * n + 1 -> 3 * n + 1 = 2^a * stepA609 a n := by
  intro a n h
  unfold stepA609
  exact (Nat.mul_div_cancel' h).symm
def iterA616 : List Nat -> Nat -> Nat
  | [], n => n
  | a :: as, n => iterA616 as (stepA609 a n)
def Sfun616 : List Nat -> Nat
  | [] => 0
  | a :: as => 3 ^ as.length + 2 ^ a * Sfun616 as
def Exact616 : List Nat -> Nat -> Prop
  | [], _ => True
  | a :: as, n => 2 ^ a ∣ 3 * n + 1 ∧ Exact616 as (stepA609 a n)
theorem iter_closed616 : forall (w : List Nat) (n : Nat), Exact616 w n -> 3 ^ w.length * n + Sfun616 w = 2 ^ w.sum * iterA616 w n := by
  intro w
  induction w with
  | nil =>
    intro n h
    show (3 : Nat) ^ 0 * n + 0 = (2 : Nat) ^ 0 * n
    have p3 : (3 : Nat) ^ 0 = 1 := rfl
    have p2 : (2 : Nat) ^ 0 = 1 := rfl
    rw [p3, p2, Nat.one_mul, Nat.add_zero]
  | cons a as ih =>
    intro n h
    obtain ⟨ha, hr⟩ := h
    have h1 := stepA_eq_of_exact609 a n ha
    have ih' := ih (stepA609 a n) hr
    have e_len : (a :: as).length = as.length + 1 := by simp [List.length_cons]
    have e_sum : (a :: as).sum = a + as.sum := by simp [List.sum_cons]
    have e_pow : (3 : Nat) ^ (as.length + 1) = 3 ^ as.length * 3 := by
      have hh := Nat.pow_add (3 : Nat) as.length 1
      have h1' : (3 : Nat) ^ 1 = 3 := rfl
      rw [h1'] at hh
      exact hh
    have e_pow2 : (2 : Nat) ^ (a + as.sum) = 2 ^ a * 2 ^ as.sum := by rw [Nat.pow_add]
    rw [e_len, e_sum, e_pow, e_pow2]
    have h3 : 3 ^ as.length * (3 * n + 1) = (3 ^ as.length * 3) * n + 3 ^ as.length := by
      rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc]
    have h4 : 3 ^ as.length * (3 * n + 1) = 3 ^ as.length * (2 ^ a * stepA609 a n) := by
      rw [h1]
    have h5 : 3 ^ as.length * (2 ^ a * stepA609 a n) = 2 ^ a * (3 ^ as.length * stepA609 a n) := by
      rw [← Nat.mul_assoc, Nat.mul_comm (3 ^ as.length) (2 ^ a), Nat.mul_assoc]
    calc 3 ^ as.length * 3 * n + Sfun616 (a :: as)
        = 3 ^ as.length * 3 * n + (3 ^ as.length + 2 ^ a * Sfun616 as) := by rw [Sfun616]
      _ = (3 ^ as.length * 3 * n + 3 ^ as.length) + 2 ^ a * Sfun616 as := (Nat.add_assoc _ _ _).symm
      _ = 3 ^ as.length * (3 * n + 1) + 2 ^ a * Sfun616 as := by rw [← h3]
      _ = 3 ^ as.length * (2 ^ a * stepA609 a n) + 2 ^ a * Sfun616 as := by rw [h4]
      _ = 2 ^ a * (3 ^ as.length * stepA609 a n) + 2 ^ a * Sfun616 as := by rw [h5]
      _ = 2 ^ a * (3 ^ as.length * stepA609 a n + Sfun616 as) := (Nat.mul_add _ _ _).symm
      _ = 2 ^ a * (2 ^ as.sum * iterA616 as (stepA609 a n)) := by rw [ih']
      _ = (2 ^ a * 2 ^ as.sum) * iterA616 (a :: as) n := by rw [iterA616, Nat.mul_assoc]

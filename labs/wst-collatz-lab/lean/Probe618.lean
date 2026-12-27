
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

theorem Sfun_ones617 : forall k : Nat, Sfun616 (List.replicate k 1) + 2 ^ k = 3 ^ k := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    have hr : List.replicate (k + 1) 1 = 1 :: List.replicate k 1 := List.replicate_succ
    have hlen : (List.replicate k 1).length = k := List.length_replicate
    have hp3 : (3 : Nat) ^ (k + 1) = 3 ^ k * 3 := by
      have hh := Nat.pow_add (3 : Nat) k 1
      have h1' : (3 : Nat) ^ 1 = 3 := rfl
      rw [h1'] at hh
      exact hh
    have hp2 : (2 : Nat) ^ (k + 1) = 2 ^ k * 2 := by
      have hh := Nat.pow_add (2 : Nat) k 1
      have h1' : (2 : Nat) ^ 1 = 2 := rfl
      rw [h1'] at hh
      exact hh
    rw [hr, Sfun616, hlen, hp3, hp2]
    have h2 : (2 : Nat) ^ 1 = 2 := rfl
    rw [h2]
    omega
theorem allones_eq617 : forall (k n : Nat), Exact616 (List.replicate k 1) n -> 3 ^ k * (n + 1) = 2 ^ k * (iterA616 (List.replicate k 1) n + 1) := by
  intro k n h
  have hc := iter_closed616 (List.replicate k 1) n h
  have hlen : (List.replicate k 1).length = k := List.length_replicate
  have hsum : (List.replicate k 1).sum = k := by simp
  rw [hlen, hsum] at hc
  have hS := Sfun_ones617 k
  rw [Nat.mul_add, Nat.mul_one, Nat.mul_add, Nat.mul_one]
  omega
theorem allones_dvd617 : forall (k n : Nat), Exact616 (List.replicate k 1) n -> 2 ^ k ∣ n + 1 := by
  intro k n h
  have he := allones_eq617 k n h
  have hcop : Nat.Coprime (2 ^ k) (3 ^ k) := (Nat.Coprime.pow_left k (Nat.Coprime.pow_right k (by rfl : Nat.Coprime 2 3)))
  have he2 : (n + 1) * 3 ^ k = 2 ^ k * (iterA616 (List.replicate k 1) n + 1) := by
    rw [Nat.mul_comm (n + 1) (3 ^ k)]
    exact he
  exact hcop.dvd_of_dvd_mul_right ⟨iterA616 (List.replicate k 1) n + 1, he2⟩
theorem nondesc617 : forall (w : List Nat) (n : Nat), Exact616 w n -> n <= iterA616 w n -> 2 ^ w.sum * n <= 3 ^ w.length * n + Sfun616 w := by
  intro w n h hle
  have hc := iter_closed616 w n h
  have h2 : 2 ^ w.sum * n <= 2 ^ w.sum * iterA616 w n := Nat.mul_le_mul_left _ hle
  omega
theorem nondesc_bound617 : forall (w : List Nat) (n : Nat), Exact616 w n -> n <= iterA616 w n -> 2 ^ w.sum * n - 3 ^ w.length * n <= Sfun616 w := by
  intro w n h hle
  have hc := iter_closed616 w n h
  have h2 := nondesc617 w n h hle
  omega

theorem necessary618 : forall (w : List Nat) (n : Nat), Exact616 w n -> 3 <= n -> n <= iterA616 w n -> 3 * (2 ^ w.sum - 3 ^ w.length) <= Sfun616 w := by
  intro w n h hn hle
  have hc := iter_closed616 w n h
  have hmono : 2 ^ w.sum * n <= 2 ^ w.sum * iterA616 w n := Nat.mul_le_mul_left _ hle
  have key : n * (2 ^ w.sum - 3 ^ w.length) <= Sfun616 w := by
    by_cases hDP : 2 ^ w.sum <= 3 ^ w.length
    · have hz : 2 ^ w.sum - 3 ^ w.length = 0 := Nat.sub_eq_zero_of_le hDP
      rw [hz, Nat.mul_zero]
      exact Nat.zero_le _
    · have hP : 3 ^ w.length <= 2 ^ w.sum := Nat.le_of_not_ge hDP
      have e : n * 2 ^ w.sum = n * (2 ^ w.sum - 3 ^ w.length) + n * 3 ^ w.length := by
        rw [← Nat.mul_add, Nat.sub_add_cancel hP]
      have e1 : 2 ^ w.sum * n = n * 2 ^ w.sum := Nat.mul_comm _ _
      have e2 : 3 ^ w.length * n = n * 3 ^ w.length := Nat.mul_comm _ _
      omega
  have h3 : 3 * (2 ^ w.sum - 3 ^ w.length) <= n * (2 ^ w.sum - 3 ^ w.length) := Nat.mul_le_mul_right _ hn
  exact Nat.le_trans h3 key
theorem cap618 : forall (w : List Nat) (n : Nat), Exact616 w n -> 3 <= n -> n <= iterA616 w n -> 3 * Sfun616 w <= w.length * 3 ^ w.length -> 9 * 2 ^ w.sum <= (w.length + 9) * 3 ^ w.length := by
  intro w n h hn hle hpre
  have hnec := necessary618 w n h hn hle
  have h9 : 9 * (2 ^ w.sum - 3 ^ w.length) <= w.length * 3 ^ w.length := by omega
  have eP : (w.length + 9) * 3 ^ w.length = w.length * 3 ^ w.length + 9 * 3 ^ w.length := Nat.add_mul _ _ _
  omega
theorem prune618 : forall (w : List Nat) (n : Nat), Exact616 w n -> 3 <= n -> 3 * Sfun616 w <= w.length * 3 ^ w.length -> (w.length + 9) * 3 ^ w.length < 9 * 2 ^ w.sum -> iterA616 w n < n := by
  intro w n h hn hpre hv
  have hnot : ¬ n <= iterA616 w n := by
    intro hle
    have hcap := cap618 w n h hn hle hpre
    omega
  omega

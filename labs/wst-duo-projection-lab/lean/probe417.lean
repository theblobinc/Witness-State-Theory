namespace DuoProj

def bMin (k : Nat) : Nat :=
  if k <= 1 then 0 else bMin ((k + 1) / 2) + 1
termination_by k => k
decreasing_by
  have h1 : 2 <= k := by omega
  exact Nat.div_lt_self (by omega) (by omega)

theorem bMin_zero : bMin 0 = 0 := rfl
theorem bMin_one : bMin 1 = 0 := rfl
theorem bMin_two : bMin 2 = 1 := by decide
theorem bMin_three : bMin 3 = 2 := by decide
theorem bMin_four : bMin 4 = 2 := by decide
theorem bMin_eight : bMin 8 = 3 := by decide

theorem bMin_bounds : forall k : Nat,
    k <= 2 ^ (bMin k) ∧ (2 <= k -> 2 ^ (bMin k - 1) < k) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    by_cases hk : k <= 1
    · constructor
      · rw [bMin]; simp only [if_pos hk]; exact Nat.le_trans (by omega) (Nat.one_le_two_pow)
      · intro h; omega
    · have hk2 : 2 <= k := by omega
      set m := (k + 1) / 2 with hm
      have hmk : m < k := Nat.div_lt_self (by omega) (by omega)
      have hm1 : 1 <= m := by
        rw [hm]; exact Nat.div_pos (by omega) (by omega)
      have h2m : k <= 2 * m ∧ 2 * m <= k + 1 := by
        constructor <;> rw [hm] <;> omega
      obtain ⟨ihS, ihN⟩ := ih m hmk
      have hbm : bMin k = bMin m + 1 := by rw [bMin]; simp only [if_neg hk]
      constructor
      · rw [hbm, pow_succ]
        have : k <= 2 * 2 ^ (bMin m) := le_trans h2m.1 (by exact Nat.mul_le_mul_left 2 ihS)
        omega
      · intro _
        rw [hbm]
        have hsub : bMin m + 1 - 1 = bMin m := by omega
        rw [hsub]
        by_cases hm2 : 2 <= m
        · have hN := ihN hm2
          have hbm1 : 1 <= bMin m := by
            rw [bMin]; simp only [if_neg (by omega : ¬ m <= 1)]; omega
          have hpow : 2 ^ (bMin m) = 2 * 2 ^ (bMin m - 1) := by
            conv_lhs => rw [← Nat.sub_add_cancel hbm1]
            rw [pow_succ]
          omega
        · have hm_eq : m = 1 := by omega
          rw [hm_eq]
          decide

theorem bMin_suffices : forall k : Nat, k <= 2 ^ (bMin k) :=
  fun k => (bMin_bounds k).1

theorem bMin_necessary : forall k : Nat, 2 <= k ->
    2 ^ (bMin k - 1) < k :=
  fun k hk => (bMin_bounds k).2 hk

theorem bMin_mono : forall {a b : Nat}, a <= b -> bMin a <= bMin b := by
  intro a b hab
  by_cases ha : a <= 1
  · by_cases hb : b <= 1
    · have : a = b ∨ a < b := by omega
      rcases this with rfl | h
      · exact Nat.le_refl _
      · rw [bMin]; simp only [if_pos ha]
        exact Nat.zero_le _
    · rw [bMin]; simp only [if_pos ha]; exact Nat.zero_le _
  · have ha2 : 2 <= a := by omega
    by_contra hcon
    push_neg at hcon
    have hle : bMin b <= bMin a - 1 := by omega
    have hpow : 2 ^ (bMin b) <= 2 ^ (bMin a - 1) :=
      Nat.pow_le_pow_right (by omega) hle
    have hN := bMin_necessary a ha2
    have hS := bMin_suffices b
    omega

theorem bMin_le_full : forall {t n : Nat}, t <= n -> bMin t <= bMin n :=
  fun h => bMin_mono h

theorem bMin_eight_pattern : bMin 8 = 3 ∧ 2 ^ (3 - 1) < 8 ∧ 8 <= 2 ^ 3 :=
  ⟨bMin_eight, by decide, by decide⟩

end DuoProj

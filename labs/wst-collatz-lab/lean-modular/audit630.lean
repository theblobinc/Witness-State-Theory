import CollatzModular.DualBound
namespace CollatzLab
theorem coprime_M (d A : Nat) (h : 3^d < 2^A) : Nat.Coprime (3^d) (2^A - 3^d) := by
  have hc := coprime_pow32 d A
  have hmod : (2^A - 3^d) % 3^d = 2^A % 3^d := by
    have e : 2^A - 3^d + 3^d = 2^A := Nat.sub_add_cancel (Nat.le_of_lt h)
    have h2 := congrArg (fun x => x % 3^d) e
    rwa [Nat.add_mod_right] at h2
  show Nat.gcd (3^d) (2^A - 3^d) = 1
  calc Nat.gcd (3^d) (2^A - 3^d) = Nat.gcd ((2^A - 3^d) % 3^d) (3^d) := Nat.gcd_rec _ _
    _ = Nat.gcd (2^A % 3^d) (3^d) := by rw [hmod]
    _ = Nat.gcd (3^d) (2^A) := (Nat.gcd_rec _ _).symm
    _ = 1 := hc
theorem dvd_drop568 (d A e : Nat) (h : 3^d < 2^A) (hdvd : (2^A - 3^d) ∣ (e * 3^d)) :
    (2^A - 3^d) ∣ e := by
  have hc : Nat.Coprime (2^A - 3^d) (3^d) := (coprime_M d A h).symm
  exact hc.dvd_of_dvd_mul_right hdvd

theorem m_bound569 (d A e : Nat) (h : 3^d < 2^A) (hdvd : (2^A - 3^d) ∣ (e * 3^d))
    (hlt : e < 2^A - 3^d) : e = 0 := by
  have h1 : (2^A - 3^d) ∣ e := dvd_drop568 d A e h hdvd
  exact Nat.eq_zero_of_dvd_of_lt h1 hlt
theorem drop_eq_two569 (d A drop : Nat) (h : 3^d < 2^A) (hdrop : 2 ≤ drop)
    (hdvd : (2^A - 3^d) ∣ ((drop - 2) * 3^d)) (hlt : drop - 2 < 2^A - 3^d) : drop = 2 := by
  have h0 : drop - 2 = 0 := m_bound569 d A (drop - 2) h hdvd hlt
  omega

theorem margin_mono562v4 (Rd S P D M t : Int) (hD : P < D) (hM : 0 < M) (ht : 0 <= t)
    (hpos : 0 < Rd * (D - P) - S) :
    0 < (Rd + t * M) * (D - P) - S := by
  have hDP : 0 <= D - P := by omega
  have hMle : 0 <= M := by omega
  have htm : 0 <= t * M := Int.mul_nonneg ht hMle
  have h1 : 0 <= t * M * (D - P) := Int.mul_nonneg htm hDP
  have h2 : (Rd + t * M) * (D - P) = Rd * (D - P) + t * M * (D - P) := Int.add_mul Rd (t * M) (D - P)
  rw [h2]
  omega

theorem last_step_ge_two_word (d Aprev a : Nat) (hd : 1 <= d) (ha : 1 <= a)
    (hpre : 2 ^ Aprev <= 3 ^ (d - 1)) (hcross : 3 ^ d < 2 ^ (Aprev + a)) :
    2 <= a := by
  obtain ⟨d', rfl⟩ : ∃ d', d = d' + 1 := ⟨d - 1, by omega⟩
  rw [Nat.add_sub_cancel] at hpre
  have hd3 : 3 ^ (d' + 1) = 3 * 3 ^ d' := by rw [Nat.pow_succ, Nat.mul_comm]
  by_cases h : 2 <= a
  · exact h
  · exfalso
    have ha1 : a = 1 := by omega
    have hpos : 0 < 3 ^ d' := Nat.pow_pos (by omega)
    have key : 2 ^ (Aprev + a) < 3 ^ (d' + 1) := by
      calc 2 ^ (Aprev + a) <= 2 ^ (Aprev + 1) :=
            Nat.pow_le_pow_right (by omega) (by omega)
        _ = 2 * 2 ^ Aprev := by rw [Nat.pow_succ, Nat.mul_comm]
        _ <= 2 * 3 ^ d' := Nat.mul_le_mul_left 2 hpre
        _ < 3 * 3 ^ d' := by omega
        _ = 3 ^ (d' + 1) := by rw [← hd3]
    omega

theorem all_ones_no_crossing_word (d Aprev : Nat) (hd : 1 <= d)
    (hpre : 2 ^ Aprev <= 3 ^ (d - 1)) : ¬ (3 ^ d < 2 ^ (Aprev + 1)) := by
  intro hcross
  have h2 := last_step_ge_two_word d Aprev 1 hd (by omega) hpre hcross
  omega

def Dcmp (s B t A : Nat) : Prop := 3 ^ s * 2 ^ B < 3 ^ t * 2 ^ A
theorem dcmp_trans (s B t A u C : Nat) (h1 : Dcmp s B t A) (h2 : Dcmp t A u C) :
    Dcmp s B u C := by
  exact Nat.lt_trans h1 h2
theorem dcmp_not_self (s B : Nat) : ¬ Dcmp s B s B := fun h => (Nat.lt_irrefl _) h
theorem dcmp_scale_pow3 (s B t A r : Nat) (h : Dcmp s B t A) :
    Dcmp (s + r) B (t + r) A := by
  unfold Dcmp at h ⊢
  rw [Nat.pow_add, Nat.pow_add, Nat.mul_right_comm (3 ^ s) (3 ^ r) (2 ^ B), Nat.mul_right_comm (3 ^ t) (3 ^ r) (2 ^ A)]
  have hpos : 0 < 3 ^ r := Nat.pow_pos (by decide)
  exact (Nat.mul_lt_mul_right hpos).mpr h
theorem dcmp_scale_pow2 (s B t A C : Nat) (h : Dcmp s B t A) :
    Dcmp s (B + C) t (A + C) := by
  unfold Dcmp at h ⊢
  rw [Nat.pow_add, Nat.pow_add, ← Nat.mul_assoc (3 ^ s) (2 ^ B) (2 ^ C), ← Nat.mul_assoc (3 ^ t) (2 ^ A) (2 ^ C)]
  have hpos : 0 < 2 ^ C := Nat.pow_pos (by decide)
  exact (Nat.mul_lt_mul_right hpos).mpr h
theorem dcmp_scale (s B t A r C : Nat) (h : Dcmp s B t A) :
    Dcmp (s + r) (B + C) (t + r) (A + C) :=
  dcmp_scale_pow2 _ _ _ _ _ (dcmp_scale_pow3 _ _ _ _ _ h)

theorem dcmp_asymm (s B t A : Nat) (h : Dcmp s B t A) : ¬ Dcmp t A s B :=
  fun h2 => Nat.lt_irrefl _ (Nat.lt_trans h2 h)
theorem dcmp_trichotomy (s B t A : Nat) :
    Dcmp s B t A ∨ 3 ^ s * 2 ^ B = 3 ^ t * 2 ^ A ∨ Dcmp t A s B := by
  unfold Dcmp
  omega
theorem dcmp_le_iff_not_rev (s B t A : Nat) :
    3 ^ t * 2 ^ A ≤ 3 ^ s * 2 ^ B ↔ ¬ Dcmp s B t A := by
  unfold Dcmp
  omega
theorem exists_window_argmax (f : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ ∀ i, i < t → f i ≤ f p := by
  induction t with
  | zero => exact False.elim (Nat.lt_irrefl 0 ht)
  | succ n ih =>
    cases n with
    | zero =>
      refine ⟨0, by omega, ?_⟩
      intro i hi
      have hi0 : i = 0 := by omega
      rw [hi0]
      exact Nat.le_refl _
    | succ m =>
      obtain ⟨p, hp, hm⟩ := ih (by omega)
      cases Nat.le_total (f (Nat.succ m)) (f p) with
      | inl hle =>
        refine ⟨p, by omega, ?_⟩
        intro i hi
        cases Nat.lt_or_ge i (Nat.succ m) with
        | inl hlt => exact hm i hlt
        | inr hge =>
          have hi2 : i = Nat.succ m := by omega
          rw [hi2]
          exact hle
      | inr hge =>
        refine ⟨Nat.succ m, by omega, ?_⟩
        intro i hi
        cases Nat.lt_or_ge i (Nat.succ m) with
        | inl hlt => exact Nat.le_trans (hm i hlt) hge
        | inr hge2 =>
          have hi2 : i = Nat.succ m := by omega
          rw [hi2]
          exact Nat.le_refl _

theorem exists_dcurve_argmax (s B : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ ∀ i, i < t → ¬ Dcmp (s p) (B p) (s i) (B i) := by
  obtain ⟨p, hp, hm⟩ := exists_window_argmax (fun i => 3 ^ s i * 2 ^ B i) t ht
  refine ⟨p, hp, ?_⟩
  intro i hi hlt
  have hle := hm i hi
  unfold Dcmp at hlt
  omega
theorem dcurve_argmax_spec (s B : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ ∀ i, i < t →
      Dcmp (s i) (B i) (s p) (B p) ∨ 3 ^ s i * 2 ^ B i = 3 ^ s p * 2 ^ B p := by
  obtain ⟨p, hp, hmax⟩ := exists_dcurve_argmax s B t ht
  refine ⟨p, hp, ?_⟩
  intro i hi
  have hnot := hmax i hi
  rcases dcmp_trichotomy (s i) (B i) (s p) (B p) with h | h | h
  · exact Or.inl h
  · exact Or.inr h
  · exact absurd h hnot

theorem exists_window_last_argmax (f : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ (∀ i, i < t → f i ≤ f p) ∧ (∀ i, i < t → f p ≤ f i → i ≤ p) := by
  induction t with
  | zero => exact False.elim (Nat.lt_irrefl 0 ht)
  | succ n ih =>
    cases n with
    | zero =>
      refine ⟨0, by omega, ?_, ?_⟩
      · intro i hi
        have hi0 : i = 0 := by omega
        rw [hi0]
        exact Nat.le_refl _
      · intro i hi _
        omega
    | succ m =>
      obtain ⟨p, hp, hm, hl⟩ := ih (by omega)
      cases Nat.lt_or_ge (f (Nat.succ m)) (f p) with
      | inl hlt =>
        refine ⟨p, by omega, ?_, ?_⟩
        · intro i hi
          cases Nat.lt_or_ge i (Nat.succ m) with
          | inl h1 => exact hm i h1
          | inr h2 =>
            have hi2 : i = Nat.succ m := by omega
            rw [hi2]
            exact Nat.le_of_lt hlt
        · intro i hi hle
          cases Nat.lt_or_ge i (Nat.succ m) with
          | inl h1 => exact hl i h1 hle
          | inr h2 =>
            have hi2 : i = Nat.succ m := by omega
            rw [hi2] at hle
            omega
      | inr hge =>
        refine ⟨Nat.succ m, by omega, ?_, ?_⟩
        · intro i hi
          cases Nat.lt_or_ge i (Nat.succ m) with
          | inl h1 => exact Nat.le_trans (hm i h1) hge
          | inr h2 =>
            have hi2 : i = Nat.succ m := by omega
            rw [hi2]
            exact Nat.le_refl _
        · intro i hi _
          omega
theorem exists_dcurve_last_argmax (s B : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ (∀ i, i < t → ¬ Dcmp (s p) (B p) (s i) (B i)) ∧
      (∀ i, i < t → 3 ^ s p * 2 ^ B p ≤ 3 ^ s i * 2 ^ B i → i ≤ p) := by
  obtain ⟨p, hp, hm, hl⟩ := exists_window_last_argmax (fun i => 3 ^ s i * 2 ^ B i) t ht
  refine ⟨p, hp, ?_, ?_⟩
  · intro i hi hlt
    have hle := hm i hi
    unfold Dcmp at hlt
    omega
  · intro i hi hle
    exact hl i hi hle

theorem exists_window_first_argmax (f : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ (∀ i, i < t → f i ≤ f p) ∧ (∀ i, i < t → f p ≤ f i → p ≤ i) := by
  induction t with
  | zero => exact False.elim (Nat.lt_irrefl 0 ht)
  | succ n ih =>
    cases n with
    | zero =>
      refine ⟨0, by omega, ?_, ?_⟩
      · intro i hi
        have hi0 : i = 0 := by omega
        rw [hi0]
        exact Nat.le_refl _
      · intro i hi _
        omega
    | succ m =>
      obtain ⟨p, hp, hm, hl⟩ := ih (by omega)
      cases Nat.lt_or_ge (f p) (f (Nat.succ m)) with
      | inl hlt =>
        refine ⟨Nat.succ m, by omega, ?_, ?_⟩
        · intro i hi
          cases Nat.lt_or_ge i (Nat.succ m) with
          | inl h1 => exact Nat.le_trans (hm i h1) (Nat.le_of_lt hlt)
          | inr h2 =>
            have hi2 : i = Nat.succ m := by omega
            rw [hi2]
            exact Nat.le_refl _
        · intro i hi hle
          cases Nat.lt_or_ge i (Nat.succ m) with
          | inl h1 =>
            have hfi := hm i h1
            omega
          | inr h2 => omega
      | inr hge =>
        refine ⟨p, by omega, ?_, ?_⟩
        · intro i hi
          cases Nat.lt_or_ge i (Nat.succ m) with
          | inl h1 => exact hm i h1
          | inr h2 =>
            have hi2 : i = Nat.succ m := by omega
            rw [hi2]
            exact hge
        · intro i hi hle
          cases Nat.lt_or_ge i (Nat.succ m) with
          | inl h1 => exact hl i h1 hle
          | inr h2 =>
            have hi2 : i = Nat.succ m := by omega
            rw [hi2] at hle
            omega
theorem exists_dcurve_first_argmax (s B : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ (∀ i, i < t → ¬ Dcmp (s p) (B p) (s i) (B i)) ∧
      (∀ i, i < t → 3 ^ s p * 2 ^ B p ≤ 3 ^ s i * 2 ^ B i → p ≤ i) := by
  obtain ⟨p, hp, hm, hl⟩ := exists_window_first_argmax (fun i => 3 ^ s i * 2 ^ B i) t ht
  refine ⟨p, hp, ?_, ?_⟩
  · intro i hi hlt
    have hle := hm i hi
    unfold Dcmp at hlt
    omega
  · intro i hi hle
    exact hl i hi hle

theorem last_step_val_ge_two600 (n a : Nat) (hn : 0 < n) (hdec : (3 * n + 1) / 2 ^ a < n) : 2 <= a := by
  rcases Nat.lt_or_ge a 2 with h | h
  · have h01 : a = 0 \/ a = 1 := by omega
    rcases h01 with rfl | rfl
    · simp at hdec; omega
    · simp at hdec; omega
  · exact h

theorem step_one_gt601 (n : Nat) (hn : 0 < n) : n < (3 * n + 1) / 2 ^ 1 := by
  omega

theorem step_two_lt602 (n : Nat) (hn : 1 < n) : (3 * n + 1) / 2 ^ 2 < n := by
  omega

theorem step_three_lt603 (n : Nat) (hn : 0 < n) : (3 * n + 1) / 2 ^ 3 < n := by
  omega
theorem step_ge_three_lt603 (n a : Nat) (hn : 0 < n) (ha : 3 <= a) : (3 * n + 1) / 2 ^ a < n := by
  have h8 : (8 : Nat) <= 2 ^ a := by
    have e : (8 : Nat) = 2 ^ 3 := rfl
    rw [e]
    exact Nat.pow_le_pow_right (by decide) ha
  have hge : 8 * n <= 2 ^ a * n := Nat.mul_le_mul_right n h8
  have hlt : 3 * n + 1 < 2 ^ a * n := by omega
  exact Nat.div_lt_of_lt_mul hlt

theorem step_one_twice_gt604 (n : Nat) (hn : 0 < n) : n < (3 * ((3 * n + 1) / 2) + 1) / 2 := by
  omega
theorem step_one_thrice_gt604 (n : Nat) (hn : 0 < n) : n < (3 * ((3 * ((3 * n + 1) / 2) + 1) / 2) + 1) / 2 := by
  omega

theorem step_one_fourfold_gt605 (n : Nat) (hn : 0 < n) : n < (3 * (3 * (3 * (3 * n + 1) / 2 + 1) / 2 + 1) / 2 + 1) / 2 := by
  omega
theorem step_one_fivefold_gt605 (n : Nat) (hn : 0 < n) : n < (3 * (3 * (3 * (3 * (3 * n + 1) / 2 + 1) / 2 + 1) / 2 + 1) / 2 + 1) / 2 := by
  omega


def step1_607 (n : Nat) : Nat := (3 * n + 1) / 2
def iter1_607 : Nat -> Nat -> Nat
  | 0, n => n
  | k+1, n => iter1_607 k (step1_607 n)
theorem step1_gt607 (n : Nat) (hn : 0 < n) : n < step1_607 n := by
  unfold step1_607; omega
theorem step1_ge607 (n : Nat) : n <= step1_607 n := by
  unfold step1_607; omega
theorem iter1_ge607 : forall k n, n <= iter1_607 k n := by
  intro k
  induction k with
  | zero =>
    intro n
    have e : iter1_607 0 n = n := rfl
    omega
  | succ k ih =>
    intro n
    have h1 : iter1_607 (k+1) n = iter1_607 k (step1_607 n) := rfl
    have h2 : step1_607 n <= iter1_607 k (step1_607 n) := ih (step1_607 n)
    have h3 : n <= step1_607 n := step1_ge607 n
    omega
theorem iter1_gt607 : forall k n, 0 < k -> 0 < n -> n < iter1_607 k n := by
  intro k
  cases k with
  | zero => intro n hk; omega
  | succ k =>
    intro n hk hn
    have h1 : iter1_607 (k+1) n = iter1_607 k (step1_607 n) := rfl
    have h2 : step1_607 n <= iter1_607 k (step1_607 n) := iter1_ge607 k (step1_607 n)
    have h3 : n < step1_607 n := step1_gt607 n hn
    omega
theorem iter1_bound607 : forall k n, 2^k * (iter1_607 k n + 1) <= 3^k * (n + 1) := by
  intro k
  induction k with
  | zero =>
    intro n
    have e : iter1_607 0 n = n := rfl
    omega
  | succ k ih =>
    intro n
    have h1 : iter1_607 (k+1) n = iter1_607 k (step1_607 n) := rfl
    have h2 : 2^k * (iter1_607 k (step1_607 n) + 1) <= 3^k * (step1_607 n + 1) := ih (step1_607 n)
    have h3 : 2 * (step1_607 n + 1) <= 3 * (n + 1) := by unfold step1_607; omega
    have e2 : 2^(k+1) = 2^k * 2 := Nat.pow_succ 2 k
    have e3 : 3^(k+1) = 3^k * 3 := Nat.pow_succ 3 k
    rw [h1, e2, e3]
    have h4 : (2^k * 2) * (iter1_607 k (step1_607 n) + 1) = 2 * (2^k * (iter1_607 k (step1_607 n) + 1)) := by ac_rfl
    have h5 : (3^k * 3) * (n + 1) = 3^k * (3 * (n + 1)) := by ac_rfl
    rw [h4, h5]
    have h6 : 2 * (2^k * (iter1_607 k (step1_607 n) + 1)) <= 2 * (3^k * (step1_607 n + 1)) := Nat.mul_le_mul_left 2 h2
    have h7 : 2 * (3^k * (step1_607 n + 1)) = 3^k * (2 * (step1_607 n + 1)) := by ac_rfl
    have h8 : 3^k * (2 * (step1_607 n + 1)) <= 3^k * (3 * (n + 1)) := Nat.mul_le_mul_left (3^k) h3
    omega


theorem step1_shift608 (k t : Nat) : step1_607 (2^(k+1) * t - 1) = 2^k * (3*t) - 1 := by
  have e : 2^(k+1) = 2^k * 2 := Nat.pow_succ 2 k
  rw [e]
  unfold step1_607
  have h1 : (2^k * 2) * t = 2 * (2^k * t) := by ac_rfl
  have h2 : 2^k * (3 * t) = 3 * (2^k * t) := by ac_rfl
  rw [h1, h2]; omega
theorem iter1_shift608 : forall j k t, j <= k -> 0 < t -> iter1_607 j (2^k * t - 1) = 3^j * 2^(k-j) * t - 1 := by
  intro j
  induction j with
  | zero =>
    intro k t hj ht
    have e1 : iter1_607 0 (2^k*t-1) = 2^k*t-1 := rfl
    have e3 : k - 0 = k := by omega
    have e2 : (3:Nat)^0 = 1 := rfl
    rw [e1, e3, e2, Nat.one_mul]
  | succ j ih =>
    intro k t hj ht
    cases k with
    | zero => omega
    | succ k =>
      have hstep : iter1_607 (j+1) (2^(k+1)*t - 1) = iter1_607 j (step1_607 (2^(k+1)*t - 1)) := rfl
      have hs : step1_607 (2^(k+1)*t - 1) = 2^k * (3*t) - 1 := step1_shift608 k t
      have hjk : j <= k := by omega
      have h3t : 0 < 3*t := by omega
      have hih : iter1_607 j (2^k * (3*t) - 1) = 3^j * 2^(k-j) * (3*t) - 1 := ih k (3*t) hjk h3t
      have esub : (k+1) - (j+1) = k - j := by omega
      have epow : 3^(j+1) = 3^j * 3 := Nat.pow_succ 3 j
      rw [hstep, hs, hih, esub, epow]
      have hprod : 3^j * 2^(k-j) * (3*t) = (3^j * 3) * 2^(k-j) * t := by ac_rfl
      rw [hprod]
theorem iter1_allones608 : forall k, iter1_607 k (2^k - 1) = 3^k - 1 := by
  intro k
  have h : iter1_607 k (2^k * 1 - 1) = 3^k * 2^(k-k) * 1 - 1 := iter1_shift608 k k 1 (by omega) (by omega)
  have e1 : 2^k * 1 = 2^k := Nat.mul_one _
  have e2 : k - k = 0 := by omega
  have e3 : (2:Nat)^0 = 1 := rfl
  rw [e1] at h
  rw [e2, e3] at h
  have e4 : 3^k * 1 * 1 = 3^k := by rw [Nat.mul_one, Nat.mul_one]
  rw [e4] at h
  exact h
def exact1_608 : Nat -> Nat -> Prop
  | 0, _ => True
  | k+1, n => (3 * n + 1) = 2 * step1_607 n /\ exact1_608 k (step1_607 n)
theorem exact1_dvd608 : forall k n, exact1_608 k n -> 2^k ∣ n + 1 := by
  intro k
  induction k with
  | zero =>
    intro n h
    have e : (2:Nat)^0 = 1 := rfl
    rw [e]; exact Nat.one_dvd _
  | succ k ih =>
    intro n h
    have h1 : 3 * n + 1 = 2 * step1_607 n := h.1
    have h2 : exact1_608 k (step1_607 n) := h.2
    have hdvd : 2^k ∣ step1_607 n + 1 := ih _ h2
    obtain ⟨c, hc⟩ := hdvd
    have h3 : 3 * (n + 1) = 2^(k+1) * c := by
      have epow : 2^(k+1) = 2^k * 2 := Nat.pow_succ 2 k
      rw [epow]
      have h4 : 2 * (step1_607 n + 1) = 3 * (n + 1) := by omega
      have h5 : (2^k * 2) * c = 2 * (2^k * c) := by ac_rfl
      rw [h5, <- hc]
      exact h4.symm
    have hcop : Nat.Coprime (2^(k+1)) 3 := by
      have hb : Nat.Coprime 2 3 := by decide
      exact Nat.Coprime.pow_left (k+1) hb
    have hdvd3 : 2^(k+1) ∣ 3 * (n + 1) := ⟨c, h3⟩
    exact hcop.dvd_of_dvd_mul_left hdvd3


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


def PreSub619 (A L : Nat) : List Nat -> Prop
  | [] => (2 : Nat) ^ A <= (3 : Nat) ^ L
  | a :: as => (2 : Nat) ^ A <= (3 : Nat) ^ L ∧ PreSub619 (A + a) (L + 1) as

theorem presub_bound619 : forall (w : List Nat) (A L : Nat), PreSub619 A L w -> 3 * (2 ^ A * Sfun616 w) <= w.length * 3 ^ (L + w.length) := by
  intro w
  induction w with
  | nil =>
    intro A L h
    show 3 * (2 ^ A * 0) <= 0 * 3 ^ (L + 0)
    rw [Nat.mul_zero, Nat.mul_zero, Nat.zero_mul]
    exact Nat.le_refl 0
  | cons a as ih =>
    intro A L h
    obtain ⟨h0, hr⟩ := h
    have ih' := ih (A + a) (L + 1) hr
    have hlen : (a :: as).length = as.length + 1 := by simp [List.length_cons]
    have hexp : L + (as.length + 1) = (L + 1) + as.length := by omega
    have hpow2 : (2 : Nat) ^ (A + a) = 2 ^ A * 2 ^ a := Nat.pow_add _ _ _
    have h3a : (3 : Nat) ^ ((L + 1) + as.length) = 3 ^ L * 3 ^ as.length * 3 := by
      have e : (L + 1) + as.length = L + as.length + 1 := by omega
      rw [e]
      have hh := Nat.pow_add (3 : Nat) (L + as.length) 1
      have h1' : (3 : Nat) ^ 1 = 3 := rfl
      rw [h1'] at hh
      have hpa : (3 : Nat) ^ (L + as.length) = 3 ^ L * 3 ^ as.length := Nat.pow_add _ _ _
      rw [hpa] at hh
      exact hh
    have hfirst : 3 * (2 ^ A * 3 ^ as.length) <= 3 ^ ((L + 1) + as.length) := by
      rw [h3a]
      have hm : 2 ^ A * 3 ^ as.length <= 3 ^ L * 3 ^ as.length := Nat.mul_le_mul_right _ h0
      omega
    have e1 : 2 ^ A * (2 ^ a * Sfun616 as) = (2 ^ A * 2 ^ a) * Sfun616 as := (Nat.mul_assoc _ _ _).symm
    have hdecomp : 3 * (2 ^ A * Sfun616 (a :: as)) = 3 * (2 ^ A * 3 ^ as.length) + 3 * (2 ^ (A + a) * Sfun616 as) := by
      first
        | rw [Sfun616, hpow2, Nat.mul_add, e1, Nat.mul_add]
        | rw [Sfun616, hpow2, Nat.mul_add, Nat.mul_add, e1]
        | rw [Sfun616, hpow2, Nat.mul_add, e1]
    rw [hlen, hexp, hdecomp]
    have hrhs : (as.length + 1) * 3 ^ ((L + 1) + as.length) = as.length * 3 ^ ((L + 1) + as.length) + 3 ^ ((L + 1) + as.length) := by
      rw [Nat.add_mul, Nat.one_mul]
    rw [hrhs, Nat.add_comm (as.length * 3 ^ ((L + 1) + as.length)) _]
    exact Nat.add_le_add hfirst ih'
theorem presub_cap619 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreSub619 0 0 w -> 3 <= n -> n <= iterA616 w n -> 9 * 2 ^ w.sum <= (w.length + 9) * 3 ^ w.length := by
  intro w n h hpre hn hle
  have hb := presub_bound619 w 0 0 hpre
  have hb2 : 3 * Sfun616 w <= w.length * 3 ^ w.length := by
    have h20 : (2 : Nat) ^ 0 = 1 := rfl
    rw [h20, Nat.one_mul, Nat.zero_add] at hb
    exact hb
  exact cap618 w n h hn hle hb2
theorem presub_prune619 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreSub619 0 0 w -> 3 <= n -> (w.length + 9) * 3 ^ w.length < 9 * 2 ^ w.sum -> iterA616 w n < n := by
  intro w n h hpre hn hv
  have hb := presub_bound619 w 0 0 hpre
  have hb2 : 3 * Sfun616 w <= w.length * 3 ^ w.length := by
    have h20 : (2 : Nat) ^ 0 = 1 := rfl
    rw [h20, Nat.one_mul, Nat.zero_add] at hb
    exact hb
  exact prune618 w n h hn hb2 hv

theorem iter_append620 : forall (p q : List Nat) (n : Nat), iterA616 (p ++ q) n = iterA616 q (iterA616 p n) := by
  intro p
  induction p with
  | nil => intro q n; rfl
  | cons a as ih =>
    intro q n
    show iterA616 (as ++ q) (stepA609 a n) = iterA616 q (iterA616 (a :: as) n)
    rw [ih]
    rfl
theorem exact_append620 : forall (p q : List Nat) (n : Nat), Exact616 (p ++ q) n <-> Exact616 p n ∧ Exact616 q (iterA616 p n) := by
  intro p
  induction p with
  | nil =>
    intro q n
    constructor
    · intro h; exact ⟨True.intro, h⟩
    · intro h; exact h.2
  | cons a as ih =>
    intro q n
    have ih' := ih q (stepA609 a n)
    constructor
    · intro h
      obtain ⟨ha, hr⟩ := h
      have h2 := ih'.mp hr
      exact ⟨⟨ha, h2.1⟩, h2.2⟩
    · intro h
      obtain ⟨⟨ha, hp⟩, hq⟩ := h
      exact ⟨ha, ih'.mpr ⟨hp, hq⟩⟩
theorem presub_append620 : forall (A L : Nat) (p q : List Nat), PreSub619 A L (p ++ q) <-> PreSub619 A L p ∧ PreSub619 (A + p.sum) (L + p.length) q := by
  intro A L p
  induction p generalizing A L with
  | nil =>
    intro q
    constructor
    · intro h
      have hhead : (2 : Nat) ^ A <= (3 : Nat) ^ L := by
        cases q with
        | nil => exact h
        | cons b bs => exact h.1
      exact ⟨hhead, h⟩
    · intro h; exact h.2
  | cons a as ih =>
    intro q
    have ih' := ih (A + a) (L + 1) q
    constructor
    · intro h
      obtain ⟨h0, hr⟩ := h
      have h2 := ih'.mp hr
      refine ⟨⟨h0, h2.1⟩, ?_⟩
      have hsum : (a :: as).sum = a + as.sum := rfl
      have hlen : (a :: as).length = as.length + 1 := rfl
      have es : (A + a) + as.sum = A + (a :: as).sum := by omega
      have el : (L + 1) + as.length = L + (a :: as).length := by omega
      rw [es, el] at h2
      exact h2.2
    · intro h
      obtain ⟨⟨h0, hp⟩, hq⟩ := h
      have hsum : (a :: as).sum = a + as.sum := rfl
      have hlen : (a :: as).length = as.length + 1 := rfl
      have es : A + (a :: as).sum = (A + a) + as.sum := by omega
      have el : L + (a :: as).length = (L + 1) + as.length := by omega
      rw [es, el] at hq
      exact ⟨h0, ih'.mpr ⟨hp, hq⟩⟩
theorem prefix_prune620 : forall (p q : List Nat) (n : Nat), Exact616 (p ++ q) n -> PreSub619 0 0 p -> 3 <= n -> (p.length + 9) * 3 ^ p.length < 9 * 2 ^ p.sum -> iterA616 p n < n := by
  intro p q n h hpre hn hv
  have hp := (exact_append620 p q n).mp h
  exact presub_prune619 p n hp.1 hpre hn hv

theorem sfun_append621 : forall (p q : List Nat), Sfun616 (p ++ q) = 3 ^ q.length * Sfun616 p + 2 ^ p.sum * Sfun616 q := by
  intro p
  induction p with
  | nil =>
    intro q
    show Sfun616 q = 3 ^ q.length * 0 + 1 * Sfun616 q
    rw [Nat.mul_zero, Nat.zero_add, Nat.one_mul]
  | cons a as ih =>
    intro q
    have hlen : (as ++ q).length = as.length + q.length := List.length_append
    have e1 : Sfun616 ((a :: as) ++ q) = 3 ^ (as.length + q.length) + 2 ^ a * Sfun616 (as ++ q) := by
      show Sfun616 (a :: (as ++ q)) = _
      rw [Sfun616, hlen]
    have hpow : (3 : Nat) ^ (as.length + q.length) = 3 ^ as.length * 3 ^ q.length := Nat.pow_add _ _ _
    have hsum : (a :: as).sum = a + as.sum := rfl
    have hlen2 : (a :: as).length = as.length + 1 := rfl
    rw [e1, ih, hpow]
    have e2 : (3 : Nat) ^ q.length * Sfun616 (a :: as) = 3 ^ q.length * 3 ^ as.length + 3 ^ q.length * (2 ^ a * Sfun616 as) := by
      rw [Sfun616, Nat.mul_add]
    have e3 : (2 : Nat) ^ (a :: as).sum * Sfun616 q = 2 ^ a * (2 ^ as.sum * Sfun616 q) := by
      rw [hsum, Nat.pow_add, Nat.mul_assoc]
    have e4 : 2 ^ a * (3 ^ q.length * Sfun616 as + 2 ^ as.sum * Sfun616 q) = 3 ^ q.length * (2 ^ a * Sfun616 as) + 2 ^ a * (2 ^ as.sum * Sfun616 q) := by
      rw [Nat.mul_add, Nat.mul_comm (2 ^ a) (3 ^ q.length * Sfun616 as), Nat.mul_assoc, Nat.mul_comm (Sfun616 as) ((2 : Nat) ^ a)]
    rw [e4, e2, e3, Nat.mul_comm (3 ^ as.length) (3 ^ q.length)]
    first
      | exact (Nat.add_assoc _ _ _).symm
      | (rw [Nat.mul_comm (Sfun616 as) ((2 : Nat) ^ a)]; exact (Nat.add_assoc _ _ _).symm)
      | (rw [Nat.mul_comm ((2 : Nat) ^ a) (Sfun616 as)]; exact (Nat.add_assoc _ _ _).symm)
      | ac_rfl
      | omega
theorem presub_prefix621 : forall (p q : List Nat), PreSub619 0 0 (p ++ q) -> PreSub619 0 0 p := by
  intro p q h
  exact ((presub_append620 0 0 p q).mp h).1
theorem firstcross_prune621 : forall (p q : List Nat) (n : Nat), Exact616 (p ++ q) n -> PreSub619 0 0 (p ++ q) -> 3 <= n -> (p.length + 9) * 3 ^ p.length < 9 * 2 ^ p.sum -> iterA616 p n < n := by
  intro p q n h hpre hn hv
  exact prefix_prune620 p q n h (presub_prefix621 p q hpre) hn hv
theorem split_closed621 : forall (p q : List Nat) (n : Nat), Exact616 (p ++ q) n -> 3 ^ q.length * (3 ^ p.length * n + Sfun616 p) + 2 ^ p.sum * Sfun616 q = 2 ^ (p.sum + q.sum) * iterA616 (p ++ q) n := by
  intro p q n h
  have hc := iter_closed616 (p ++ q) n h
  have hlen : (p ++ q).length = p.length + q.length := List.length_append
  have hsum : (p ++ q).sum = p.sum + q.sum := List.sum_append
  have hs := sfun_append621 p q
  rw [hlen, hsum, hs] at hc
  have hpow3 : (3 : Nat) ^ (p.length + q.length) = 3 ^ p.length * 3 ^ q.length := Nat.pow_add _ _ _
  rw [hpow3] at hc
  have e1 : 3 ^ p.length * 3 ^ q.length * n = 3 ^ q.length * (3 ^ p.length * n) := by
    rw [Nat.mul_comm (3 ^ p.length) (3 ^ q.length), Nat.mul_assoc]
  rw [e1] at hc
  have e2 : 3 ^ q.length * (3 ^ p.length * n) + (3 ^ q.length * Sfun616 p + 2 ^ p.sum * Sfun616 q) = 3 ^ q.length * (3 ^ p.length * n + Sfun616 p) + 2 ^ p.sum * Sfun616 q := by
    rw [Nat.mul_add, Nat.add_assoc]
  rw [e2] at hc
  exact hc

theorem enum_nd_cap622 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreSub619 0 0 w -> 3 <= n -> n <= iterA616 w n -> 9 * 2 ^ w.sum <= (w.length + 9) * 3 ^ w.length := by
  intro w n h hpre hn hnd
  by_cases hv : (w.length + 9) * 3 ^ w.length < 9 * 2 ^ w.sum
  · have hd := presub_prune619 w n h hpre hn hv
    omega
  · omega
theorem enum_desc_or_cap622 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreSub619 0 0 w -> 3 <= n -> iterA616 w n < n ∨ 9 * 2 ^ w.sum <= (w.length + 9) * 3 ^ w.length := by
  intro w n h hpre hn
  by_cases hnd : n <= iterA616 w n
  · exact Or.inr (enum_nd_cap622 w n h hpre hn hnd)
  · exact Or.inl (by omega)
theorem enum_firstcross622 : forall (p q : List Nat) (n : Nat), Exact616 (p ++ q) n -> PreSub619 0 0 (p ++ q) -> 3 <= n -> iterA616 p n < n ∨ 9 * 2 ^ p.sum <= (p.length + 9) * 3 ^ p.length := by
  intro p q n h hpre hn
  by_cases hv : (p.length + 9) * 3 ^ p.length < 9 * 2 ^ p.sum
  · exact Or.inl (firstcross_prune621 p q n h hpre hn hv)
  · exact Or.inr (by omega)


def PreProper623 (A L : Nat) : List Nat -> Prop
  | [] => True
  | a :: as => (2 : Nat) ^ A <= (3 : Nat) ^ L ∧ PreProper623 (A + a) (L + 1) as
theorem presub_final_aux623 : forall (w : List Nat) (A L : Nat), PreSub619 A L w -> 2 ^ (A + w.sum) <= 3 ^ (L + w.length) := by
  intro w
  induction w with
  | nil =>
    intro A L h
    have h' : (2 : Nat) ^ A <= (3 : Nat) ^ L := h
    simpa using h'
  | cons a as ih =>
    intro A L h
    obtain ⟨h0, hr⟩ := h
    have ih' := ih (A + a) (L + 1) hr
    rw [List.sum_cons, List.length_cons]
    have e1 : A + (a + as.sum) = (A + a) + as.sum := by omega
    have e2 : L + (as.length + 1) = (L + 1) + as.length := by omega
    rw [e1, e2]
    exact ih'
theorem presub_final623 : forall (w : List Nat), PreSub619 0 0 w -> 2 ^ w.sum <= 3 ^ w.length := by
  intro w h
  have hh := presub_final_aux623 w 0 0 h
  simpa using hh
theorem presub_cap_always623 : forall (w : List Nat), PreSub619 0 0 w -> 9 * 2 ^ w.sum <= (w.length + 9) * 3 ^ w.length := by
  intro w h
  have hf := presub_final623 w h
  have h9 : 9 * 2 ^ w.sum <= 9 * 3 ^ w.length := Nat.mul_le_mul_left _ hf
  have hle : (9 : Nat) * 3 ^ w.length <= (w.length + 9) * 3 ^ w.length := Nat.mul_le_mul_right _ (by omega : (9 : Nat) <= w.length + 9)
  exact Nat.le_trans h9 hle
theorem presub_no_capviol623 : forall (w : List Nat), PreSub619 0 0 w -> ¬ ((w.length + 9) * 3 ^ w.length < 9 * 2 ^ w.sum) := by
  intro w h hv
  have hc := presub_cap_always623 w h
  omega
theorem presub_to_preproper_aux623 : forall (w : List Nat) (A L : Nat), PreSub619 A L w -> PreProper623 A L w := by
  intro w
  induction w with
  | nil => intro A L h; exact True.intro
  | cons a as ih =>
    intro A L h
    obtain ⟨h0, hr⟩ := h
    exact ⟨h0, ih (A + a) (L + 1) hr⟩
theorem preproper_bound623 : forall (w : List Nat) (A L : Nat), PreProper623 A L w -> 3 * (2 ^ A * Sfun616 w) <= w.length * 3 ^ (L + w.length) := by
  intro w
  induction w with
  | nil =>
    intro A L h
    show 3 * (2 ^ A * 0) <= 0 * 3 ^ (L + 0)
    rw [Nat.mul_zero, Nat.mul_zero, Nat.zero_mul]
    exact Nat.le_refl 0
  | cons a as ih =>
    intro A L h
    obtain ⟨h0, hr⟩ := h
    have ih' := ih (A + a) (L + 1) hr
    have hlen : (a :: as).length = as.length + 1 := by simp [List.length_cons]
    have hexp : L + (as.length + 1) = (L + 1) + as.length := by omega
    have hpow2 : (2 : Nat) ^ (A + a) = 2 ^ A * 2 ^ a := Nat.pow_add _ _ _
    have h3a : (3 : Nat) ^ ((L + 1) + as.length) = 3 ^ L * 3 ^ as.length * 3 := by
      have e : (L + 1) + as.length = L + as.length + 1 := by omega
      rw [e]
      have hh := Nat.pow_add (3 : Nat) (L + as.length) 1
      have h1' : (3 : Nat) ^ 1 = 3 := rfl
      rw [h1'] at hh
      have hpa : (3 : Nat) ^ (L + as.length) = 3 ^ L * 3 ^ as.length := Nat.pow_add _ _ _
      rw [hpa] at hh
      exact hh
    have hfirst : 3 * (2 ^ A * 3 ^ as.length) <= 3 ^ ((L + 1) + as.length) := by
      rw [h3a]
      have hm : 2 ^ A * 3 ^ as.length <= 3 ^ L * 3 ^ as.length := Nat.mul_le_mul_right _ h0
      omega
    have e1 : 2 ^ A * (2 ^ a * Sfun616 as) = (2 ^ A * 2 ^ a) * Sfun616 as := (Nat.mul_assoc _ _ _).symm
    have hdecomp : 3 * (2 ^ A * Sfun616 (a :: as)) = 3 * (2 ^ A * 3 ^ as.length) + 3 * (2 ^ (A + a) * Sfun616 as) := by
      first
        | rw [Sfun616, hpow2, Nat.mul_add, e1, Nat.mul_add]
        | rw [Sfun616, hpow2, Nat.mul_add, Nat.mul_add, e1]
        | rw [Sfun616, hpow2, Nat.mul_add, e1]
    rw [hlen, hexp, hdecomp]
    have hrhs : (as.length + 1) * 3 ^ ((L + 1) + as.length) = as.length * 3 ^ ((L + 1) + as.length) + 3 ^ ((L + 1) + as.length) := by
      rw [Nat.add_mul, Nat.one_mul]
    rw [hrhs, Nat.add_comm (as.length * 3 ^ ((L + 1) + as.length)) _]
    exact Nat.add_le_add hfirst ih'
theorem preproper_prune623 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> 3 <= n -> (w.length + 9) * 3 ^ w.length < 9 * 2 ^ w.sum -> iterA616 w n < n := by
  intro w n h hpre hn hv
  have hb := preproper_bound623 w 0 0 hpre
  have hb2 : 3 * Sfun616 w <= w.length * 3 ^ w.length := by
    have h20 : (2 : Nat) ^ 0 = 1 := rfl
    rw [h20, Nat.one_mul, Nat.zero_add] at hb
    exact hb
  exact prune618 w n h hn hb2 hv
theorem preproper_example623 : PreProper623 0 0 [2] ∧ (([2] : List Nat).length + 9) * 3 ^ ([2] : List Nat).length < 9 * 2 ^ ([2] : List Nat).sum := by
  constructor
  · exact ⟨by decide, True.intro⟩
  · decide

theorem pow2_le3_624 : forall m : Nat, 2 ^ m <= 3 -> m <= 1 := by
  intro m h
  cases m with
  | zero => omega
  | succ m' =>
    cases m' with
    | zero => omega
    | succ m'' =>
      have e : (2 : Nat) ^ (m'' + 2) = 4 * 2 ^ m'' := by
        rw [Nat.pow_add]
        have h4 : (2 : Nat) ^ 2 = 4 := rfl
        rw [h4, Nat.mul_comm]
      have h' : 2 ^ (m'' + 2) <= 3 := h
      rw [e] at h'
      have hpos : (1 : Nat) <= 2 ^ m'' := Nat.one_le_pow m'' 2 (by decide)
      have hge : 4 * 1 <= 4 * 2 ^ m'' := Nat.mul_le_mul_left 4 hpos
      omega
theorem pow2_le15_624 : forall m : Nat, 2 ^ m <= 15 -> m <= 3 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          have e : (2 : Nat) ^ (m4 + 4) = 16 * 2 ^ m4 := by
            rw [Nat.pow_add]
            have h16 : (2 : Nat) ^ 4 = 16 := rfl
            rw [h16, Nat.mul_comm]
          have h' : 2 ^ (m4 + 4) <= 15 := h
          rw [e] at h'
          have hpos : (1 : Nat) <= 2 ^ m4 := Nat.one_le_pow m4 2 (by decide)
          have hge : 16 * 1 <= 16 * 2 ^ m4 := Nat.mul_le_mul_left 16 hpos
          omega
theorem residual_len1_624 : forall a : Nat, 1 <= a -> 9 * 2 ^ ([a] : List Nat).sum <= (([a] : List Nat).length + 9) * 3 ^ ([a] : List Nat).length -> [a] = [1] := by
  intro a ha hcap
  have hs : ([a] : List Nat).sum = a := rfl
  have hl : ([a] : List Nat).length = 1 := rfl
  rw [hs, hl] at hcap
  have h3 : (3 : Nat) ^ 1 = 3 := rfl
  rw [h3] at hcap
  have hle : 2 ^ a <= 3 := by omega
  have hm := pow2_le3_624 a hle
  have haa : a = 1 := by omega
  rw [haa]
theorem residual_len2_624 : forall a b : Nat, 1 <= a -> 1 <= b -> PreProper623 0 0 [a, b] -> 9 * 2 ^ ([a, b] : List Nat).sum <= (([a, b] : List Nat).length + 9) * 3 ^ ([a, b] : List Nat).length -> [a, b] = [1, 1] ∨ [a, b] = [1, 2] := by
  intro a b ha hb hpre hcap
  have hs : ([a, b] : List Nat).sum = a + b := rfl
  have hl : ([a, b] : List Nat).length = 2 := rfl
  rw [hs, hl] at hcap
  have h9 : (3 : Nat) ^ 2 = 9 := rfl
  rw [h9] at hcap
  have hle15 : 2 ^ (a + b) <= 15 := by omega
  have hsum := pow2_le15_624 (a + b) hle15
  obtain ⟨h0, hr⟩ := hpre
  obtain ⟨h1, hr2⟩ := hr
  have ha2 : 2 ^ a <= 3 := by
    have e1 : (0 : Nat) + a = a := by omega
    have e2 : (0 : Nat) + 1 = 1 := by omega
    rw [e1, e2] at h1
    have h3 : (3 : Nat) ^ 1 = 3 := rfl
    rw [h3] at h1
    exact h1
  have ha1 := pow2_le3_624 a ha2
  have haa : a = 1 := by omega
  have hb2 : b <= 2 := by omega
  subst haa
  cases b with
  | zero => exact absurd hb (by decide)
  | succ b' =>
    cases b' with
    | zero => exact Or.inl (by decide)
    | succ b'' =>
      cases b'' with
      | zero => exact Or.inr (by decide)
      | succ b''' =>
        have hf : False := by omega
        exact hf.elim
theorem band2_classify624 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> (forall a, a ∈ w -> 1 <= a) -> (w.length = 1 ∨ w.length = 2) -> 3 <= n -> iterA616 w n < n ∨ w = [1] ∨ w = [1, 1] ∨ w = [1, 2] := by
  intro w n hex hpre hmem hlen hn
  cases w with
  | nil =>
    have hf : False := by
      cases hlen with
      | inl h => simp at h
      | inr h => simp at h
    exact hf.elim
  | cons a as =>
    cases as with
    | nil =>
      by_cases hv : (([a] : List Nat).length + 9) * 3 ^ ([a] : List Nat).length < 9 * 2 ^ ([a] : List Nat).sum
      · exact Or.inl (preproper_prune623 [a] n hex hpre hn hv)
      · have hcap : 9 * 2 ^ ([a] : List Nat).sum <= (([a] : List Nat).length + 9) * 3 ^ ([a] : List Nat).length := by omega
        have ha : 1 <= a := hmem a (by simp)
        have hw := residual_len1_624 a ha hcap
        exact Or.inr (Or.inl hw)
    | cons b bs =>
      cases bs with
      | nil =>
        by_cases hv : (([a, b] : List Nat).length + 9) * 3 ^ ([a, b] : List Nat).length < 9 * 2 ^ ([a, b] : List Nat).sum
        · exact Or.inl (preproper_prune623 [a, b] n hex hpre hn hv)
        · have hcap : 9 * 2 ^ ([a, b] : List Nat).sum <= (([a, b] : List Nat).length + 9) * 3 ^ ([a, b] : List Nat).length := by omega
          have ha : 1 <= a := hmem a (by simp)
          have hb : 1 <= b := hmem b (by simp)
          have hw := residual_len2_624 a b ha hb hpre hcap
          cases hw with
          | inl h => exact Or.inr (Or.inr (Or.inl h))
          | inr h => exact Or.inr (Or.inr (Or.inr h))
      | cons c cs =>
        have hf : False := by
          have e : (a :: b :: c :: cs).length = cs.length + 3 := rfl
          cases hlen with
          | inl h => rw [e] at h; omega
          | inr h => rw [e] at h; omega
        exact hf.elim

theorem pow2_le36_625 : forall m : Nat, 2 ^ m <= 36 -> m <= 5 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            cases m5 with
            | zero => omega
            | succ m6 =>
              have e : (2 : Nat) ^ (m6 + 6) = 64 * 2 ^ m6 := by
                rw [Nat.pow_add]
                have h64 : (2 : Nat) ^ 6 = 64 := rfl
                rw [h64, Nat.mul_comm]
              have h' : 2 ^ (m6 + 6) <= 36 := h
              rw [e] at h'
              have hpos : (1 : Nat) <= 2 ^ m6 := Nat.one_le_pow m6 2 (by decide)
              have hge : 64 * 1 <= 64 * 2 ^ m6 := Nat.mul_le_mul_left 64 hpos
              omega
theorem pow2_le9_625 : forall m : Nat, 2 ^ m <= 9 -> m <= 3 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          have e : (2 : Nat) ^ (m4 + 4) = 16 * 2 ^ m4 := by
            rw [Nat.pow_add]
            have h16 : (2 : Nat) ^ 4 = 16 := rfl
            rw [h16, Nat.mul_comm]
          have h' : 2 ^ (m4 + 4) <= 9 := h
          rw [e] at h'
          have hpos : (1 : Nat) <= 2 ^ m4 := Nat.one_le_pow m4 2 (by decide)
          have hge : 16 * 1 <= 16 * 2 ^ m4 := Nat.mul_le_mul_left 16 hpos
          omega
theorem residual_len3_625 : forall a b c : Nat, 1 <= a -> 1 <= b -> 1 <= c -> PreProper623 0 0 [a, b, c] -> 9 * 2 ^ ([a, b, c] : List Nat).sum <= (([a, b, c] : List Nat).length + 9) * 3 ^ ([a, b, c] : List Nat).length -> [a, b, c] = [1, 1, 1] ∨ [a, b, c] = [1, 1, 2] ∨ [a, b, c] = [1, 1, 3] ∨ [a, b, c] = [1, 2, 1] ∨ [a, b, c] = [1, 2, 2] := by
  intro a b c ha hb hc hpre hcap
  have hs : ([a, b, c] : List Nat).sum = a + (b + c) := rfl
  have hl : ([a, b, c] : List Nat).length = 3 := rfl
  rw [hs, hl] at hcap
  have h27 : (3 : Nat) ^ 3 = 27 := rfl
  rw [h27] at hcap
  have hle36 : 2 ^ (a + (b + c)) <= 36 := by omega
  have hsum := pow2_le36_625 (a + (b + c)) hle36
  obtain ⟨h0, hr⟩ := hpre
  obtain ⟨h1, hr2⟩ := hr
  obtain ⟨h2, hr3⟩ := hr2
  have ha2 : 2 ^ a <= 3 := by
    have e1 : (0 : Nat) + a = a := by omega
    have e2 : (0 : Nat) + 1 = 1 := by omega
    rw [e1, e2] at h1
    have h3 : (3 : Nat) ^ 1 = 3 := rfl
    rw [h3] at h1
    exact h1
  have ha1 := pow2_le3_624 a ha2
  have haa : a = 1 := by omega
  have hab9 : 2 ^ (a + b) <= 9 := by
    have e1 : (0 : Nat) + a + b = a + b := by omega
    have e2 : (0 : Nat) + 1 + 1 = 2 := by omega
    rw [e1, e2] at h2
    have h9 : (3 : Nat) ^ 2 = 9 := rfl
    rw [h9] at h2
    exact h2
  have hab := pow2_le9_625 (a + b) hab9
  have hb2 : b = 1 ∨ b = 2 := by omega
  subst haa
  cases hb2 with
  | inl hb1 =>
    subst hb1
    have hc3 : c = 1 ∨ c = 2 ∨ c = 3 := by omega
    cases hc3 with
    | inl hc1 => subst hc1; exact Or.inl rfl
    | inr hcr =>
      cases hcr with
      | inl hc2 => subst hc2; exact Or.inr (Or.inl rfl)
      | inr hc3v => subst hc3v; exact Or.inr (Or.inr (Or.inl rfl))
  | inr hb2v =>
    subst hb2v
    have hc2 : c = 1 ∨ c = 2 := by omega
    cases hc2 with
    | inl hc1 => subst hc1; exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
    | inr hc2v => subst hc2v; exact Or.inr (Or.inr (Or.inr (Or.inr rfl)))
theorem band3_classify625 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> (forall a, a ∈ w -> 1 <= a) -> w.length = 3 -> 3 <= n -> iterA616 w n < n ∨ w = [1, 1, 1] ∨ w = [1, 1, 2] ∨ w = [1, 1, 3] ∨ w = [1, 2, 1] ∨ w = [1, 2, 2] := by
  intro w n hex hpre hmem hlen hn
  cases w with
  | nil =>
    have hf : False := by simp at hlen
    exact hf.elim
  | cons a as =>
    cases as with
    | nil =>
      have hf : False := by
        have e : ([a] : List Nat).length = 1 := rfl
        rw [e] at hlen; omega
      exact hf.elim
    | cons b bs =>
      cases bs with
      | nil =>
        have hf : False := by
          have e : ([a, b] : List Nat).length = 2 := rfl
          rw [e] at hlen; omega
        exact hf.elim
      | cons c cs =>
        cases cs with
        | nil =>
          by_cases hv : (([a, b, c] : List Nat).length + 9) * 3 ^ ([a, b, c] : List Nat).length < 9 * 2 ^ ([a, b, c] : List Nat).sum
          · exact Or.inl (preproper_prune623 [a, b, c] n hex hpre hn hv)
          · have hcap : 9 * 2 ^ ([a, b, c] : List Nat).sum <= (([a, b, c] : List Nat).length + 9) * 3 ^ ([a, b, c] : List Nat).length := by omega
            have ha : 1 <= a := hmem a (by simp)
            have hb : 1 <= b := hmem b (by simp)
            have hc : 1 <= c := hmem c (by simp)
            have hw := residual_len3_625 a b c ha hb hc hpre hcap
            cases hw with
            | inl h => exact Or.inr (Or.inl h)
            | inr hr =>
              cases hr with
              | inl h => exact Or.inr (Or.inr (Or.inl h))
              | inr hr2 =>
                cases hr2 with
                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inl h)))
                | inr hr3 =>
                  cases hr3 with
                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
                  | inr h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))
        | cons d ds =>
          have hf : False := by
            have e : (a :: b :: c :: d :: ds).length = ds.length + 4 := rfl
            rw [e] at hlen; omega
          exact hf.elim

theorem pow2_le117_626 : forall m : Nat, 2 ^ m <= 117 -> m <= 6 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            cases m5 with
            | zero => omega
            | succ m6 =>
              cases m6 with
              | zero => omega
              | succ m7 =>
                have e : (2 : Nat) ^ (m7 + 7) = 128 * 2 ^ m7 := by
                  rw [Nat.pow_add]
                  have h128 : (2 : Nat) ^ 7 = 128 := rfl
                  rw [h128, Nat.mul_comm]
                have h' : 2 ^ (m7 + 7) <= 117 := h
                rw [e] at h'
                have hpos : (1 : Nat) <= 2 ^ m7 := Nat.one_le_pow m7 2 (by decide)
                have hge : 128 * 1 <= 128 * 2 ^ m7 := Nat.mul_le_mul_left 128 hpos
                omega
theorem pow2_le27_626 : forall m : Nat, 2 ^ m <= 27 -> m <= 4 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            have e : (2 : Nat) ^ (m5 + 5) = 32 * 2 ^ m5 := by
              rw [Nat.pow_add]
              have h32 : (2 : Nat) ^ 5 = 32 := rfl
              rw [h32, Nat.mul_comm]
            have h' : 2 ^ (m5 + 5) <= 27 := h
            rw [e] at h'
            have hpos : (1 : Nat) <= 2 ^ m5 := Nat.one_le_pow m5 2 (by decide)
            have hge : 32 * 1 <= 32 * 2 ^ m5 := Nat.mul_le_mul_left 32 hpos
            omega
theorem residual_len4_626 : forall a b c d : Nat, 1 <= a -> 1 <= b -> 1 <= c -> 1 <= d -> PreProper623 0 0 [a, b, c, d] -> 9 * 2 ^ ([a, b, c, d] : List Nat).sum <= (([a, b, c, d] : List Nat).length + 9) * 3 ^ ([a, b, c, d] : List Nat).length -> [a, b, c, d] = [1, 1, 1, 1] ∨ [a, b, c, d] = [1, 1, 1, 2] ∨ [a, b, c, d] = [1, 1, 1, 3] ∨ [a, b, c, d] = [1, 1, 2, 1] ∨ [a, b, c, d] = [1, 1, 2, 2] ∨ [a, b, c, d] = [1, 2, 1, 1] ∨ [a, b, c, d] = [1, 2, 1, 2] := by
  intro a b c d ha hb hc hd hpre hcap
  have hs : ([a, b, c, d] : List Nat).sum = a + (b + (c + d)) := rfl
  have hl : ([a, b, c, d] : List Nat).length = 4 := rfl
  rw [hs, hl] at hcap
  have h81 : (3 : Nat) ^ 4 = 81 := rfl
  rw [h81] at hcap
  have hle117 : 2 ^ (a + (b + (c + d))) <= 117 := by omega
  have hsum := pow2_le117_626 (a + (b + (c + d))) hle117
  obtain ⟨h0, hr⟩ := hpre
  obtain ⟨h1, hr2⟩ := hr
  obtain ⟨h2, hr3⟩ := hr2
  obtain ⟨h3, hr4⟩ := hr3
  have ha2 : 2 ^ a <= 3 := by
    have e1 : (0 : Nat) + a = a := by omega
    have e2 : (0 : Nat) + 1 = 1 := by omega
    rw [e1, e2] at h1
    have h3v : (3 : Nat) ^ 1 = 3 := rfl
    rw [h3v] at h1
    exact h1
  have ha1 := pow2_le3_624 a ha2
  have haa : a = 1 := by omega
  have hab9 : 2 ^ (a + b) <= 9 := by
    have e1 : (0 : Nat) + a + b = a + b := by omega
    have e2 : (0 : Nat) + 1 + 1 = 2 := by omega
    rw [e1, e2] at h2
    have h9 : (3 : Nat) ^ 2 = 9 := rfl
    rw [h9] at h2
    exact h2
  have hab := pow2_le9_625 (a + b) hab9
  have habc27 : 2 ^ (a + b + c) <= 27 := by
    have e1 : (0 : Nat) + a + b + c = a + b + c := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 = 3 := by omega
    rw [e1, e2] at h3
    have h27 : (3 : Nat) ^ 3 = 27 := rfl
    rw [h27] at h3
    exact h3
  have habc := pow2_le27_626 (a + b + c) habc27
  have hb2 : b = 1 ∨ b = 2 := by omega
  subst haa
  cases hb2 with
  | inl hb1 =>
    subst hb1
    have hc2 : c = 1 ∨ c = 2 := by omega
    cases hc2 with
    | inl hc1 =>
      subst hc1
      have hd3 : d = 1 ∨ d = 2 ∨ d = 3 := by omega
      cases hd3 with
      | inl hd1 => subst hd1; exact Or.inl rfl
      | inr hdr =>
        cases hdr with
        | inl hd2 => subst hd2; exact Or.inr (Or.inl rfl)
        | inr hd3v => subst hd3v; exact Or.inr (Or.inr (Or.inl rfl))
    | inr hc2v =>
      subst hc2v
      have hd2 : d = 1 ∨ d = 2 := by omega
      cases hd2 with
      | inl hd1 => subst hd1; exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      | inr hd2v => subst hd2v; exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
  | inr hb2v =>
    subst hb2v
    have hc1 : c = 1 := by omega
    subst hc1
    have hd2 : d = 1 ∨ d = 2 := by omega
    cases hd2 with
    | inl hd1 => subst hd1; exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))
    | inr hd2v => subst hd2v; exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl)))))
theorem band4_classify626 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> (forall a, a ∈ w -> 1 <= a) -> w.length = 4 -> 3 <= n -> iterA616 w n < n ∨ w = [1, 1, 1, 1] ∨ w = [1, 1, 1, 2] ∨ w = [1, 1, 1, 3] ∨ w = [1, 1, 2, 1] ∨ w = [1, 1, 2, 2] ∨ w = [1, 2, 1, 1] ∨ w = [1, 2, 1, 2] := by
  intro w n hex hpre hmem hlen hn
  cases w with
  | nil =>
    have hf : False := by simp at hlen
    exact hf.elim
  | cons a as =>
    cases as with
    | nil =>
      have hf : False := by
        have e : ([a] : List Nat).length = 1 := rfl
        rw [e] at hlen; omega
      exact hf.elim
    | cons b bs =>
      cases bs with
      | nil =>
        have hf : False := by
          have e : ([a, b] : List Nat).length = 2 := rfl
          rw [e] at hlen; omega
        exact hf.elim
      | cons c cs =>
        cases cs with
        | nil =>
          have hf : False := by
            have e : ([a, b, c] : List Nat).length = 3 := rfl
            rw [e] at hlen; omega
          exact hf.elim
        | cons d ds =>
          cases ds with
          | nil =>
            by_cases hv : (([a, b, c, d] : List Nat).length + 9) * 3 ^ ([a, b, c, d] : List Nat).length < 9 * 2 ^ ([a, b, c, d] : List Nat).sum
            · exact Or.inl (preproper_prune623 [a, b, c, d] n hex hpre hn hv)
            · have hcap : 9 * 2 ^ ([a, b, c, d] : List Nat).sum <= (([a, b, c, d] : List Nat).length + 9) * 3 ^ ([a, b, c, d] : List Nat).length := by omega
              have ha : 1 <= a := hmem a (by simp)
              have hb : 1 <= b := hmem b (by simp)
              have hc : 1 <= c := hmem c (by simp)
              have hd : 1 <= d := hmem d (by simp)
              have hw := residual_len4_626 a b c d ha hb hc hd hpre hcap
              cases hw with
              | inl h => exact Or.inr (Or.inl h)
              | inr hr =>
                cases hr with
                | inl h => exact Or.inr (Or.inr (Or.inl h))
                | inr hr2 =>
                  cases hr2 with
                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inl h)))
                  | inr hr3 =>
                    cases hr3 with
                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
                    | inr hr4 =>
                      cases hr4 with
                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))
                      | inr hr5 =>
                        cases hr5 with
                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))
                        | inr h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))))
          | cons e es =>
            have hf : False := by
              have e2 : (a :: b :: c :: d :: e :: es).length = es.length + 5 := rfl
              rw [e2] at hlen; omega
            exact hf.elim

theorem pow2_le81_627 : forall m : Nat, 2 ^ m <= 81 -> m <= 6 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            cases m5 with
            | zero => omega
            | succ m6 =>
              cases m6 with
              | zero => omega
              | succ m7 =>
                have e : (2 : Nat) ^ (m7 + 7) = 128 * 2 ^ m7 := by
                  rw [Nat.pow_add]
                  have h128 : (2 : Nat) ^ 7 = 128 := rfl
                  rw [h128, Nat.mul_comm]
                have h' : 2 ^ (m7 + 7) <= 81 := h
                rw [e] at h'
                have hpos : (1 : Nat) <= 2 ^ m7 := Nat.one_le_pow m7 2 (by decide)
                have hge : 128 * 1 <= 128 * 2 ^ m7 := Nat.mul_le_mul_left 128 hpos
                omega
theorem pow2_le378_627 : forall m : Nat, 2 ^ m <= 378 -> m <= 8 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            cases m5 with
            | zero => omega
            | succ m6 =>
              cases m6 with
              | zero => omega
              | succ m7 =>
                cases m7 with
                | zero => omega
                | succ m8 =>
                  cases m8 with
                  | zero => omega
                  | succ m9 =>
                    have e : (2 : Nat) ^ (m9 + 9) = 512 * 2 ^ m9 := by
                      rw [Nat.pow_add]
                      have h512 : (2 : Nat) ^ 9 = 512 := rfl
                      rw [h512, Nat.mul_comm]
                    have h' : 2 ^ (m9 + 9) <= 378 := h
                    rw [e] at h'
                    have hpos : (1 : Nat) <= 2 ^ m9 := Nat.one_le_pow m9 2 (by decide)
                    have hge : 512 * 1 <= 512 * 2 ^ m9 := Nat.mul_le_mul_left 512 hpos
                    omega
theorem residual_len5_627 : forall a b c d e : Nat, 1 <= a -> 1 <= b -> 1 <= c -> 1 <= d -> 1 <= e -> PreProper623 0 0 [a, b, c, d, e] -> 9 * 2 ^ ([a, b, c, d, e] : List Nat).sum <= (([a, b, c, d, e] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e] : List Nat).length -> [a, b, c, d, e] = [1, 1, 1, 1, 1] ∨ [a, b, c, d, e] = [1, 1, 1, 1, 2] ∨ [a, b, c, d, e] = [1, 1, 1, 1, 3] ∨ [a, b, c, d, e] = [1, 1, 1, 1, 4] ∨ [a, b, c, d, e] = [1, 1, 1, 2, 1] ∨ [a, b, c, d, e] = [1, 1, 1, 2, 2] ∨ [a, b, c, d, e] = [1, 1, 1, 2, 3] ∨ [a, b, c, d, e] = [1, 1, 1, 3, 1] ∨ [a, b, c, d, e] = [1, 1, 1, 3, 2] ∨ [a, b, c, d, e] = [1, 1, 2, 1, 1] ∨ [a, b, c, d, e] = [1, 1, 2, 1, 2] ∨ [a, b, c, d, e] = [1, 1, 2, 1, 3] ∨ [a, b, c, d, e] = [1, 1, 2, 2, 1] ∨ [a, b, c, d, e] = [1, 1, 2, 2, 2] ∨ [a, b, c, d, e] = [1, 2, 1, 1, 1] ∨ [a, b, c, d, e] = [1, 2, 1, 1, 2] ∨ [a, b, c, d, e] = [1, 2, 1, 1, 3] ∨ [a, b, c, d, e] = [1, 2, 1, 2, 1] ∨ [a, b, c, d, e] = [1, 2, 1, 2, 2] := by
  intro a b c d e ha hb hc hd he hpre hcap
  have hs : ([a, b, c, d, e] : List Nat).sum = a + (b + (c + (d + e))) := rfl
  have hl : ([a, b, c, d, e] : List Nat).length = 5 := rfl
  rw [hs, hl] at hcap
  have h243 : (3 : Nat) ^ 5 = 243 := rfl
  rw [h243] at hcap
  have hle378 : 2 ^ (a + (b + (c + (d + e)))) <= 378 := by omega
  have hsum := pow2_le378_627 (a + (b + (c + (d + e)))) hle378
  obtain ⟨h0, hr⟩ := hpre
  obtain ⟨h1, hr2⟩ := hr
  obtain ⟨h2, hr3⟩ := hr2
  obtain ⟨h3, hr4⟩ := hr3
  obtain ⟨h4, hr5⟩ := hr4
  have ha2 : 2 ^ a <= 3 := by
    have e1 : (0 : Nat) + a = a := by omega
    have e2 : (0 : Nat) + 1 = 1 := by omega
    rw [e1, e2] at h1
    have h3v : (3 : Nat) ^ 1 = 3 := rfl
    rw [h3v] at h1
    exact h1
  have ha1 := pow2_le3_624 a ha2
  have haa : a = 1 := by omega
  have hab9 : 2 ^ (a + b) <= 9 := by
    have e1 : (0 : Nat) + a + b = a + b := by omega
    have e2 : (0 : Nat) + 1 + 1 = 2 := by omega
    rw [e1, e2] at h2
    have h9 : (3 : Nat) ^ 2 = 9 := rfl
    rw [h9] at h2
    exact h2
  have hab := pow2_le9_625 (a + b) hab9
  have habc27 : 2 ^ (a + b + c) <= 27 := by
    have e1 : (0 : Nat) + a + b + c = a + b + c := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 = 3 := by omega
    rw [e1, e2] at h3
    have h27 : (3 : Nat) ^ 3 = 27 := rfl
    rw [h27] at h3
    exact h3
  have habc := pow2_le27_626 (a + b + c) habc27
  have habcd81 : 2 ^ (a + b + c + d) <= 81 := by
    have e1 : (0 : Nat) + a + b + c + d = a + b + c + d := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 + 1 = 4 := by omega
    rw [e1, e2] at h4
    have h81 : (3 : Nat) ^ 4 = 81 := rfl
    rw [h81] at h4
    exact h4
  have habcd := pow2_le81_627 (a + b + c + d) habcd81
  subst haa
  have hbx0 : b = 1 ∨ b = 2 := by omega
  cases hbx0 with
  | inl hbv1 =>
    subst hbv1
    have hcx1 : c = 1 ∨ c = 2 := by omega
    cases hcx1 with
    | inl hcv1 =>
      subst hcv1
      have hdx2 : d = 1 ∨ d = 2 ∨ d = 3 := by omega
      cases hdx2 with
      | inl hdv1 =>
        subst hdv1
        have hex3 : e = 1 ∨ e = 2 ∨ e = 3 ∨ e = 4 := by omega
        cases hex3 with
        | inl hev1 =>
          subst hev1
          exact Or.inl rfl
        | inr her1 =>
          cases her1 with
          | inl hev2 =>
            subst hev2
            exact Or.inr (Or.inl rfl)
          | inr her2 =>
            cases her2 with
            | inl hev3 =>
              subst hev3
              exact Or.inr (Or.inr (Or.inl rfl))
            | inr her3 =>
              subst her3
              exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      | inr hdr1 =>
        cases hdr1 with
        | inl hdv2 =>
          subst hdv2
          have hex3 : e = 1 ∨ e = 2 ∨ e = 3 := by omega
          cases hex3 with
          | inl hev1 =>
            subst hev1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
          | inr her1 =>
            cases her1 with
            | inl hev2 =>
              subst hev2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))
            | inr her2 =>
              subst her2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))
        | inr hdr2 =>
          subst hdr2
          have hex3 : e = 1 ∨ e = 2 := by omega
          cases hex3 with
          | inl hev1 =>
            subst hev1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))
          | inr her1 =>
            subst her1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))
    | inr hcr1 =>
      subst hcr1
      have hdx2 : d = 1 ∨ d = 2 := by omega
      cases hdx2 with
      | inl hdv1 =>
        subst hdv1
        have hex3 : e = 1 ∨ e = 2 ∨ e = 3 := by omega
        cases hex3 with
        | inl hev1 =>
          subst hev1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))
        | inr her1 =>
          cases her1 with
          | inl hev2 =>
            subst hev2
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))
          | inr her2 =>
            subst her2
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))
      | inr hdr1 =>
        subst hdr1
        have hex3 : e = 1 ∨ e = 2 := by omega
        cases hex3 with
        | inl hev1 =>
          subst hev1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))
        | inr her1 =>
          subst her1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))
  | inr hbr1 =>
    subst hbr1
    have hcx1 : c = 1 := by omega
    subst hcx1
    have hdx2 : d = 1 ∨ d = 2 := by omega
    cases hdx2 with
    | inl hdv1 =>
      subst hdv1
      have hex3 : e = 1 ∨ e = 2 ∨ e = 3 := by omega
      cases hex3 with
      | inl hev1 =>
        subst hev1
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))
      | inr her1 =>
        cases her1 with
        | inl hev2 =>
          subst hev2
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))
        | inr her2 =>
          subst her2
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))
    | inr hdr1 =>
      subst hdr1
      have hex3 : e = 1 ∨ e = 2 := by omega
      cases hex3 with
      | inl hev1 =>
        subst hev1
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))
      | inr her1 =>
        subst her1
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (rfl))))))))))))))))))
theorem band5_classify627 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> (forall a, a ∈ w -> 1 <= a) -> w.length = 5 -> 3 <= n -> iterA616 w n < n ∨ w = [1, 1, 1, 1, 1] ∨ w = [1, 1, 1, 1, 2] ∨ w = [1, 1, 1, 1, 3] ∨ w = [1, 1, 1, 1, 4] ∨ w = [1, 1, 1, 2, 1] ∨ w = [1, 1, 1, 2, 2] ∨ w = [1, 1, 1, 2, 3] ∨ w = [1, 1, 1, 3, 1] ∨ w = [1, 1, 1, 3, 2] ∨ w = [1, 1, 2, 1, 1] ∨ w = [1, 1, 2, 1, 2] ∨ w = [1, 1, 2, 1, 3] ∨ w = [1, 1, 2, 2, 1] ∨ w = [1, 1, 2, 2, 2] ∨ w = [1, 2, 1, 1, 1] ∨ w = [1, 2, 1, 1, 2] ∨ w = [1, 2, 1, 1, 3] ∨ w = [1, 2, 1, 2, 1] ∨ w = [1, 2, 1, 2, 2] := by
  intro w n hex hpre hmem hlen hn
  cases w with
  | nil =>
    have hf : False := by simp at hlen
    exact hf.elim
  | cons a as =>
    cases as with
    | nil =>
      have hf : False := by
        have e : ([a] : List Nat).length = 1 := rfl
        rw [e] at hlen; omega
      exact hf.elim
    | cons b bs =>
      cases bs with
      | nil =>
        have hf : False := by
          have e : ([a, b] : List Nat).length = 2 := rfl
          rw [e] at hlen; omega
        exact hf.elim
      | cons c cs =>
        cases cs with
        | nil =>
          have hf : False := by
            have e : ([a, b, c] : List Nat).length = 3 := rfl
            rw [e] at hlen; omega
          exact hf.elim
        | cons d ds =>
          cases ds with
          | nil =>
            have hf : False := by
              have e : ([a, b, c, d] : List Nat).length = 4 := rfl
              rw [e] at hlen; omega
            exact hf.elim
          | cons e es =>
            cases es with
            | nil =>
              by_cases hv : (([a, b, c, d, e] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e] : List Nat).length < 9 * 2 ^ ([a, b, c, d, e] : List Nat).sum
              · exact Or.inl (preproper_prune623 [a, b, c, d, e] n hex hpre hn hv)
              · have hcap : 9 * 2 ^ ([a, b, c, d, e] : List Nat).sum <= (([a, b, c, d, e] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e] : List Nat).length := by omega
                have ha : 1 <= a := hmem a (by simp)
                have hb : 1 <= b := hmem b (by simp)
                have hc : 1 <= c := hmem c (by simp)
                have hd : 1 <= d := hmem d (by simp)
                have he : 1 <= e := hmem e (by simp)
                have hw := residual_len5_627 a b c d e ha hb hc hd he hpre hcap
                cases hw with
                | inl h => exact Or.inr (Or.inl h)
                | inr hr19 =>
                  cases hr19 with
                  | inl h => exact Or.inr (Or.inr (Or.inl h))
                  | inr hr18 =>
                    cases hr18 with
                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inl h)))
                    | inr hr17 =>
                      cases hr17 with
                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
                      | inr hr16 =>
                        cases hr16 with
                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))
                        | inr hr15 =>
                          cases hr15 with
                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))
                          | inr hr14 =>
                            cases hr14 with
                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))
                            | inr hr13 =>
                              cases hr13 with
                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))
                              | inr hr12 =>
                                cases hr12 with
                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))
                                | inr hr11 =>
                                  cases hr11 with
                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))
                                  | inr hr10 =>
                                    cases hr10 with
                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))
                                    | inr hr9 =>
                                      cases hr9 with
                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))
                                      | inr hr8 =>
                                        cases hr8 with
                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))
                                        | inr hr7 =>
                                          cases hr7 with
                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))
                                          | inr hr6 =>
                                            cases hr6 with
                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))
                                            | inr hr5 =>
                                              cases hr5 with
                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))
                                              | inr hr4 =>
                                                cases hr4 with
                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))
                                                | inr hr3 =>
                                                  cases hr3 with
                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))
                                                  | inr hr2 =>
                                                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (hr2)))))))))))))))))))
            | cons f fs =>
              have hf : False := by
                have e2 : (a :: b :: c :: d :: e :: f :: fs).length = fs.length + 6 := rfl
                rw [e2] at hlen; omega
              exact hf.elim

theorem pow2_le243_628 : forall m : Nat, 2 ^ m <= 243 -> m <= 7 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            cases m5 with
            | zero => omega
            | succ m6 =>
              cases m6 with
              | zero => omega
              | succ m7 =>
                cases m7 with
                | zero => omega
                | succ m8 =>
                  have e : (2 : Nat) ^ (m8 + 8) = 256 * 2 ^ m8 := by
                    rw [Nat.pow_add]
                    have h256 : (2 : Nat) ^ 8 = 256 := rfl
                    rw [h256, Nat.mul_comm]
                  have h' : 2 ^ (m8 + 8) <= 243 := h
                  rw [e] at h'
                  have hpos : (1 : Nat) <= 2 ^ m8 := Nat.one_le_pow m8 2 (by decide)
                  have hge : 256 * 1 <= 256 * 2 ^ m8 := Nat.mul_le_mul_left 256 hpos
                  omega

theorem pow2_le1215_628 : forall m : Nat, 2 ^ m <= 1215 -> m <= 10 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            cases m5 with
            | zero => omega
            | succ m6 =>
              cases m6 with
              | zero => omega
              | succ m7 =>
                cases m7 with
                | zero => omega
                | succ m8 =>
                  cases m8 with
                  | zero => omega
                  | succ m9 =>
                    cases m9 with
                    | zero => omega
                    | succ m10 =>
                      cases m10 with
                      | zero => omega
                      | succ m11 =>
                        have e : (2 : Nat) ^ (m11 + 11) = 2048 * 2 ^ m11 := by
                          rw [Nat.pow_add]
                          have h2048 : (2 : Nat) ^ 11 = 2048 := rfl
                          rw [h2048, Nat.mul_comm]
                        have h' : 2 ^ (m11 + 11) <= 1215 := h
                        rw [e] at h'
                        have hpos : (1 : Nat) <= 2 ^ m11 := Nat.one_le_pow m11 2 (by decide)
                        have hge : 2048 * 1 <= 2048 * 2 ^ m11 := Nat.mul_le_mul_left 2048 hpos
                        omega

theorem residual_len6_628 : forall a b c d e f : Nat, 1 <= a -> 1 <= b -> 1 <= c -> 1 <= d -> 1 <= e -> 1 <= f -> PreProper623 0 0 [a, b, c, d, e, f] -> 9 * 2 ^ ([a, b, c, d, e, f] : List Nat).sum <= (([a, b, c, d, e, f] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e, f] : List Nat).length -> [a, b, c, d, e, f] = [1, 1, 1, 1, 1, 1] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 1, 2] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 1, 3] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 1, 4] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 1, 5] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 2, 1] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 2, 2] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 2, 3] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 2, 4] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 3, 1] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 3, 2] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 3, 3] ∨ [a, b, c, d, e, f] = [1, 1, 1, 2, 1, 1] ∨ [a, b, c, d, e, f] = [1, 1, 1, 2, 1, 2] ∨ [a, b, c, d, e, f] = [1, 1, 1, 2, 1, 3] ∨ [a, b, c, d, e, f] = [1, 1, 1, 2, 1, 4] ∨ [a, b, c, d, e, f] = [1, 1, 1, 2, 2, 1] ∨ [a, b, c, d, e, f] = [1, 1, 1, 2, 2, 2] ∨ [a, b, c, d, e, f] = [1, 1, 1, 2, 2, 3] ∨ [a, b, c, d, e, f] = [1, 1, 1, 3, 1, 1] ∨ [a, b, c, d, e, f] = [1, 1, 1, 3, 1, 2] ∨ [a, b, c, d, e, f] = [1, 1, 1, 3, 1, 3] ∨ [a, b, c, d, e, f] = [1, 1, 2, 1, 1, 1] ∨ [a, b, c, d, e, f] = [1, 1, 2, 1, 1, 2] ∨ [a, b, c, d, e, f] = [1, 1, 2, 1, 1, 3] ∨ [a, b, c, d, e, f] = [1, 1, 2, 1, 1, 4] ∨ [a, b, c, d, e, f] = [1, 1, 2, 1, 2, 1] ∨ [a, b, c, d, e, f] = [1, 1, 2, 1, 2, 2] ∨ [a, b, c, d, e, f] = [1, 1, 2, 1, 2, 3] ∨ [a, b, c, d, e, f] = [1, 1, 2, 2, 1, 1] ∨ [a, b, c, d, e, f] = [1, 1, 2, 2, 1, 2] ∨ [a, b, c, d, e, f] = [1, 1, 2, 2, 1, 3] ∨ [a, b, c, d, e, f] = [1, 2, 1, 1, 1, 1] ∨ [a, b, c, d, e, f] = [1, 2, 1, 1, 1, 2] ∨ [a, b, c, d, e, f] = [1, 2, 1, 1, 1, 3] ∨ [a, b, c, d, e, f] = [1, 2, 1, 1, 1, 4] ∨ [a, b, c, d, e, f] = [1, 2, 1, 1, 2, 1] ∨ [a, b, c, d, e, f] = [1, 2, 1, 1, 2, 2] ∨ [a, b, c, d, e, f] = [1, 2, 1, 1, 2, 3] ∨ [a, b, c, d, e, f] = [1, 2, 1, 2, 1, 1] ∨ [a, b, c, d, e, f] = [1, 2, 1, 2, 1, 2] ∨ [a, b, c, d, e, f] = [1, 2, 1, 2, 1, 3] := by
  intro a b c d e f ha hb hc hd he hf hpre hcap
  have hs : ([a, b, c, d, e, f] : List Nat).sum = a + (b + (c + (d + (e + f)))) := rfl
  have hl : ([a, b, c, d, e, f] : List Nat).length = 6 := rfl
  rw [hs, hl] at hcap
  have h729 : (3 : Nat) ^ 6 = 729 := rfl
  rw [h729] at hcap
  have hle1215 : 2 ^ (a + (b + (c + (d + (e + f))))) <= 1215 := by omega
  have hsum := pow2_le1215_628 (a + (b + (c + (d + (e + f))))) hle1215
  obtain ⟨h0, hr⟩ := hpre
  obtain ⟨h1, hr2⟩ := hr
  obtain ⟨h2, hr3⟩ := hr2
  obtain ⟨h3, hr4⟩ := hr3
  obtain ⟨h4, hr5⟩ := hr4
  obtain ⟨h5, hr6⟩ := hr5
  have hha2bv : 2 ^ (a) <= 3 := by
    have e1 : (0 : Nat) + a = a := by omega
    have e2 : (0 : Nat) + 1 = 1 := by omega
    rw [e1, e2] at h1
    have hv : (3 : Nat) ^ 1 = 3 := rfl
    rw [hv] at h1
    exact h1
  have ha2b := pow2_le3_624 (a) hha2bv
  have hhabv : 2 ^ (a + b) <= 9 := by
    have e1 : (0 : Nat) + a + b = a + b := by omega
    have e2 : (0 : Nat) + 1 + 1 = 2 := by omega
    rw [e1, e2] at h2
    have hv : (3 : Nat) ^ 2 = 9 := rfl
    rw [hv] at h2
    exact h2
  have hab := pow2_le9_625 (a + b) hhabv
  have hhabcv : 2 ^ (a + b + c) <= 27 := by
    have e1 : (0 : Nat) + a + b + c = a + b + c := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 = 3 := by omega
    rw [e1, e2] at h3
    have hv : (3 : Nat) ^ 3 = 27 := rfl
    rw [hv] at h3
    exact h3
  have habc := pow2_le27_626 (a + b + c) hhabcv
  have hhabcdv : 2 ^ (a + b + c + d) <= 81 := by
    have e1 : (0 : Nat) + a + b + c + d = a + b + c + d := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 + 1 = 4 := by omega
    rw [e1, e2] at h4
    have hv : (3 : Nat) ^ 4 = 81 := rfl
    rw [hv] at h4
    exact h4
  have habcd := pow2_le81_627 (a + b + c + d) hhabcdv
  have hhabcdev : 2 ^ (a + b + c + d + e) <= 243 := by
    have e1 : (0 : Nat) + a + b + c + d + e = a + b + c + d + e := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 + 1 + 1 = 5 := by omega
    rw [e1, e2] at h5
    have hv : (3 : Nat) ^ 5 = 243 := rfl
    rw [hv] at h5
    exact h5
  have habcde := pow2_le243_628 (a + b + c + d + e) hhabcdev
  have haa : a = 1 := by omega
  subst haa
  have hx1r : b = 1 ∨ b = 2 := by omega
  cases hx1r with
  | inl hv1r_1 =>
    subst hv1r_1
    have hx21 : c = 1 ∨ c = 2 := by omega
    cases hx21 with
    | inl hv21_1 =>
      subst hv21_1
      have hx31_1 : d = 1 ∨ d = 2 ∨ d = 3 := by omega
      cases hx31_1 with
      | inl hv31_1_1 =>
        subst hv31_1_1
        have hx41_1_1 : e = 1 ∨ e = 2 ∨ e = 3 := by omega
        cases hx41_1_1 with
        | inl hv41_1_1_1 =>
          subst hv41_1_1_1
          have hx51_1_1_1 : f = 1 ∨ f = 2 ∨ f = 3 ∨ f = 4 ∨ f = 5 := by omega
          cases hx51_1_1_1 with
          | inl hv51_1_1_1_1 =>
            subst hv51_1_1_1_1
            exact Or.inl rfl
          | inr hr51_1_1_1_0 =>
            cases hr51_1_1_1_0 with
            | inl hv51_1_1_1_2 =>
              subst hv51_1_1_1_2
              exact Or.inr (Or.inl rfl)
            | inr hr51_1_1_1_1 =>
              cases hr51_1_1_1_1 with
              | inl hv51_1_1_1_3 =>
                subst hv51_1_1_1_3
                exact Or.inr (Or.inr (Or.inl rfl))
              | inr hr51_1_1_1_2 =>
                cases hr51_1_1_1_2 with
                | inl hv51_1_1_1_4 =>
                  subst hv51_1_1_1_4
                  exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
                | inr hr51_1_1_1_3 =>
                  subst hr51_1_1_1_3
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
        | inr hr41_1_1_0 =>
          cases hr41_1_1_0 with
          | inl hv41_1_1_2 =>
            subst hv41_1_1_2
            have hx51_1_1_2 : f = 1 ∨ f = 2 ∨ f = 3 ∨ f = 4 := by omega
            cases hx51_1_1_2 with
            | inl hv51_1_1_2_1 =>
              subst hv51_1_1_2_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))
            | inr hr51_1_1_2_0 =>
              cases hr51_1_1_2_0 with
              | inl hv51_1_1_2_2 =>
                subst hv51_1_1_2_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))
              | inr hr51_1_1_2_1 =>
                cases hr51_1_1_2_1 with
                | inl hv51_1_1_2_3 =>
                  subst hv51_1_1_2_3
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))
                | inr hr51_1_1_2_2 =>
                  subst hr51_1_1_2_2
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))
          | inr hr41_1_1_1 =>
            subst hr41_1_1_1
            have hx51_1_1_3 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
            cases hx51_1_1_3 with
            | inl hv51_1_1_3_1 =>
              subst hv51_1_1_3_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))
            | inr hr51_1_1_3_0 =>
              cases hr51_1_1_3_0 with
              | inl hv51_1_1_3_2 =>
                subst hv51_1_1_3_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))
              | inr hr51_1_1_3_1 =>
                subst hr51_1_1_3_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))
      | inr hr31_1_0 =>
        cases hr31_1_0 with
        | inl hv31_1_2 =>
          subst hv31_1_2
          have hx41_1_2 : e = 1 ∨ e = 2 := by omega
          cases hx41_1_2 with
          | inl hv41_1_2_1 =>
            subst hv41_1_2_1
            have hx51_1_2_1 : f = 1 ∨ f = 2 ∨ f = 3 ∨ f = 4 := by omega
            cases hx51_1_2_1 with
            | inl hv51_1_2_1_1 =>
              subst hv51_1_2_1_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))
            | inr hr51_1_2_1_0 =>
              cases hr51_1_2_1_0 with
              | inl hv51_1_2_1_2 =>
                subst hv51_1_2_1_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))
              | inr hr51_1_2_1_1 =>
                cases hr51_1_2_1_1 with
                | inl hv51_1_2_1_3 =>
                  subst hv51_1_2_1_3
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))
                | inr hr51_1_2_1_2 =>
                  subst hr51_1_2_1_2
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))
          | inr hr41_1_2_0 =>
            subst hr41_1_2_0
            have hx51_1_2_2 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
            cases hx51_1_2_2 with
            | inl hv51_1_2_2_1 =>
              subst hv51_1_2_2_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))
            | inr hr51_1_2_2_0 =>
              cases hr51_1_2_2_0 with
              | inl hv51_1_2_2_2 =>
                subst hv51_1_2_2_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))
              | inr hr51_1_2_2_1 =>
                subst hr51_1_2_2_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))
        | inr hr31_1_1 =>
          subst hr31_1_1
          have hx41_1_3 : e = 1 := by omega
          subst hx41_1_3
          have hx51_1_3_1 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
          cases hx51_1_3_1 with
          | inl hv51_1_3_1_1 =>
            subst hv51_1_3_1_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))
          | inr hr51_1_3_1_0 =>
            cases hr51_1_3_1_0 with
            | inl hv51_1_3_1_2 =>
              subst hv51_1_3_1_2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))
            | inr hr51_1_3_1_1 =>
              subst hr51_1_3_1_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))
    | inr hr21_0 =>
      subst hr21_0
      have hx31_2 : d = 1 ∨ d = 2 := by omega
      cases hx31_2 with
      | inl hv31_2_1 =>
        subst hv31_2_1
        have hx41_2_1 : e = 1 ∨ e = 2 := by omega
        cases hx41_2_1 with
        | inl hv41_2_1_1 =>
          subst hv41_2_1_1
          have hx51_2_1_1 : f = 1 ∨ f = 2 ∨ f = 3 ∨ f = 4 := by omega
          cases hx51_2_1_1 with
          | inl hv51_2_1_1_1 =>
            subst hv51_2_1_1_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))
          | inr hr51_2_1_1_0 =>
            cases hr51_2_1_1_0 with
            | inl hv51_2_1_1_2 =>
              subst hv51_2_1_1_2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))
            | inr hr51_2_1_1_1 =>
              cases hr51_2_1_1_1 with
              | inl hv51_2_1_1_3 =>
                subst hv51_2_1_1_3
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))
              | inr hr51_2_1_1_2 =>
                subst hr51_2_1_1_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))
        | inr hr41_2_1_0 =>
          subst hr41_2_1_0
          have hx51_2_1_2 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
          cases hx51_2_1_2 with
          | inl hv51_2_1_2_1 =>
            subst hv51_2_1_2_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))
          | inr hr51_2_1_2_0 =>
            cases hr51_2_1_2_0 with
            | inl hv51_2_1_2_2 =>
              subst hv51_2_1_2_2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))
            | inr hr51_2_1_2_1 =>
              subst hr51_2_1_2_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))
      | inr hr31_2_0 =>
        subst hr31_2_0
        have hx41_2_2 : e = 1 := by omega
        subst hx41_2_2
        have hx51_2_2_1 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
        cases hx51_2_2_1 with
        | inl hv51_2_2_1_1 =>
          subst hv51_2_2_1_1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))
        | inr hr51_2_2_1_0 =>
          cases hr51_2_2_1_0 with
          | inl hv51_2_2_1_2 =>
            subst hv51_2_2_1_2
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))
          | inr hr51_2_2_1_1 =>
            subst hr51_2_2_1_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))
  | inr hr1r_0 =>
    subst hr1r_0
    have hx22 : c = 1 := by omega
    subst hx22
    have hx32_1 : d = 1 ∨ d = 2 := by omega
    cases hx32_1 with
    | inl hv32_1_1 =>
      subst hv32_1_1
      have hx42_1_1 : e = 1 ∨ e = 2 := by omega
      cases hx42_1_1 with
      | inl hv42_1_1_1 =>
        subst hv42_1_1_1
        have hx52_1_1_1 : f = 1 ∨ f = 2 ∨ f = 3 ∨ f = 4 := by omega
        cases hx52_1_1_1 with
        | inl hv52_1_1_1_1 =>
          subst hv52_1_1_1_1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))
        | inr hr52_1_1_1_0 =>
          cases hr52_1_1_1_0 with
          | inl hv52_1_1_1_2 =>
            subst hv52_1_1_1_2
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))
          | inr hr52_1_1_1_1 =>
            cases hr52_1_1_1_1 with
            | inl hv52_1_1_1_3 =>
              subst hv52_1_1_1_3
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))
            | inr hr52_1_1_1_2 =>
              subst hr52_1_1_1_2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))
      | inr hr42_1_1_0 =>
        subst hr42_1_1_0
        have hx52_1_1_2 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
        cases hx52_1_1_2 with
        | inl hv52_1_1_2_1 =>
          subst hv52_1_1_2_1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))
        | inr hr52_1_1_2_0 =>
          cases hr52_1_1_2_0 with
          | inl hv52_1_1_2_2 =>
            subst hv52_1_1_2_2
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))
          | inr hr52_1_1_2_1 =>
            subst hr52_1_1_2_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))
    | inr hr32_1_0 =>
      subst hr32_1_0
      have hx42_1_2 : e = 1 := by omega
      subst hx42_1_2
      have hx52_1_2_1 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
      cases hx52_1_2_1 with
      | inl hv52_1_2_1_1 =>
        subst hv52_1_2_1_1
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))
      | inr hr52_1_2_1_0 =>
        cases hr52_1_2_1_0 with
        | inl hv52_1_2_1_2 =>
          subst hv52_1_2_1_2
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))
        | inr hr52_1_2_1_1 =>
          subst hr52_1_2_1_1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (rfl)))))))))))))))))))))))))))))))))))))))))
theorem band6_classify628 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> (forall a, a ∈ w -> 1 <= a) -> w.length = 6 -> 3 <= n -> iterA616 w n < n ∨ w = [1, 1, 1, 1, 1, 1] ∨ w = [1, 1, 1, 1, 1, 2] ∨ w = [1, 1, 1, 1, 1, 3] ∨ w = [1, 1, 1, 1, 1, 4] ∨ w = [1, 1, 1, 1, 1, 5] ∨ w = [1, 1, 1, 1, 2, 1] ∨ w = [1, 1, 1, 1, 2, 2] ∨ w = [1, 1, 1, 1, 2, 3] ∨ w = [1, 1, 1, 1, 2, 4] ∨ w = [1, 1, 1, 1, 3, 1] ∨ w = [1, 1, 1, 1, 3, 2] ∨ w = [1, 1, 1, 1, 3, 3] ∨ w = [1, 1, 1, 2, 1, 1] ∨ w = [1, 1, 1, 2, 1, 2] ∨ w = [1, 1, 1, 2, 1, 3] ∨ w = [1, 1, 1, 2, 1, 4] ∨ w = [1, 1, 1, 2, 2, 1] ∨ w = [1, 1, 1, 2, 2, 2] ∨ w = [1, 1, 1, 2, 2, 3] ∨ w = [1, 1, 1, 3, 1, 1] ∨ w = [1, 1, 1, 3, 1, 2] ∨ w = [1, 1, 1, 3, 1, 3] ∨ w = [1, 1, 2, 1, 1, 1] ∨ w = [1, 1, 2, 1, 1, 2] ∨ w = [1, 1, 2, 1, 1, 3] ∨ w = [1, 1, 2, 1, 1, 4] ∨ w = [1, 1, 2, 1, 2, 1] ∨ w = [1, 1, 2, 1, 2, 2] ∨ w = [1, 1, 2, 1, 2, 3] ∨ w = [1, 1, 2, 2, 1, 1] ∨ w = [1, 1, 2, 2, 1, 2] ∨ w = [1, 1, 2, 2, 1, 3] ∨ w = [1, 2, 1, 1, 1, 1] ∨ w = [1, 2, 1, 1, 1, 2] ∨ w = [1, 2, 1, 1, 1, 3] ∨ w = [1, 2, 1, 1, 1, 4] ∨ w = [1, 2, 1, 1, 2, 1] ∨ w = [1, 2, 1, 1, 2, 2] ∨ w = [1, 2, 1, 1, 2, 3] ∨ w = [1, 2, 1, 2, 1, 1] ∨ w = [1, 2, 1, 2, 1, 2] ∨ w = [1, 2, 1, 2, 1, 3] := by
  intro w n hex hpre hmem hlen hn
  cases w with
  | nil =>
    have hf : False := by simp at hlen
    exact hf.elim
  | cons a as =>
    cases as with
    | nil =>
      have hf : False := by
        have e : ([a] : List Nat).length = 1 := rfl
        rw [e] at hlen; omega
      exact hf.elim
    | cons b bs =>
      cases bs with
      | nil =>
        have hf : False := by
          have e : ([a, b] : List Nat).length = 2 := rfl
          rw [e] at hlen; omega
        exact hf.elim
      | cons c cs =>
        cases cs with
        | nil =>
          have hf : False := by
            have e : ([a, b, c] : List Nat).length = 3 := rfl
            rw [e] at hlen; omega
          exact hf.elim
        | cons d ds =>
          cases ds with
          | nil =>
            have hf : False := by
              have e : ([a, b, c, d] : List Nat).length = 4 := rfl
              rw [e] at hlen; omega
            exact hf.elim
          | cons e es =>
            cases es with
            | nil =>
              have hf : False := by
                have e : ([a, b, c, d, e] : List Nat).length = 5 := rfl
                rw [e] at hlen; omega
              exact hf.elim
            | cons f fs =>
              cases fs with
              | nil =>
                by_cases hv : (([a, b, c, d, e, f] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e, f] : List Nat).length < 9 * 2 ^ ([a, b, c, d, e, f] : List Nat).sum
                · exact Or.inl (preproper_prune623 [a, b, c, d, e, f] n hex hpre hn hv)
                · have hcap : 9 * 2 ^ ([a, b, c, d, e, f] : List Nat).sum <= (([a, b, c, d, e, f] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e, f] : List Nat).length := by omega
                  have ha : 1 <= a := hmem a (by simp)
                  have hb : 1 <= b := hmem b (by simp)
                  have hc : 1 <= c := hmem c (by simp)
                  have hd : 1 <= d := hmem d (by simp)
                  have he : 1 <= e := hmem e (by simp)
                  have hf : 1 <= f := hmem f (by simp)
                  have hw := residual_len6_628 a b c d e f ha hb hc hd he hf hpre hcap
                  cases hw with
                  | inl h => exact Or.inr (Or.inl h)
                  | inr hr42 =>
                    cases hr42 with
                    | inl h => exact Or.inr (Or.inr (Or.inl h))
                    | inr hr41 =>
                      cases hr41 with
                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inl h)))
                      | inr hr40 =>
                        cases hr40 with
                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
                        | inr hr39 =>
                          cases hr39 with
                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))
                          | inr hr38 =>
                            cases hr38 with
                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))
                            | inr hr37 =>
                              cases hr37 with
                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))
                              | inr hr36 =>
                                cases hr36 with
                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))
                                | inr hr35 =>
                                  cases hr35 with
                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))
                                  | inr hr34 =>
                                    cases hr34 with
                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))
                                    | inr hr33 =>
                                      cases hr33 with
                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))
                                      | inr hr32 =>
                                        cases hr32 with
                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))
                                        | inr hr31 =>
                                          cases hr31 with
                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))
                                          | inr hr30 =>
                                            cases hr30 with
                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))
                                            | inr hr29 =>
                                              cases hr29 with
                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))
                                              | inr hr28 =>
                                                cases hr28 with
                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))
                                                | inr hr27 =>
                                                  cases hr27 with
                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))
                                                  | inr hr26 =>
                                                    cases hr26 with
                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))
                                                    | inr hr25 =>
                                                      cases hr25 with
                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))
                                                      | inr hr24 =>
                                                        cases hr24 with
                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))
                                                        | inr hr23 =>
                                                          cases hr23 with
                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))
                                                          | inr hr22 =>
                                                            cases hr22 with
                                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))
                                                            | inr hr21 =>
                                                              cases hr21 with
                                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))
                                                              | inr hr20 =>
                                                                cases hr20 with
                                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))
                                                                | inr hr19 =>
                                                                  cases hr19 with
                                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))
                                                                  | inr hr18 =>
                                                                    cases hr18 with
                                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))
                                                                    | inr hr17 =>
                                                                      cases hr17 with
                                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))
                                                                      | inr hr16 =>
                                                                        cases hr16 with
                                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))
                                                                        | inr hr15 =>
                                                                          cases hr15 with
                                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))
                                                                          | inr hr14 =>
                                                                            cases hr14 with
                                                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))
                                                                            | inr hr13 =>
                                                                              cases hr13 with
                                                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))
                                                                              | inr hr12 =>
                                                                                cases hr12 with
                                                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))
                                                                                | inr hr11 =>
                                                                                  cases hr11 with
                                                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))
                                                                                  | inr hr10 =>
                                                                                    cases hr10 with
                                                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))
                                                                                    | inr hr9 =>
                                                                                      cases hr9 with
                                                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))
                                                                                      | inr hr8 =>
                                                                                        cases hr8 with
                                                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))
                                                                                        | inr hr7 =>
                                                                                          cases hr7 with
                                                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))
                                                                                          | inr hr6 =>
                                                                                            cases hr6 with
                                                                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))
                                                                                            | inr hr5 =>
                                                                                              cases hr5 with
                                                                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))
                                                                                              | inr hr4 =>
                                                                                                cases hr4 with
                                                                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))
                                                                                                | inr hr3 =>
                                                                                                  cases hr3 with
                                                                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))
                                                                                                  | inr h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (h))))))))))))))))))))))))))))))))))))))))))
              | cons g gs =>
                have hf : False := by
                  have e2 : (a :: b :: c :: d :: e :: f :: g :: gs).length = gs.length + 7 := rfl
                  rw [e2] at hlen; omega
                exact hf.elim
theorem pow2_le729_630 : forall m : Nat, 2 ^ m <= 729 -> m <= 9 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            cases m5 with
            | zero => omega
            | succ m6 =>
              cases m6 with
              | zero => omega
              | succ m7 =>
                cases m7 with
                | zero => omega
                | succ m8 =>
                  cases m8 with
                  | zero => omega
                  | succ m9 =>
                    cases m9 with
                    | zero => omega
                    | succ m10 =>
                      have e : (2 : Nat) ^ (m10 + 10) = 1024 * 2 ^ m10 := by
                        rw [Nat.pow_add]
                        have h1024 : (2 : Nat) ^ 10 = 1024 := rfl
                        rw [h1024, Nat.mul_comm]
                      have h' : 2 ^ (m10 + 10) <= 729 := h
                      rw [e] at h'
                      have hpos : (1 : Nat) <= 2 ^ m10 := Nat.one_le_pow m10 2 (by decide)
                      have hge : 1024 * 1 <= 1024 * 2 ^ m10 := Nat.mul_le_mul_left 1024 hpos
                      omega

theorem pow2_le3888_630 : forall m : Nat, 2 ^ m <= 3888 -> m <= 11 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            cases m5 with
            | zero => omega
            | succ m6 =>
              cases m6 with
              | zero => omega
              | succ m7 =>
                cases m7 with
                | zero => omega
                | succ m8 =>
                  cases m8 with
                  | zero => omega
                  | succ m9 =>
                    cases m9 with
                    | zero => omega
                    | succ m10 =>
                      cases m10 with
                      | zero => omega
                      | succ m11 =>
                        cases m11 with
                        | zero => omega
                        | succ m12 =>
                          have e : (2 : Nat) ^ (m12 + 12) = 4096 * 2 ^ m12 := by
                            rw [Nat.pow_add]
                            have h4096 : (2 : Nat) ^ 12 = 4096 := rfl
                            rw [h4096, Nat.mul_comm]
                          have h' : 2 ^ (m12 + 12) <= 3888 := h
                          rw [e] at h'
                          have hpos : (1 : Nat) <= 2 ^ m12 := Nat.one_le_pow m12 2 (by decide)
                          have hge : 4096 * 1 <= 4096 * 2 ^ m12 := Nat.mul_le_mul_left 4096 hpos
                          omega

theorem residual_len7_630 : forall a b c d e f g : Nat, 1 <= a -> 1 <= b -> 1 <= c -> 1 <= d -> 1 <= e -> 1 <= f -> 1 <= g -> PreProper623 0 0 [a, b, c, d, e, f, g] -> 9 * 2 ^ ([a, b, c, d, e, f, g] : List Nat).sum <= (([a, b, c, d, e, f, g] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e, f, g] : List Nat).length -> [a, b, c, d, e, f, g] = [1, 1, 1, 1, 1, 1, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 1, 1, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 1, 1, 3] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 1, 1, 4] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 1, 1, 5] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 1, 2, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 1, 2, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 1, 2, 3] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 1, 2, 4] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 1, 3, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 1, 3, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 1, 3, 3] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 1, 4, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 1, 4, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 2, 1, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 2, 1, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 2, 1, 3] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 2, 1, 4] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 2, 2, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 2, 2, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 2, 2, 3] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 2, 3, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 2, 3, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 3, 1, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 3, 1, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 3, 1, 3] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 3, 2, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 1, 3, 2, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 2, 1, 1, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 2, 1, 1, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 2, 1, 1, 3] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 2, 1, 1, 4] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 2, 1, 2, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 2, 1, 2, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 2, 1, 2, 3] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 2, 1, 3, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 2, 1, 3, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 2, 2, 1, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 2, 2, 1, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 2, 2, 1, 3] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 2, 2, 2, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 2, 2, 2, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 3, 1, 1, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 3, 1, 1, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 3, 1, 1, 3] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 3, 1, 2, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 1, 3, 1, 2, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 1, 1, 1, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 1, 1, 1, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 1, 1, 1, 3] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 1, 1, 1, 4] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 1, 1, 2, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 1, 1, 2, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 1, 1, 2, 3] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 1, 1, 3, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 1, 1, 3, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 1, 2, 1, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 1, 2, 1, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 1, 2, 1, 3] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 1, 2, 2, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 1, 2, 2, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 2, 1, 1, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 2, 1, 1, 2] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 2, 1, 1, 3] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 2, 1, 2, 1] ∨ [a, b, c, d, e, f, g] = [1, 1, 2, 2, 1, 2, 2] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 1, 1, 1, 1] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 1, 1, 1, 2] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 1, 1, 1, 3] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 1, 1, 1, 4] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 1, 1, 2, 1] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 1, 1, 2, 2] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 1, 1, 2, 3] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 1, 1, 3, 1] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 1, 1, 3, 2] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 1, 2, 1, 1] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 1, 2, 1, 2] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 1, 2, 1, 3] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 1, 2, 2, 1] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 1, 2, 2, 2] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 2, 1, 1, 1] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 2, 1, 1, 2] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 2, 1, 1, 3] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 2, 1, 2, 1] ∨ [a, b, c, d, e, f, g] = [1, 2, 1, 2, 1, 2, 2] := by
  intro a b c d e f g ha hb hc hd he hf hg hpre hcap
  have hs : ([a, b, c, d, e, f, g] : List Nat).sum = a + (b + (c + (d + (e + (f + (g)))))) := rfl
  have hl : ([a, b, c, d, e, f, g] : List Nat).length = 7 := rfl
  rw [hs, hl] at hcap
  have h2187 : (3 : Nat) ^ 7 = 2187 := rfl
  rw [h2187] at hcap
  have hle3888 : 2 ^ (a + (b + (c + (d + (e + (f + (g))))))) <= 3888 := by omega
  have hsum := pow2_le3888_630 (a + (b + (c + (d + (e + (f + (g))))))) hle3888
  obtain ⟨h0, hr⟩ := hpre
  obtain ⟨h1, hr2⟩ := hr
  obtain ⟨h2, hr3⟩ := hr2
  obtain ⟨h3, hr4⟩ := hr3
  obtain ⟨h4, hr5⟩ := hr4
  obtain ⟨h5, hr6⟩ := hr5
  obtain ⟨h6, hr7⟩ := hr6
  have hha2bv : 2 ^ (a) <= 3 := by
    have e1 : (0 : Nat) + a = a := by omega
    have e2 : (0 : Nat) + 1 = 1 := by omega
    rw [e1, e2] at h1
    have hv : (3 : Nat) ^ 1 = 3 := rfl
    rw [hv] at h1
    exact h1
  have ha2b := pow2_le3_624 (a) hha2bv
  have hhabv : 2 ^ (a + b) <= 9 := by
    have e1 : (0 : Nat) + a + b = a + b := by omega
    have e2 : (0 : Nat) + 1 + 1 = 2 := by omega
    rw [e1, e2] at h2
    have hv : (3 : Nat) ^ 2 = 9 := rfl
    rw [hv] at h2
    exact h2
  have hab := pow2_le9_625 (a + b) hhabv
  have hhabcv : 2 ^ (a + b + c) <= 27 := by
    have e1 : (0 : Nat) + a + b + c = a + b + c := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 = 3 := by omega
    rw [e1, e2] at h3
    have hv : (3 : Nat) ^ 3 = 27 := rfl
    rw [hv] at h3
    exact h3
  have habc := pow2_le27_626 (a + b + c) hhabcv
  have hhabcdv : 2 ^ (a + b + c + d) <= 81 := by
    have e1 : (0 : Nat) + a + b + c + d = a + b + c + d := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 + 1 = 4 := by omega
    rw [e1, e2] at h4
    have hv : (3 : Nat) ^ 4 = 81 := rfl
    rw [hv] at h4
    exact h4
  have habcd := pow2_le81_627 (a + b + c + d) hhabcdv
  have hhabcdev : 2 ^ (a + b + c + d + e) <= 243 := by
    have e1 : (0 : Nat) + a + b + c + d + e = a + b + c + d + e := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 + 1 + 1 = 5 := by omega
    rw [e1, e2] at h5
    have hv : (3 : Nat) ^ 5 = 243 := rfl
    rw [hv] at h5
    exact h5
  have habcde := pow2_le243_628 (a + b + c + d + e) hhabcdev
  have hhabcdefv : 2 ^ (a + b + c + d + e + f) <= 729 := by
    have e1 : (0 : Nat) + a + b + c + d + e + f = a + b + c + d + e + f := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 + 1 + 1 + 1 = 6 := by omega
    rw [e1, e2] at h6
    have hv : (3 : Nat) ^ 6 = 729 := rfl
    rw [hv] at h6
    exact h6
  have habcdef := pow2_le729_630 (a + b + c + d + e + f) hhabcdefv
  have haa : a = 1 := by omega
  subst haa
  have hx1r : b = 1 ∨ b = 2 := by omega
  cases hx1r with
  | inl hv1r_1 =>
    subst hv1r_1
    have hx21 : c = 1 ∨ c = 2 := by omega
    cases hx21 with
    | inl hv21_1 =>
      subst hv21_1
      have hx31_1 : d = 1 ∨ d = 2 ∨ d = 3 := by omega
      cases hx31_1 with
      | inl hv31_1_1 =>
        subst hv31_1_1
        have hx41_1_1 : e = 1 ∨ e = 2 ∨ e = 3 := by omega
        cases hx41_1_1 with
        | inl hv41_1_1_1 =>
          subst hv41_1_1_1
          have hx51_1_1_1 : f = 1 ∨ f = 2 ∨ f = 3 ∨ f = 4 := by omega
          cases hx51_1_1_1 with
          | inl hv51_1_1_1_1 =>
            subst hv51_1_1_1_1
            have hx61_1_1_1_1 : g = 1 ∨ g = 2 ∨ g = 3 ∨ g = 4 ∨ g = 5 := by omega
            cases hx61_1_1_1_1 with
            | inl hv61_1_1_1_1_1 =>
              subst hv61_1_1_1_1_1
              exact Or.inl rfl
            | inr hr61_1_1_1_1_0 =>
              cases hr61_1_1_1_1_0 with
              | inl hv61_1_1_1_1_2 =>
                subst hv61_1_1_1_1_2
                exact Or.inr (Or.inl rfl)
              | inr hr61_1_1_1_1_1 =>
                cases hr61_1_1_1_1_1 with
                | inl hv61_1_1_1_1_3 =>
                  subst hv61_1_1_1_1_3
                  exact Or.inr (Or.inr (Or.inl rfl))
                | inr hr61_1_1_1_1_2 =>
                  cases hr61_1_1_1_1_2 with
                  | inl hv61_1_1_1_1_4 =>
                    subst hv61_1_1_1_1_4
                    exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
                  | inr hr61_1_1_1_1_3 =>
                    subst hr61_1_1_1_1_3
                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
          | inr hr51_1_1_1_0 =>
            cases hr51_1_1_1_0 with
            | inl hv51_1_1_1_2 =>
              subst hv51_1_1_1_2
              have hx61_1_1_1_2 : g = 1 ∨ g = 2 ∨ g = 3 ∨ g = 4 := by omega
              cases hx61_1_1_1_2 with
              | inl hv61_1_1_1_2_1 =>
                subst hv61_1_1_1_2_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))
              | inr hr61_1_1_1_2_0 =>
                cases hr61_1_1_1_2_0 with
                | inl hv61_1_1_1_2_2 =>
                  subst hv61_1_1_1_2_2
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))
                | inr hr61_1_1_1_2_1 =>
                  cases hr61_1_1_1_2_1 with
                  | inl hv61_1_1_1_2_3 =>
                    subst hv61_1_1_1_2_3
                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))
                  | inr hr61_1_1_1_2_2 =>
                    subst hr61_1_1_1_2_2
                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))
            | inr hr51_1_1_1_1 =>
              cases hr51_1_1_1_1 with
              | inl hv51_1_1_1_3 =>
                subst hv51_1_1_1_3
                have hx61_1_1_1_3 : g = 1 ∨ g = 2 ∨ g = 3 := by omega
                cases hx61_1_1_1_3 with
                | inl hv61_1_1_1_3_1 =>
                  subst hv61_1_1_1_3_1
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))
                | inr hr61_1_1_1_3_0 =>
                  cases hr61_1_1_1_3_0 with
                  | inl hv61_1_1_1_3_2 =>
                    subst hv61_1_1_1_3_2
                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))
                  | inr hr61_1_1_1_3_1 =>
                    subst hr61_1_1_1_3_1
                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))
              | inr hr51_1_1_1_2 =>
                subst hr51_1_1_1_2
                have hx61_1_1_1_4 : g = 1 ∨ g = 2 := by omega
                cases hx61_1_1_1_4 with
                | inl hv61_1_1_1_4_1 =>
                  subst hv61_1_1_1_4_1
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))
                | inr hr61_1_1_1_4_0 =>
                  subst hr61_1_1_1_4_0
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))
        | inr hr41_1_1_0 =>
          cases hr41_1_1_0 with
          | inl hv41_1_1_2 =>
            subst hv41_1_1_2
            have hx51_1_1_2 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
            cases hx51_1_1_2 with
            | inl hv51_1_1_2_1 =>
              subst hv51_1_1_2_1
              have hx61_1_1_2_1 : g = 1 ∨ g = 2 ∨ g = 3 ∨ g = 4 := by omega
              cases hx61_1_1_2_1 with
              | inl hv61_1_1_2_1_1 =>
                subst hv61_1_1_2_1_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))
              | inr hr61_1_1_2_1_0 =>
                cases hr61_1_1_2_1_0 with
                | inl hv61_1_1_2_1_2 =>
                  subst hv61_1_1_2_1_2
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))
                | inr hr61_1_1_2_1_1 =>
                  cases hr61_1_1_2_1_1 with
                  | inl hv61_1_1_2_1_3 =>
                    subst hv61_1_1_2_1_3
                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))
                  | inr hr61_1_1_2_1_2 =>
                    subst hr61_1_1_2_1_2
                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))
            | inr hr51_1_1_2_0 =>
              cases hr51_1_1_2_0 with
              | inl hv51_1_1_2_2 =>
                subst hv51_1_1_2_2
                have hx61_1_1_2_2 : g = 1 ∨ g = 2 ∨ g = 3 := by omega
                cases hx61_1_1_2_2 with
                | inl hv61_1_1_2_2_1 =>
                  subst hv61_1_1_2_2_1
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))
                | inr hr61_1_1_2_2_0 =>
                  cases hr61_1_1_2_2_0 with
                  | inl hv61_1_1_2_2_2 =>
                    subst hv61_1_1_2_2_2
                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))
                  | inr hr61_1_1_2_2_1 =>
                    subst hr61_1_1_2_2_1
                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))
              | inr hr51_1_1_2_1 =>
                subst hr51_1_1_2_1
                have hx61_1_1_2_3 : g = 1 ∨ g = 2 := by omega
                cases hx61_1_1_2_3 with
                | inl hv61_1_1_2_3_1 =>
                  subst hv61_1_1_2_3_1
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))
                | inr hr61_1_1_2_3_0 =>
                  subst hr61_1_1_2_3_0
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))
          | inr hr41_1_1_1 =>
            subst hr41_1_1_1
            have hx51_1_1_3 : f = 1 ∨ f = 2 := by omega
            cases hx51_1_1_3 with
            | inl hv51_1_1_3_1 =>
              subst hv51_1_1_3_1
              have hx61_1_1_3_1 : g = 1 ∨ g = 2 ∨ g = 3 := by omega
              cases hx61_1_1_3_1 with
              | inl hv61_1_1_3_1_1 =>
                subst hv61_1_1_3_1_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))
              | inr hr61_1_1_3_1_0 =>
                cases hr61_1_1_3_1_0 with
                | inl hv61_1_1_3_1_2 =>
                  subst hv61_1_1_3_1_2
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))
                | inr hr61_1_1_3_1_1 =>
                  subst hr61_1_1_3_1_1
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))
            | inr hr51_1_1_3_0 =>
              subst hr51_1_1_3_0
              have hx61_1_1_3_2 : g = 1 ∨ g = 2 := by omega
              cases hx61_1_1_3_2 with
              | inl hv61_1_1_3_2_1 =>
                subst hv61_1_1_3_2_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))
              | inr hr61_1_1_3_2_0 =>
                subst hr61_1_1_3_2_0
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))
      | inr hr31_1_0 =>
        cases hr31_1_0 with
        | inl hv31_1_2 =>
          subst hv31_1_2
          have hx41_1_2 : e = 1 ∨ e = 2 := by omega
          cases hx41_1_2 with
          | inl hv41_1_2_1 =>
            subst hv41_1_2_1
            have hx51_1_2_1 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
            cases hx51_1_2_1 with
            | inl hv51_1_2_1_1 =>
              subst hv51_1_2_1_1
              have hx61_1_2_1_1 : g = 1 ∨ g = 2 ∨ g = 3 ∨ g = 4 := by omega
              cases hx61_1_2_1_1 with
              | inl hv61_1_2_1_1_1 =>
                subst hv61_1_2_1_1_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))
              | inr hr61_1_2_1_1_0 =>
                cases hr61_1_2_1_1_0 with
                | inl hv61_1_2_1_1_2 =>
                  subst hv61_1_2_1_1_2
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))
                | inr hr61_1_2_1_1_1 =>
                  cases hr61_1_2_1_1_1 with
                  | inl hv61_1_2_1_1_3 =>
                    subst hv61_1_2_1_1_3
                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))
                  | inr hr61_1_2_1_1_2 =>
                    subst hr61_1_2_1_1_2
                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))
            | inr hr51_1_2_1_0 =>
              cases hr51_1_2_1_0 with
              | inl hv51_1_2_1_2 =>
                subst hv51_1_2_1_2
                have hx61_1_2_1_2 : g = 1 ∨ g = 2 ∨ g = 3 := by omega
                cases hx61_1_2_1_2 with
                | inl hv61_1_2_1_2_1 =>
                  subst hv61_1_2_1_2_1
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))
                | inr hr61_1_2_1_2_0 =>
                  cases hr61_1_2_1_2_0 with
                  | inl hv61_1_2_1_2_2 =>
                    subst hv61_1_2_1_2_2
                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))
                  | inr hr61_1_2_1_2_1 =>
                    subst hr61_1_2_1_2_1
                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))
              | inr hr51_1_2_1_1 =>
                subst hr51_1_2_1_1
                have hx61_1_2_1_3 : g = 1 ∨ g = 2 := by omega
                cases hx61_1_2_1_3 with
                | inl hv61_1_2_1_3_1 =>
                  subst hv61_1_2_1_3_1
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))
                | inr hr61_1_2_1_3_0 =>
                  subst hr61_1_2_1_3_0
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))
          | inr hr41_1_2_0 =>
            subst hr41_1_2_0
            have hx51_1_2_2 : f = 1 ∨ f = 2 := by omega
            cases hx51_1_2_2 with
            | inl hv51_1_2_2_1 =>
              subst hv51_1_2_2_1
              have hx61_1_2_2_1 : g = 1 ∨ g = 2 ∨ g = 3 := by omega
              cases hx61_1_2_2_1 with
              | inl hv61_1_2_2_1_1 =>
                subst hv61_1_2_2_1_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))
              | inr hr61_1_2_2_1_0 =>
                cases hr61_1_2_2_1_0 with
                | inl hv61_1_2_2_1_2 =>
                  subst hv61_1_2_2_1_2
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))
                | inr hr61_1_2_2_1_1 =>
                  subst hr61_1_2_2_1_1
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))
            | inr hr51_1_2_2_0 =>
              subst hr51_1_2_2_0
              have hx61_1_2_2_2 : g = 1 ∨ g = 2 := by omega
              cases hx61_1_2_2_2 with
              | inl hv61_1_2_2_2_1 =>
                subst hv61_1_2_2_2_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))
              | inr hr61_1_2_2_2_0 =>
                subst hr61_1_2_2_2_0
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))
        | inr hr31_1_1 =>
          subst hr31_1_1
          have hx41_1_3 : e = 1 := by omega
          subst hx41_1_3
          have hx51_1_3_1 : f = 1 ∨ f = 2 := by omega
          cases hx51_1_3_1 with
          | inl hv51_1_3_1_1 =>
            subst hv51_1_3_1_1
            have hx61_1_3_1_1 : g = 1 ∨ g = 2 ∨ g = 3 := by omega
            cases hx61_1_3_1_1 with
            | inl hv61_1_3_1_1_1 =>
              subst hv61_1_3_1_1_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))
            | inr hr61_1_3_1_1_0 =>
              cases hr61_1_3_1_1_0 with
              | inl hv61_1_3_1_1_2 =>
                subst hv61_1_3_1_1_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))
              | inr hr61_1_3_1_1_1 =>
                subst hr61_1_3_1_1_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))
          | inr hr51_1_3_1_0 =>
            subst hr51_1_3_1_0
            have hx61_1_3_1_2 : g = 1 ∨ g = 2 := by omega
            cases hx61_1_3_1_2 with
            | inl hv61_1_3_1_2_1 =>
              subst hv61_1_3_1_2_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))
            | inr hr61_1_3_1_2_0 =>
              subst hr61_1_3_1_2_0
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))
    | inr hr21_0 =>
      subst hr21_0
      have hx31_2 : d = 1 ∨ d = 2 := by omega
      cases hx31_2 with
      | inl hv31_2_1 =>
        subst hv31_2_1
        have hx41_2_1 : e = 1 ∨ e = 2 := by omega
        cases hx41_2_1 with
        | inl hv41_2_1_1 =>
          subst hv41_2_1_1
          have hx51_2_1_1 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
          cases hx51_2_1_1 with
          | inl hv51_2_1_1_1 =>
            subst hv51_2_1_1_1
            have hx61_2_1_1_1 : g = 1 ∨ g = 2 ∨ g = 3 ∨ g = 4 := by omega
            cases hx61_2_1_1_1 with
            | inl hv61_2_1_1_1_1 =>
              subst hv61_2_1_1_1_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))
            | inr hr61_2_1_1_1_0 =>
              cases hr61_2_1_1_1_0 with
              | inl hv61_2_1_1_1_2 =>
                subst hv61_2_1_1_1_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))
              | inr hr61_2_1_1_1_1 =>
                cases hr61_2_1_1_1_1 with
                | inl hv61_2_1_1_1_3 =>
                  subst hv61_2_1_1_1_3
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))
                | inr hr61_2_1_1_1_2 =>
                  subst hr61_2_1_1_1_2
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))
          | inr hr51_2_1_1_0 =>
            cases hr51_2_1_1_0 with
            | inl hv51_2_1_1_2 =>
              subst hv51_2_1_1_2
              have hx61_2_1_1_2 : g = 1 ∨ g = 2 ∨ g = 3 := by omega
              cases hx61_2_1_1_2 with
              | inl hv61_2_1_1_2_1 =>
                subst hv61_2_1_1_2_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))
              | inr hr61_2_1_1_2_0 =>
                cases hr61_2_1_1_2_0 with
                | inl hv61_2_1_1_2_2 =>
                  subst hv61_2_1_1_2_2
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))
                | inr hr61_2_1_1_2_1 =>
                  subst hr61_2_1_1_2_1
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))
            | inr hr51_2_1_1_1 =>
              subst hr51_2_1_1_1
              have hx61_2_1_1_3 : g = 1 ∨ g = 2 := by omega
              cases hx61_2_1_1_3 with
              | inl hv61_2_1_1_3_1 =>
                subst hv61_2_1_1_3_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))
              | inr hr61_2_1_1_3_0 =>
                subst hr61_2_1_1_3_0
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))
        | inr hr41_2_1_0 =>
          subst hr41_2_1_0
          have hx51_2_1_2 : f = 1 ∨ f = 2 := by omega
          cases hx51_2_1_2 with
          | inl hv51_2_1_2_1 =>
            subst hv51_2_1_2_1
            have hx61_2_1_2_1 : g = 1 ∨ g = 2 ∨ g = 3 := by omega
            cases hx61_2_1_2_1 with
            | inl hv61_2_1_2_1_1 =>
              subst hv61_2_1_2_1_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))
            | inr hr61_2_1_2_1_0 =>
              cases hr61_2_1_2_1_0 with
              | inl hv61_2_1_2_1_2 =>
                subst hv61_2_1_2_1_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))))
              | inr hr61_2_1_2_1_1 =>
                subst hr61_2_1_2_1_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
          | inr hr51_2_1_2_0 =>
            subst hr51_2_1_2_0
            have hx61_2_1_2_2 : g = 1 ∨ g = 2 := by omega
            cases hx61_2_1_2_2 with
            | inl hv61_2_1_2_2_1 =>
              subst hv61_2_1_2_2_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
            | inr hr61_2_1_2_2_0 =>
              subst hr61_2_1_2_2_0
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
      | inr hr31_2_0 =>
        subst hr31_2_0
        have hx41_2_2 : e = 1 := by omega
        subst hx41_2_2
        have hx51_2_2_1 : f = 1 ∨ f = 2 := by omega
        cases hx51_2_2_1 with
        | inl hv51_2_2_1_1 =>
          subst hv51_2_2_1_1
          have hx61_2_2_1_1 : g = 1 ∨ g = 2 ∨ g = 3 := by omega
          cases hx61_2_2_1_1 with
          | inl hv61_2_2_1_1_1 =>
            subst hv61_2_2_1_1_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
          | inr hr61_2_2_1_1_0 =>
            cases hr61_2_2_1_1_0 with
            | inl hv61_2_2_1_1_2 =>
              subst hv61_2_2_1_1_2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
            | inr hr61_2_2_1_1_1 =>
              subst hr61_2_2_1_1_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
        | inr hr51_2_2_1_0 =>
          subst hr51_2_2_1_0
          have hx61_2_2_1_2 : g = 1 ∨ g = 2 := by omega
          cases hx61_2_2_1_2 with
          | inl hv61_2_2_1_2_1 =>
            subst hv61_2_2_1_2_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
          | inr hr61_2_2_1_2_0 =>
            subst hr61_2_2_1_2_0
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
  | inr hr1r_0 =>
    subst hr1r_0
    have hx22 : c = 1 := by omega
    subst hx22
    have hx32_1 : d = 1 ∨ d = 2 := by omega
    cases hx32_1 with
    | inl hv32_1_1 =>
      subst hv32_1_1
      have hx42_1_1 : e = 1 ∨ e = 2 := by omega
      cases hx42_1_1 with
      | inl hv42_1_1_1 =>
        subst hv42_1_1_1
        have hx52_1_1_1 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
        cases hx52_1_1_1 with
        | inl hv52_1_1_1_1 =>
          subst hv52_1_1_1_1
          have hx62_1_1_1_1 : g = 1 ∨ g = 2 ∨ g = 3 ∨ g = 4 := by omega
          cases hx62_1_1_1_1 with
          | inl hv62_1_1_1_1_1 =>
            subst hv62_1_1_1_1_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
          | inr hr62_1_1_1_1_0 =>
            cases hr62_1_1_1_1_0 with
            | inl hv62_1_1_1_1_2 =>
              subst hv62_1_1_1_1_2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
            | inr hr62_1_1_1_1_1 =>
              cases hr62_1_1_1_1_1 with
              | inl hv62_1_1_1_1_3 =>
                subst hv62_1_1_1_1_3
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
              | inr hr62_1_1_1_1_2 =>
                subst hr62_1_1_1_1_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
        | inr hr52_1_1_1_0 =>
          cases hr52_1_1_1_0 with
          | inl hv52_1_1_1_2 =>
            subst hv52_1_1_1_2
            have hx62_1_1_1_2 : g = 1 ∨ g = 2 ∨ g = 3 := by omega
            cases hx62_1_1_1_2 with
            | inl hv62_1_1_1_2_1 =>
              subst hv62_1_1_1_2_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
            | inr hr62_1_1_1_2_0 =>
              cases hr62_1_1_1_2_0 with
              | inl hv62_1_1_1_2_2 =>
                subst hv62_1_1_1_2_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
              | inr hr62_1_1_1_2_1 =>
                subst hr62_1_1_1_2_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
          | inr hr52_1_1_1_1 =>
            subst hr52_1_1_1_1
            have hx62_1_1_1_3 : g = 1 ∨ g = 2 := by omega
            cases hx62_1_1_1_3 with
            | inl hv62_1_1_1_3_1 =>
              subst hv62_1_1_1_3_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
            | inr hr62_1_1_1_3_0 =>
              subst hr62_1_1_1_3_0
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
      | inr hr42_1_1_0 =>
        subst hr42_1_1_0
        have hx52_1_1_2 : f = 1 ∨ f = 2 := by omega
        cases hx52_1_1_2 with
        | inl hv52_1_1_2_1 =>
          subst hv52_1_1_2_1
          have hx62_1_1_2_1 : g = 1 ∨ g = 2 ∨ g = 3 := by omega
          cases hx62_1_1_2_1 with
          | inl hv62_1_1_2_1_1 =>
            subst hv62_1_1_2_1_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
          | inr hr62_1_1_2_1_0 =>
            cases hr62_1_1_2_1_0 with
            | inl hv62_1_1_2_1_2 =>
              subst hv62_1_1_2_1_2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
            | inr hr62_1_1_2_1_1 =>
              subst hr62_1_1_2_1_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
        | inr hr52_1_1_2_0 =>
          subst hr52_1_1_2_0
          have hx62_1_1_2_2 : g = 1 ∨ g = 2 := by omega
          cases hx62_1_1_2_2 with
          | inl hv62_1_1_2_2_1 =>
            subst hv62_1_1_2_2_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
          | inr hr62_1_1_2_2_0 =>
            subst hr62_1_1_2_2_0
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    | inr hr32_1_0 =>
      subst hr32_1_0
      have hx42_1_2 : e = 1 := by omega
      subst hx42_1_2
      have hx52_1_2_1 : f = 1 ∨ f = 2 := by omega
      cases hx52_1_2_1 with
      | inl hv52_1_2_1_1 =>
        subst hv52_1_2_1_1
        have hx62_1_2_1_1 : g = 1 ∨ g = 2 ∨ g = 3 := by omega
        cases hx62_1_2_1_1 with
        | inl hv62_1_2_1_1_1 =>
          subst hv62_1_2_1_1_1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
        | inr hr62_1_2_1_1_0 =>
          cases hr62_1_2_1_1_0 with
          | inl hv62_1_2_1_1_2 =>
            subst hv62_1_2_1_1_2
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
          | inr hr62_1_2_1_1_1 =>
            subst hr62_1_2_1_1_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
      | inr hr52_1_2_1_0 =>
        subst hr52_1_2_1_0
        have hx62_1_2_1_2 : g = 1 ∨ g = 2 := by omega
        cases hx62_1_2_1_2 with
        | inl hv62_1_2_1_2_1 =>
          subst hv62_1_2_1_2_1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
        | inr hr62_1_2_1_2_0 =>
          subst hr62_1_2_1_2_0
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (rfl))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
theorem band7_classify630 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> (forall a, a ∈ w -> 1 <= a) -> w.length = 7 -> 3 <= n -> iterA616 w n < n ∨ w = [1, 1, 1, 1, 1, 1, 1] ∨ w = [1, 1, 1, 1, 1, 1, 2] ∨ w = [1, 1, 1, 1, 1, 1, 3] ∨ w = [1, 1, 1, 1, 1, 1, 4] ∨ w = [1, 1, 1, 1, 1, 1, 5] ∨ w = [1, 1, 1, 1, 1, 2, 1] ∨ w = [1, 1, 1, 1, 1, 2, 2] ∨ w = [1, 1, 1, 1, 1, 2, 3] ∨ w = [1, 1, 1, 1, 1, 2, 4] ∨ w = [1, 1, 1, 1, 1, 3, 1] ∨ w = [1, 1, 1, 1, 1, 3, 2] ∨ w = [1, 1, 1, 1, 1, 3, 3] ∨ w = [1, 1, 1, 1, 1, 4, 1] ∨ w = [1, 1, 1, 1, 1, 4, 2] ∨ w = [1, 1, 1, 1, 2, 1, 1] ∨ w = [1, 1, 1, 1, 2, 1, 2] ∨ w = [1, 1, 1, 1, 2, 1, 3] ∨ w = [1, 1, 1, 1, 2, 1, 4] ∨ w = [1, 1, 1, 1, 2, 2, 1] ∨ w = [1, 1, 1, 1, 2, 2, 2] ∨ w = [1, 1, 1, 1, 2, 2, 3] ∨ w = [1, 1, 1, 1, 2, 3, 1] ∨ w = [1, 1, 1, 1, 2, 3, 2] ∨ w = [1, 1, 1, 1, 3, 1, 1] ∨ w = [1, 1, 1, 1, 3, 1, 2] ∨ w = [1, 1, 1, 1, 3, 1, 3] ∨ w = [1, 1, 1, 1, 3, 2, 1] ∨ w = [1, 1, 1, 1, 3, 2, 2] ∨ w = [1, 1, 1, 2, 1, 1, 1] ∨ w = [1, 1, 1, 2, 1, 1, 2] ∨ w = [1, 1, 1, 2, 1, 1, 3] ∨ w = [1, 1, 1, 2, 1, 1, 4] ∨ w = [1, 1, 1, 2, 1, 2, 1] ∨ w = [1, 1, 1, 2, 1, 2, 2] ∨ w = [1, 1, 1, 2, 1, 2, 3] ∨ w = [1, 1, 1, 2, 1, 3, 1] ∨ w = [1, 1, 1, 2, 1, 3, 2] ∨ w = [1, 1, 1, 2, 2, 1, 1] ∨ w = [1, 1, 1, 2, 2, 1, 2] ∨ w = [1, 1, 1, 2, 2, 1, 3] ∨ w = [1, 1, 1, 2, 2, 2, 1] ∨ w = [1, 1, 1, 2, 2, 2, 2] ∨ w = [1, 1, 1, 3, 1, 1, 1] ∨ w = [1, 1, 1, 3, 1, 1, 2] ∨ w = [1, 1, 1, 3, 1, 1, 3] ∨ w = [1, 1, 1, 3, 1, 2, 1] ∨ w = [1, 1, 1, 3, 1, 2, 2] ∨ w = [1, 1, 2, 1, 1, 1, 1] ∨ w = [1, 1, 2, 1, 1, 1, 2] ∨ w = [1, 1, 2, 1, 1, 1, 3] ∨ w = [1, 1, 2, 1, 1, 1, 4] ∨ w = [1, 1, 2, 1, 1, 2, 1] ∨ w = [1, 1, 2, 1, 1, 2, 2] ∨ w = [1, 1, 2, 1, 1, 2, 3] ∨ w = [1, 1, 2, 1, 1, 3, 1] ∨ w = [1, 1, 2, 1, 1, 3, 2] ∨ w = [1, 1, 2, 1, 2, 1, 1] ∨ w = [1, 1, 2, 1, 2, 1, 2] ∨ w = [1, 1, 2, 1, 2, 1, 3] ∨ w = [1, 1, 2, 1, 2, 2, 1] ∨ w = [1, 1, 2, 1, 2, 2, 2] ∨ w = [1, 1, 2, 2, 1, 1, 1] ∨ w = [1, 1, 2, 2, 1, 1, 2] ∨ w = [1, 1, 2, 2, 1, 1, 3] ∨ w = [1, 1, 2, 2, 1, 2, 1] ∨ w = [1, 1, 2, 2, 1, 2, 2] ∨ w = [1, 2, 1, 1, 1, 1, 1] ∨ w = [1, 2, 1, 1, 1, 1, 2] ∨ w = [1, 2, 1, 1, 1, 1, 3] ∨ w = [1, 2, 1, 1, 1, 1, 4] ∨ w = [1, 2, 1, 1, 1, 2, 1] ∨ w = [1, 2, 1, 1, 1, 2, 2] ∨ w = [1, 2, 1, 1, 1, 2, 3] ∨ w = [1, 2, 1, 1, 1, 3, 1] ∨ w = [1, 2, 1, 1, 1, 3, 2] ∨ w = [1, 2, 1, 1, 2, 1, 1] ∨ w = [1, 2, 1, 1, 2, 1, 2] ∨ w = [1, 2, 1, 1, 2, 1, 3] ∨ w = [1, 2, 1, 1, 2, 2, 1] ∨ w = [1, 2, 1, 1, 2, 2, 2] ∨ w = [1, 2, 1, 2, 1, 1, 1] ∨ w = [1, 2, 1, 2, 1, 1, 2] ∨ w = [1, 2, 1, 2, 1, 1, 3] ∨ w = [1, 2, 1, 2, 1, 2, 1] ∨ w = [1, 2, 1, 2, 1, 2, 2] := by
  intro w n hex hpre hmem hlen hn
  cases w with
  | nil =>
    have hf : False := by simp at hlen
    exact hf.elim
  | cons a as =>
    cases as with
    | nil =>
      have hf : False := by
        have e : ([a] : List Nat).length = 1 := rfl
        rw [e] at hlen; omega
      exact hf.elim
    | cons b bs =>
      cases bs with
      | nil =>
        have hf : False := by
          have e : ([a, b] : List Nat).length = 2 := rfl
          rw [e] at hlen; omega
        exact hf.elim
      | cons c cs =>
        cases cs with
        | nil =>
          have hf : False := by
            have e : ([a, b, c] : List Nat).length = 3 := rfl
            rw [e] at hlen; omega
          exact hf.elim
        | cons d ds =>
          cases ds with
          | nil =>
            have hf : False := by
              have e : ([a, b, c, d] : List Nat).length = 4 := rfl
              rw [e] at hlen; omega
            exact hf.elim
          | cons e es =>
            cases es with
            | nil =>
              have hf : False := by
                have e : ([a, b, c, d, e] : List Nat).length = 5 := rfl
                rw [e] at hlen; omega
              exact hf.elim
            | cons f fs =>
              cases fs with
              | nil =>
                have hf : False := by
                  have e : ([a, b, c, d, e, f] : List Nat).length = 6 := rfl
                  rw [e] at hlen; omega
                exact hf.elim
              | cons g gs =>
                cases gs with
                | nil =>
                  by_cases hv : (([a, b, c, d, e, f, g] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e, f, g] : List Nat).length < 9 * 2 ^ ([a, b, c, d, e, f, g] : List Nat).sum
                  · exact Or.inl (preproper_prune623 [a, b, c, d, e, f, g] n hex hpre hn hv)
                  · have hcap : 9 * 2 ^ ([a, b, c, d, e, f, g] : List Nat).sum <= (([a, b, c, d, e, f, g] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e, f, g] : List Nat).length := by omega
                    have ha : 1 <= a := hmem a (by simp)
                    have hb : 1 <= b := hmem b (by simp)
                    have hc : 1 <= c := hmem c (by simp)
                    have hd : 1 <= d := hmem d (by simp)
                    have he : 1 <= e := hmem e (by simp)
                    have hf : 1 <= f := hmem f (by simp)
                    have hg : 1 <= g := hmem g (by simp)
                    have hw := residual_len7_630 a b c d e f g ha hb hc hd he hf hg hpre hcap
                    cases hw with
                    | inl h => exact Or.inr (Or.inl h)
                    | inr hr85 =>
                      cases hr85 with
                      | inl h => exact Or.inr (Or.inr (Or.inl h))
                      | inr hr84 =>
                        cases hr84 with
                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inl h)))
                        | inr hr83 =>
                          cases hr83 with
                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
                          | inr hr82 =>
                            cases hr82 with
                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))
                            | inr hr81 =>
                              cases hr81 with
                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))
                              | inr hr80 =>
                                cases hr80 with
                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))
                                | inr hr79 =>
                                  cases hr79 with
                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))
                                  | inr hr78 =>
                                    cases hr78 with
                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))
                                    | inr hr77 =>
                                      cases hr77 with
                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))
                                      | inr hr76 =>
                                        cases hr76 with
                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))
                                        | inr hr75 =>
                                          cases hr75 with
                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))
                                          | inr hr74 =>
                                            cases hr74 with
                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))
                                            | inr hr73 =>
                                              cases hr73 with
                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))
                                              | inr hr72 =>
                                                cases hr72 with
                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))
                                                | inr hr71 =>
                                                  cases hr71 with
                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))
                                                  | inr hr70 =>
                                                    cases hr70 with
                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))
                                                    | inr hr69 =>
                                                      cases hr69 with
                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))
                                                      | inr hr68 =>
                                                        cases hr68 with
                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))
                                                        | inr hr67 =>
                                                          cases hr67 with
                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))
                                                          | inr hr66 =>
                                                            cases hr66 with
                                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))
                                                            | inr hr65 =>
                                                              cases hr65 with
                                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))
                                                              | inr hr64 =>
                                                                cases hr64 with
                                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))
                                                                | inr hr63 =>
                                                                  cases hr63 with
                                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))
                                                                  | inr hr62 =>
                                                                    cases hr62 with
                                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))
                                                                    | inr hr61 =>
                                                                      cases hr61 with
                                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))
                                                                      | inr hr60 =>
                                                                        cases hr60 with
                                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))
                                                                        | inr hr59 =>
                                                                          cases hr59 with
                                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))
                                                                          | inr hr58 =>
                                                                            cases hr58 with
                                                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))
                                                                            | inr hr57 =>
                                                                              cases hr57 with
                                                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))
                                                                              | inr hr56 =>
                                                                                cases hr56 with
                                                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))
                                                                                | inr hr55 =>
                                                                                  cases hr55 with
                                                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))
                                                                                  | inr hr54 =>
                                                                                    cases hr54 with
                                                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))
                                                                                    | inr hr53 =>
                                                                                      cases hr53 with
                                                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))
                                                                                      | inr hr52 =>
                                                                                        cases hr52 with
                                                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))
                                                                                        | inr hr51 =>
                                                                                          cases hr51 with
                                                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))
                                                                                          | inr hr50 =>
                                                                                            cases hr50 with
                                                                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))
                                                                                            | inr hr49 =>
                                                                                              cases hr49 with
                                                                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))
                                                                                              | inr hr48 =>
                                                                                                cases hr48 with
                                                                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))
                                                                                                | inr hr47 =>
                                                                                                  cases hr47 with
                                                                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))
                                                                                                  | inr hr46 =>
                                                                                                    cases hr46 with
                                                                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))
                                                                                                    | inr hr45 =>
                                                                                                      cases hr45 with
                                                                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))
                                                                                                      | inr hr44 =>
                                                                                                        cases hr44 with
                                                                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))
                                                                                                        | inr hr43 =>
                                                                                                          cases hr43 with
                                                                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))
                                                                                                          | inr hr42 =>
                                                                                                            cases hr42 with
                                                                                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))
                                                                                                            | inr hr41 =>
                                                                                                              cases hr41 with
                                                                                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                              | inr hr40 =>
                                                                                                                cases hr40 with
                                                                                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                | inr hr39 =>
                                                                                                                  cases hr39 with
                                                                                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                  | inr hr38 =>
                                                                                                                    cases hr38 with
                                                                                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                    | inr hr37 =>
                                                                                                                      cases hr37 with
                                                                                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                      | inr hr36 =>
                                                                                                                        cases hr36 with
                                                                                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                        | inr hr35 =>
                                                                                                                          cases hr35 with
                                                                                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                          | inr hr34 =>
                                                                                                                            cases hr34 with
                                                                                                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                            | inr hr33 =>
                                                                                                                              cases hr33 with
                                                                                                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                              | inr hr32 =>
                                                                                                                                cases hr32 with
                                                                                                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                | inr hr31 =>
                                                                                                                                  cases hr31 with
                                                                                                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                  | inr hr30 =>
                                                                                                                                    cases hr30 with
                                                                                                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                    | inr hr29 =>
                                                                                                                                      cases hr29 with
                                                                                                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                      | inr hr28 =>
                                                                                                                                        cases hr28 with
                                                                                                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                        | inr hr27 =>
                                                                                                                                          cases hr27 with
                                                                                                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                          | inr hr26 =>
                                                                                                                                            cases hr26 with
                                                                                                                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                            | inr hr25 =>
                                                                                                                                              cases hr25 with
                                                                                                                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                              | inr hr24 =>
                                                                                                                                                cases hr24 with
                                                                                                                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                | inr hr23 =>
                                                                                                                                                  cases hr23 with
                                                                                                                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                  | inr hr22 =>
                                                                                                                                                    cases hr22 with
                                                                                                                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                    | inr hr21 =>
                                                                                                                                                      cases hr21 with
                                                                                                                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                      | inr hr20 =>
                                                                                                                                                        cases hr20 with
                                                                                                                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                        | inr hr19 =>
                                                                                                                                                          cases hr19 with
                                                                                                                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                          | inr hr18 =>
                                                                                                                                                            cases hr18 with
                                                                                                                                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                            | inr hr17 =>
                                                                                                                                                              cases hr17 with
                                                                                                                                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                              | inr hr16 =>
                                                                                                                                                                cases hr16 with
                                                                                                                                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                                | inr hr15 =>
                                                                                                                                                                  cases hr15 with
                                                                                                                                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                                  | inr hr14 =>
                                                                                                                                                                    cases hr14 with
                                                                                                                                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                                    | inr hr13 =>
                                                                                                                                                                      cases hr13 with
                                                                                                                                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                                      | inr hr12 =>
                                                                                                                                                                        cases hr12 with
                                                                                                                                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                                        | inr hr11 =>
                                                                                                                                                                          cases hr11 with
                                                                                                                                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                                          | inr hr10 =>
                                                                                                                                                                            cases hr10 with
                                                                                                                                                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                                            | inr hr9 =>
                                                                                                                                                                              cases hr9 with
                                                                                                                                                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                                              | inr hr8 =>
                                                                                                                                                                                cases hr8 with
                                                                                                                                                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                                                | inr hr7 =>
                                                                                                                                                                                  cases hr7 with
                                                                                                                                                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                                                  | inr hr6 =>
                                                                                                                                                                                    cases hr6 with
                                                                                                                                                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                                                    | inr hr5 =>
                                                                                                                                                                                      cases hr5 with
                                                                                                                                                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                                                      | inr hr4 =>
                                                                                                                                                                                        cases hr4 with
                                                                                                                                                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                                                        | inr hr3 =>
                                                                                                                                                                                          cases hr3 with
                                                                                                                                                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                                                                                                                                                                                          | inr h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (h)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
                | cons h hs =>
                  have hf : False := by
                    have e2 : (a :: b :: c :: d :: e :: f :: g :: h :: hs).length = hs.length + 8 := rfl
                    rw [e2] at hlen; omega
                  exact hf.elim
end CollatzLab
#print axioms CollatzLab.pow2_le729_630
#print axioms CollatzLab.pow2_le3888_630
#print axioms CollatzLab.residual_len7_630
#print axioms CollatzLab.band7_classify630

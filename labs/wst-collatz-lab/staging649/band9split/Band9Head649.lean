import CollatzModular.DualBound
namespace CollatzLab
-- harvested set_option lines (run645)
set_option maxRecDepth 8192
set_option maxHeartbeats 1600000
set_option maxRecDepth 8192
set_option maxHeartbeats 1600000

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



def PreProper623 (A L : Nat) : List Nat -> Prop
  | [] => True
  | a :: as => (2 : Nat) ^ A <= (3 : Nat) ^ L ∧ PreProper623 (A + a) (L + 1) as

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


theorem pow2_le2187_631 : forall m : Nat, 2 ^ m <= 2187 -> m <= 11 := by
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
                          have h' : 2 ^ (m12 + 12) <= 2187 := h
                          rw [e] at h'
                          have hpos : (1 : Nat) <= 2 ^ m12 := Nat.one_le_pow m12 2 (by decide)
                          have hge : 4096 * 1 <= 4096 * 2 ^ m12 := Nat.mul_le_mul_left 4096 hpos
                          omega


theorem pow2_le6561_633 : forall m : Nat, 2 ^ m <= 6561 -> m <= 12 := by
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
                          cases m12 with
                          | zero => omega
                          | succ m13 =>
                            have e : (2 : Nat) ^ (m13 + 13) = 8192 * 2 ^ m13 := by
                              rw [Nat.pow_add]
                              have h8192 : (2 : Nat) ^ 13 = 8192 := rfl
                              rw [h8192, Nat.mul_comm]
                            have h' : 2 ^ (m13 + 13) <= 6561 := h
                            rw [e] at h'
                            have hpos : (1 : Nat) <= 2 ^ m13 := Nat.one_le_pow m13 2 (by decide)
                            have hge : 8192 * 1 <= 8192 * 2 ^ m13 := Nat.mul_le_mul_left 8192 hpos
                            omega


theorem pow2_le39366_633 : forall m : Nat, 2 ^ m <= 39366 -> m <= 15 := by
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
                          cases m12 with
                          | zero => omega
                          | succ m13 =>
                            cases m13 with
                            | zero => omega
                            | succ m14 =>
                              cases m14 with
                              | zero => omega
                              | succ m15 =>
                                cases m15 with
                                | zero => omega
                                | succ m16 =>
                                  have e : (2 : Nat) ^ (m16 + 16) = 65536 * 2 ^ m16 := by
                                    rw [Nat.pow_add]
                                    have h65536 : (2 : Nat) ^ 16 = 65536 := rfl
                                    rw [h65536, Nat.mul_comm]
                                  have h' : 2 ^ (m16 + 16) <= 39366 := h
                                  rw [e] at h'
                                  have hpos : (1 : Nat) <= 2 ^ m16 := Nat.one_le_pow m16 2 (by decide)
                                  have hge : 65536 * 1 <= 65536 * 2 ^ m16 := Nat.mul_le_mul_left 65536 hpos
                                  omega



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
def PreSub619 (A L : Nat) : List Nat -> Prop
  | [] => (2 : Nat) ^ A <= (3 : Nat) ^ L
  | a :: as => (2 : Nat) ^ A <= (3 : Nat) ^ L ∧ PreSub619 (A + a) (L + 1) as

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


import Mathlib

/-!
# All-dimension Fermat Hodge characters from a finite Stickelberger certificate

Fix a degree `m`.  For the Fermat variety `X_m^n : x_0^m + ... + x_{n+1}^m = 0` (`n` even), the
primitive middle cohomology splits into characters `γ = (a_0, ..., a_{n+1})` with `0 < a_i < m`.
Shioda's criterion: `γ` is a Hodge character iff for every unit `t` mod `m`
`∑_i ((t * a_i) mod m) = (n/2 + 1) * m`.  We use the dimension-free form `IsHodgeChar m γ`.

The simplest algebraic classes come from *vanishing pairs* `[a, m - a]` and their joins
(Shioda–Katsura inductive structure: a join of pairs is the class of a linear subspace).

**Finite inclusion ⇒ unbounded coverage.**  `checkCert m ts D lam` is a finite Boolean check on an
integer matrix.  The main theorem `hodgeChar_iff_pairJoin_of_cert` shows that if it succeeds then,
in *every* dimension `n`, a list `γ` is a Fermat Hodge character of degree `m` iff it is (up to
order) a join of vanishing pairs.  One finite computation settles infinitely many dimensions.

Certificates are given for `m = 4` and every prime `m ≤ 43`.  They exist exactly when
the Stickelberger matrix `(2 ((t b) mod m) - m)` has trivial rational kernel; for prime `m` this is
equivalent to `B_{1,χ} ≠ 0` for all odd characters `χ` (classical, not formalized here).
`m = 6` shows the boundary: `[1, 3, 4, 4]` is a Hodge character that is *not* a join of pairs.
Lab extension (2026-12-29): this boundary is now proved for **every composite `m ≥ 6`**
(`exists_nonpair_hodge_of_composite`, `no_cert_of_composite`) by the row-count dimension
argument: the signed Stickelberger system has fewer representative-unit rows than profile
columns, so a nonzero rational kernel direction always exists.  The distribution identity
(`distribution_identity`, `distributionWord_isHodgeChar`) additionally certifies explicit
Hodge words `W_{p,q,a}` for odd `p` with `m = p q`.  Neither result is a counterexample to
the Hodge conjecture: extra directions may still be algebraic for other reasons.

Scope: this file is purely combinatorial.  The geometric step "join of vanishing pairs ⇒ algebraic
cycle" (Shioda–Katsura) is a cited classical theorem, not formalized here.
-/

namespace FermatStickelbergerAllDim

open Finset

/-! ## Definitions -/

/-- Shioda weight `W_m(t, γ) = ∑_{a ∈ γ} ((t * a) mod m)` (same as `hodge232.weightSum`). -/
def weightSum (m t : ℕ) (γ : List ℕ) : ℕ :=
  (γ.map fun a => (t * a) % m).sum

/-- Dimension-free Fermat Hodge character of degree `m`. -/
def IsHodgeChar (m : ℕ) (γ : List ℕ) : Prop :=
  (∀ a ∈ γ, 0 < a ∧ a < m) ∧ γ.length % 2 = 0 ∧
    ∀ t : ℕ, 0 < t → t < m → Nat.gcd t m = 1 → 2 * weightSum m t γ = γ.length * m

/-- `hodge232`'s dimension-graded Hodge character set `𝔅_m^n`. -/
def InB (m n : ℕ) (α : List ℕ) : Prop :=
  (2 ≤ m ∧ n % 2 = 0 ∧ α.length = n + 2 ∧ (∀ a ∈ α, 0 < a ∧ a < m) ∧ α.sum % m = 0) ∧
    ∀ t : ℕ, 0 < t → t < m → Nat.gcd t m = 1 → weightSum m t α = (n / 2 + 1) * m

/-- Join of vanishing pairs `[a, m - a]`. -/
def pairJoin (m : ℕ) : List ℕ → List ℕ
  | [] => []
  | a :: ps => a :: (m - a) :: pairJoin m ps

/-- Stickelberger linear form `g_t(b) = 2 ((t b) mod m) - m`. -/
def gform (m t b : ℕ) : ℤ := 2 * (((t * b) % m : ℕ) : ℤ) - m

/-- Left side of a certificate row: `∑_t λ_t g_t(b)`. -/
def rowLhs (m : ℕ) (ts : List ℕ) (row : List ℤ) (b : ℕ) : ℤ :=
  ((ts.zip row).map fun p => p.2 * gform m p.1 b).sum

/-- Right side of certificate row `a`: `D ([b = a] - [b = m - a])`. -/
def rowTarget (m : ℕ) (D : ℤ) (a b : ℕ) : ℤ :=
  D * ((if b = a then 1 else 0) - (if b = m - a then 1 else 0))

/-- The finite certificate check. -/
def checkCert (m : ℕ) (ts : List ℕ) (D : ℤ) (lam : List (List ℤ)) : Bool :=
  decide (D ≠ 0) &&
    ts.all (fun t => decide (0 < t ∧ t < m ∧ Nat.gcd t m = 1)) &&
    (List.range ((m - 1) / 2)).all fun i =>
      (List.range m).all fun b =>
        decide (b = 0) || decide (rowLhs m ts (lam.getD i []) b = rowTarget m D (i + 1) b)

/-! ## Basic list lemmas -/

lemma weightSum_cons (m t x : ℕ) (xs : List ℕ) :
    weightSum m t (x :: xs) = (t * x) % m + weightSum m t xs := by
  simp [weightSum]

lemma sum_gform (m t : ℕ) (γ : List ℕ) :
    (γ.map (gform m t)).sum = 2 * (weightSum m t γ : ℤ) - (γ.length : ℤ) * m := by
  induction γ with
  | nil => simp [weightSum]
  | cons x xs ih =>
    rw [List.map_cons, List.sum_cons, ih, weightSum_cons, List.length_cons]
    simp only [gform]
    push_cast
    ring

lemma sum_map_eq_sum_count (f : ℕ → ℤ) (m : ℕ) :
    ∀ γ : List ℕ, (∀ a ∈ γ, a < m) →
      (γ.map f).sum = ∑ b ∈ range m, (γ.count b : ℤ) * f b
  | [], _ => by simp
  | x :: xs, h => by
    have hx : x < m := h x (by simp)
    have ih := sum_map_eq_sum_count f m xs (fun a ha => h a (by simp [ha]))
    rw [List.map_cons, List.sum_cons, ih]
    have hsplit : ∀ b ∈ range m, ((x :: xs).count b : ℤ) * f b =
        (xs.count b : ℤ) * f b + (if x = b then f b else 0) := by
      intro b _
      rw [List.count_cons]
      by_cases hxb : x = b
      · subst hxb; simp; ring
      · simp [hxb]
    rw [sum_congr rfl hsplit, sum_add_distrib, sum_ite_eq, ite_eq_left (mem_range.mpr hx)]
    ring

lemma swap_sum (s : Finset ℕ) (c : ℕ → ℤ) (G : ℕ → ℕ → ℤ) (l : List (ℕ × ℤ)) :
    ∑ b ∈ s, c b * (l.map fun p => p.2 * G p.1 b).sum =
      (l.map fun p => p.2 * ∑ b ∈ s, c b * G p.1 b).sum := by
  induction l with
  | nil => simp
  | cons p l ih =>
    simp only [List.map_cons, List.sum_cons, mul_add, sum_add_distrib, ih, mul_sum]
    congr 1
    exact sum_congr rfl fun b _ => by ring

lemma pairJoin_length (m : ℕ) (ps : List ℕ) : (pairJoin m ps).length = 2 * ps.length := by
  induction ps with
  | nil => rfl
  | cons a ps ih => simp [pairJoin, ih]; ring

lemma pairJoin_mem {m : ℕ} {ps : List ℕ} (hps : ∀ a ∈ ps, 0 < a ∧ a < m) :
    ∀ x ∈ pairJoin m ps, 0 < x ∧ x < m := by
  induction ps with
  | nil => simp [pairJoin]
  | cons a ps ih =>
    have ha := hps a (by simp)
    have ih' := ih (fun x hx => hps x (by simp [hx]))
    intro x hx
    simp only [pairJoin, List.mem_cons] at hx
    rcases hx with rfl | rfl | hx
    · exact ha
    · omega
    · exact ih' x hx

lemma pairJoin_count {m : ℕ} {ps : List ℕ} (hps : ∀ a ∈ ps, 0 < a ∧ a < m) {y : ℕ}
    (_hy0 : 0 < y) (hym : y < m) :
    (pairJoin m ps).count y = ps.count y + ps.count (m - y) := by
  induction ps with
  | nil => simp [pairJoin]
  | cons a ps ih =>
    have ha := hps a (by simp)
    have ih' := ih (fun x hx => hps x (by simp [hx]))
    simp only [pairJoin, List.count_cons, ih', beq_iff_eq]
    split_ifs <;> omega

lemma count_filter_ite (p : ℕ → Bool) (z : ℕ) :
    ∀ l : List ℕ, (l.filter p).count z = if p z then l.count z else 0
  | [] => by simp
  | x :: xs => by
    have ih := count_filter_ite p z xs
    by_cases hx : p x = true
    · rw [List.filter_cons_of_pos hx, List.count_cons, List.count_cons, ih]
      by_cases hxz : x = z
      · subst hxz; simp [hx]
      · simp [hxz]
    · rw [List.filter_cons_of_neg hx, ih, List.count_cons]
      by_cases hxz : x = z
      · subst hxz; simp [hx]
      · simp [hxz]

/-! ## Soundness: joins of vanishing pairs are Hodge characters -/

lemma pair_weight {m t a : ℕ} (ht : Nat.gcd t m = 1) (ha0 : 0 < a) (ham : a < m) :
    (t * a) % m + (t * (m - a)) % m = m := by
  have hm : 0 < m := by omega
  have h1 : ((t * a) % m + (t * (m - a)) % m) % m = 0 := by
    rw [← Nat.add_mod, ← Nat.mul_add, Nat.add_sub_cancel' ham.le, Nat.mul_mod_left]
  have h2 : (t * a) % m ≠ 0 := by
    intro h0
    have hdvd : m ∣ t * a := Nat.dvd_of_mod_eq_zero h0
    have hcop : Nat.Coprime m t := by rw [Nat.coprime_comm]; exact ht
    have : m ∣ a := hcop.dvd_of_dvd_mul_left hdvd
    exact absurd (Nat.le_of_dvd ha0 this) (by omega)
  have hlt1 := Nat.mod_lt (t * a) hm
  have hlt2 := Nat.mod_lt (t * (m - a)) hm
  obtain ⟨j, hj⟩ := Nat.dvd_of_mod_eq_zero h1
  rcases j with _ | _ | j
  · omega
  · omega
  · nlinarith

theorem pairJoin_isHodgeChar {m : ℕ} {ps : List ℕ} (hps : ∀ a ∈ ps, 0 < a ∧ a < m) :
    IsHodgeChar m (pairJoin m ps) := by
  refine ⟨pairJoin_mem hps, by rw [pairJoin_length]; omega, ?_⟩
  intro t _ _ ht
  induction ps with
  | nil => simp [pairJoin, weightSum]
  | cons a ps ih =>
    have ha := hps a (by simp)
    have ih' := ih (fun x hx => hps x (by simp [hx]))
    have hw := pair_weight ht ha.1 ha.2
    simp only [pairJoin, weightSum_cons, List.length_cons] at ih' ⊢
    nlinarith [ih', hw]

/-- `hodge232`'s `𝔅_m^n` is contained in the dimension-free predicate. -/
theorem isHodgeChar_of_inB {m n : ℕ} {α : List ℕ} (h : InB m n α) : IsHodgeChar m α := by
  obtain ⟨⟨_, hn, hlen, hmem, _⟩, hw⟩ := h
  refine ⟨hmem, by omega, fun t h0 ht hg => ?_⟩
  rw [hw t h0 ht hg, hlen]
  have : 2 * (n / 2 + 1) = n + 2 := by omega
  rw [← mul_assoc, this]

/-! ## Certificate ⇒ mirror symmetry of counts -/

lemma hodge_count_eq {m : ℕ} {γ : List ℕ} (hγ : IsHodgeChar m γ) {t : ℕ} (h0 : 0 < t)
    (ht : t < m) (hg : Nat.gcd t m = 1) :
    ∑ b ∈ range m, (γ.count b : ℤ) * gform m t b = 0 := by
  rw [← sum_map_eq_sum_count _ m γ (fun a ha => (hγ.1 a ha).2), sum_gform]
  have := hγ.2.2 t h0 ht hg
  have hz : (2 * weightSum m t γ : ℤ) = (γ.length * m : ℕ) := by exact_mod_cast this
  push_cast at hz
  linarith

lemma target_sum (m : ℕ) (D : ℤ) (c : ℕ → ℤ) {a : ℕ} (ha1 : 1 ≤ a) (ha : 2 * a < m) :
    ∑ b ∈ range m, c b * rowTarget m D a b = D * (c a - c (m - a)) := by
  have hne : a ≠ m - a := by omega
  have hsplit : ∀ b ∈ range m, c b * rowTarget m D a b =
      D * (if a = b then c b else 0) - D * (if m - a = b then c b else 0) := by
    intro b _
    simp only [rowTarget]
    by_cases h1 : b = a
    · subst h1
      simp only [ite_true, hne, hne.symm, ite_false]
      ring
    · by_cases h2 : b = m - a
      · subst h2
        simp only [ite_true, hne, hne.symm, ite_false]
        ring
      · simp [h1, h2, Ne.symm h1, Ne.symm h2]
  rw [sum_congr rfl hsplit, sum_sub_distrib, ← mul_sum, ← mul_sum, sum_ite_eq, sum_ite_eq,
    ite_eq_left (mem_range.mpr (by omega)), ite_eq_left (mem_range.mpr (by omega)) ]
  ring

/-- **Key lemma.** A valid certificate forces `count a γ = count (m - a) γ` for every Hodge
character `γ` and every `a` with `1 ≤ a`, `2a < m`. -/
theorem mirror_of_cert {m : ℕ} {ts : List ℕ} {D : ℤ} {lam : List (List ℤ)}
    (hcert : checkCert m ts D lam = true) {γ : List ℕ} (hγ : IsHodgeChar m γ)
    {a : ℕ} (ha1 : 1 ≤ a) (ha : 2 * a < m) :
    γ.count a = γ.count (m - a) := by
  simp only [checkCert, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true,
    List.mem_range, Bool.or_eq_true] at hcert
  obtain ⟨⟨hD, hts⟩, hrows⟩ := hcert
  have hrow := hrows (a - 1) (by omega)
  have ha' : a - 1 + 1 = a := by omega
  rw [ha'] at hrow
  set row := lam.getD (a - 1) []
  set c : ℕ → ℤ := fun b => (γ.count b : ℤ)
  have hc0 : c 0 = 0 := by
    simp only [c, Nat.cast_eq_zero, List.count_eq_zero]
    intro h0
    exact absurd (hγ.1 0 h0).1 (lt_irrefl 0)
  have hLR : ∑ b ∈ range m, c b * rowLhs m ts row b = ∑ b ∈ range m, c b * rowTarget m D a b := by
    refine sum_congr rfl fun b hb => ?_
    rcases hrow b (mem_range.mp hb) with h | h
    · rw [h, hc0]; ring
    · rw [h]
  have hL0 : ∑ b ∈ range m, c b * rowLhs m ts row b = 0 := by
    simp only [rowLhs]
    rw [swap_sum]
    refine List.sum_eq_zero fun x hx => ?_
    obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hx
    obtain ⟨t0, ht0, hg0⟩ := hts p.1 (List.of_mem_zip hp).1
    rw [hodge_count_eq hγ t0 ht0 hg0, mul_zero]
  rw [hL0, target_sum m D c ha1 ha] at hLR
  have hsub : c a - c (m - a) = 0 := by
    rcases mul_eq_zero.mp hLR.symm with h | h
    · exact absurd h hD
    · exact h
  have : (γ.count a : ℤ) = γ.count (m - a) := by
    have := sub_eq_zero.mp hsub
    simpa [c] using this
  exact_mod_cast this

/-! ## Mirror symmetry ⇒ join of vanishing pairs -/

/-- Explicit pair list: the small half of `γ` plus half of the middle entries `m / 2`. -/
def pairList (m : ℕ) (γ : List ℕ) : List ℕ :=
  γ.filter (fun x => decide (2 * x < m)) ++
    (if 2 * (m / 2) = m then List.replicate (γ.count (m / 2) / 2) (m / 2) else [])

/-- Leftover middle entry (`0` or `1` copies of `m / 2`). -/
def midRem (m : ℕ) (γ : List ℕ) : ℕ :=
  if 2 * (m / 2) = m then γ.count (m / 2) % 2 else 0

lemma pairList_mem {m : ℕ} (hm : 2 ≤ m) {γ : List ℕ} (hγ : ∀ a ∈ γ, 0 < a ∧ a < m) :
    ∀ a ∈ pairList m γ, 0 < a ∧ 2 * a ≤ m := by
  intro a ha
  simp only [pairList, List.mem_append, List.mem_filter, decide_eq_true_eq] at ha
  rcases ha with ⟨ha, h2⟩ | ha
  · exact ⟨(hγ a ha).1, h2.le⟩
  · split_ifs at ha with hev
    · have := List.eq_of_mem_replicate ha
      omega
    · simp at ha

lemma perm_pairJoin_of_mirror {m : ℕ} (hm : 2 ≤ m) {γ : List ℕ}
    (hγ : ∀ a ∈ γ, 0 < a ∧ a < m)
    (hmir : ∀ a, 1 ≤ a → 2 * a < m → γ.count a = γ.count (m - a)) :
    γ.Perm (pairJoin m (pairList m γ) ++ List.replicate (midRem m γ) (m / 2)) := by
  have hps : ∀ a ∈ pairList m γ, 0 < a ∧ a < m := fun a ha => by
    have := pairList_mem hm hγ a ha; omega
  rw [List.perm_iff_count]
  intro y
  rw [List.count_append, List.count_replicate]
  by_cases hy : 0 < y ∧ y < m
  · rw [pairJoin_count hps hy.1 hy.2]
    simp only [pairList, midRem, List.count_append, count_filter_ite, decide_eq_true_eq]
    by_cases hev : 2 * (m / 2) = m
    · simp only [hev, ite_true, List.count_replicate, beq_iff_eq]
      by_cases h1 : 2 * y < m
      · have h2 : ¬ 2 * (m - y) < m := by omega
        simp only [h1, h2, ite_true, ite_false]
        split_ifs <;> omega
      · by_cases h3 : 2 * y = m
        · have hk : m / 2 = y := by omega
          have hk' : m - y = y := by omega
          simp only [h1, ite_false, hk, hk', ite_true]
          omega
        · have h2 : 2 * (m - y) < m := by omega
          have hmy := hmir (m - y) (by omega) h2
          have hmm : m - (m - y) = y := by omega
          rw [hmm] at hmy
          simp only [h1, h2, ite_true, ite_false]
          split_ifs <;> omega
    · simp only [hev, ite_false, List.count_nil, add_zero]
      by_cases h1 : 2 * y < m
      · have h2 : ¬ 2 * (m - y) < m := by omega
        simp [h1, h2]
      · have h3 : 2 * y ≠ m := by omega
        have h2 : 2 * (m - y) < m := by omega
        have hmy := hmir (m - y) (by omega) h2
        have hmm : m - (m - y) = y := by omega
        rw [hmm] at hmy
        simp [h1, h2, hmy]
  · have hγy : γ.count y = 0 := by
      rw [List.count_eq_zero]
      intro hmem
      exact hy (hγ y hmem)
    have hpj : (pairJoin m (pairList m γ)).count y = 0 := by
      rw [List.count_eq_zero]
      intro hmem
      exact hy (pairJoin_mem hps y hmem)
    rw [hγy, hpj]
    simp only [midRem, beq_iff_eq]
    split_ifs <;> omega

/-! ## Main theorem: finite certificate ⇒ all dimensions -/

/-- **Finite certificate ⇒ every dimension.**  If `checkCert m ts D lam` succeeds, every Fermat
Hodge character of degree `m`, in every dimension, is a join of vanishing pairs. -/
theorem pairJoin_of_cert {m : ℕ} (hm : 2 ≤ m) {ts : List ℕ} {D : ℤ} {lam : List (List ℤ)}
    (hcert : checkCert m ts D lam = true) {γ : List ℕ} (hγ : IsHodgeChar m γ) :
    ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ m) ∧ γ.Perm (pairJoin m ps) := by
  have hmir := fun a ha1 ha => mirror_of_cert hcert hγ (a := a) ha1 ha
  have hperm := perm_pairJoin_of_mirror hm hγ.1 hmir
  refine ⟨pairList m γ, pairList_mem hm hγ.1, ?_⟩
  have hps : ∀ a ∈ pairList m γ, 0 < a ∧ a < m := fun a ha => by
    have := pairList_mem hm hγ.1 a ha; omega
  have hlen := hperm.length_eq
  rw [List.length_append, List.length_replicate, pairJoin_length] at hlen
  have hr : midRem m γ = 0 := by
    have hlt : midRem m γ < 2 := by
      simp only [midRem]; split_ifs
      · exact Nat.mod_lt _ (by norm_num)
      · norm_num
    have := hγ.2.1
    omega
  rwa [hr, List.replicate_zero, List.append_nil] at hperm

/-- **Exact characterization** for any degree `m` admitting a certificate. -/
theorem hodgeChar_iff_pairJoin_of_cert {m : ℕ} (hm : 2 ≤ m) {ts : List ℕ} {D : ℤ}
    {lam : List (List ℤ)} (hcert : checkCert m ts D lam = true) (γ : List ℕ) :
    IsHodgeChar m γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ m) ∧ γ.Perm (pairJoin m ps) := by
  constructor
  · exact pairJoin_of_cert hm hcert
  · rintro ⟨ps, hps, hp⟩
    have hps' : ∀ a ∈ ps, 0 < a ∧ a < m := fun a ha => by have := hps a ha; omega
    have hpj := pairJoin_isHodgeChar hps'
    refine ⟨fun a ha => hpj.1 a (hp.subset ha), by rw [hp.length_eq]; exact hpj.2.1, ?_⟩
    intro t h0 ht hg
    have hw : weightSum m t γ = weightSum m t (pairJoin m ps) := by
      simp only [weightSum]
      exact (hp.map _).sum_eq
    rw [hw, hp.length_eq]
    exact hpj.2.2 t h0 ht hg

/-- Graded form for `hodge232`'s `𝔅_m^n`. -/
theorem inB_pairJoin_of_cert {m : ℕ} (hm : 2 ≤ m) {ts : List ℕ} {D : ℤ} {lam : List (List ℤ)}
    (hcert : checkCert m ts D lam = true) :
    ∀ (n : ℕ) (γ : List ℕ), InB m n γ →
      ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ m) ∧ γ.Perm (pairJoin m ps) :=
  fun _ _ hγ => pairJoin_of_cert hm hcert (isHodgeChar_of_inB hγ)

/-! ## Boundary: the method necessarily fails for `m = 6` -/

lemma pairJoin_count_symm {m : ℕ} {ps : List ℕ} (hps : ∀ a ∈ ps, 0 < a ∧ a < m) {y : ℕ}
    (hy0 : 0 < y) (hym : y < m) :
    (pairJoin m ps).count y = (pairJoin m ps).count (m - y) := by
  rw [pairJoin_count hps hy0 hym, pairJoin_count hps (by omega) (by omega),
    Nat.sub_sub_self hym.le]
  ring

/-- `[1, 3, 4, 4]` is a Hodge character of the Fermat surface of degree `6`. -/
theorem m6_witness_isHodgeChar : IsHodgeChar 6 [1, 3, 4, 4] := by
  refine ⟨by decide, by decide, fun t h0 ht hg => ?_⟩
  interval_cases t <;> simp_all [weightSum]

/-- ... but it is not a join of vanishing pairs, so no certificate exists for `m = 6`. -/
theorem m6_witness_not_pairJoin :
    ¬ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 6) ∧ [1, 3, 4, 4].Perm (pairJoin 6 ps) := by
  rintro ⟨ps, hps, hp⟩
  have hps' : ∀ a ∈ ps, 0 < a ∧ a < 6 := fun a ha => by have := hps a ha; omega
  have h := pairJoin_count_symm hps' (y := 1) (by norm_num) (by norm_num)
  rw [← hp.count_eq, ← hp.count_eq] at h
  simp at h

theorem no_cert_m6 (ts : List ℕ) (D : ℤ) (lam : List (List ℤ)) :
    checkCert 6 ts D lam = false := by
  by_contra h
  have h' : checkCert 6 ts D lam = true := by simpa using h
  exact m6_witness_not_pairJoin (pairJoin_of_cert (by norm_num) h' m6_witness_isHodgeChar)

/-! ## Composite obstruction (lab extension, 2026-12-29) -/

lemma gform_comp_b {m t b : ℕ} (ht : Nat.gcd t m = 1) (hb0 : 0 < b) (hbm : b < m) :
    gform m t (m - b) = - gform m t b := by
  have hw := pair_weight ht hb0 hbm
  have hwz : (((t * b) % m : ℕ) : ℤ) + (((t * (m - b)) % m : ℕ) : ℤ) = (m : ℤ) := by exact_mod_cast hw
  simp only [gform]
  linarith

lemma residue_sum_neg {m t b : ℕ} (ht0 : 0 < t) (htm : t < m) (ht : Nat.gcd t m = 1)
    (hb0 : 0 < b) (hbm : b < m) :
    ((m - t) * b) % m + (t * b) % m = m := by
  have hm : 0 < m := by omega
  have hsum : (m - t) * b + t * b = m * b := by
    rw [Nat.sub_mul, Nat.sub_add_cancel]
    exact Nat.mul_le_mul_right b htm.le
  have h1 : (((m - t) * b) % m + (t * b) % m) % m = 0 := by
    rw [← Nat.add_mod, hsum, Nat.mul_comm m b, Nat.mul_mod_left]
  have h2 : (t * b) % m ≠ 0 := by
    intro h0
    have hdvd : m ∣ t * b := Nat.dvd_of_mod_eq_zero h0
    have hcop : Nat.Coprime m t := by rw [Nat.coprime_comm]; exact ht
    have : m ∣ b := hcop.dvd_of_dvd_mul_left hdvd
    exact absurd (Nat.le_of_dvd hb0 this) (by omega)
  have hlt1 := Nat.mod_lt ((m - t) * b) hm
  have hlt2 := Nat.mod_lt (t * b) hm
  obtain ⟨j, hj⟩ := Nat.dvd_of_mod_eq_zero h1
  rcases j with _ | _ | j
  · omega
  · omega
  · nlinarith

lemma gform_neg_t {m t b : ℕ} (ht0 : 0 < t) (htm : t < m) (ht : Nat.gcd t m = 1)
    (hb0 : 0 < b) (hbm : b < m) :
    gform m (m - t) b = - gform m t b := by
  have hw := residue_sum_neg ht0 htm ht hb0 hbm
  have hwz : ((((m - t) * b) % m : ℕ) : ℤ) + (((t * b) % m : ℕ) : ℤ) = (m : ℤ) := by exact_mod_cast hw
  simp only [gform]
  linarith

lemma gcd_sub_of_gcd {m t : ℕ} (htm : t ≤ m) (ht : Nat.gcd t m = 1) :
    Nat.gcd (m - t) m = 1 := by
  have hdiv : Nat.gcd (m - t) m ∣ Nat.gcd t m := by
    refine Nat.dvd_gcd ?_ (Nat.gcd_dvd_right _ _)
    have h1 := Nat.gcd_dvd_left (m - t) m
    have h2 := Nat.gcd_dvd_right (m - t) m
    have h3 : Nat.gcd (m - t) m ∣ m - (m - t) := Nat.dvd_sub h2 h1
    rwa [Nat.sub_sub_self htm] at h3
  rw [ht] at hdiv
  exact Nat.dvd_one.mp hdiv

lemma toNat_sub_toNat_neg (z : ℤ) : (z.toNat : ℤ) - ((-z).toNat : ℤ) = z := by
  by_cases h : 0 ≤ z
  · rw [Int.toNat_of_nonneg h, Int.toNat_eq_zero.mpr (by omega)]; simp
  · rw [Int.toNat_eq_zero.mpr (by omega), Int.toNat_of_nonneg (by omega : (0:ℤ) ≤ -z)]; simp

/-- Word built from a signed profile `z` on residues `1, …, k`. -/
def profWord (m : ℕ) (z : ℕ → ℤ) : ℕ → List ℕ
  | 0 => []
  | k + 1 => profWord m z k ++ List.replicate (z (k + 1)).toNat (k + 1) ++
      List.replicate (-z (k + 1)).toNat (m - (k + 1))

lemma profWord_succ (m : ℕ) (z : ℕ → ℤ) (k : ℕ) :
    profWord m z (k + 1) = profWord m z k ++ List.replicate (z (k + 1)).toNat (k + 1) ++
      List.replicate (-z (k + 1)).toNat (m - (k + 1)) := rfl

lemma profWord_mem_range {m : ℕ} (z : ℕ → ℤ) :
    ∀ (k : ℕ), ∀ x ∈ profWord m z k, x ≤ k ∨ m - k ≤ x
  | 0, x, hx => by simp [profWord] at hx
  | k + 1, x, hx => by
    have ih := profWord_mem_range (m := m) z k
    rw [profWord_succ] at hx
    simp only [List.mem_append] at hx
    rcases hx with (hx | hx) | hx
    · rcases ih x hx with h | h
      · exact Or.inl (by omega)
      · exact Or.inr (by omega)
    · rw [(List.mem_replicate.mp hx).2]; exact Or.inl le_rfl
    · rw [(List.mem_replicate.mp hx).2]; exact Or.inr (by omega)

lemma profWord_mem {m : ℕ} (hm : 3 ≤ m) (z : ℕ → ℤ) :
    ∀ {k : ℕ}, k ≤ (m - 1) / 2 → ∀ x ∈ profWord m z k, 0 < x ∧ x < m
  | 0, _, x, hx => by simp [profWord] at hx
  | k + 1, hk, x, hx => by
    have ih := profWord_mem hm z (k := k) (by omega)
    have hk1 : k + 1 < m := by omega
    rw [profWord_succ] at hx
    simp only [List.mem_append] at hx
    rcases hx with (hx | hx) | hx
    · exact ih x hx
    · rw [(List.mem_replicate.mp hx).2]; exact ⟨by omega, hk1⟩
    · rw [(List.mem_replicate.mp hx).2]; constructor <;> omega

lemma profWord_sum_gform {m : ℕ} (hm : 3 ≤ m) (z : ℕ → ℤ) {t : ℕ}
    (ht : Nat.gcd t m = 1) :
    ∀ {k : ℕ}, k ≤ (m - 1) / 2 →
      ((profWord m z k).map (gform m t)).sum =
        ∑ a ∈ Finset.range k, z (a + 1) * gform m t (a + 1)
  | 0, _ => by simp [profWord]
  | k + 1, hk => by
    have ih := profWord_sum_gform hm z ht (k := k) (by omega)
    have hk1 : k + 1 < m := by omega
    have hcomp := gform_comp_b ht (show 0 < k + 1 by omega) hk1
    rw [Finset.sum_range_succ]
    simp only [profWord, List.map_append, List.sum_append, List.map_replicate,
      List.sum_replicate, ih]
    rw [hcomp]
    have key : (z (k + 1)).toNat • gform m t (k + 1) +
        (-z (k + 1)).toNat • (- gform m t (k + 1)) =
        z (k + 1) * gform m t (k + 1) := by
      rw [nsmul_eq_mul, nsmul_eq_mul]
      have h := toNat_sub_toNat_neg (z (k + 1))
      have key2 : ((z (k + 1)).toNat - ((-z (k + 1)).toNat : ℤ)) * gform m t (k + 1) =
          z (k + 1) * gform m t (k + 1) := by
        rw [h]
      rw [← key2]; ring
    rw [add_assoc, key]

lemma profWord_count {m : ℕ} (hm : 3 ≤ m) (z : ℕ → ℤ) :
    ∀ {k : ℕ}, k ≤ (m - 1) / 2 → ∀ {a : ℕ}, 1 ≤ a → a ≤ k →
      (profWord m z k).count a = (z a).toNat ∧
        (profWord m z k).count (m - a) = (-z a).toNat
  | 0, _, _a, ha1, hak => absurd (by omega : ¬ (1 ≤ _a ∧ _a ≤ 0)) (by omega)
  | k + 1, hk, a, ha1, hak => by
    have h2k : 2 * (k + 1) < m := by omega
    by_cases hak' : a ≤ k
    · have ih := profWord_count hm z (k := k) (by omega) ha1 hak'
      have e1 : k + 1 ≠ a := by omega
      have e2 : m - (k + 1) ≠ a := by omega
      have e3 : k + 1 ≠ m - a := by omega
      have e4 : m - (k + 1) ≠ m - a := by omega
      rw [profWord_succ]
      simp only [List.count_append, List.count_replicate, beq_iff_eq, e1, e2, e3, e4,
        ite_false, ih.1, ih.2, add_zero]
      exact ⟨trivial, trivial⟩
    · have haa : a = k + 1 := by omega
      subst haa
      have hold1 : (profWord m z k).count (k + 1) = 0 := by
        rw [List.count_eq_zero]
        intro hy
        rcases profWord_mem_range (m := m) z k (k + 1) hy with h1 | h1 <;> omega
      have hold2 : (profWord m z k).count (m - (k + 1)) = 0 := by
        rw [List.count_eq_zero]
        intro hy
        rcases profWord_mem_range (m := m) z k (m - (k + 1)) hy with h1 | h1 <;> omega
      have ene : k + 1 ≠ m - (k + 1) := by omega
      have ene2 : m - (k + 1) ≠ k + 1 := Ne.symm ene
      rw [profWord_succ]
      simp only [List.count_append, List.count_replicate, beq_iff_eq, ene, ene2, ite_false,
        ite_true, hold1, hold2, zero_add, add_zero]
      exact ⟨trivial, trivial⟩


lemma isHodge_of_gform_sum {m : ℕ} {γ : List ℕ}
    (hmem : ∀ a ∈ γ, 0 < a ∧ a < m) (hlen : γ.length % 2 = 0)
    (hsum : ∀ t : ℕ, 0 < t → t < m → Nat.gcd t m = 1 → (γ.map (gform m t)).sum = 0) :
    IsHodgeChar m γ := by
  refine ⟨hmem, hlen, fun t h0 ht hg => ?_⟩
  have h1 := sum_gform m t γ
  rw [hsum t h0 ht hg] at h1
  have h2 : (2 * (weightSum m t γ : ℤ)) = (γ.length : ℤ) * (m : ℤ) := by linarith
  have h3 : ((2 * weightSum m t γ : ℕ) : ℤ) = ((γ.length * m : ℕ) : ℤ) := by
    push_cast
    linarith
  exact_mod_cast h3

lemma kernel_sum_all_units {m : ℕ} (hm : 3 ≤ m) (z : ℕ → ℤ)
    (hz : ∀ t : ℕ, 1 ≤ t → t ≤ (m - 1) / 2 → Nat.gcd t m = 1 →
      ∑ a ∈ Finset.range ((m - 1) / 2), z (a + 1) * gform m t (a + 1) = 0)
    {t : ℕ} (ht0 : 0 < t) (htm : t < m) (hg : Nat.gcd t m = 1) :
    ∑ a ∈ Finset.range ((m - 1) / 2), z (a + 1) * gform m t (a + 1) = 0 := by
  by_cases hle : t ≤ (m - 1) / 2
  · exact hz t ht0 hle hg
  · have h2t : m < 2 * t := by
      rcases lt_trichotomy (2 * t) m with h | h | h
      · omega
      · exfalso
        have hdvd : t ∣ Nat.gcd t m := Nat.dvd_gcd (dvd_refl t) ⟨2, by omega⟩
        rw [hg] at hdvd
        have : t = 1 := Nat.dvd_one.mp hdvd
        omega
      · exact h
    have hg2 : Nat.gcd (m - t) m = 1 := gcd_sub_of_gcd htm.le hg
    have hle2 : m - t ≤ (m - 1) / 2 := by omega
    have hneg : ∑ a ∈ Finset.range ((m - 1) / 2), z (a + 1) * gform m t (a + 1) =
        - ∑ a ∈ Finset.range ((m - 1) / 2), z (a + 1) * gform m (m - t) (a + 1) := by
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun a ha => ?_
      have ha' : a < (m - 1) / 2 := Finset.mem_range.mp ha
      have hb : a + 1 < m := by omega
      have hgg := gform_neg_t ht0 htm hg (show 0 < a + 1 by omega) hb
      rw [hgg]; ring
    rw [hneg, hz (m - t) (by omega) hle2 hg2, neg_zero]

lemma toNat_add_toNat_neg (z : ℤ) : z.toNat + (-z).toNat = z.natAbs :=
  Int.toNat_add_toNat_neg_eq_natAbs z

lemma profWord_length (m : ℕ) (z : ℕ → ℤ) :
    ∀ k : ℕ, (profWord m z k).length = ∑ a ∈ Finset.range k, (z (a + 1)).natAbs
  | 0 => by simp [profWord]
  | k + 1 => by
    rw [profWord_succ, List.length_append, List.length_append, List.length_replicate,
      List.length_replicate, profWord_length m z k, Finset.sum_range_succ,
      add_assoc, toNat_add_toNat_neg]

theorem exists_nonpair_hodge_of_kernel {m : ℕ} (hm : 3 ≤ m) (z : ℕ → ℤ)
    (hz : ∀ t : ℕ, 1 ≤ t → t ≤ (m - 1) / 2 → Nat.gcd t m = 1 →
      ∑ a ∈ Finset.range ((m - 1) / 2), z (a + 1) * gform m t (a + 1) = 0)
    {a : ℕ} (ha1 : 1 ≤ a) (hak : a ≤ (m - 1) / 2) (hza : z a ≠ 0) :
    ∃ γ : List ℕ, IsHodgeChar m γ ∧ γ.count a ≠ γ.count (m - a) := by
  set k := (m - 1) / 2 with hkdef
  set w : ℕ → ℤ := fun b => 2 * z b with hwdef
  set γ0 := profWord m w k with hγ0def
  have hzw : ∀ t : ℕ, 1 ≤ t → t ≤ (m - 1) / 2 → Nat.gcd t m = 1 →
      ∑ a ∈ Finset.range ((m - 1) / 2), w (a + 1) * gform m t (a + 1) = 0 := by
    intro t h1 h2 h3
    have h := hz t h1 h2 h3
    have : ∑ a ∈ Finset.range ((m - 1) / 2), w (a + 1) * gform m t (a + 1) =
        2 * ∑ a ∈ Finset.range ((m - 1) / 2), z (a + 1) * gform m t (a + 1) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun a _ => by simp [hwdef]; ring
    rw [this, h, mul_zero]
  have hsum0 : ∀ t : ℕ, 0 < t → t < m → Nat.gcd t m = 1 →
      (γ0.map (gform m t)).sum = 0 := by
    intro t h0 ht hg
    rw [hγ0def, profWord_sum_gform hm w hg (le_refl k)]
    exact kernel_sum_all_units hm w hzw h0 ht hg
  have hlen : γ0.length % 2 = 0 := by
    have h1 : γ0.length = 2 * ∑ a ∈ Finset.range k, (z (a + 1)).natAbs := by
      rw [hγ0def, profWord_length, Finset.mul_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      simp [hwdef, Int.natAbs_mul]
    rw [h1, Nat.mul_mod_right]
  have hc := profWord_count hm w (k := k) (le_refl k) ha1 hak
  have hcnt0 : γ0.count a ≠ γ0.count (m - a) := by
    rw [hγ0def, hc.1, hc.2]
    intro heq
    have heqz : ((w a).toNat : ℤ) = ((-w a).toNat : ℤ) := by exact_mod_cast heq
    have hdiff := toNat_sub_toNat_neg (w a)
    have hw0 : w a = 0 := by linarith
    simp [hwdef] at hw0
    exact hza hw0
  exact ⟨γ0, isHodge_of_gform_sum (profWord_mem hm w (le_refl k)) hlen hsum0, hcnt0⟩

/-! ## Constructive signed-profile surjection (follow-up 16)

The profile word `profWord` already realizes any prescribed
signed multiplicities.  What remains for an exact (undoubled)
lift of an integer kernel profile is parity of the word length:
for odd `m` the `t = 1` kernel equation forces even length; for
even `m` one self-complementary entry `m/2` corrects the parity
without changing any signed profile coordinate. -/

/-- Signed Stickelberger profile of a word at the pair `a, m-a`. -/
def signedProfile (m : ℕ) (γ : List ℕ) (a : ℕ) : ℤ :=
  (γ.count a : ℤ) - (γ.count (m - a) : ℤ)

lemma signedProfile_profWord {m : ℕ} (hm : 3 ≤ m) (z : ℕ → ℤ)
    {a : ℕ} (ha1 : 1 ≤ a) (hak : a ≤ (m - 1) / 2) :
    signedProfile m (profWord m z ((m - 1) / 2)) a = z a := by
  have hc := profWord_count hm z (le_refl _) ha1 hak
  simp only [signedProfile, hc.1, hc.2]
  exact toNat_sub_toNat_neg (z a)

lemma gform_mid {m q t : ℕ} (hm : m = 2 * q) (hq : 0 < q)
    (htodd : t % 2 = 1) : gform m t q = 0 := by
  obtain ⟨s, hs⟩ : Odd t := Nat.odd_iff.mpr htodd
  have hmod : (t * q) % m = q := by
    rw [hm, hs]
    have h1 : ((2 * s + 1) * q) % (2 * q) = (q + s * (2 * q)) % (2 * q) := by
      ring_nf
    rw [h1, mul_comm s (2 * q), Nat.add_mul_mod_self_left,
      Nat.mod_eq_of_lt (by omega)]
  simp only [gform, hmod]
  omega

/-- **Constructive integral lift.** Every integer signed profile
in the kernel of the representative-unit Stickelberger system is
the signed profile of an actual Hodge character.  This is the
surjectivity of the signed-profile map from Hodge tuples onto the
integer kernel; rational spanning alone would not suffice. -/
theorem signedProfile_surjective_on_integerKernel {m : ℕ} (hm : 3 ≤ m)
    (z : ℕ → ℤ)
    (hz : ∀ t : ℕ, 1 ≤ t → t ≤ (m - 1) / 2 → Nat.gcd t m = 1 →
      ∑ a ∈ Finset.range ((m - 1) / 2), z (a + 1) * gform m t (a + 1) = 0) :
    ∃ γ : List ℕ, IsHodgeChar m γ ∧
      ∀ a : ℕ, 1 ≤ a → a ≤ (m - 1) / 2 → signedProfile m γ a = z a := by
  set k := (m - 1) / 2 with hkdef
  set γ0 := profWord m z k with hγ0def
  have hsum0 : ∀ t : ℕ, 0 < t → t < m → Nat.gcd t m = 1 →
      (γ0.map (gform m t)).sum = 0 := by
    intro t h0 ht hg
    rw [hγ0def, profWord_sum_gform hm z hg (le_refl k)]
    exact kernel_sum_all_units hm z hz h0 ht hg
  have hprof0 : ∀ a : ℕ, 1 ≤ a → a ≤ (m - 1) / 2 →
      signedProfile m γ0 a = z a :=
    fun a ha1 hak => signedProfile_profWord hm z ha1 hak
  by_cases hpar : γ0.length % 2 = 0
  · exact ⟨γ0,
      isHodge_of_gform_sum (profWord_mem hm z (le_refl k)) hpar hsum0,
      hprof0⟩
  · by_cases hmEven : m % 2 = 0
    · obtain ⟨q, hq⟩ : ∃ q : ℕ, m = 2 * q := ⟨m / 2, by omega⟩
      have hq0 : 0 < q := by omega
      have hlen : (γ0 ++ [q]).length % 2 = 0 := by
        rw [List.length_append, List.length_singleton]
        omega
      have hmem : ∀ x ∈ γ0 ++ [q], 0 < x ∧ x < m := by
        intro x hx
        rw [List.mem_append, List.mem_singleton] at hx
        rcases hx with hx | rfl
        · exact profWord_mem hm z (le_refl k) x hx
        · omega
      have hsum : ∀ t : ℕ, 0 < t → t < m → Nat.gcd t m = 1 →
          ((γ0 ++ [q]).map (gform m t)).sum = 0 := by
        intro t h0 ht hg
        have htodd : t % 2 = 1 := by
          by_contra hcon
          have hlt := Nat.mod_lt t (show 0 < 2 by norm_num)
          have h2t : 2 ∣ t := Nat.dvd_of_mod_eq_zero (by omega)
          have h2g : 2 ∣ Nat.gcd t m :=
            Nat.dvd_gcd h2t ⟨q, hq⟩
          rw [hg] at h2g
          norm_num at h2g
        rw [List.map_append, List.sum_append, hsum0 t h0 ht hg]
        simp [gform_mid hq hq0 htodd]
      have hprof : ∀ a : ℕ, 1 ≤ a → a ≤ (m - 1) / 2 →
          signedProfile m (γ0 ++ [q]) a = z a := by
        intro a ha1 hak
        have haq : a ≠ q := by omega
        have hmaq : m - a ≠ q := by omega
        have e1 : (γ0 ++ [q]).count a = γ0.count a := by
          rw [List.count_append]
          simp [List.count_singleton, Ne.symm haq]
        have e2 : (γ0 ++ [q]).count (m - a) = γ0.count (m - a) := by
          rw [List.count_append]
          simp [List.count_singleton, Ne.symm hmaq]
        rw [← hprof0 a ha1 hak]
        simp only [signedProfile, e1, e2]
      exact ⟨γ0 ++ [q], isHodge_of_gform_sum hmem hlen hsum, hprof⟩
    · exfalso
      have h1 := sum_gform m 1 γ0
      rw [hsum0 1 (by norm_num) (by omega) (Nat.gcd_one_left m)] at h1
      have hev : Even ((γ0.length : ℤ) * (m : ℤ)) :=
        ⟨(weightSum m 1 γ0 : ℤ), by linarith⟩
      rcases Int.even_mul.mp hev with hL | hmE
      · have hL2 : Even γ0.length := by exact_mod_cast hL
        rw [Nat.even_iff] at hL2
        exact hpar hL2
      · have hmE2 : Even m := by exact_mod_cast hmE
        rw [Nat.even_iff] at hmE2
        exact hmEven hmE2

/-- Kernel of the signed-profile map on words: vanishing signed
profile iff the word is, up to permutation, a join of complementary
pairs plus at most one self-complementary midpoint entry. -/
theorem signedProfile_eq_zero_iff {m : ℕ} (hm : 2 ≤ m) {γ : List ℕ}
    (hγ : ∀ a ∈ γ, 0 < a ∧ a < m) :
    (∀ a : ℕ, 1 ≤ a → 2 * a < m → signedProfile m γ a = 0) ↔
      ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ m) ∧
        γ.Perm (pairJoin m ps ++ List.replicate (midRem m γ) (m / 2)) := by
  constructor
  · intro h0
    have hmir : ∀ a : ℕ, 1 ≤ a → 2 * a < m →
        γ.count a = γ.count (m - a) := by
      intro a ha1 ha2
      have h := h0 a ha1 ha2
      simp only [signedProfile, sub_eq_zero] at h
      exact_mod_cast h
    exact ⟨pairList m γ, pairList_mem hm hγ,
      perm_pairJoin_of_mirror hm hγ hmir⟩
  · rintro ⟨ps, hps, hp⟩ a ha1 ha2
    have hps' : ∀ x ∈ ps, 0 < x ∧ x < m :=
      fun x hx => by have := hps x hx; omega
    have hrepl : (List.replicate (midRem m γ) (m / 2)).count a =
        (List.replicate (midRem m γ) (m / 2)).count (m - a) := by
      by_cases hev : 2 * (m / 2) = m
      · have e1 : a ≠ m / 2 := by omega
        have e2 : m - a ≠ m / 2 := by omega
        simp [List.count_replicate, Ne.symm e1, Ne.symm e2]
      · simp [midRem, hev]
    have hcount : γ.count a = γ.count (m - a) := by
      rw [hp.count_eq, hp.count_eq, List.count_append,
        List.count_append, pairJoin_count_symm hps' ha1 (by omega),
        hrepl]
    simp only [signedProfile, hcount, sub_self]

theorem not_pairJoin_of_count_ne {m : ℕ} {γ : List ℕ} {a : ℕ} (ha0 : 0 < a) (ham : a < m)
    (hcnt : γ.count a ≠ γ.count (m - a)) :
    ¬ ∃ ps : List ℕ, (∀ x ∈ ps, 0 < x ∧ 2 * x ≤ m) ∧ γ.Perm (pairJoin m ps) := by
  rintro ⟨ps, hps, hp⟩
  have hps' : ∀ x ∈ ps, 0 < x ∧ x < m := fun x hx => by have := hps x hx; omega
  have h := pairJoin_count_symm hps' ha0 ham
  rw [← hp.count_eq, ← hp.count_eq] at h
  exact hcnt h

/-- Representative units `1 ≤ t ≤ (m-1)/2` (one from each pair `{t, m-t}`). -/
def halfUnits (m : ℕ) : Finset ℕ :=
  (Finset.Icc 1 ((m - 1) / 2)).filter (fun t => Nat.gcd t m = 1)

lemma halfUnits_card_lt {m : ℕ} (hm : 6 ≤ m) (hcomp : ¬ Nat.Prime m) :
    (halfUnits m).card < (m - 1) / 2 := by
  set p := Nat.minFac m with hpdef
  have hm1 : m ≠ 1 := by omega
  have hprime : Nat.Prime p := Nat.minFac_prime hm1
  have hpdvd : p ∣ m := Nat.minFac_dvd m
  have hp2 : 2 ≤ p := hprime.two_le
  have hple : p ≤ (m - 1) / 2 := by
    by_cases heven : 2 ∣ m
    · have hle2 : p ≤ 2 := Nat.minFac_le_of_dvd (by norm_num) heven
      omega
    · obtain ⟨k, hk⟩ := hpdvd
      have hk2 : 2 ≤ k := by
        rcases Nat.lt_or_ge k 2 with h | h
        · interval_cases k
          · omega
          · rw [hk] at hcomp; simp at hcomp; exact absurd hprime (by simpa using hcomp)
        · exact h
      have h2p : 2 * p ≤ m := by
        have := Nat.mul_le_mul_left p hk2
        rw [← hk] at this
        omega
      have hne : 2 * p ≠ m := by
        intro h
        exact heven ⟨p, by omega⟩
      omega
  have hpmem : p ∈ Finset.Icc 1 ((m - 1) / 2) := by
    exact Finset.mem_Icc.mpr ⟨by omega, hple⟩
  have hpnot : ¬ Nat.gcd p m = 1 := by
    intro hg
    have hd : p ∣ Nat.gcd p m := Nat.dvd_gcd (dvd_refl p) hpdvd
    rw [hg] at hd
    have := Nat.dvd_one.mp hd
    omega
  have hss : halfUnits m ⊂ Finset.Icc 1 ((m - 1) / 2) := by
    rw [halfUnits, Finset.filter_ssubset]
    exact ⟨p, hpmem, hpnot⟩
  have hcard := Finset.card_lt_card hss
  rw [Nat.card_Icc] at hcard
  omega

lemma exists_rat_kernel {m : ℕ} (hcard : (halfUnits m).card < (m - 1) / 2) :
    ∃ x : Fin ((m - 1) / 2) → ℚ, x ≠ 0 ∧
      ∀ t : ℕ, t ∈ halfUnits m →
        ∑ i : Fin ((m - 1) / 2), (gform m t (i.1 + 1) : ℚ) * x i = 0 := by
  set h := (m - 1) / 2 with hh
  set A : Matrix (halfUnits m) (Fin h) ℚ :=
    Matrix.of (fun t i => (gform m t.1 (i.1 + 1) : ℚ)) with hA
  set f : (Fin h → ℚ) →ₗ[ℚ] (halfUnits m → ℚ) := A.mulVecLin with hf
  have hker : LinearMap.ker f ≠ ⊥ := by
    by_contra hbot
    have hfin := LinearMap.finrank_range_add_finrank_ker f
    rw [hbot] at hfin
    have hrange : Module.finrank ℚ (LinearMap.range f) ≤
        Module.finrank ℚ (halfUnits m → ℚ) := Submodule.finrank_le _
    simp only [Module.finrank_fintype_fun_eq_card, Fintype.card_fin, Fintype.card_coe] at hfin hrange
    have hbotfin : Module.finrank ℚ (⊥ : Submodule ℚ (Fin h → ℚ)) = 0 := finrank_bot ℚ (Fin h → ℚ)
    omega
  obtain ⟨x, hxker, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hker
  have hfx : f x = 0 := LinearMap.mem_ker.mp hxker
  refine ⟨x, hx0, fun t ht => ?_⟩
  have := congrFun hfx ⟨t, ht⟩
  simpa [hf, hA, Matrix.mulVecLin, Matrix.mulVec, dotProduct, Matrix.of_apply] using this

lemma exists_int_kernel {m : ℕ}
    {x : Fin ((m - 1) / 2) → ℚ} (hx0 : x ≠ 0)
    (hxk : ∀ t : ℕ, 1 ≤ t → t ≤ (m - 1) / 2 → Nat.gcd t m = 1 →
      ∑ i : Fin ((m - 1) / 2), (gform m t (i.1 + 1) : ℚ) * x i = 0) :
    ∃ z : ℕ → ℤ, (∃ a : ℕ, 1 ≤ a ∧ a ≤ (m - 1) / 2 ∧ z a ≠ 0) ∧
      ∀ t : ℕ, 1 ≤ t → t ≤ (m - 1) / 2 → Nat.gcd t m = 1 →
        ∑ a ∈ Finset.range ((m - 1) / 2), z (a + 1) * gform m t (a + 1) = 0 := by
  set N : ℕ := ∏ i : Fin ((m - 1) / 2), (x i).den with hN
  have hNpos : 0 < N := by
    rw [hN]
    exact Finset.prod_pos fun i _ => Nat.pos_of_ne_zero (Rat.den_nz _)
  set zF : Fin ((m - 1) / 2) → ℤ := fun i => (x i).num * (N / (x i).den : ℕ) with hzF
  have hzcast : ∀ i : Fin ((m - 1) / 2), (zF i : ℚ) = (N : ℚ) * x i := by
    intro i
    obtain ⟨c, hc⟩ : (x i).den ∣ N := by
      rw [hN]
      exact Finset.dvd_prod_of_mem _ (Finset.mem_univ i)
    have hdenpos : 0 < (x i).den := Nat.pos_of_ne_zero (Rat.den_nz _)
    have hdiv : N / (x i).den = c := by
      rw [hc, Nat.mul_div_cancel_left _ hdenpos]
    have key : (N : ℚ) * x i = ((x i).num : ℚ) * (c : ℚ) := by
      have h := congrArg (fun q : ℚ => (N : ℚ) * q) (Rat.num_div_den (x i))
      rw [← h]
      have hdenq : ((x i).den : ℚ) ≠ 0 := by exact_mod_cast hdenpos.ne'
      have hc' : (N : ℚ) = (x i).den * c := by exact_mod_cast hc
      rw [hc']
      field_simp
    rw [hzF]
    simp only [hdiv]
    push_cast
    rw [key]
  set z : ℕ → ℤ := fun b => if hb : b - 1 < (m - 1) / 2 then zF ⟨b - 1, hb⟩ else 0 with hz
  set xN : ℕ → ℚ := fun b => if hb : b < (m - 1) / 2 then x ⟨b, hb⟩ else 0 with hxN
  have hzsucc : ∀ (a : ℕ) (ha : a < (m - 1) / 2), z (a + 1) = zF ⟨a, ha⟩ := by
    intro a ha
    simp [hz, ha]
  have hxNfin : ∀ i : Fin ((m - 1) / 2), xN i.1 = x i := by
    intro i
    simp [hxN, i.2]
  have hne : ∃ a : ℕ, 1 ≤ a ∧ a ≤ (m - 1) / 2 ∧ z a ≠ 0 := by
    by_contra hcon
    push Not at hcon
    apply hx0
    funext i
    have hi := hcon (i.1 + 1) (by omega) (by have := i.2; omega)
    rw [hzsucc i.1 i.2] at hi
    have hcast := hzcast ⟨i.1, i.2⟩
    rw [hi] at hcast
    simp only [Int.cast_zero] at hcast
    have hNq : (N : ℚ) ≠ 0 := by exact_mod_cast hNpos.ne'
    have hxi : x ⟨i.1, i.2⟩ = 0 := by
      rcases mul_eq_zero.mp hcast.symm with h | h
      · exact absurd h hNq
      · exact h
    have heta : (⟨i.1, i.2⟩ : Fin ((m - 1) / 2)) = i := Fin.eta i i.2
    rw [heta] at hxi
    exact hxi
  refine ⟨z, hne, fun t ht1 hth hg => ?_⟩
  have hq : ((∑ a ∈ Finset.range ((m - 1) / 2), z (a + 1) * gform m t (a + 1) : ℤ) : ℚ) = 0 := by
    calc ((∑ a ∈ Finset.range ((m - 1) / 2), z (a + 1) * gform m t (a + 1) : ℤ) : ℚ)
        = ∑ a ∈ Finset.range ((m - 1) / 2), ((z (a + 1) * gform m t (a + 1) : ℤ) : ℚ) :=
          Int.cast_sum _ _
      _ = (N : ℚ) * ∑ a ∈ Finset.range ((m - 1) / 2), (gform m t (a + 1) : ℚ) * xN a := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun a ha => ?_
          have ha' : a < (m - 1) / 2 := Finset.mem_range.mp ha
          rw [hzsucc a ha']
          push_cast
          rw [hzcast ⟨a, ha'⟩, ← hxNfin ⟨a, ha'⟩]
          ring
      _ = (N : ℚ) * ∑ i : Fin ((m - 1) / 2), (gform m t (i.1 + 1) : ℚ) * x i := by
          congr 1
          rw [← Fin.sum_univ_eq_sum_range (fun a => (gform m t (a + 1) : ℚ) * xN a)]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [hxNfin i]
      _ = 0 := by rw [hxk t ht1 hth hg, mul_zero]
  exact Int.cast_eq_zero.mp hq

theorem exists_nonpair_hodge_of_composite {m : ℕ} (hm : 6 ≤ m) (hcomp : ¬ Nat.Prime m) :
    ∃ γ : List ℕ, IsHodgeChar m γ ∧
      ¬ ∃ ps : List ℕ, (∀ x ∈ ps, 0 < x ∧ 2 * x ≤ m) ∧ γ.Perm (pairJoin m ps) := by
  obtain ⟨x, hx0, hxk⟩ := exists_rat_kernel (halfUnits_card_lt hm hcomp)
  have hxk' : ∀ t : ℕ, 1 ≤ t → t ≤ (m - 1) / 2 → Nat.gcd t m = 1 →
      ∑ i : Fin ((m - 1) / 2), (gform m t (i.1 + 1) : ℚ) * x i = 0 := by
    intro t h1 h2 h3
    refine hxk t ?_
    simp [halfUnits, Finset.mem_Icc, h1, h2, h3]
  obtain ⟨z, ⟨a, ha1, hak, hza⟩, hzk⟩ := exists_int_kernel hx0 hxk'
  obtain ⟨γ, hγ, hcnt⟩ := exists_nonpair_hodge_of_kernel (by omega) z hzk ha1 hak hza
  have ha0 : 0 < a := ha1
  have ham : a < m := by omega
  exact ⟨γ, hγ, not_pairJoin_of_count_ne ha0 ham hcnt⟩

/-- **No complementary-pair certificate exists for any composite degree `m ≥ 6`.** -/
theorem no_cert_of_composite {m : ℕ} (hm : 6 ≤ m) (hcomp : ¬ Nat.Prime m)
    (ts : List ℕ) (D : ℤ) (lam : List (List ℤ)) :
    checkCert m ts D lam = false := by
  by_contra h
  have h' : checkCert m ts D lam = true := by simpa using h
  obtain ⟨γ, hγ, hnot⟩ := exists_nonpair_hodge_of_composite hm hcomp
  exact hnot (pairJoin_of_cert (by omega) h' hγ)

/-! ## Distribution identity (lab extension) -/

lemma sum_mod_perm {p u α : ℕ} (hp : 0 < p) (hu : Nat.gcd u p = 1) :
    2 * (∑ j ∈ Finset.range p, (α + j * u) % p) = p * (p - 1) := by
  have : NeZero p := ⟨hp.ne'⟩
  have hsum : ∑ j ∈ Finset.range p, (α + j * u) % p = ∑ y ∈ Finset.range p, y := by
    refine Finset.sum_bij (fun j _ => (α + j * u) % p) ?_ ?_ ?_ ?_
    · intro j _
      exact Finset.mem_range.mpr (Nat.mod_lt _ hp)
    · intro j hj j' hj' heq
      have hjp : j < p := Finset.mem_range.mp hj
      have hjp' : j' < p := Finset.mem_range.mp hj'
      by_cases hp1 : p = 1
      · omega
      have hmodeq : α + j * u ≡ α + j' * u [MOD p] := heq
      have hz : ((α + j * u : ℕ) : ZMod p) = ((α + j' * u : ℕ) : ZMod p) :=
        (ZMod.natCast_eq_natCast_iff _ _ _).mpr hmodeq
      push_cast at hz
      have hju : (j : ZMod p) * u = (j' : ZMod p) * u := by
        linear_combination hz
      set U : (ZMod p)ˣ := ZMod.unitOfCoprime u hu with hUdef
      have huU : (u : ZMod p) = U.val := (ZMod.coe_unitOfCoprime u hu).symm
      rw [huU] at hju
      have hjeq : (j : ZMod p) = (j' : ZMod p) := by
        have h2 := congrArg (· * (U⁻¹).val) hju
        simpa [mul_assoc, ← Units.val_mul, mul_inv_cancel] using h2
      have hmod : j % p = j' % p := (ZMod.natCast_eq_natCast_iff _ _ _).mp hjeq
      rw [Nat.mod_eq_of_lt hjp, Nat.mod_eq_of_lt hjp'] at hmod
      exact hmod
    · intro y hy
      have hyp : y < p := Finset.mem_range.mp hy
      by_cases hp1 : p = 1
      · subst hp1; exact ⟨0, by norm_num, by rw [Nat.mod_one]; omega⟩
      set U : (ZMod p)ˣ := ZMod.unitOfCoprime u hu with hUdef
      set w : ZMod p := ((y : ZMod p) - α) * (U⁻¹).val with hwdef
      refine ⟨w.val, Finset.mem_range.mpr (ZMod.val_lt w), ?_⟩
      have hzw : ((α + w.val * u : ℕ) : ZMod p) = (y : ZMod p) := by
        push_cast
        have h1 : (w.val : ZMod p) = w := by simp
        have h2 : (u : ZMod p) = U.val := (ZMod.coe_unitOfCoprime u hu).symm
        rw [h1, h2, hwdef]
        have h3 : (U⁻¹).val * U.val = 1 := by
          rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
        calc (α : ZMod p) + ((y - α) * (U⁻¹).val) * U.val
            = α + (y - α) * ((U⁻¹).val * U.val) := by ring
          _ = α + (y - α) := by rw [h3, mul_one]
          _ = y := by ring
      have hmod : (α + w.val * u) % p = y % p :=
        (ZMod.natCast_eq_natCast_iff _ _ _).mp hzw
      rwa [Nat.mod_eq_of_lt hyp] at hmod
    · intro j _
      rfl
  rw [hsum, mul_comm]
  exact Finset.sum_range_id_mul_two p


lemma list_sum_range_map (f : ℕ → ℤ) : ∀ n : ℕ,
    ((List.range n).map f).sum = ∑ j ∈ Finset.range n, f j
  | 0 => by simp
  | n + 1 => by
    rw [List.range_succ, List.map_append, List.sum_append, list_sum_range_map f n,
      Finset.sum_range_succ]
    simp

lemma residue_distribution_step {p q t a j : ℕ} (hp : 0 < p) (hq : 0 < q) :
    (t * (a + j * q)) % (p * q) =
      (t * a) % q + q * ((t * a / q + j * (t % p)) % p) := by
  set α := t * a / q with hα
  set ρ := (t * a) % q with hρ
  set u := t % p with hu
  set s := α + j * u with hs
  have hta : t * a = α * q + ρ := by
    have h := Nat.div_add_mod (t * a) q
    rw [← hα, ← hρ, mul_comm q α] at h
    exact h.symm
  have ht : t = p * (t / p) + u := by
    have h := Nat.div_add_mod t p
    rw [← hu] at h
    omega
  have htq : t * q = (t / p) * (p * q) + u * q := by
    have h := congrArg (· * q) ht
    convert h using 1
    ring
  have htotal : t * (a + j * q) = (ρ + q * s) + (j * (t / p)) * (p * q) := by
    calc t * (a + j * q) = t * a + j * (t * q) := by ring
      _ = (α * q + ρ) + j * ((t / p) * (p * q) + u * q) := by rw [hta, htq]
      _ = (ρ + q * s) + (j * (t / p)) * (p * q) := by rw [hs]; ring
  have hsdecomp : q * s = (s / p) * (p * q) + q * (s % p) := by
    have h := congrArg (q * ·) (Nat.div_add_mod s p).symm
    convert h using 1
    ring
  have hbound : ρ + q * (s % p) < p * q := by
    have hρlt : ρ < q := Nat.mod_lt _ hq
    have hslt : s % p < p := Nat.mod_lt _ hp
    have h1 : q * (s % p) ≤ q * (p - 1) := Nat.mul_le_mul_left q (by omega)
    nlinarith [h1, hρlt, hp, hq]
  rw [htotal, Nat.add_mul_mod_self_right]
  have hmid : ρ + q * s = (ρ + q * (s % p)) + (s / p) * (p * q) := by
    rw [hsdecomp]; ring
  rw [hmid, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hbound]

lemma residue_distribution_pa {p q t a : ℕ} (hp : 0 < p) (hq : 0 < q) :
    (t * (p * a)) % (p * q) = p * ((t * a) % q) := by
  have hta : t * a = (t * a / q) * q + (t * a) % q := by
    have h := Nat.div_add_mod (t * a) q
    rw [mul_comm q (t * a / q)] at h
    exact h.symm
  have htotal : t * (p * a) = p * ((t * a) % q) + (t * a / q) * (p * q) := by
    calc t * (p * a) = p * (t * a) := by ring
      _ = p * ((t * a / q) * q + (t * a) % q) := congrArg (p * ·) hta
      _ = p * ((t * a) % q) + (t * a / q) * (p * q) := by ring
  have hbound : p * ((t * a) % q) < p * q := by
    have hlt := Nat.mod_lt (t * a) hq
    nlinarith [hlt, hp]
  rw [htotal, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hbound]

lemma gcd_mod_prime_of_gcd_mul {p q t : ℕ} (h : Nat.gcd t (p * q) = 1) :
    Nat.gcd (t % p) p = 1 := by
  have hdvd : Nat.gcd (t % p) p ∣ Nat.gcd t (p * q) := by
    refine Nat.dvd_gcd ?_ (dvd_trans (Nat.gcd_dvd_right _ _) (dvd_mul_right p q))
    have h1 := Nat.gcd_dvd_left (t % p) p
    have h2 := Nat.gcd_dvd_right (t % p) p
    have hdecomp : t = p * (t / p) + t % p := (Nat.div_add_mod t p).symm
    have hthis : Nat.gcd (t % p) p ∣ p * (t / p) + t % p :=
      dvd_add (dvd_mul_of_dvd_left h2 _) h1
    exact Eq.subst (motive := fun y => Nat.gcd (t % p) p ∣ y) hdecomp.symm hthis
  rw [h] at hdvd
  exact Nat.dvd_one.mp hdvd

theorem distribution_identity {p q t a : ℕ} (hp : 0 < p) (hq : 0 < q)
    (ht : Nat.gcd t (p * q) = 1) :
    ∑ j ∈ Finset.range p, gform (p * q) t (a + j * q) = gform (p * q) t (p * a) := by
  have hperm := sum_mod_perm (u := t % p) (α := t * a / q) hp
    (gcd_mod_prime_of_gcd_mul ht)
  have hres2 : 2 * (∑ j ∈ Finset.range p, (t * (a + j * q)) % (p * q)) =
      2 * p * ((t * a) % q) + q * (p * (p - 1)) := by
    have hstep : (∑ j ∈ Finset.range p, (t * (a + j * q)) % (p * q)) =
        ∑ j ∈ Finset.range p, ((t * a) % q + q * ((t * a / q + j * (t % p)) % p)) :=
      Finset.sum_congr rfl fun j _ => residue_distribution_step hp hq
    rw [hstep, Finset.sum_add_distrib, Finset.sum_const, Finset.card_range,
      ← Finset.mul_sum]
    have key : 2 * (p • ((t * a) % q) + q *
        (∑ j ∈ Finset.range p, (t * a / q + j * (t % p)) % p)) =
        2 * p * ((t * a) % q) + q *
          (2 * ∑ j ∈ Finset.range p, (t * a / q + j * (t % p)) % p) := by
      ring
    rw [key, hperm]
  have hsumg : ∑ j ∈ Finset.range p, gform (p * q) t (a + j * q) =
      2 * ((∑ j ∈ Finset.range p, (t * (a + j * q)) % (p * q) : ℕ) : ℤ) -
        p * ((p * q : ℕ) : ℤ) := by
    simp only [gform, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const,
      Finset.card_range, nsmul_eq_mul]
    rw [Nat.cast_sum]
  rw [hsumg]
  simp only [gform]
  rw [residue_distribution_pa hp hq]
  have hres2z := congrArg (fun n : ℕ => (n : ℤ)) hres2
  push_cast at hres2z
  have hp1 : ((p - 1 : ℕ) : ℤ) = (p : ℤ) - 1 := by
    rw [Int.natCast_sub (by omega : 1 ≤ p)]; simp
  rw [hp1] at hres2z
  push_cast
  linear_combination hres2z

theorem distributionWord_isHodgeChar {p q a : ℕ} (hp : 0 < p) (hpodd : p % 2 = 1)
    (hq : 0 < q) (ha0 : 0 < a) (ha : a < q) :
    IsHodgeChar (p * q) (((List.range p).map (fun j => a + j * q)) ++ [p * q - p * a]) := by
  have hpa : p * a < p * q := (Nat.mul_lt_mul_left hp).mpr ha
  apply isHodge_of_gform_sum
  · intro x hx
    simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with hx | rfl
    · obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hx
      have hjp : j < p := List.mem_range.mp hj
      have hle : a + j * q ≤ (q - 1) + (p - 1) * q := by
        apply Nat.add_le_add
        · omega
        · exact Nat.mul_le_mul_right q (by omega)
      have htop : (q - 1) + (p - 1) * q < p * q := by
        obtain ⟨p', rfl⟩ := Nat.exists_eq_succ_of_ne_zero hp.ne'
        simp only [Nat.succ_sub_one]
        rw [Nat.succ_mul]
        omega
      exact ⟨by omega, lt_of_le_of_lt hle htop⟩
    · exact ⟨Nat.sub_pos_of_lt hpa, Nat.sub_lt (by positivity) (by positivity)⟩
  · rw [List.length_append, List.length_map, List.length_range]
    simp
    omega
  · intro t h0 ht hg
    rw [List.map_append, List.sum_append, List.map_map, list_sum_range_map]
    simp only [Function.comp_apply]
    rw [distribution_identity hp hq hg]
    have hcomp := gform_comp_b hg (show 0 < p * a by positivity) hpa
    simp [hcomp]

/-! ### Saturation classes at the index-2 degrees (lab extension)

For odd composites the distribution lattice can have index 2 in its
saturation; the words below are the missing half-sum classes at the
index-2 degrees <= 43, computed exactly by
`distribution_saturation_certificate` in the Python gate engine
(index verified there by maximal-minor gcd; adjoining the class
saturates).  Lean certifies here that each word is a Hodge character.
The general coprime-pq index-2 theorem is not yet formalized.
-/

theorem gamma35_isHodgeChar : IsHodgeChar 35 [1, 2, 16, 17, 21, 22, 30, 31] := by
  refine ⟨by decide, by decide, fun t h0 ht hg => ?_⟩
  interval_cases t <;> simp_all [weightSum]


theorem gamma15_isHodgeChar : IsHodgeChar 15 [1, 7, 10, 12] := by
  refine ⟨by decide, by decide, fun t h0 ht hg => ?_⟩
  interval_cases t <;> simp_all [weightSum]

theorem gamma21_isHodgeChar : IsHodgeChar 21 [1, 10, 15, 16] := by
  refine ⟨by decide, by decide, fun t h0 ht hg => ?_⟩
  interval_cases t <;> simp_all [weightSum]

theorem gamma33_isHodgeChar : IsHodgeChar 33 [1, 4, 13, 16, 22, 24, 25, 27] := by
  refine ⟨by decide, by decide, fun t h0 ht hg => ?_⟩
  interval_cases t <;> simp_all [weightSum]

theorem gamma39_isHodgeChar : IsHodgeChar 39 [1, 4, 16, 19, 27, 28, 30, 31] := by
  refine ⟨by decide, by decide, fun t h0 ht hg => ?_⟩
  interval_cases t <;> simp_all [weightSum]

/-! ### Gate 3 positive control: Aoki's degree-25 surface (lab extension)

Newton-identity inclusion of the surface
`sum_{i<5} x_i^5 = sum_{i<5} x_i^10 = 0`, `x5^5 = c * prod_{i<5} x_i`
(`c^5 = -5`) in the Fermat fourfold `X_25`, and the Hodge character
`alpha = (1,6,11,16,21,20) = W_{5,5,1}`.  Known mathematics
(Aoki 1987) used as an end-to-end geometric positive control; the
eigenspace pairing value itself is verified in the Python Gate-3
certificate engine, not formalized here.
-/

lemma newton_p5_of_p1_p2 {y0 y1 y2 y3 y4 : ℚ}
    (h1 : (y0 + y1 + y2 + y3 + y4) = 0) (h2 : (y0^2 + y1^2 + y2^2 + y3^2 + y4^2) = 0) :
    (y0^5 + y1^5 + y2^5 + y3^5 + y4^5) = 5 * (y0*y1*y2*y3*y4) := by
  have key : (y0^5 + y1^5 + y2^5 + y3^5 + y4^5) - 5 * (y0*y1*y2*y3*y4) =
      ((y0^4 + y1^4 + y2^4 + y3^4 + y4^4) - (1/2) * (y0 + y1 + y2 + y3 + y4) * (y0^3 + y1^3 + y2^3 + y3^3 + y4^3) - (y0*y1*y2*y3 + y0*y1*y2*y4 + y0*y1*y3*y4 + y0*y2*y3*y4 + y1*y2*y3*y4)) * (y0 + y1 + y2 + y3 + y4) +
      ((y0*y1*y2 + y0*y1*y3 + y0*y1*y4 + y0*y2*y3 + y0*y2*y4 + y0*y3*y4 + y1*y2*y3 + y1*y2*y4 + y1*y3*y4 + y2*y3*y4) + (1/2) * (y0^3 + y1^3 + y2^3 + y3^3 + y4^3)) * (y0^2 + y1^2 + y2^2 + y3^2 + y4^2) := by ring
  rw [h1, h2] at key
  linarith [key]

theorem aoki25_surface_subset_fermat {x0 x1 x2 x3 x4 x5 c : ℚ} (hc : c ^ 5 = -5)
    (h1 : x0^5 + x1^5 + x2^5 + x3^5 + x4^5 = 0)
    (h2 : x0^10 + x1^10 + x2^10 + x3^10 + x4^10 = 0)
    (h3 : x5 ^ 5 = c * (x0 * x1 * x2 * x3 * x4)) :
    x0^25 + x1^25 + x2^25 + x3^25 + x4^25 + x5^25 = 0 := by
  have h2' : (x0^5)^2 + (x1^5)^2 + (x2^5)^2 + (x3^5)^2 + (x4^5)^2 = 0 := by
    linear_combination h2
  have hN := newton_p5_of_p1_p2 h1 h2'
  have hx5 : x5 ^ 25 = -5 * ((x0^5) * (x1^5) * (x2^5) * (x3^5) * (x4^5)) := by
    calc x5 ^ 25 = (x5 ^ 5) ^ 5 := by ring
      _ = (c * (x0 * x1 * x2 * x3 * x4)) ^ 5 := by rw [h3]
      _ = -5 * ((x0^5) * (x1^5) * (x2^5) * (x3^5) * (x4^5)) := by
          rw [mul_pow, hc]; ring
  linear_combination hN + hx5

theorem aoki_alpha25_isHodgeChar :
    IsHodgeChar 25 [1, 6, 11, 16, 21, 20] := by
  have h := distributionWord_isHodgeChar (p := 5) (q := 5) (a := 1)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hlist : ((List.range 5).map (fun j => 1 + j * 5)) ++ [20] =
      [1, 6, 11, 16, 21, 20] := by decide
  rw [show (5 * 5 : ℕ) - 5 * 1 = 20 from rfl, hlist] at h
  exact h

/- Auxiliary-surface identity for the Y0/Y1/Y2 route (elementary
symmetric e_i in y_j = x_j^5): with g1, g2 as below,
sum y_j^5 = e1 g1 + e2 g2 + 5 e5, the polynomial identity behind
the rational-equivalence chain [Y0]+[Y1] ~ 25h^2, [Y1]+[Y2] ~ 75h^2
(geometric rational equivalences themselves are not formalized). -/

theorem aoki_aux_g1_g2_identity {y0 y1 y2 y3 y4 : ℚ} :
    (y0^5 + y1^5 + y2^5 + y3^5 + y4^5) = (y0 + y1 + y2 + y3 + y4) * ((y0 + y1 + y2 + y3 + y4)^4 - 5 * (y0 + y1 + y2 + y3 + y4)^2 * (y0*y1 + y0*y2 + y0*y3 + y0*y4 + y1*y2 + y1*y3 + y1*y4 + y2*y3 + y2*y4 + y3*y4) + 5 * (y0 + y1 + y2 + y3 + y4) * (y0*y1*y2 + y0*y1*y3 + y0*y1*y4 + y0*y2*y3 + y0*y2*y4 + y0*y3*y4 + y1*y2*y3 + y1*y2*y4 + y1*y3*y4 + y2*y3*y4) + 5 * (y0*y1 + y0*y2 + y0*y3 + y0*y4 + y1*y2 + y1*y3 + y1*y4 + y2*y3 + y2*y4 + y3*y4)^2 - 5 * (y0*y1*y2*y3 + y0*y1*y2*y4 + y0*y1*y3*y4 + y0*y2*y3*y4 + y1*y2*y3*y4)) + (y0*y1 + y0*y2 + y0*y3 + y0*y4 + y1*y2 + y1*y3 + y1*y4 + y2*y3 + y2*y4 + y3*y4) * (-5 * (y0*y1*y2 + y0*y1*y3 + y0*y1*y4 + y0*y2*y3 + y0*y2*y4 + y0*y3*y4 + y1*y2*y3 + y1*y2*y4 + y1*y3*y4 + y2*y3*y4)) + 5 * (y0*y1*y2*y3*y4) := by ring

/-! ### Degree-35 length-reduction certificate (lab extension) -/

theorem degree35_reduction_B_isHodgeChar :
    IsHodgeChar 70 [10, 12, 13, 53, 56, 66] := by
  refine ⟨by decide, by decide, fun t h0 ht hg => ?_⟩
  interval_cases t <;> simp_all [weightSum]

theorem degree35_reduction_A_isHodgeChar :
    IsHodgeChar 70 [2, 4, 32, 34, 42, 44, 60, 62] := by
  refine ⟨by decide, by decide, fun t h0 ht hg => ?_⟩
  interval_cases t <;> simp_all [weightSum]

theorem degree35_reduction_W1_isHodgeChar :
    IsHodgeChar 70 [17, 52, 36, 35] := by
  refine ⟨by decide, by decide, fun t h0 ht hg => ?_⟩
  interval_cases t <;> simp_all [weightSum]

theorem degree35_reduction_W2_isHodgeChar :
    IsHodgeChar 70 [22, 57, 26, 35] := by
  refine ⟨by decide, by decide, fun t h0 ht hg => ?_⟩
  interval_cases t <;> simp_all [weightSum]

theorem degree35_reduction_multiset :
    List.Perm
      ([10, 12, 13, 53, 56, 66] ++ [17, 52, 36, 35] ++ [22, 57, 26, 35] ++
       [2, 16, 30, 44, 58, 60] ++ [4, 18, 32, 46, 60, 50] ++
       [6, 20, 34, 48, 62, 40] ++ [4, 14, 24, 34, 44, 54, 64, 42])
      ([2, 4, 32, 34, 42, 44, 60, 62] ++
       [4, 66, 6, 64, 10, 60, 12, 58, 13, 57, 14, 56, 16, 54, 17, 53,
        18, 52, 20, 50, 22, 48, 24, 46, 26, 44, 30, 40, 34, 36, 35, 35]) := by
  decide


/-- Seventh checkpoint: the reduced carrier `B` is Galois-conjugate,
under the unit `37` mod `70`, to this lab's degree-70 weighted-quotient
rescue seed `(1, 20, 24, 42, 61, 62)`. -/
theorem degree70_B_galois_orbit_rescue_seed :
    List.Perm (([10, 12, 13, 53, 56, 66] : List ℕ).map (fun a => (37 * a) % 70))
      [1, 20, 24, 42, 61, 62] := by
  decide

theorem degree70_rescue_seed_isHodgeChar :
    IsHodgeChar 70 [1, 20, 24, 42, 61, 62] := by
  refine ⟨by decide, by decide, fun t h0 ht hg => ?_⟩
  interval_cases t <;> simp_all [weightSum]

theorem degree35_reduction_W3_isHodgeChar :
    IsHodgeChar 70 [2, 16, 30, 44, 58, 60] := by
  have h := distributionWord_isHodgeChar (p := 5) (q := 14) (a := 2)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hlist : ((List.range 5).map (fun j => 2 + j * 14)) ++ [60] =
      [2, 16, 30, 44, 58, 60] := by decide
  rw [show (5 * 14 : ℕ) - 5 * 2 = 60 from rfl, hlist] at h
  exact h

theorem degree35_reduction_W4_isHodgeChar :
    IsHodgeChar 70 [4, 18, 32, 46, 60, 50] := by
  have h := distributionWord_isHodgeChar (p := 5) (q := 14) (a := 4)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hlist : ((List.range 5).map (fun j => 4 + j * 14)) ++ [50] =
      [4, 18, 32, 46, 60, 50] := by decide
  rw [show (5 * 14 : ℕ) - 5 * 4 = 50 from rfl, hlist] at h
  exact h

theorem degree35_reduction_W5_isHodgeChar :
    IsHodgeChar 70 [6, 20, 34, 48, 62, 40] := by
  have h := distributionWord_isHodgeChar (p := 5) (q := 14) (a := 6)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hlist : ((List.range 5).map (fun j => 6 + j * 14)) ++ [40] =
      [6, 20, 34, 48, 62, 40] := by decide
  rw [show (5 * 14 : ℕ) - 5 * 6 = 40 from rfl, hlist] at h
  exact h

theorem degree35_reduction_W6_isHodgeChar :
    IsHodgeChar 70 [4, 14, 24, 34, 44, 54, 64, 42] := by
  have h := distributionWord_isHodgeChar (p := 7) (q := 10) (a := 4)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hlist : ((List.range 7).map (fun j => 4 + j * 10)) ++ [42] =
      [4, 14, 24, 34, 44, 54, 64, 42] := by decide
  rw [show (7 * 10 : ℕ) - 7 * 4 = 42 from rfl, hlist] at h
  exact h

/-! ## Certificates -/

/-- Finite Stickelberger certificate for `m = 3`. -/
theorem cert_3 : checkCert 3 [1] 1
    [[-1]] = true := by
  decide

/-- **All dimensions, degree 3:** every Fermat Hodge character of degree `3` is a join of
vanishing pairs, and conversely. -/
theorem fermat_3_allDim (γ : List ℕ) :
    IsHodgeChar 3 γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 3) ∧ γ.Perm (pairJoin 3 ps) :=
  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_3 γ

/-- Finite Stickelberger certificate for `m = 4`. -/
theorem cert_4 : checkCert 4 [1] 2
    [[-1]] = true := by
  decide

/-- **All dimensions, degree 4:** every Fermat Hodge character of degree `4` is a join of
vanishing pairs, and conversely. -/
theorem fermat_4_allDim (γ : List ℕ) :
    IsHodgeChar 4 γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 4) ∧ γ.Perm (pairJoin 4 ps) :=
  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_4 γ

/-- Finite Stickelberger certificate for `m = 5`. -/
theorem cert_5 : checkCert 5 [1, 2] 10
    [[-3, -1], [-1, 3]] = true := by
  decide

/-- **All dimensions, degree 5:** every Fermat Hodge character of degree `5` is a join of
vanishing pairs, and conversely. -/
theorem fermat_5_allDim (γ : List ℕ) :
    IsHodgeChar 5 γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 5) ∧ γ.Perm (pairJoin 5 ps) :=
  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_5 γ

/-- Finite Stickelberger certificate for `m = 7`. -/
theorem cert_7 : checkCert 7 [1, 2, 3] 14
    [[-2, -1, -1], [-1, 1, 2], [-1, 2, -1]] = true := by
  decide

/-- **All dimensions, degree 7:** every Fermat Hodge character of degree `7` is a join of
vanishing pairs, and conversely. -/
theorem fermat_7_allDim (γ : List ℕ) :
    IsHodgeChar 7 γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 7) ∧ γ.Perm (pairJoin 7 ps) :=
  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_7 γ

/-- Finite Stickelberger certificate for `m = 11`. -/
theorem cert_11 : checkCert 11 [1, 2, 3, 4, 5] 22
    [[-1, -1, -1, 0, -1], [-1, 0, 1, 1, 1], [-1, 1, 1, -1, 0], [0, 1, -1, -1, 1], [-1, 1, 0, 1, -1]] = true := by
  decide

/-- **All dimensions, degree 11:** every Fermat Hodge character of degree `11` is a join of
vanishing pairs, and conversely. -/
theorem fermat_11_allDim (γ : List ℕ) :
    IsHodgeChar 11 γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 11) ∧ γ.Perm (pairJoin 11 ps) :=
  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_11 γ

/-- Finite Stickelberger certificate for `m = 13`. -/
theorem cert_13 : checkCert 13 [1, 2, 3, 4, 5, 6] 26
    [[-1, 0, -1, -1, -1, 0], [0, -1, 0, 1, 1, 1], [-1, 0, 1, 1, 0, -1], [-1, 1, 1, -1, 0, 0], [-1, 1, 0, 0, 1, -1], [0, 1, -1, 0, -1, 1]] = true := by
  decide

/-- **All dimensions, degree 13:** every Fermat Hodge character of degree `13` is a join of
vanishing pairs, and conversely. -/
theorem fermat_13_allDim (γ : List ℕ) :
    IsHodgeChar 13 γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 13) ∧ γ.Perm (pairJoin 13 ps) :=
  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_13 γ

/-- Finite Stickelberger certificate for `m = 17`. -/
theorem cert_17 : checkCert 17 [1, 2, 3, 4, 5, 6, 7, 8] 34
    [[0, -1, -1, 0, -1, 0, -1, 0], [-1, 0, 0, 0, 1, 1, 1, 0], [-1, 0, 0, 1, 1, 0, 0, -1], [0, 0, 1, 0, -1, -1, 0, 1], [-1, 1, 1, -1, 0, 0, 0, 0], [0, 1, 0, -1, 0, -1, 0, 1], [-1, 1, 0, 0, 0, 0, 1, -1], [0, 0, -1, 1, 0, 1, -1, 0]] = true := by
  decide

/-- **All dimensions, degree 17:** every Fermat Hodge character of degree `17` is a join of
vanishing pairs, and conversely. -/
theorem fermat_17_allDim (γ : List ℕ) :
    IsHodgeChar 17 γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 17) ∧ γ.Perm (pairJoin 17 ps) :=
  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_17 γ

/-- Finite Stickelberger certificate for `m = 19`. -/
theorem cert_19 : checkCert 19 [1, 2, 3, 4, 5, 6, 7, 8, 9] 38
    [[0, 0, -1, -1, -1, 0, -1, 0, 0], [0, -1, 0, 0, 0, 1, 1, 1, 0], [-1, 0, 0, 1, 1, 0, 0, -1, 0], [-1, 0, 1, 1, 0, -1, 0, 0, 0], [-1, 0, 1, 0, 0, 0, 1, 0, -1], [0, 1, 0, -1, 0, 0, -1, 0, 1], [-1, 1, 0, 0, 1, -1, 0, 0, 0], [0, 1, -1, 0, 0, 0, 0, -1, 1], [0, 0, 0, 0, -1, 1, 0, 1, -1]] = true := by
  decide

/-- **All dimensions, degree 19:** every Fermat Hodge character of degree `19` is a join of
vanishing pairs, and conversely. -/
theorem fermat_19_allDim (γ : List ℕ) :
    IsHodgeChar 19 γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 19) ∧ γ.Perm (pairJoin 19 ps) :=
  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_19 γ

/-- Finite Stickelberger certificate for `m = 23`. -/
theorem cert_23 : checkCert 23 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11] 138
    [[-1, -1, -1, -1, -2, -1, -2, -1, -1, 1, -2], [-1, -1, -1, -1, 1, 2, 1, 2, 2, 1, 1], [-1, -1, -1, 2, 1, 2, 1, -1, -1, -2, 1], [-1, -1, 2, 2, 1, -1, -2, -1, -1, 1, 1], [-2, 1, 1, 1, -1, -2, 2, 1, 1, -1, -1], [-1, 2, 2, -1, -2, -1, 1, -1, -1, 1, 1], [-2, 1, 1, -2, 2, 1, -1, 1, 1, -1, -1], [-1, 2, -1, -1, 1, -1, 1, 2, -1, -2, 1], [-1, 2, -1, -1, 1, -1, 1, -1, 2, 1, -2], [1, 1, -2, 1, -1, 1, -1, -2, 1, -1, 2], [-2, 1, 1, 1, -1, 1, -1, 1, -2, 2, -1]] = true := by
  decide

/-- **All dimensions, degree 23:** every Fermat Hodge character of degree `23` is a join of
vanishing pairs, and conversely. -/
theorem fermat_23_allDim (γ : List ℕ) :
    IsHodgeChar 23 γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 23) ∧ γ.Perm (pairJoin 23 ps) :=
  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_23 γ

/-- Finite Stickelberger certificate for `m = 29`. -/
theorem cert_29 : checkCert 29 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14] 116
    [[0, -1, -1, 0, -1, 0, -1, -1, -1, 0, -1, 0, -1, 0], [-1, 0, 0, -1, 0, 0, 0, 1, 1, 1, 1, 1, 1, 0], [-1, 0, -1, 0, 0, 1, 1, 1, 1, 0, 0, -1, 0, -1], [0, -1, 0, 1, 1, 1, 0, -1, -1, -1, 0, 0, 0, 1], [-1, 0, 0, 1, 0, 0, 0, -1, 1, 1, 1, -1, -1, 0], [0, 0, 1, 1, 0, -1, -1, 0, 0, -1, -1, 0, 1, 1], [-1, 0, 1, 0, 0, -1, 1, 1, -1, 0, 0, 1, 0, -1], [-1, 1, 1, -1, -1, 0, 1, 0, 0, 1, 0, -1, 0, 0], [-1, 1, 1, -1, 1, 0, -1, 0, 0, -1, 0, 1, 0, 0], [0, 1, 0, -1, 1, -1, 0, 1, -1, -1, 0, 0, 0, 1], [-1, 1, 0, 0, 1, -1, 0, 0, 0, 0, -1, 1, 1, -1], [0, 1, -1, 0, -1, 0, 1, -1, 1, 0, 1, 0, -1, 0], [-1, 1, 0, 0, -1, 1, 0, 0, 0, 0, 1, -1, 1, -1], [0, 0, -1, 1, 0, 1, -1, 0, 0, 1, -1, 0, -1, 1]] = true := by
  decide

/-- **All dimensions, degree 29:** every Fermat Hodge character of degree `29` is a join of
vanishing pairs, and conversely. -/
theorem fermat_29_allDim (γ : List ℕ) :
    IsHodgeChar 29 γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 29) ∧ γ.Perm (pairJoin 29 ps) :=
  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_29 γ

/-- Finite Stickelberger certificate for `m = 31`. -/
theorem cert_31 : checkCert 31 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15] 558
    [[-1, -1, -2, -1, -4, -2, -7, -1, -4, -4, -5, -2, -5, 2, 1], [-1, -1, -2, -1, -4, -2, 2, -1, 5, 5, 4, 7, 4, 2, 1], [-2, -2, -4, -2, 1, 5, 4, 7, 1, 1, -1, -4, -1, -5, 2], [-1, -1, -2, -1, 5, 7, 2, -1, -4, -4, -5, -2, 4, 2, 1], [-4, -4, 1, 5, 2, 1, -1, -4, 2, 2, 7, 1, -2, -1, -5], [-2, -2, 5, 7, 1, -4, -5, -2, 1, 1, -1, -4, -1, 4, 2], [-7, 2, 4, 2, -1, -5, 5, 2, -1, -1, 1, 4, 1, -4, -2], [-1, -1, 7, -1, -4, -2, 2, -1, -4, 5, 4, -2, -5, 2, 1], [-4, 5, 1, -4, 2, 1, -1, -4, 2, 2, -2, 1, 7, -1, -5], [-4, 5, 1, -4, 2, 1, -1, 5, 2, -7, -2, 1, -2, -1, 4], [-5, 4, -1, -5, 7, -1, 1, 4, -2, -2, 2, -1, 2, 1, -4], [-2, 7, -4, -2, 1, -4, 4, -2, 1, 1, -1, 5, -1, -5, 2], [-5, 4, -1, 4, -2, -1, 1, -5, 7, -2, 2, -1, 2, 1, -4], [2, 2, -5, 2, -1, 4, -4, 2, -1, -1, 1, -5, 1, -4, 7], [1, 1, 2, 1, -5, 2, -2, 1, -5, 4, -4, 2, -4, 7, -1]] = true := by
  decide

/-- **All dimensions, degree 31:** every Fermat Hodge character of degree `31` is a join of
vanishing pairs, and conversely. -/
theorem fermat_31_allDim (γ : List ℕ) :
    IsHodgeChar 31 γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 31) ∧ γ.Perm (pairJoin 31 ps) :=
  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_31 γ

/-- Finite Stickelberger certificate for `m = 37`. -/
theorem cert_37 : checkCert 37 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18] 2738
    [[-5, 1, -2, -15, -9, -7, -17, 3, -23, -13, -18, -6, -16, -4, -11, -8, -10, 12], [1, -15, -7, 3, -13, -6, -4, -8, 12, 10, 11, 16, 18, 23, 17, 9, 2, 5], [-2, -7, -23, -6, -11, 12, 8, 16, 13, 17, 15, 5, 1, -9, 3, -18, -4, -10], [-15, 3, -6, -8, 10, 16, 23, 9, 5, -2, -17, -18, -11, -12, 4, 13, 7, -1], [-9, -13, -11, 10, 6, 17, -1, -2, 3, -16, 12, 4, 23, 15, -5, -7, -18, -8], [-7, -6, 12, 16, 17, 5, -9, -18, -10, 4, -3, -1, -15, -13, -8, 11, 23, 2], [-17, -4, 8, 23, -1, -9, -6, -12, 18, 15, -2, -13, -10, 16, 7, -5, 3, -11], [3, -8, 16, 9, -2, -18, -12, 13, -1, -7, -4, 11, 17, -5, -23, -10, 6, 15], [-23, 12, 13, 5, 3, -10, 18, -1, -17, -8, 6, 2, -7, -11, 16, 15, -9, -4], [-13, 10, 17, -2, -16, 4, 15, -7, -8, 18, 5, -23, -12, -3, 1, -6, 11, 9], [-18, 11, 15, -17, 12, -3, -2, -4, 6, 5, -13, 8, 9, -7, -10, 23, 1, -16], [-6, 16, 5, -18, 4, -1, -13, 11, 2, -23, 8, 15, 3, 10, 9, -17, -12, 7], [-16, 18, 1, -11, 23, -15, -10, 17, -7, -12, 9, 3, 8, 2, -13, 4, 5, -6], [-4, 23, -9, -12, 15, -13, 16, -5, -11, -3, -7, 10, 2, -18, 6, 1, -8, 17], [-11, 17, 3, 4, -5, -8, 7, -23, 16, 1, -10, 9, -13, 6, -2, 12, 15, -18], [-8, 9, -18, 13, -7, 11, -5, -10, 15, -6, 23, -17, 4, 1, 12, 2, -16, -3], [-10, 2, -4, 7, -18, 23, 3, 6, -9, 11, 1, -12, 5, -8, 15, -16, 17, -13], [12, 5, -10, -1, -8, 2, -11, 15, -4, 9, -16, 7, -6, 17, -18, -3, -13, 23]] = true := by
  decide

/-- **All dimensions, degree 37:** every Fermat Hodge character of degree `37` is a join of
vanishing pairs, and conversely. -/
theorem fermat_37_allDim (γ : List ℕ) :
    IsHodgeChar 37 γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 37) ∧ γ.Perm (pairJoin 37 ps) :=
  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_37 γ

/-- Finite Stickelberger certificate for `m = 41`. -/
theorem cert_41 : checkCert 41 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] 902
    [[0, -2, -1, 0, -5, -3, -4, -4, -3, 0, -6, -2, -3, -1, -2, 0, -5, 0, -4, 1], [-2, 0, -3, -4, 0, -2, -1, 0, 0, 1, 4, 5, 2, 3, 6, 3, 4, 5, 1, 0], [-1, -3, -3, -2, -2, 0, -1, 5, 1, 6, 4, 5, 2, 0, 0, -4, 0, -3, 0, -4], [0, -4, -2, 0, 1, 5, 3, 3, 5, 0, -1, -4, -6, -2, -4, 0, 1, 0, 3, 2], [-5, 0, -2, 1, 0, 6, 3, 0, 0, -3, -1, -4, 5, 2, 4, 2, -1, -4, -3, 0], [-3, -2, 0, 5, 6, 5, 0, -4, -3, -4, 0, 0, 0, -2, -4, -1, 1, 2, 3, 1], [-4, -1, -1, 3, 3, 0, -4, -2, 4, 2, 5, -2, -3, 0, 0, 6, 0, -1, 0, -5], [-4, 0, 5, 3, 0, -4, -2, 0, 0, 2, -3, -1, 4, 6, 1, -5, -3, -1, 2, 0], [-3, 0, 1, 5, 0, -3, 4, 0, 0, -4, -5, 2, 3, -1, -2, -1, 6, 2, -4, 0], [0, 1, 6, 0, -3, -4, 2, 2, -4, 0, 3, 1, -4, -5, 1, 0, -3, 0, 2, 5], [-6, 4, 4, -1, -1, 0, 5, -3, -5, 3, 2, -3, 1, 0, 0, -2, 0, 4, 0, -2], [-2, 5, 5, -4, -4, 0, -2, -1, 2, 1, -3, -1, 4, 0, 0, 3, 0, -6, 0, 3], [-3, 2, 2, -6, 5, 0, -3, 4, 3, -4, 1, 4, -5, 0, 0, -1, 0, 2, 0, -1], [-1, 3, 0, -2, 2, -2, 0, 6, -1, -5, 0, 0, 0, 3, -5, -4, 4, -3, 1, 4], [-2, 6, 0, -4, 4, -4, 0, 1, -2, 1, 0, 0, 0, -5, 1, 3, -3, 5, 2, -3], [0, 3, -4, 0, 2, -1, 6, -5, -1, 0, -2, 3, -1, -4, 3, 0, 2, 0, -5, 4], [-5, 4, 0, 1, -1, 1, 0, -3, 6, -3, 0, 0, 0, 4, -3, 2, -2, -4, 5, -2], [0, 5, -3, 0, -4, 2, -1, -1, 2, 0, 4, -6, 2, -3, 5, 0, -4, 0, -1, 3], [-4, 1, 0, 3, -3, 3, 0, 2, -4, 2, 0, 0, 0, 1, 2, -5, 5, -1, 4, -6], [1, 0, -4, 2, 0, 1, -5, 0, 0, 5, -2, 3, -1, 4, -3, 4, -2, 3, -6, 0]] = true := by
  decide

/-- **All dimensions, degree 41:** every Fermat Hodge character of degree `41` is a join of
vanishing pairs, and conversely. -/
theorem fermat_41_allDim (γ : List ℕ) :
    IsHodgeChar 41 γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 41) ∧ γ.Perm (pairJoin 41 ps) :=
  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_41 γ

/-- Finite Stickelberger certificate for `m = 43`. -/
theorem cert_43 : checkCert 43 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21] 18146
    [[-26, 15, -43, -33, -34, -32, -58, -54, -63, -94, -110, -14, -88, 1, -40, -50, -67, 12, -73, 38, -31], [15, -33, -32, -54, -94, -14, 1, -50, 12, 38, 31, 73, 67, 40, 88, 110, 63, 58, 34, 43, 26], [-43, -32, -63, -14, -40, 12, -31, 73, 50, 88, 94, 58, 33, 26, 15, -34, -54, -110, 1, -67, 38], [-33, -54, -14, -50, 38, 73, 40, 110, 58, 43, -26, -34, -63, -88, -67, -31, -12, -1, 94, 32, -15], [-34, -94, -40, 38, -12, 88, 54, 43, 15, -58, -14, -67, 31, 50, 110, 32, 26, -33, -63, 1, -73], [-32, -14, 12, 73, 88, 58, 26, -34, -110, -67, -38, -1, 54, -15, -33, -94, -50, 31, 40, 63, 43], [-58, 1, -31, 40, 54, 26, -32, -88, 38, 50, 63, -15, -34, -14, -73, 67, 94, 43, -33, -110, 12], [-54, -50, 73, 110, 43, -34, -88, -31, -1, 32, 15, -94, 12, 67, 63, 26, -58, -40, -38, 14, 33], [-63, 12, 50, 58, 15, -110, 38, -1, 34, -33, -88, 31, 14, 43, -32, -40, 73, 94, 26, -54, -67], [-94, 38, 88, 43, -58, -67, 50, 32, -33, 1, 73, 63, -26, -110, -31, 14, -15, -54, 12, 40, 34], [-110, 31, 94, -26, -14, -38, 63, 15, -88, 73, 54, -43, 1, -12, 58, -33, -40, 67, 32, -34, -50], [-14, 73, 58, -34, -67, -1, -15, -94, 31, 63, -43, -40, 50, 33, -54, 38, 110, -26, -88, -12, 32], [-88, 67, 33, -63, 31, 54, -34, 12, 14, -26, 1, 50, 43, -94, -38, 58, -32, -73, 110, 15, -40], [1, 40, 26, -88, 50, -15, -14, 67, 43, -110, -12, 33, -94, 73, 34, -63, -38, 32, -54, 31, 58], [-40, 88, 15, -67, 110, -33, -73, 63, -32, -31, 58, -54, -38, 34, -94, -12, 43, -14, 50, 26, 1], [-50, 110, -34, -31, 32, -94, 67, 26, -40, 14, -33, 38, 58, -63, -12, -15, 1, 88, -43, -73, 54], [-67, 63, -54, -12, 26, -50, 94, -58, 73, -15, -40, 110, -32, -38, 43, 1, 14, -34, 31, 33, -88], [12, 58, -110, -1, -33, 31, 43, -40, 94, -54, 67, -26, -73, 32, -14, 88, -34, -38, -15, -50, 63], [-73, 34, 1, 94, -63, 40, -33, -38, 26, 12, 32, -88, 110, -54, 50, -43, 31, -15, -67, 58, -14], [38, 43, -67, 32, 1, 63, -110, 14, -54, 40, -34, -12, 15, 31, 26, -73, 33, -50, 58, -88, 94], [-31, 26, 38, -15, -73, 43, 12, 33, -67, 34, -50, 32, -40, 58, 1, 54, -88, 63, -14, 94, -110]] = true := by
  decide

/-- **All dimensions, degree 43:** every Fermat Hodge character of degree `43` is a join of
vanishing pairs, and conversely. -/
theorem fermat_43_allDim (γ : List ℕ) :
    IsHodgeChar 43 γ ↔ ∃ ps : List ℕ, (∀ a ∈ ps, 0 < a ∧ 2 * a ≤ 43) ∧ γ.Perm (pairJoin 43 ps) :=
  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_43 γ

/-! ## Reversible correspondence operators (abstract interface)

Ninth-checkpoint interface for the proposed join/deletion repair
(`docs/CANCELLATION_REPAIR_AUDIT.md`): if algebraic-correspondence
operators `J` (join) and `R` (reconstruction) between rational
vector spaces satisfy `R ∘ J = lam • id` with `lam ≠ 0` (in the
blowup model `lam = -m`, e.g. `-70`), then `J` is injective, `R`
is surjective, every class reconstructs as `u = lam⁻¹ • R (J u)`,
and membership in a subspace transfers backwards along `J`
whenever `R` maps the target subspace into it.  The dual
contraction on pure tensors is the first-factor contraction by
a linear functional.  This formalizes the *operator interface*
and its transfer logic only; the geometric construction of such
`J, R` (blowup strict transform, DFVL compatibility, eigenspace
identification) is not formalized here. -/

section ReversibleCorrespondence

variable {V W U : Type*} [AddCommGroup V] [Module ℚ V]
  [AddCommGroup W] [Module ℚ W] [AddCommGroup U] [Module ℚ U]
variable (J : V →ₗ[ℚ] W) (R : W →ₗ[ℚ] V) (lam : ℚ)

theorem reversible_reconstruct (hlam : lam ≠ 0)
    (hRJ : ∀ u : V, R (J u) = lam • u) (u : V) :
    u = lam⁻¹ • R (J u) := by
  rw [hRJ u, smul_smul, inv_mul_cancel₀ hlam, one_smul]

theorem reversible_injective (hlam : lam ≠ 0)
    (hRJ : ∀ u : V, R (J u) = lam • u) : Function.Injective J := by
  intro x y hxy
  have h1 : lam • x = lam • y := by rw [← hRJ x, ← hRJ y, hxy]
  calc x = lam⁻¹ • (lam • x) := by
        rw [smul_smul, inv_mul_cancel₀ hlam, one_smul]
    _ = lam⁻¹ • (lam • y) := by rw [h1]
    _ = y := by rw [smul_smul, inv_mul_cancel₀ hlam, one_smul]

theorem reversible_surjective (hlam : lam ≠ 0)
    (hRJ : ∀ u : V, R (J u) = lam • u) : Function.Surjective R := by
  intro v
  refine ⟨J (lam⁻¹ • v), ?_⟩
  rw [map_smul, map_smul, hRJ v, smul_smul, inv_mul_cancel₀ hlam,
    one_smul]

/-- Backwards transfer of subspace membership ("algebraicity")
along a reversible pair: if `R` sends `S` into `T` and `J u ∈ S`,
then `u ∈ T`.  This is the exact logical shape of deletion. -/
theorem reversible_subspace_transfer (hlam : lam ≠ 0)
    (hRJ : ∀ u : V, R (J u) = lam • u)
    {S : Submodule ℚ W} {T : Submodule ℚ V}
    (hR : ∀ w ∈ S, R w ∈ T) {u : V} (hu : J u ∈ S) : u ∈ T := by
  have h1 : R (J u) ∈ T := hR (J u) hu
  have h2 : lam⁻¹ • R (J u) ∈ T := T.smul_mem lam⁻¹ h1
  rw [reversible_reconstruct J R lam hlam hRJ u]
  exact h2

open scoped TensorProduct

/-- First-factor contraction by a linear functional, the abstract
form of `(pi_2)_* (pi_1^* u^vee cup (u (x) v))`. -/
def contractFirst (φ : V →ₗ[ℚ] ℚ) : (V ⊗[ℚ] U) →ₗ[ℚ] U :=
  (TensorProduct.lid ℚ U).toLinearMap.comp
    (TensorProduct.map φ LinearMap.id)

theorem contractFirst_tmul (φ : V →ₗ[ℚ] ℚ) (u : V) (v : U) :
    contractFirst φ (u ⊗ₜ[ℚ] v) = φ u • v := by
  simp [contractFirst]

/-- Factor extraction: contracting a pure tensor against a dual
functional with nonzero pairing recovers the second factor up to
the nonzero scalar `φ u`; in particular the second factor lies
in every subspace containing the contraction. -/
theorem contractFirst_factor_mem (φ : V →ₗ[ℚ] ℚ) {u : V} {v : U}
    (hφ : φ u ≠ 0) {T : Submodule ℚ U}
    (h : contractFirst φ (u ⊗ₜ[ℚ] v) ∈ T) : v ∈ T := by
  rw [contractFirst_tmul] at h
  have h2 : (φ u)⁻¹ • (φ u • v) ∈ T := T.smul_mem _ h
  rwa [smul_smul, inv_mul_cancel₀ hφ, one_smul] at h2

/-- The degree-70 blowup scalar specialization: `(-(70 : ℚ))⁻¹`
is the reconstruction factor `-1/70` of `RJ = -70 • id`. -/
theorem blowup_scalar_70 : (-(70 : ℚ))⁻¹ = -1 / 70 := by norm_num

/-- Abstract Lemma 7 eigenspace decomposition (paper 18, Sec. 8.3):
for commuting involutions `σ, ι` on a rational vector space, every
`σ`-odd vector is the sum of an `ι`-invariant vector and a
`σ ∘ ι`-invariant vector.  This is the representation-theoretic
content only; curve generation of the two invariant subspaces is
geometric and not formalized here. -/
theorem sigmaOdd_decompose {σ ι : V →ₗ[ℚ] V}
    (hσ : ∀ x : V, σ (σ x) = x) (hι : ∀ x : V, ι (ι x) = x)
    (hcomm : ∀ x : V, σ (ι x) = ι (σ x))
    {x : V} (hx : σ x = -x) :
    ∃ y z : V, ι y = y ∧ (σ.comp ι) z = z ∧ x = y + z := by
  refine ⟨(2 : ℚ)⁻¹ • (x + ι x), (2 : ℚ)⁻¹ • (x - ι x), ?_, ?_, ?_⟩
  · simp [map_add, map_smul, hι x]
    rw [add_comm]
  · have hσz0 : σ (x - ι x) = -(x - ι x) := by
      rw [map_sub, hx, hcomm x, hx, map_neg]
      module
    have hσz : σ ((2 : ℚ)⁻¹ • (x - ι x))
        = -((2 : ℚ)⁻¹ • (x - ι x)) := by
      rw [map_smul, hσz0, smul_neg]
    have hιz0 : ι (x - ι x) = -(x - ι x) := by
      rw [map_sub, hι x]
      module
    have hιz : ι ((2 : ℚ)⁻¹ • (x - ι x))
        = -((2 : ℚ)⁻¹ • (x - ι x)) := by
      rw [map_smul, hιz0, smul_neg]
    rw [LinearMap.comp_apply, hιz, map_neg, hσz, neg_neg]
  · rw [← smul_add]
    rw [show x + ι x + (x - ι x) = (2 : ℚ) • x by module]
    rw [smul_smul, inv_mul_cancel₀ (by norm_num : (2 : ℚ) ≠ 0),
      one_smul]

/-- Abstract Proposition B transfer for the odd sector: if both the
`ι`-invariant and `σ ∘ ι`-invariant subspaces lie in a submodule
`CG` (the geometric curve-generation input), then every `σ`-odd
vector lies in `CG`. -/
theorem sigmaOdd_mem_of_invariants_mem {σ ι : V →ₗ[ℚ] V}
    (hσ : ∀ x : V, σ (σ x) = x) (hι : ∀ x : V, ι (ι x) = x)
    (hcomm : ∀ x : V, σ (ι x) = ι (σ x))
    {CG : Submodule ℚ V}
    (hιCG : ∀ y : V, ι y = y → y ∈ CG)
    (hσιCG : ∀ z : V, (σ.comp ι) z = z → z ∈ CG)
    {x : V} (hx : σ x = -x) : x ∈ CG := by
  obtain ⟨y, z, hy, hz, rfl⟩ :=
    sigmaOdd_decompose hσ hι hcomm hx
  exact CG.add_mem (hιCG y hy) (hσιCG z hz)

/-- The complementary projector identity of Lemma 7, pointwise:
`((1-σ)(1+ι) + (1-σ)(1-ι)) / 4 = (1-σ) / 2` as operators, for
commuting linear involutions (only linearity is used). -/
theorem complementary_projector_identity {σ ι : V →ₗ[ℚ] V}
    (x : V) :
    (4 : ℚ)⁻¹ • (((x + ι x) - σ (x + ι x))
      + ((x - ι x) - σ (x - ι x)))
      = (2 : ℚ)⁻¹ • (x - σ x) := by
  simp only [map_add, map_sub]
  module

/-- Supported-error reconstruction interface (Lemma 5 trace shape):
if the scaled difference `n • ξ - y` (the supported error) and the
transferred term `y` both lie in a submodule `CG`, and `n ≠ 0`,
then `ξ ∈ CG`.  The geometry supplies that the error is supported
(coniveau `N¹`); this is only the transfer logic. -/
theorem mem_of_supported_error {CG : Submodule ℚ V}
    {n : ℚ} (hn : n ≠ 0) {ξ e y : V}
    (heq : n • ξ - y = e) (he : e ∈ CG) (hy : y ∈ CG) :
    ξ ∈ CG := by
  have h1 : n • ξ ∈ CG := by
    have h2 : n • ξ = e + y := by
      rw [← heq]; module
    rw [h2]; exact CG.add_mem he hy
  have h3 : n⁻¹ • (n • ξ) ∈ CG := CG.smul_mem _ h1
  rwa [smul_smul, inv_mul_cancel₀ hn, one_smul] at h3

end ReversibleCorrespondence


end FermatStickelbergerAllDim

#print axioms FermatStickelbergerAllDim.pairJoin_of_cert
#print axioms FermatStickelbergerAllDim.hodgeChar_iff_pairJoin_of_cert
#print axioms FermatStickelbergerAllDim.no_cert_m6
#print axioms FermatStickelbergerAllDim.fermat_3_allDim
#print axioms FermatStickelbergerAllDim.fermat_4_allDim
#print axioms FermatStickelbergerAllDim.fermat_5_allDim
#print axioms FermatStickelbergerAllDim.fermat_7_allDim
#print axioms FermatStickelbergerAllDim.fermat_11_allDim
#print axioms FermatStickelbergerAllDim.fermat_13_allDim
#print axioms FermatStickelbergerAllDim.fermat_17_allDim
#print axioms FermatStickelbergerAllDim.fermat_19_allDim
#print axioms FermatStickelbergerAllDim.fermat_23_allDim
#print axioms FermatStickelbergerAllDim.fermat_29_allDim
#print axioms FermatStickelbergerAllDim.fermat_31_allDim
#print axioms FermatStickelbergerAllDim.fermat_37_allDim
#print axioms FermatStickelbergerAllDim.fermat_41_allDim
#print axioms FermatStickelbergerAllDim.fermat_43_allDim
#print axioms FermatStickelbergerAllDim.exists_nonpair_hodge_of_composite
#print axioms FermatStickelbergerAllDim.no_cert_of_composite
#print axioms FermatStickelbergerAllDim.distribution_identity
#print axioms FermatStickelbergerAllDim.distributionWord_isHodgeChar
#print axioms FermatStickelbergerAllDim.gamma15_isHodgeChar
#print axioms FermatStickelbergerAllDim.gamma21_isHodgeChar
#print axioms FermatStickelbergerAllDim.gamma33_isHodgeChar
#print axioms FermatStickelbergerAllDim.gamma35_isHodgeChar
#print axioms FermatStickelbergerAllDim.gamma39_isHodgeChar
#print axioms FermatStickelbergerAllDim.aoki25_surface_subset_fermat
#print axioms FermatStickelbergerAllDim.aoki_alpha25_isHodgeChar
#print axioms FermatStickelbergerAllDim.aoki_aux_g1_g2_identity
#print axioms FermatStickelbergerAllDim.degree35_reduction_B_isHodgeChar
#print axioms FermatStickelbergerAllDim.degree35_reduction_A_isHodgeChar
#print axioms FermatStickelbergerAllDim.degree35_reduction_W1_isHodgeChar
#print axioms FermatStickelbergerAllDim.degree35_reduction_W2_isHodgeChar
#print axioms FermatStickelbergerAllDim.degree35_reduction_W3_isHodgeChar
#print axioms FermatStickelbergerAllDim.degree35_reduction_W4_isHodgeChar
#print axioms FermatStickelbergerAllDim.degree35_reduction_W5_isHodgeChar
#print axioms FermatStickelbergerAllDim.degree35_reduction_W6_isHodgeChar
#print axioms FermatStickelbergerAllDim.degree35_reduction_multiset
#print axioms FermatStickelbergerAllDim.degree70_B_galois_orbit_rescue_seed
#print axioms FermatStickelbergerAllDim.degree70_rescue_seed_isHodgeChar
#print axioms FermatStickelbergerAllDim.reversible_reconstruct
#print axioms FermatStickelbergerAllDim.reversible_injective
#print axioms FermatStickelbergerAllDim.reversible_surjective
#print axioms FermatStickelbergerAllDim.reversible_subspace_transfer
#print axioms FermatStickelbergerAllDim.contractFirst_tmul
#print axioms FermatStickelbergerAllDim.contractFirst_factor_mem
#print axioms FermatStickelbergerAllDim.blowup_scalar_70
#print axioms FermatStickelbergerAllDim.sigmaOdd_decompose
#print axioms FermatStickelbergerAllDim.sigmaOdd_mem_of_invariants_mem
#print axioms FermatStickelbergerAllDim.complementary_projector_identity
#print axioms FermatStickelbergerAllDim.mem_of_supported_error
#print axioms FermatStickelbergerAllDim.signedProfile_surjective_on_integerKernel
#print axioms FermatStickelbergerAllDim.signedProfile_eq_zero_iff

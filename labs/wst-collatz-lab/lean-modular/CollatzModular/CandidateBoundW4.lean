/-
  WST Collatz lab — W4 candidate-bound attack (2026-12-31).
  MIT, (c) Us / TBI. Self-contained: Lean core only, no Mathlib.
  Imports the lab's CoreArith (closed form) and proves the exact
  scope of the P2 candidate bound that is presently provable:

  * w4_margin_eq_int: the margin factors exactly,
        r * (D - P) - S = D * (r - m),
    so the candidate bound N >= D - P is EQUIVALENT to descent
    at the start r (w4_bound_iff_descent). The bound carries no
    content beyond descent at the least realizer; its strength
    is the quantization below.
  * w4_quantization: under descent at an odd start, 2^(A+1)
    divides D * (r - m) (both endpoints are odd, so the drop is
    even). Hence v2(N) >= A + 1 whenever the bound holds.
  * w4_A_ge_four + w4_v2_six: at a crossing of depth k >= 2 one
    has A >= 4, and for A >= 5 descent forces 2^6 | D * (r - m).
    The remaining case A = 4 forces k = 2 and the word (1, 3)
    (w4_A4_word); its least realizer is 19 with drop 8
    (w4_instances), giving v2(N) = 7 there. Together: descent at
    depth k >= 2 implies v2(N) >= 6, unconditionally on A.
  * w4_k1: depth k = 1 is proved completely (descent for every
    genuine odd start, and the margin D * (r - m) >= 8, sharp at
    r = 9, word (2)).

  Nothing here proves descent at depth k >= 2 in general: that is
  P2 itself, and the residual obstruction is recorded in
  docs/LTS-W4-CANDIDATE-BOUND-ATTACK-20261231.md.
-/
import CollatzModular.CoreArith

namespace CollatzLab

/-- Powers of a base >= 1 are >= 1 (core-only helper). -/
theorem w4_pow_ge_one (b : Nat) (hb : 1 ≤ b) (n : Nat) : 1 ≤ b ^ n := by
  induction n with
  | zero => exact Nat.le_refl 1
  | succ n ih =>
    calc 1 ≤ b ^ n := ih
    _ ≤ b ^ n * b := Nat.le_mul_of_pos_right _ hb
    _ = b ^ (n + 1) := rfl


/-- Powers split over addition of exponents (core-only helper,
    proved by induction exactly as the lab's two_pow_add). -/
theorem w4_pow_add (b i j : Nat) : b ^ (i + j) = b ^ i * b ^ j := by
  induction j with
  | zero =>
    show b ^ i = b ^ i * 1
    exact (Nat.mul_one _).symm
  | succ j ih =>
    have e : i + (j + 1) = (i + j) + 1 := by omega
    rw [e]
    show b ^ (i + j) * b = b ^ i * (b ^ j * b)
    rw [ih, Nat.mul_assoc]

/-- Powers are monotone in the exponent (core-only helper). -/
theorem w4_pow_mono (b : Nat) (hb : 1 ≤ b) {i j : Nat} (h : i ≤ j) :
    b ^ i ≤ b ^ j := by
  obtain ⟨d, rfl⟩ := Nat.le.dest h
  rw [w4_pow_add]
  exact Nat.le_mul_of_pos_right _ (w4_pow_ge_one b hb d)

/-- Multiplication is monotone in the left factor (core-only helper). -/
theorem w4_mul_mono_left (D x y : Nat) (h : x ≤ y) : D * x ≤ D * y := by
  obtain ⟨d, rfl⟩ := Nat.le.dest h
  rw [Nat.mul_add]
  exact Nat.le_add_right _ _

/-- Multiplication is monotone in the right factor (core-only helper). -/
theorem w4_mul_mono_right (x y r : Nat) (h : x ≤ y) : x * r ≤ y * r := by
  obtain ⟨d, rfl⟩ := Nat.le.dest h
  rw [Nat.add_mul]
  exact Nat.le_add_right _ _

/-- W4.1 — the margin factorization over Int (unconditional):
    r * (D - P) - S = D * (r - m), where D = 2^(cumA k r),
    P = 3^k, S = Ssum k r, m = oddIt k r. This is the closed form
    D * m = P * r + S rearranged; no crossing hypothesis is used. -/
theorem w4_margin_eq_int (k r : Nat) :
    (r : Int) * (((2 : Nat) : Int) ^ (cumA k r) - ((3 : Nat) : Int) ^ k)
        - (Ssum k r : Int)
      = ((2 : Nat) : Int) ^ (cumA k r) * ((r : Int) - (oddIt k r : Int)) := by
  have h := closed_form_int k r
  have h1 : (r : Int) * (((2 : Nat) : Int) ^ (cumA k r) - ((3 : Nat) : Int) ^ k)
      = (r : Int) * ((2 : Nat) : Int) ^ (cumA k r)
        - (r : Int) * ((3 : Nat) : Int) ^ k := Int.mul_sub _ _ _
  have h2 : ((2 : Nat) : Int) ^ (cumA k r) * ((r : Int) - (oddIt k r : Int))
      = ((2 : Nat) : Int) ^ (cumA k r) * (r : Int)
        - ((2 : Nat) : Int) ^ (cumA k r) * (oddIt k r : Int) := Int.mul_sub _ _ _
  have h3 : (r : Int) * ((2 : Nat) : Int) ^ (cumA k r)
      = ((2 : Nat) : Int) ^ (cumA k r) * (r : Int) := Int.mul_comm _ _
  have h4 : (r : Int) * ((3 : Nat) : Int) ^ k
      = ((3 : Nat) : Int) ^ k * (r : Int) := Int.mul_comm _ _
  omega

/-- W4.2 — the candidate bound is exactly descent at the start:
    at a crossing (P < D), N = r * (D - P) - S satisfies
    N >= D - P if and only if the depth-k endpoint descends. -/
theorem w4_bound_iff_descent (k r : Nat)
    (hcross : ((3 : Nat) : Int) ^ k < ((2 : Nat) : Int) ^ (cumA k r)) :
    (((2 : Nat) : Int) ^ (cumA k r) - ((3 : Nat) : Int) ^ k
        ≤ (r : Int) * (((2 : Nat) : Int) ^ (cumA k r) - ((3 : Nat) : Int) ^ k)
          - (Ssum k r : Int))
      ↔ oddIt k r < r := by
  have hfact := w4_margin_eq_int k r
  have hD : (0 : Int) ≤ ((2 : Nat) : Int) ^ (cumA k r) := by
    have hcast : ((2 : Nat) : Int) ^ (cumA k r)
        = ((2 ^ (cumA k r) : Nat) : Int) := by
      simp only [Int.natCast_pow]
    rw [hcast]
    exact Int.natCast_nonneg _
  have hP : (0 : Int) ≤ ((3 : Nat) : Int) ^ k := by
    have hcast : ((3 : Nat) : Int) ^ k
        = ((3 ^ k : Nat) : Int) := by
      simp only [Int.natCast_pow]
    rw [hcast]
    exact Int.natCast_nonneg _
  constructor
  · intro hbound
    rcases Nat.lt_or_ge (oddIt k r) r with hlt | hge
    · exact hlt
    · exfalso
      have hgei : (r : Int) ≤ (oddIt k r : Int) := by omega
      have hneg : (r : Int) - (oddIt k r : Int) ≤ 0 := by omega
      have hle : ((2 : Nat) : Int) ^ (cumA k r) * ((r : Int) - (oddIt k r : Int))
          ≤ ((2 : Nat) : Int) ^ (cumA k r) * 0 :=
        Int.mul_le_mul_of_nonneg_left hneg hD
      have hz : ((2 : Nat) : Int) ^ (cumA k r) * (0 : Int) = 0 := Int.mul_zero _
      omega
  · intro hlt
    have hlti : (oddIt k r : Int) < (r : Int) := by omega
    have hge1 : (1 : Int) ≤ (r : Int) - (oddIt k r : Int) := by omega
    have hmono : ((2 : Nat) : Int) ^ (cumA k r) * (1 : Int)
        ≤ ((2 : Nat) : Int) ^ (cumA k r) * ((r : Int) - (oddIt k r : Int)) :=
      Int.mul_le_mul_of_nonneg_left hge1 hD
    omega

/-- W4.3 — quantization: under descent at an odd start, the scaled
    drop D * (r - m) is divisible by 2^(A+1): the drop of two odd
    endpoints is even, and D = 2^A contributes the rest. -/
theorem w4_quantization (k r : Nat) (hr : r % 2 = 1)
    (hm : oddIt k r < r) :
    2 ^ (cumA k r + 1) ∣ 2 ^ (cumA k r) * (r - oddIt k r) := by
  have hodd := oddIt_odd k r hr
  have hev : (r - oddIt k r) % 2 = 0 := by omega
  obtain ⟨t, ht⟩ : ∃ t, r - oddIt k r = t + t :=
    ⟨(r - oddIt k r) / 2, by omega⟩
  refine ⟨t, ?_⟩
  calc 2 ^ (cumA k r) * (r - oddIt k r)
      = 2 ^ (cumA k r) * (t + t) := by rw [ht]
    _ = 2 ^ (cumA k r) * (2 * t) := by congr 1; omega
    _ = (2 ^ (cumA k r) * 2) * t := (Nat.mul_assoc _ _ _).symm
    _ = 2 ^ (cumA k r + 1) * t := by
        have h := two_pow_add (cumA k r) 1
        have h1 : (2 : Nat) ^ (1 : Nat) = 2 := rfl
        rw [h1] at h
        rw [h]

/-- W4.4 — at a crossing of depth k >= 2, the total exponent
    satisfies A >= 4 (since 2^A > 3^k >= 9 > 8 = 2^3). -/
theorem w4_A_ge_four (k r : Nat) (hk : 2 ≤ k)
    (hcross : 3 ^ k < 2 ^ (cumA k r)) : 4 ≤ cumA k r := by
  rcases Nat.lt_or_ge (cumA k r) 4 with hlt | hge
  · exfalso
    have h1 : 2 ^ (cumA k r) ≤ 2 ^ 3 :=
      w4_pow_mono 2 (by omega) (by omega : cumA k r ≤ 3)
    have h2 : 3 ^ 2 ≤ 3 ^ k := w4_pow_mono 3 (by omega) hk
    have h3 : (2 : Nat) ^ 3 = 8 := rfl
    have h4 : (3 : Nat) ^ 2 = 9 := rfl
    omega
  · exact hge

/-- W4.5 — for A >= 5, descent at an odd start forces 2^6 to
    divide the scaled drop (the uniform part of v2(N) >= 6). -/
theorem w4_v2_six (k r : Nat) (hr : r % 2 = 1) (hm : oddIt k r < r)
    (hA : 5 ≤ cumA k r) :
    2 ^ 6 ∣ 2 ^ (cumA k r) * (r - oddIt k r) := by
  have hq := w4_quantization k r hr hm
  have hdiv : 2 ^ 6 ∣ 2 ^ (cumA k r + 1) := by
    refine ⟨2 ^ (cumA k r + 1 - 6), ?_⟩
    have hsum : 6 + (cumA k r + 1 - 6) = cumA k r + 1 := by omega
    have h := two_pow_add 6 (cumA k r + 1 - 6)
    rw [hsum] at h
    exact h
  obtain ⟨u, hu⟩ := hdiv
  obtain ⟨v, hv⟩ := hq
  exact ⟨u * v, by rw [hv, hu]; exact Nat.mul_assoc _ _ _⟩

/-- W4.6 — depth k = 1 is complete: every genuine odd start whose
    first step already crosses (2^(aOf r) > 3) descends at that
    step, and the scaled drop is at least 8. -/
theorem w4_k1 (r : Nat) (hr : r % 2 = 1) (hr1 : 1 < r)
    (hcross : 3 < 2 ^ (cumA 1 r)) :
    oddIt 1 r < r ∧ 8 ≤ 2 ^ (cumA 1 r) * (r - oddIt 1 r) := by
  have hS : Ssum 1 r = 1 := rfl
  have hcf := closed_form 1 r
  rw [hS] at hcf
  have h31 : (3 : Nat) ^ 1 = 3 := rfl
  rw [h31] at hcf
  have hA2 : 2 ≤ cumA 1 r := by
    rcases Nat.lt_or_ge (cumA 1 r) 2 with hlt | hge
    · exfalso
      have h1 : 2 ^ (cumA 1 r) ≤ 2 ^ 1 :=
        w4_pow_mono 2 (by omega) (by omega : cumA 1 r ≤ 1)
      have h2 : (2 : Nat) ^ 1 = 2 := rfl
      omega
    · exact hge
  have hD4 : 4 ≤ 2 ^ (cumA 1 r) := by
    have h1 : 2 ^ 2 ≤ 2 ^ (cumA 1 r) := w4_pow_mono 2 (by omega) hA2
    have h2 : (2 : Nat) ^ 2 = 4 := rfl
    omega
  have hdesc : oddIt 1 r < r := by
    rcases Nat.lt_or_ge (oddIt 1 r) r with hlt | hge
    · exact hlt
    · exfalso
      have hmono1 : 2 ^ (cumA 1 r) * r ≤ 2 ^ (cumA 1 r) * oddIt 1 r :=
        w4_mul_mono_left _ _ _ hge
      have hmono2 : 4 * r ≤ 2 ^ (cumA 1 r) * r :=
        w4_mul_mono_right _ _ _ hD4
      omega
  refine ⟨hdesc, ?_⟩
  have hq := w4_quantization 1 r hr hdesc
  have hpos : 0 < 2 ^ (cumA 1 r) * (r - oddIt 1 r) :=
    Nat.mul_pos (w4_pow_ge_one 2 (by omega) _) (by omega)
  have hle := Nat.le_of_dvd hpos hq
  have h3 : (2 : Nat) ^ 3 ≤ 2 ^ (cumA 1 r + 1) :=
    w4_pow_mono 2 (by omega) (by omega : 3 ≤ cumA 1 r + 1)
  have h8 : (2 : Nat) ^ 3 = 8 := rfl
  omega

/-- W4.7 — the A = 4, k = 2 case has a unique word: the prefix
    exponent is forced to 1 and the second exponent to 3, i.e.
    the word is (1, 3) in the lab's vocabulary. -/
theorem w4_A4_word (r : Nat) (hr : r % 2 = 1)
    (hnc : 2 ^ (cumA 1 r) ≤ 3) (hA : cumA 2 r = 4) :
    cumA 1 r = 1 ∧ aOf (oddIt 1 r) = 3 := by
  have hcum1 : cumA 1 r = aOf r := by simp [cumA, oddIt]
  have hcum2 : cumA 2 r = cumA 1 r + aOf (oddIt 1 r) := by simp [cumA]
  have ha1 : 1 ≤ aOf r := by
    rcases Nat.lt_or_ge (aOf r) 1 with hlt | hge
    · exfalso
      have h0 : aOf r = 0 := by omega
      have hT := T_spec r
      have hTodd := T_odd r
      rw [h0] at hT
      have h20 : (2 : Nat) ^ (0 : Nat) = 1 := rfl
      rw [h20, Nat.mul_one] at hT
      omega
    · exact hge
  have hle1 : cumA 1 r ≤ 1 := by
    rcases Nat.lt_or_ge (cumA 1 r) 2 with hlt | hge
    · omega
    · exfalso
      have h1 : 2 ^ 2 ≤ 2 ^ (cumA 1 r) := w4_pow_mono 2 (by omega) hge
      have h2 : (2 : Nat) ^ 2 = 4 := rfl
      omega
  have h1 : cumA 1 r = 1 := by omega
  refine ⟨h1, by omega⟩

/-- W4.8 — the two binding instances, by kernel computation:
    the run-804/894 argmin word (1, 4) at its least realizer 3
    (N = 64, N / (D - P) = 64 / 23), and the unique A = 4 word
    (1, 3) at its least realizer 19 (drop 8, N = 128, v2(N) = 7). -/
theorem w4_instances :
    oddIt 2 3 = 1 ∧ cumA 2 3 = 5 ∧ Ssum 2 3 = 5
      ∧ oddIt 2 19 = 11 ∧ cumA 2 19 = 4 ∧ Ssum 2 19 = 5
      ∧ 2 ^ (cumA 2 19 + 1) ∣ 2 ^ (cumA 2 19) * (19 - oddIt 2 19) :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl,
   w4_quantization 2 19 rfl (by
     have h : oddIt 2 19 = 11 := rfl
     omega)⟩

end CollatzLab

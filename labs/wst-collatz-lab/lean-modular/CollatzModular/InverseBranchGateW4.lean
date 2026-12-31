/-
  WST Collatz lab — inverse-branch gate (2026-12-31).
  MIT, (c) Us / TBI. Self-contained: Lean core only, no Mathlib,
  matching the discipline of CollatzModular/CandidateBoundW4.lean.

  The inverse-branch (pullback) lemma behind the pruning gate proposed
  for a least non-descending odd start (peer session via Hugh,
  2026-12-31; independently re-derived and verified by this lab under
  work identity `collatz-inverse-branch-gate-20261231`):

  * inv_branch_pullback: if 3x + 1 = 2^a * m with a >= 1 and
    b = (a - 1) / 2, k = 4^b, then there is a positive odd y
    (oddness stated as its defining existential, bare-core style) with
        x = k * y + (k - 1) / 3   and   3y + 1 = 2^(a - 2b) * m,
    i.e. y is an odd start whose accelerated successor equals x's
    accelerated successor m. The exact choice b = (a - 1) / 2 is
    load-bearing: it gives a >= 2b + 1, which is what forces y odd
    (with b = a / 2 the case a = 2b would leave y possibly even).
    The peer's statement assumed x and m odd (its setting is the
    accelerated orbit); the algebra needs neither — the only
    consequence used is m >= 1, which follows from the equation —
    so both hypotheses are dropped and the lemma is stronger.
  * inv_branch_first_step: at the initial prefix the pullback forces
    k = 1 — a least non-descending odd start has first exponent <= 2.
  * inv_branch_ineq: the gate inequality. Given the affine closed
    form D * x = P * n + S at a prefix and y >= n (minimality),
        3 * ((P - k*D) * n) >= D * (k - 1) - 3 * S   (over Int),
    the division-free form of (P - kD) * n >= D*(k - 1)/3 - S.

  Nothing here proves the candidate bound or P2: the gate is a
  necessary condition on a least counterexample's prefixes, verified
  as a lemma. Its census behaviour is recorded in
  docs/LTS-INVERSE-BRANCH-GATE-20261231.md.
-/

namespace CollatzLab

/-- 4^b is congruent to 1 modulo 3. -/
theorem inv_pow4_mod3 (b : Nat) : (4 ^ b) % 3 = 1 := by
  induction b with
  | zero => rfl
  | succ n ih => rw [Nat.pow_succ, Nat.mul_mod, ih]

/-- Positive powers of a positive base (bare-core helper). -/
theorem inv_pow_pos (a b : Nat) (ha : 0 < a) : 0 < a ^ b := by
  induction b with
  | zero => exact Nat.zero_lt_one
  | succ n ih => rw [Nat.pow_succ]; exact Nat.mul_pos ih ha

/-- The pullback: a start x whose step exponent a satisfies
a >= 2b + 1 (with b = (a - 1) / 2) is the image of a positive odd
start y under b inverse branches of exponent 2; y has the same
accelerated successor as x. -/
theorem inv_branch_pullback (x a m : Nat) (ha : 1 ≤ a)
    (h : 3 * x + 1 = 2 ^ a * m) :
    ∃ y : Nat, (∃ k, y = 2 * k + 1) ∧ 1 ≤ y ∧
      x = 4 ^ ((a - 1) / 2) * y + (4 ^ ((a - 1) / 2) - 1) / 3 ∧
      3 * y + 1 = 2 ^ (a - 2 * ((a - 1) / 2)) * m := by
  obtain ⟨b, hb⟩ : ∃ b, b = (a - 1) / 2 := ⟨_, rfl⟩
  rw [← hb]
  have hb2 : 2 * b ≤ a - 1 := by
    have hdm := Nat.div_add_mod (a - 1) 2
    have hlt : (a - 1) % 2 < 2 := Nat.mod_lt _ (by omega)
    omega
  obtain ⟨c', hac⟩ : ∃ c', a = 2 * b + (c' + 1) := ⟨a - 2 * b - 1, by omega⟩
  have hm1 : 1 ≤ m := by
    rcases Nat.eq_zero_or_pos m with h0 | hpos
    · rw [h0, Nat.mul_zero] at h; omega
    · exact hpos
  -- key factorization: 3x + 1 = 4^b * (2^(c'+1) * m)
  have h3x : 3 * x + 1 = 4 ^ b * (2 ^ (c' + 1) * m) := by
    have e : (2 : Nat) ^ (2 * b) = 4 ^ b := by rw [Nat.pow_mul]
    calc 3 * x + 1 = 2 ^ a * m := h
    _ = (2 ^ (2 * b) * 2 ^ (c' + 1)) * m := by rw [hac, Nat.pow_add]
    _ = 4 ^ b * (2 ^ (c' + 1) * m) := by rw [e, Nat.mul_assoc]
  -- the cofactor is 1 mod 3, so it is 3y + 1
  have hT3 : (2 ^ (c' + 1) * m) % 3 = 1 := by
    have e1 : (3 * x + 1) % 3 = 1 := by omega
    rw [h3x, Nat.mul_mod, inv_pow4_mod3 b, Nat.one_mul, Nat.mod_mod] at e1
    exact e1
  obtain ⟨y, hy⟩ : ∃ y, 2 ^ (c' + 1) * m = 3 * y + 1 :=
    ⟨(2 ^ (c' + 1) * m) / 3, by
      have hdm := Nat.div_add_mod (2 ^ (c' + 1) * m) 3; omega⟩
  refine ⟨y, ?_, ?_, ?_, ?_⟩
  · -- y odd: 3y + 1 = 2^(c'+1) * m is even
    obtain ⟨t, ht⟩ : ∃ t, 2 ^ (c' + 1) * m = 2 * t :=
      ⟨2 ^ c' * m, by
        calc 2 ^ (c' + 1) * m = (2 ^ c' * m) * 2 := by
              rw [Nat.pow_succ]; exact Nat.mul_right_comm _ _ _
        _ = 2 * (2 ^ c' * m) := Nat.mul_comm _ _⟩
    exact ⟨y / 2, by omega⟩
  · -- y >= 1: the cofactor is >= 2
    have h2p : 1 ≤ 2 ^ c' := inv_pow_pos 2 c' (by omega)
    have hprod : 1 ≤ 2 ^ c' * m := by
      calc 1 = 1 * 1 := (Nat.mul_one 1).symm
      _ ≤ 2 ^ c' * m := Nat.mul_le_mul h2p hm1
    have e : 2 ^ (c' + 1) * m = (2 ^ c' * m) * 2 := by
      rw [Nat.pow_succ]; exact Nat.mul_right_comm _ _ _
    omega
  · -- x = 4^b * y + (4^b - 1) / 3
    obtain ⟨R, hR⟩ : ∃ R, R = (4 ^ b - 1) / 3 := ⟨_, rfl⟩
    rw [← hR]
    have h41 : 1 ≤ 4 ^ b := inv_pow_pos 4 b (by omega)
    have h3R : 3 * R = 4 ^ b - 1 := by
      have hdm := Nat.div_add_mod (4 ^ b - 1) 3
      have hmod0 : (4 ^ b - 1) % 3 = 0 := by
        have e := inv_pow4_mod3 b
        omega
      omega
    have hB : 4 ^ b * (3 * y + 1) = 3 * (4 ^ b * y + R) + 1 := by
      have e1 : 4 ^ b * (3 * y + 1) = 4 ^ b * (3 * y) + 4 ^ b := by
        rw [Nat.mul_add, Nat.mul_one]
      have e2 : 4 ^ b * (3 * y) = 3 * (4 ^ b * y) := by
        rw [← Nat.mul_assoc, Nat.mul_comm (4 ^ b) 3, Nat.mul_assoc]
      have e3 : 3 * (4 ^ b * y + R) + 1 = 3 * (4 ^ b * y) + (3 * R + 1) := by
        rw [Nat.mul_add]; omega
      rw [e1, e2, e3]
      omega
    have hxx : 3 * (4 ^ b * y + R) + 1 = 3 * x + 1 := by
      rw [← hB, ← hy]; exact h3x.symm
    omega
  · -- 3y + 1 = 2^(a - 2b) * m, and a - 2b = c' + 1
    have hceq : a - 2 * b = c' + 1 := by omega
    rw [hceq]
    exact hy.symm

/-- First-step corollary: at the initial prefix (x = n itself), the
pullback y >= n forces k = 1, i.e. b = 0, i.e. the first accelerated
exponent of a least non-descending odd start is at most 2. -/
theorem inv_branch_first_step (x y k R : Nat) (hk : 1 ≤ k)
    (hxy : x = k * y + R) (hy : x ≤ y) (hx : 1 ≤ x) : k = 1 := by
  have hy1 : 1 ≤ y := Nat.le_trans hx hy
  have hky : k * y ≤ y := by
    calc k * y ≤ k * y + R := Nat.le_add_right _ _
    _ = x := hxy.symm
    _ ≤ y := hy
  by_cases h2 : k ≤ 1
  · omega
  · exfalso
    have e : k = (k - 2) + 2 := by omega
    rw [e, Nat.add_mul] at hky
    omega

/-- The gate inequality, division-free over Int: from the affine
closed form D * x = P * n + S at a prefix, the pullback form
x = k * y + R with 3 * R = k - 1, and minimality n <= y, one gets
3 * ((P - k * D) * n) >= D * (k - 1) - 3 * S, i.e.
(P - k*D) * n >= D * (k - 1)/3 - S over the rationals. -/
theorem inv_branch_ineq (n x D P S k y R : Int) (hD : 0 < D) (hk : 0 ≤ k)
    (haff : D * x = P * n + S) (hx : x = k * y + R) (hR : 3 * R = k - 1)
    (hy : n ≤ y) :
    3 * ((P - k * D) * n) ≥ D * (k - 1) - 3 * S := by
  have step1 : D * x = k * D * y + D * R := by
    calc D * x = D * (k * y + R) := by rw [hx]
    _ = D * (k * y) + D * R := Int.mul_add _ _ _
    _ = (D * k) * y + D * R := by rw [Int.mul_assoc]
    _ = k * D * y + D * R := by rw [Int.mul_comm D k]
  have hD0 : (0 : Int) ≤ D := by omega
  have step2 : k * D * n ≤ k * D * y :=
    Int.mul_le_mul_of_nonneg_left hy (Int.mul_nonneg hk hD0)
  have step3 : k * D * n + D * R ≤ P * n + S := by
    calc k * D * n + D * R ≤ k * D * y + D * R := Int.add_le_add_right step2 _
    _ = D * x := step1.symm
    _ = P * n + S := haff
  have step4 : D * (k - 1) = 3 * (D * R) := by
    calc D * (k - 1) = D * (3 * R) := by rw [← hR]
    _ = 3 * (D * R) := Int.mul_left_comm D 3 R
  rw [step4, Int.sub_mul]
  omega

end CollatzLab

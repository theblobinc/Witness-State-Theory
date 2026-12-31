/-
  WST Collatz lab — inverse-branch gate (2026-12-31).
  MIT, (c) Us / TBI. Self-contained: Lean core only, no Mathlib.
  Companion to CollatzModular/CandidateBoundW4.lean.

  The inverse-branch (pullback) lemma behind the pruning gate proposed
  for a least non-descending odd start (peer session via Hugh,
  2026-12-31; independently re-derived and verified by this lab under
  work identity `collatz-inverse-branch-gate-20261231`):

  * inv_branch_pullback: if 3x + 1 = 2^a * m with a >= 1 and
    b = (a - 1) / 2, k = 4^b, then there is a positive odd y with
        x = k * y + (k - 1) / 3   and   3y + 1 = 2^(a - 2b) * m,
    i.e. y is an odd start whose accelerated successor equals x's
    accelerated successor m. The exact choice b = (a - 1) / 2 is
    load-bearing: it gives a >= 2b + 1, which is what forces y odd
    (with b = a / 2 the case a = 2b would leave y possibly even).
    The algebra needs neither x nor m odd; the hypotheses are kept
    because the claim's setting is the accelerated orbit.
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
  | succ n ih => rw [pow_succ, Nat.mul_mod, ih]

/-- The pullback: an odd start x whose step has exponent a >= 2b + 1
(with b = (a - 1) / 2) is the image of a positive odd start y under
b inverse branches of exponent 2; y has the same accelerated
successor as x. -/
theorem inv_branch_pullback (x a m : Nat) (hx : Odd x) (hm : Odd m)
    (ha : 1 ≤ a) (h : 3 * x + 1 = 2 ^ a * m) :
    ∃ y : Nat, Odd y ∧ 1 ≤ y ∧
      x = 4 ^ ((a - 1) / 2) * y + (4 ^ ((a - 1) / 2) - 1) / 3 ∧
      3 * y + 1 = 2 ^ (a - 2 * ((a - 1) / 2)) * m := by
  set b := (a - 1) / 2 with hb
  have hb2 : 2 * b ≤ a - 1 := by
    have hdm := Nat.div_add_mod (a - 1) 2
    have hlt : (a - 1) % 2 < 2 := Nat.mod_lt _ (by norm_num)
    omega
  obtain ⟨c', hac⟩ : ∃ c', a = 2 * b + (c' + 1) := ⟨a - 2 * b - 1, by omega⟩
  have hm1 : 1 ≤ m := by obtain ⟨t, ht⟩ := hm; omega
  -- key factorization: 3x + 1 = 4^b * (2^(c'+1) * m)
  have h3x : 3 * x + 1 = 4 ^ b * (2 ^ (c' + 1) * m) := by
    have e : (2 : Nat) ^ (2 * b) = 4 ^ b := by rw [← pow_mul]
    calc 3 * x + 1 = 2 ^ a * m := h
    _ = (2 ^ (2 * b) * 2 ^ (c' + 1)) * m := by rw [hac, pow_add]
    _ = 4 ^ b * (2 ^ (c' + 1) * m) := by rw [e, mul_assoc]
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
    have hmod : (3 * y + 1) % 2 = 0 := by
      rw [← hy, pow_succ]
      simp [Nat.mul_mod]
    exact ⟨y / 2, by omega⟩
  · -- y >= 1: the cofactor is >= 2
    have h2p : 1 ≤ 2 ^ c' := Nat.one_le_pow _ _ (by norm_num)
    have hprod : 1 ≤ 2 ^ c' * m := by
      calc 1 = 1 * 1 := (mul_one 1).symm
      _ ≤ 2 ^ c' * m := Nat.mul_le_mul h2p hm1
    have e : 2 ^ (c' + 1) * m = (2 ^ c' * m) * 2 := by
      rw [pow_succ]; exact mul_right_comm _ _ _
    omega
  · -- x = 4^b * y + (4^b - 1) / 3
    set R := (4 ^ b - 1) / 3 with hR
    have h41 : 1 ≤ 4 ^ b := Nat.one_le_pow _ _ (by norm_num)
    have h3R : 3 * R = 4 ^ b - 1 := by
      apply Nat.mul_div_cancel'
      rw [Nat.dvd_iff_mod_eq_zero]
      have e := inv_pow4_mod3 b
      omega
    have hB : 4 ^ b * (3 * y + 1) = 3 * (4 ^ b * y + R) + 1 := by
      have e1 : 4 ^ b * (3 * y + 1) = 4 ^ b * (3 * y) + 4 ^ b := by
        rw [mul_add, mul_one]
      have e2 : 4 ^ b * (3 * y) = 3 * (4 ^ b * y) := by
        rw [← mul_assoc, mul_comm (4 ^ b) 3, mul_assoc]
      have e3 : 3 * (4 ^ b * y + R) + 1 = 3 * (4 ^ b * y) + (3 * R + 1) := by
        rw [mul_add]; omega
      rw [e1, e2, e3]
      omega
    have hxx : 3 * (4 ^ b * y + R) + 1 = 3 * x + 1 := by
      rw [← hB, ← hy]; exact h3x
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
  have hy1 : 1 ≤ y := le_trans hx hy
  have hky : k * y ≤ y := by
    calc k * y ≤ k * y + R := Nat.le_add_right _ _
    _ = x := hxy.symm
    _ ≤ y := hy
  by_cases h2 : k ≤ 1
  · omega
  · exfalso
    have e : k = (k - 2) + 2 := by omega
    rw [e, add_mul] at hky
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
    _ = D * (k * y) + D * R := mul_add _ _ _
    _ = k * D * y + D * R := by rw [← mul_assoc, mul_comm D k]
  have step2 : k * D * y ≥ k * D * n :=
    mul_le_mul_of_nonneg_left hy (mul_nonneg hk (le_of_lt hD))
  have step3 : P * n + S ≥ k * D * n + D * R := by
    rw [← haff, step1]; exact add_le_add_right step2 _
  have step4 : D * (k - 1) = 3 * (D * R) := by
    calc D * (k - 1) = D * (3 * R) := by rw [← hR]
    _ = 3 * (D * R) := by rw [← mul_assoc, mul_comm D 3, mul_assoc]
  rw [step4, sub_mul]
  omega

end CollatzLab

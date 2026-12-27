-- PrefixResidue677.lean -- run 677: UNIVERSAL GAP CONDITION (ii) --
-- WORD-LEVEL ATTACK (verdict redirect from run 676).
-- (ii) for a completion step: kp*Pp + Dp < 2*Dp*G, where the completion
-- exponent a >= 1 gives G via 3*Pp + G = Dp * 2^a (equation form, no
-- truncated subtraction), Pp <= Dp (sub-threshold prefix), G > 0.
-- PROVED HERE, for ARBITRARY prefixes (no genuineness assumption):
--   (A) a >= 2: always (given kp + 1 < 2*Dp, which follows in
--       applications from Dp = 2^{A'}, A' >= kp, Dp >= 2^kp).
--   (B) a = 1, low ratio 5*Pp <= 3*Dp, 9*kp <= 2*Dp, 9 <= Dp.
--   (C) kp = 1, a = 1: Pp < Dp and 1 <= G suffice.
-- RESIDUAL (still OPEN, named): a = 1 with Pp/Dp in (3/5, 2/3) --
-- exactly the near-convergent prefixes 2^{A'} ~ (3/2)*3^kp; closing it
-- needs a Diophantine lower bound (Baker-type) on G = 2*Dp - 3*Pp.
-- Universal-(ii) falsification (runs 676/677): 0 violations in the
-- tested boxes; run 677 box: 8,348,797 completions, residual zone
-- exactly 2,618, all with a = 1 and Pp/Dp in (3/5, 2/3).
-- LEMMA A BRIDGE: lemmaA_bridge packages run 675's lemmaA_core as the
-- citable bridge: a number congruent to the prefix residue r modulo
-- 2*D dominates r. (Computational bridge check run 677: 1,001 genuine
-- trajectories, n0 % (2D) = direct-realizer residue and closed form
-- exact, 0 failures.)
-- NOTE: this environment has no norm_num / nlinarith (Mathlib-free);
-- proofs use omega + explicit Nat.mul_le_mul haves, per runs 674/675.
import CollatzModular.PrefixResidue675

namespace CollatzLab

theorem gap_of_completion_ge2 (kp Pp Dp G a : Nat)
    (ha : 2 <= a) (hsub : Pp <= Dp) (hDp : 1 <= Dp)
    (hkp : kp + 1 < 2 * Dp) (heq : 3 * Pp + G = Dp * 2 ^ a) :
    kp * Pp + Dp < 2 * Dp * G := by
  have h4 : 4 <= 2 ^ a := by
    obtain ⟨c, rfl⟩ : ∃ c, a = c + 2 := ⟨a - 2, by omega⟩
    rw [Nat.pow_add]
    have h22 : (2 : Nat) ^ 2 = 4 := rfl
    rw [h22]
    have hc : (1 : Nat) <= 2 ^ c := Nat.one_le_pow c 2 (by omega)
    have hm : 1 * 4 <= 2 ^ c * 4 := Nat.mul_le_mul hc (Nat.le_refl 4)
    omega
  have hX : Dp * 4 <= Dp * 2 ^ a := Nat.mul_le_mul (Nat.le_refl Dp) h4
  have hG : Dp <= G := by omega
  have h1 : kp * Pp <= kp * Dp := Nat.mul_le_mul (Nat.le_refl kp) hsub
  have hK : (kp + 1) * Dp < (2 * Dp) * Dp := Nat.mul_lt_mul_of_pos_right hkp hDp
  have hKe : (kp + 1) * Dp = kp * Dp + Dp := by rw [Nat.add_mul, Nat.one_mul]
  have hA : (2 * Dp) * Dp = 2 * (Dp * Dp) := Nat.mul_assoc 2 Dp Dp
  have hG2 : Dp * Dp <= Dp * G := Nat.mul_le_mul (Nat.le_refl Dp) hG
  have hE : 2 * Dp * G = 2 * (Dp * G) := Nat.mul_assoc 2 Dp G
  omega

theorem gap_of_a1_lowratio (kp Pp Dp G : Nat)
    (heq : 3 * Pp + G = 2 * Dp) (hr : 5 * Pp <= 3 * Dp)
    (hk : 9 * kp <= 2 * Dp) (hDp : 9 <= Dp) (hG : 1 <= G) :
    kp * Pp + Dp < 2 * Dp * G := by
  have e1 : (3 * Pp + G) * Dp = (2 * Dp) * Dp := by rw [heq]
  have e1a : (3 * Pp) * Dp = 3 * (Pp * Dp) := Nat.mul_assoc 3 Pp Dp
  have e1b : (2 * Dp) * Dp = 2 * (Dp * Dp) := Nat.mul_assoc 2 Dp Dp
  have e1c : G * Dp = Dp * G := Nat.mul_comm G Dp
  have e1d : (3 * Pp + G) * Dp = (3 * Pp) * Dp + G * Dp := Nat.add_mul (3 * Pp) G Dp
  have e2 : (5 * Pp) * Dp <= (3 * Dp) * Dp := Nat.mul_le_mul hr (Nat.le_refl Dp)
  have e2a : (5 * Pp) * Dp = 5 * (Pp * Dp) := Nat.mul_assoc 5 Pp Dp
  have e2b : (3 * Dp) * Dp = 3 * (Dp * Dp) := Nat.mul_assoc 3 Dp Dp
  have e3 : (9 * kp) * Pp <= (2 * Dp) * Pp := Nat.mul_le_mul hk (Nat.le_refl Pp)
  have e3a : (9 * kp) * Pp = 9 * (kp * Pp) := Nat.mul_assoc 9 kp Pp
  have e3b : (2 * Dp) * Pp = 2 * (Pp * Dp) := by
    rw [Nat.mul_assoc 2 Dp Pp, Nat.mul_comm Dp Pp]
  have e4 : 9 * Dp <= Dp * Dp := Nat.mul_le_mul hDp (Nat.le_refl Dp)
  have e5 : 2 * Dp * G = 2 * (Dp * G) := Nat.mul_assoc 2 Dp G
  omega

theorem gap_of_kp1_a1 (Pp Dp G : Nat)
    (heq : 3 * Pp + G = 2 * Dp) (hlt : Pp < Dp) (hG : 1 <= G) :
    1 * Pp + Dp < 2 * Dp * G := by
  have h2 : (2 * Dp) * 1 <= (2 * Dp) * G := Nat.mul_le_mul (Nat.le_refl (2 * Dp)) hG
  have h21 : (2 * Dp) * 1 = 2 * Dp := Nat.mul_one (2 * Dp)
  have h1m : (1 : Nat) * Pp = Pp := Nat.one_mul Pp
  omega

theorem lemmaA_bridge (D r n : Nat) (hr : r < 2 * D) (hcong : n % (2 * D) = r) :
    r <= n /\ n % (2 * D) = r :=
  ⟨lemmaA_core D r n hr hcong, hcong⟩

end CollatzLab

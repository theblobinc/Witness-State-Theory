-- PrefixResidue675.lean -- run 675: GAP CONDITION (ii) -- RESIDUAL REGIMES
-- C-a and C-b, plus the Lemma A arithmetic core.
-- Run 674 proved (ii) k'*P' + D' < 2*D'*G under regime B' (94/106 genuine
-- classes). The 12 residuals split (run 675 work675, independently
-- re-verified check675, 0 mismatches):
--   C-a (8 deep classes):  k'*P' <= D'*G, 2 <= G, 1 <= D'.
--   C-b (4 small classes): k' <= 4, P' <= 81, 13 <= G, 13 <= D'
--     (all have k'=4, P'=81, G=13, D' in {16,32,64}).
-- B' + C-a + C-b cover 106/106 genuine first-crossing classes, so (ii)
-- is now discharged for every genuine class in the dataset. The
-- UNIVERSAL form of (ii) over all words remains OPEN.
-- Lemma A core: a residue r < 2D with n % (2D) = r satisfies r <= n --
-- the arithmetic step by which a full-word realizer (whose prefix
-- congruence is the 067/068 content) dominates each prefix residue.
import CollatzModular.CoreArith

namespace CollatzLab

theorem gap_of_regimeCa (kp Pp Dp G : Nat)
    (hC : kp * Pp <= Dp * G) (hG2 : 2 <= G) (hDp : 1 <= Dp) :
    kp * Pp + Dp < 2 * Dp * G := by
  have h3 : Dp * 2 <= Dp * G := Nat.mul_le_mul (Nat.le_refl Dp) hG2
  have hEq : 2 * Dp * G = 2 * (Dp * G) := by rw [Nat.mul_assoc]
  omega

theorem gap_of_regimeCb (kp Pp Dp G : Nat)
    (hk : kp <= 4) (hP : Pp <= 81) (hG : 13 <= G) (hDp : 13 <= Dp) :
    kp * Pp + Dp < 2 * Dp * G := by
  have h1 : kp * Pp <= 4 * 81 := Nat.mul_le_mul hk hP
  have h3 : Dp * 13 <= Dp * G := Nat.mul_le_mul (Nat.le_refl Dp) hG
  have hEq : 2 * Dp * G = 2 * (Dp * G) := by rw [Nat.mul_assoc]
  omega

theorem lemmaA_core (D r n : Nat) (hr : r < 2 * D) (hcong : n % (2 * D) = r) :
    r <= n := by
  have h2 : (2 * D) * (n / (2 * D)) + r = n := by
    rw [← hcong]; exact Nat.div_add_mod n (2 * D)
  calc r <= (2 * D) * (n / (2 * D)) + r := Nat.le_add_left r _
  _ = n := h2

end CollatzLab

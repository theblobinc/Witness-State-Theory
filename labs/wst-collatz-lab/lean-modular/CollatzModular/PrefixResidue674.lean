-- PrefixResidue674.lean -- run 674: GAP CONDITION (ii) UNDER REGIME B'.
-- Run 673 reduced C1 (hence B') to the S' bound (proved as an implication
-- in PrefixResidue673) plus the single gap condition (ii):
--   k'*P' + D' < 2*D'*G,   G = D'*2^a - 3*P'.
-- This file proves (ii) under REGIME B':
--   k' <= D',  P' <= G,  2 <= G,  1 <= D'
-- (sub-crossing prefix with a last step whose gap G dominates P').
-- Regime B' covers 94/106 genuine classes (run 674 work674), strictly
-- containing the run-673 regime's 50/106. The universal form of (ii)
-- remains OPEN; a DFS fixture search over 69,391 sub-crossing
-- prefix+crossing-step combos (length <= 12, a <= 8) found 0 violations
-- (run 674). Proof: omega over the product atoms, fed the three
-- monotonicity facts below (`ring` is unavailable in this environment).
import CollatzModular.CoreArith

namespace CollatzLab

theorem gap_of_regimeB (kp Pp Dp G : Nat)
    (hk : kp <= Dp) (hG : Pp <= G) (hG2 : 2 <= G) (hDp : 1 <= Dp) :
    kp * Pp + Dp < 2 * Dp * G := by
  have h1 : Dp * Pp <= Dp * G := Nat.mul_le_mul (Nat.le_refl Dp) hG
  have h2 : kp * Pp <= Dp * Pp := Nat.mul_le_mul hk (Nat.le_refl Pp)
  have h3 : Dp * 2 <= Dp * G := Nat.mul_le_mul (Nat.le_refl Dp) hG2
  have hEq : 2 * Dp * G = 2 * (Dp * G) := by rw [Nat.mul_assoc]
  omega

end CollatzLab

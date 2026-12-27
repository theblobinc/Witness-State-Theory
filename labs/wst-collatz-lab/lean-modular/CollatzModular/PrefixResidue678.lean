-- PrefixResidue678.lean -- run 678: RESIDUAL ZONE (run 677) SHRUNK TO
-- THE TINY-G ZONE. Run 677 left universal gap condition (ii) open only
-- for a = 1 completions of prefixes with Pp/Dp in (3/5, 2/3).
-- PROVED HERE: for an a = 1 completion (3*Pp + G = 2*Dp) of ANY
-- sub-threshold prefix (Pp <= Dp), the single hypothesis G >= kp + 1
-- already implies (ii): kp*Pp + Dp < 2*Dp*G. No ratio hypothesis.
-- Combined with run 677 (gap_of_a1_lowratio for 5*Pp <= 3*Dp,
-- gap_of_kp1_a1 for kp = 1), the residual for universal (ii) is now
-- exactly: a = 1, Pp/Dp in (3/5, 2/3), and G <= kp -- the TINY-G zone.
-- Computational status of the tiny-G zone (run 678, integer-exact):
-- zone prefixes are sparse -- at most one Ap per kp (Ap interval of
-- width log2(10/9) < 1); kp <= 10000 enumeration finds zone prefixes
-- only at the semiconvergent lengths kp = 4, 9, 16, 21, 28, 33, ...
-- with minimum G = 13 at kp = 4 (Pp = 81, Dp = 128) and minimum
-- G/kp = 13/4; NO zone prefix in range has G <= kp, and (ii) has 0
-- violations in range. Closing the tiny-G zone universally is the
-- named remaining Diophantine step: an effective lower bound
-- 2^{Ap+1} - 3^{kp+1} > kp on the zone (Baker-type / linear forms in
-- logarithms). Universal (ii) remains OPEN in the tiny-G zone only.
-- NOTE: Mathlib-free environment; proofs use omega + explicit
-- Nat.mul_le_mul / Nat.mul_comm haves, per runs 674-677.
import CollatzModular.PrefixResidue677

namespace CollatzLab

theorem gap_of_a1_Gge (kp Pp Dp G : Nat)
    (heq : 3 * Pp + G = 2 * Dp) (hsub : Pp <= Dp)
    (hDp : 1 <= Dp) (hG : kp + 1 <= G) :
    kp * Pp + Dp < 2 * Dp * G := by
  have hC : kp * Pp = Pp * kp := Nat.mul_comm kp Pp
  have h1 : Pp * kp <= Dp * kp := Nat.mul_le_mul hsub (Nat.le_refl kp)
  have hB : Dp * (kp + 1) <= Dp * G := Nat.mul_le_mul (Nat.le_refl Dp) hG
  have hE : Dp * (kp + 1) = Dp * kp + Dp := by
    rw [Nat.mul_comm Dp (kp + 1), Nat.add_mul, Nat.one_mul, Nat.mul_comm kp Dp]
  have hE2 : 2 * Dp * G = 2 * (Dp * G) := Nat.mul_assoc 2 Dp G
  omega

theorem gap_of_residual_zone (kp Pp Dp G : Nat)
    (heq : 3 * Pp + G = 2 * Dp) (hsub : Pp <= Dp)
    (hk : 9 * kp <= 2 * Dp) (hDp : 9 <= Dp) (hG1 : 1 <= G)
    (hor : 5 * Pp <= 3 * Dp \/ kp + 1 <= G) :
    kp * Pp + Dp < 2 * Dp * G := by
  cases hor with
  | inl hr => exact gap_of_a1_lowratio kp Pp Dp G heq hr hk hDp hG1
  | inr hG => exact gap_of_a1_Gge kp Pp Dp G heq hsub (by omega) hG

end CollatzLab

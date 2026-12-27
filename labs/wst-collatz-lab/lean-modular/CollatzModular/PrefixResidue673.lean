-- PrefixResidue673.lean -- run 673: C1 SUFFICIENT CONDITION (sharp form).
-- C1 (3*S' + D' < 2*D'*G, i.e. U_Q < 2*D') follows from two inputs:
--   (i)  the summed sub-crossing bound 3*S' <= k'*P'
--        (from 2^{A_j} <= 3^j at every proper prefix, summed over j;
--         verified 106/106 on the run-670 class set, run 673);
--   (ii) the gap condition k'*P' + D' < 2*D'*G
--        (verified 106/106, run 673 check; min ratio recorded in STATE).
-- The implication itself is pure Nat algebra, proved here with omega
-- over the product atoms. The earlier regime form (a >= 3, P' <= 2*D',
-- k'+1 <= G, covering 50/106 classes) implies (ii) arithmetically.
-- Deriving (i) and (ii) from word structure remains the analytic core.
import CollatzModular.CoreArith

namespace CollatzLab

theorem c1_sufficient (kp Pp Dp Sp G : Nat)
    (hSp : 3 * Sp <= kp * Pp) (hC : kp * Pp + Dp < 2 * Dp * G) :
    3 * Sp + Dp < 2 * Dp * G := by
  omega

end CollatzLab

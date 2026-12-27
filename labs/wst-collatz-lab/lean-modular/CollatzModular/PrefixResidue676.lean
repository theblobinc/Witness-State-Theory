-- PrefixResidue676.lean -- run 676: GAP CONDITION (ii) -- UNIFIED REGIME THEOREM
-- One theorem subsuming the three regime proofs: 674 gap_of_regimeB,
-- 675 gap_of_regimeCa, 675 gap_of_regimeCb. Any prefix satisfying ANY
-- regime satisfies (ii) k'*P' + D' < 2*D'*G. Together with run 675's
-- per-class verification (B'+C-a+C-b cover 106/106 genuine classes),
-- this is the single citable form of (ii) on genuine classes. The
-- UNIVERSAL form over arbitrary words remains OPEN; run 676's DFS
-- falsification (431,320 completions, 0 violations) is computational
-- evidence only.
import CollatzModular.PrefixResidue674
import CollatzModular.PrefixResidue675

namespace CollatzLab

theorem gap_of_any_regime (kp Pp Dp G : Nat)
    (h : (kp <= Dp /\ Pp <= G /\ 2 <= G /\ 1 <= Dp) \/
         (kp * Pp <= Dp * G /\ 2 <= G /\ 1 <= Dp) \/
         (kp <= 4 /\ Pp <= 81 /\ 13 <= G /\ 13 <= Dp)) :
    kp * Pp + Dp < 2 * Dp * G := by
  cases h with
  | inl hB => exact gap_of_regimeB kp Pp Dp G hB.1 hB.2.1 hB.2.2.1 hB.2.2.2
  | inr hrest =>
    cases hrest with
    | inl hCa => exact gap_of_regimeCa kp Pp Dp G hCa.1 hCa.2.1 hCa.2.2
    | inr hCb => exact gap_of_regimeCb kp Pp Dp G hCb.1 hCb.2.1 hCb.2.2.1 hCb.2.2.2

end CollatzLab

-- P2Assembly691.lean -- run 691: P2-ASSEMBLY SKELETON over the primed
-- decomposition (the open core named in run 690) + m=16 pinning.
-- WHAT IS PROVED HERE (all conditional algebra, no new analytic input):
--   assembly_c1: the C1 chain -- (i) 3*Sp <= kp*Pp (run 673 input) and
--     (ii) the gap condition kp*Pp + Dp < 2*Dp*G (universal, run 689)
--     together give C1's conclusion, by citing c1_sufficient (673).
--   assembly_dual_transport: Lemma A bridge form (Rg <= n for a genuine
--     realizer n of the prefix) + the dual bound in INTEGER form
--     S < E*Rg with E = D - P > 0 transported: S < E*n. This is
--     R_g > U_Q transported to every genuine realizer.
--   assembly_exclusion: transport + the non-descent integer bound
--     E*n <= S (closed form, non-descending iterate) give False:
--     a non-descending genuine realizer cannot exist WHENEVER the
--     dual bound hdual holds for its prefix.
-- WHAT REMAINS OPEN (named, NOT hidden in the skeleton): proving
--   hdual -- S < (D-P)*R_g for the GENUINE minimal realizer R_g at an
--   arbitrary genuine first crossing. Run 691's computational check
--   shows the least residue r does NOT satisfy it (min E*r - Sp is
--   hugely negative over 5,422 crossings): the lift from r to R_g
--   (genuineness: the lifted residue must itself realize the prefix
--   with all intermediate iterates integral/odd-step valid) is exactly
--   where the content lives. P1 remains separate and open.
-- m=16 PINNING: ord of 2 modulo 3^16 is 28697814 = phi(3^16)
-- (work691, exact); t-decomposition at that period, modulus 43046721.
import CollatzModular.PrefixResidue690
import CollatzModular.PrefixResidue677
import CollatzModular.PrefixResidue673
namespace CollatzLab
theorem assembly_c1 (kp Pp Dp Sp G : Nat)
    (hSp : 3 * Sp <= kp * Pp) (hgap : kp * Pp + Dp < 2 * Dp * G) :
    3 * Sp + Dp < 2 * Dp * G :=
  c1_sufficient kp Pp Dp Sp G hSp hgap
theorem assembly_dual_transport (E Rg n S : Nat)
    (hbridge : Rg <= n) (hdual : S < E * Rg) :
    S < E * n := by
  have hm : E * Rg <= E * n := Nat.mul_le_mul (Nat.le_refl E) hbridge
  omega
theorem assembly_exclusion (E Rg n S : Nat)
    (hbridge : Rg <= n) (hdual : S < E * Rg) (hnd : E * n <= S) :
    False := by
  have hm : E * Rg <= E * n := Nat.mul_le_mul (Nat.le_refl E) hbridge
  omega
theorem t_form_28697814 (x : Nat) : x = 28697814 * (x / 28697814) + x % 28697814 :=
  (Nat.div_add_mod x 28697814).symm
theorem pin16_t_form (x G : Nat)
    (hpin : G % 43046721 = (2 ^ (x % 28697814)) % 43046721) :
    G % 43046721 = (2 ^ (x % 28697814)) % 43046721 ∧ x = 28697814 * (x / 28697814) + x % 28697814 :=
  ⟨hpin, t_form_28697814 x⟩
theorem gap_ratio14 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 14 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 13 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 13 <= y)
  have h2 : (3 : Nat) ^ 13 = 1594323 := by decide
  have h10 : 1594323 <= 3 ^ y := by omega
  rw [h]; omega
end CollatzLab

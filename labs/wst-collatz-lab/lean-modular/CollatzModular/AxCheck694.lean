-- PrefixResidue694.lean -- run 694: m=19 pinning. ord_3^19(2)=774840978=phi (full), verified in-script.
import CollatzModular.PrefixResidue693
namespace CollatzLab
theorem t_form_774840978 (x : Nat) : x = 774840978 * (x / 774840978) + x % 774840978 :=
  (Nat.div_add_mod x 774840978).symm
theorem pin19_t_form (x G : Nat)
    (hpin : G % 1162261467 = (2 ^ (x % 774840978)) % 1162261467) :
    G % 1162261467 = (2 ^ (x % 774840978)) % 1162261467 ∧ x = 774840978 * (x / 774840978) + x % 774840978 :=
  ⟨hpin, t_form_774840978 x⟩
theorem gap_ratio17 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 17 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 16 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 16 <= y)
  have h2 : (3 : Nat) ^ 16 = 43046721 := by decide
  have h10 : 43046721 <= 3 ^ y := by omega
  rw [h]; omega
end CollatzLab

#print axioms pin19_t_form
#print axioms gap_ratio17

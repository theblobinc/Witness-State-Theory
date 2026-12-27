-- PrefixResidue692.lean -- run 692: m=17 pinning.
-- ord of 2 modulo 3^17 computed exactly in work692 (data/run692_rg.json).
import CollatzModular.P2Assembly691
namespace CollatzLab
theorem t_form_86093442 (x : Nat) : x = 86093442 * (x / 86093442) + x % 86093442 :=
  (Nat.div_add_mod x 86093442).symm
theorem pin17_t_form (x G : Nat)
    (hpin : G % 129140163 = (2 ^ (x % 86093442)) % 129140163) :
    G % 129140163 = (2 ^ (x % 86093442)) % 129140163 ∧ x = 86093442 * (x / 86093442) + x % 86093442 :=
  ⟨hpin, t_form_86093442 x⟩
theorem gap_ratio15 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 15 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 14 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 14 <= y)
  have h2 : (3 : Nat) ^ 14 = 4782969 := by decide
  have h10 : 4782969 <= 3 ^ y := by omega
  rw [h]; omega
end CollatzLab

-- PrefixResidue689.lean -- run 689: m=14 T-DECOMPOSITION.
-- ord of 2 modulo 3^14 divides phi(3^14)=3188646; t-decomposition
-- x = 3188646*(x/3188646) + x%3188646 with m=14 pinning (modulus 3^14=4782969).
import CollatzModular.PrefixResidue688
namespace CollatzLab
theorem t_form_3188646 (x : Nat) : x = 3188646 * (x / 3188646) + x % 3188646 :=
  (Nat.div_add_mod x 3188646).symm
theorem pin14_t_form (x G : Nat)
    (hpin : G % 4782969 = (2 ^ (x % 3188646)) % 4782969) :
    G % 4782969 = (2 ^ (x % 3188646)) % 4782969 ∧ x = 3188646 * (x / 3188646) + x % 3188646 :=
  ⟨hpin, t_form_3188646 x⟩
theorem gap_ratio12 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 12 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 11 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 11 <= y)
  have h2 : (3 : Nat) ^ 11 = 177147 := by decide
  have h10 : 177147 <= 3 ^ y := by omega
  rw [h]; omega
end CollatzLab

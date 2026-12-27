-- PrefixResidue686.lean -- run 686: m=11 T-DECOMPOSITION.
-- ord of 2 modulo 3^11 divides phi(3^11)=118098; t-decomposition
-- x = 118098*(x/118098) + x%118098 with m=11 pinning (modulus 3^11=177147).
import CollatzModular.PrefixResidue685
namespace CollatzLab
theorem t_form_118098 (x : Nat) : x = 118098 * (x / 118098) + x % 118098 :=
  (Nat.div_add_mod x 118098).symm
theorem pin11_t_form (x G : Nat)
    (hpin : G % 177147 = (2 ^ (x % 118098)) % 177147) :
    G % 177147 = (2 ^ (x % 118098)) % 177147 ∧ x = 118098 * (x / 118098) + x % 118098 :=
  ⟨hpin, t_form_118098 x⟩
theorem gap_ratio9 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 9 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 8 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 8 <= y)
  have h2 : (3 : Nat) ^ 8 = 6561 := by decide
  have h8 : 6561 <= 3 ^ y := by omega
  rw [h]; omega
end CollatzLab

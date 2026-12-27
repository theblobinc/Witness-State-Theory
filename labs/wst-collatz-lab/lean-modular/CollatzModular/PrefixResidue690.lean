-- PrefixResidue690.lean -- run 690: m=15 T-DECOMPOSITION.
-- ord of 2 modulo 3^15 is 9565938 = phi(3^15) (work690, exact);
-- t-decomposition x = 9565938*(x/9565938) + x%9565938, modulus 3^15=14348907.
import CollatzModular.PrefixResidue689
namespace CollatzLab
theorem t_form_9565938 (x : Nat) : x = 9565938 * (x / 9565938) + x % 9565938 :=
  (Nat.div_add_mod x 9565938).symm
theorem pin15_t_form (x G : Nat)
    (hpin : G % 14348907 = (2 ^ (x % 9565938)) % 14348907) :
    G % 14348907 = (2 ^ (x % 9565938)) % 14348907 ∧ x = 9565938 * (x / 9565938) + x % 9565938 :=
  ⟨hpin, t_form_9565938 x⟩
theorem gap_ratio13 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 13 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 12 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 12 <= y)
  have h2 : (3 : Nat) ^ 12 = 531441 := by decide
  have h10 : 531441 <= 3 ^ y := by omega
  rw [h]; omega
end CollatzLab

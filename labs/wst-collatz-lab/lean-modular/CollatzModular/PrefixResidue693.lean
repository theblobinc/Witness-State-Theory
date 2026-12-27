-- PrefixResidue693.lean -- run 693: m=18 pinning.
-- ord of 2 modulo 3^18 computed exactly in work693 (data/run693_primed.json).
import CollatzModular.PrefixResidue692
namespace CollatzLab
theorem t_form_258280326 (x : Nat) : x = 258280326 * (x / 258280326) + x % 258280326 :=
  (Nat.div_add_mod x 258280326).symm
theorem pin18_t_form (x G : Nat)
    (hpin : G % 387420489 = (2 ^ (x % 258280326)) % 387420489) :
    G % 387420489 = (2 ^ (x % 258280326)) % 387420489 ∧ x = 258280326 * (x / 258280326) + x % 258280326 :=
  ⟨hpin, t_form_258280326 x⟩
theorem gap_ratio16 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 16 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 15 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 15 <= y)
  have h2 : (3 : Nat) ^ 15 = 14348907 := by decide
  have h10 : 14348907 <= 3 ^ y := by omega
  rw [h]; omega
end CollatzLab

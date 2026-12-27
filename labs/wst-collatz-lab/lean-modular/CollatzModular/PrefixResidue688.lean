-- PrefixResidue688.lean -- run 688: m=13 T-DECOMPOSITION.
-- ord of 2 modulo 3^13 divides phi(3^13)=1062882; t-decomposition
-- x = 1062882*(x/1062882) + x%1062882 with m=13 pinning (modulus 3^13=1594323).
import CollatzModular.PrefixResidue687
namespace CollatzLab
theorem t_form_1062882 (x : Nat) : x = 1062882 * (x / 1062882) + x % 1062882 :=
  (Nat.div_add_mod x 1062882).symm
theorem pin13_t_form (x G : Nat)
    (hpin : G % 1594323 = (2 ^ (x % 1062882)) % 1594323) :
    G % 1594323 = (2 ^ (x % 1062882)) % 1594323 ∧ x = 1062882 * (x / 1062882) + x % 1062882 :=
  ⟨hpin, t_form_1062882 x⟩
theorem gap_ratio11 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 11 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 10 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 10 <= y)
  have h2 : (3 : Nat) ^ 10 = 59049 := by decide
  have h10 : 59049 <= 3 ^ y := by omega
  rw [h]; omega
end CollatzLab

-- PrefixResidue685.lean -- run 685: m=10 T-DECOMPOSITION.
-- ord of 2 modulo 3^10 divides phi(3^10)=39366; the t-decomposition
-- x = 39366*(x/39366) + x%39366 conjoined with an m=10 pinning hypothesis
-- puts any y>=10 solution on its per-G progression. Universal (ii) OPEN.
import CollatzModular.PrefixResidue684
namespace CollatzLab
theorem t_form_39366 (x : Nat) : x = 39366 * (x / 39366) + x % 39366 :=
  (Nat.div_add_mod x 39366).symm
theorem pin10_t_form (x G : Nat)
    (hpin : G % 59049 = (2 ^ (x % 39366)) % 59049) :
    G % 59049 = (2 ^ (x % 39366)) % 59049 ∧ x = 39366 * (x / 39366) + x % 39366 :=
  ⟨hpin, t_form_39366 x⟩
theorem gap_ratio8 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 8 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 7 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 7 <= y)
  have h2 : (3 : Nat) ^ 7 = 2187 := by decide
  have h7 : 2187 <= 3 ^ y := by omega
  rw [h]; omega
end CollatzLab

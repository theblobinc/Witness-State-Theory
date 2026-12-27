-- PrefixResidue687.lean -- run 687: m=12 T-DECOMPOSITION.
-- ord of 2 modulo 3^12 divides phi(3^12)=354294; t-decomposition
-- x = 354294*(x/354294) + x%354294 with m=12 pinning (modulus 3^12=531441).
import CollatzModular.PrefixResidue686
namespace CollatzLab
theorem t_form_354294 (x : Nat) : x = 354294 * (x / 354294) + x % 354294 :=
  (Nat.div_add_mod x 354294).symm
theorem pin12_t_form (x G : Nat)
    (hpin : G % 531441 = (2 ^ (x % 354294)) % 531441) :
    G % 531441 = (2 ^ (x % 354294)) % 531441 ∧ x = 354294 * (x / 354294) + x % 354294 :=
  ⟨hpin, t_form_354294 x⟩
theorem gap_ratio10 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 10 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 9 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 9 <= y)
  have h2 : (3 : Nat) ^ 9 = 19683 := by decide
  have h9 : 19683 <= 3 ^ y := by omega
  rw [h]; omega
end CollatzLab

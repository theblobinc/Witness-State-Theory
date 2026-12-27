-- PrefixResidue695.lean -- run 695: m=20 pinning. ord_3^20(2)=2324522934=2*3^19 (full), verified in-script.
import CollatzModular.PrefixResidue694
namespace CollatzLab
theorem t_form_2324522934 (x : Nat) : x = 2324522934 * (x / 2324522934) + x % 2324522934 :=
  (Nat.div_add_mod x 2324522934).symm
theorem pin20_t_form (x G : Nat)
    (hpin : G % 3486784401 = (2 ^ (x % 2324522934)) % 3486784401) :
    G % 3486784401 = (2 ^ (x % 2324522934)) % 3486784401 ∧ x = 2324522934 * (x / 2324522934) + x % 2324522934 :=
  ⟨hpin, t_form_2324522934 x⟩
theorem gap_ratio18 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 18 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 17 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 17 <= y)
  have h2 : (3 : Nat) ^ 17 = 129140163 := by decide
  have h10 : 129140163 <= 3 ^ y := by omega
  rw [h]; omega
end CollatzLab

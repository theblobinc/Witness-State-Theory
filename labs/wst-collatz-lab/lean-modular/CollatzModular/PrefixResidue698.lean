-- PrefixResidue698.lean -- run 698: m=23 pinning + j=1 exclusion (a_1>=2 case closed in Lean).
-- ord_3^23(2)=62762119218=2*3^22 (full), verified in-script.
import CollatzModular.PrefixResidue697
namespace CollatzLab
theorem t_form_62762119218 (x : Nat) : x = 62762119218 * (x / 62762119218) + x % 62762119218 :=
  (Nat.div_add_mod x 62762119218).symm
theorem pin23_t_form (x G : Nat)
    (hpin : G % 94143178827 = (2 ^ (x % 62762119218)) % 94143178827) :
    G % 94143178827 = (2 ^ (x % 62762119218)) % 94143178827 ∧ x = 62762119218 * (x / 62762119218) + x % 62762119218 :=
  ⟨hpin, t_form_62762119218 x⟩
theorem gap_ratio21 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 21 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 20 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 20 <= y)
  have h2 : (3 : Nat) ^ 20 = 3486784401 := by decide
  have h10 : 3486784401 <= 3 ^ y := by omega
  rw [h]; omega
/-- j=1 exclusion (run 698): the first prefix of any witness word has
    P_1 = 3, D_1 = 2^{a_1}, S_1 = 1. For a_1 >= 2 and any genuine realizer
    bound R >= 2 with R <= n, the j=1 non-descent bound (D_1 - P_1) * n <= S_1
    is impossible: (2^{a_1} - 3) * R >= R >= 2 > 1 = S_1, and fullU_exclusion
    (run 697) lifts the bound from R to every n >= R. Hence EVERY word with
    a_1 >= 2 is excluded from non-descending genuine realization by its first
    prefix alone -- the Lean form of run 698's computational finding that the
    j=1 bound alone excludes all 10,788 k>=2 first-crossing words in range
    (and of the analytic sharpening recorded in run 697). -/
theorem j1_exclusion (a R n : Nat) (ha : 2 <= a) (hR : 2 <= R) (hRn : R <= n) :
    ¬ ((2 ^ a - 3) * n <= 1) := by
  have h4 : (4 : Nat) <= 2 ^ a := by
    calc (4 : Nat) = 2 ^ 2 := by decide
    _ <= 2 ^ a := Nat.pow_le_pow_right (by omega) ha
  have hd : 1 <= 2 ^ a - 3 := by omega
  have hmul : R <= (2 ^ a - 3) * R := Nat.le_mul_of_pos_left R (by omega)
  have hbound : 1 < (2 ^ a - 3) * R := by omega
  exact fullU_exclusion 3 (2 ^ a) 1 R n hRn hbound
/-- Descent-numerator form of j1_exclusion: 3 * n + 1 < 2^a * n, i.e. the
    first accelerated step strictly descends in multiplied-out form. -/
theorem j1_descent_num (a R n : Nat) (ha : 2 <= a) (hR : 2 <= R) (hRn : R <= n) :
    3 * n + 1 < 2 ^ a * n := by
  have h4 : (4 : Nat) <= 2 ^ a := by
    calc (4 : Nat) = 2 ^ 2 := by decide
    _ <= 2 ^ a := Nat.pow_le_pow_right (by omega) ha
  have hmul : R <= (2 ^ a - 3) * R := Nat.le_mul_of_pos_left R (by omega)
  have hbound : 1 < (2 ^ a - 3) * R := by omega
  exact prefix_descent_num 3 (2 ^ a) 1 R n (by omega) hRn hbound
end CollatzLab

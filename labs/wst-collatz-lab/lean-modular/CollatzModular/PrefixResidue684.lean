-- PrefixResidue684.lean -- run 684: GAP WINDOW + m=9 T-DECOMPOSITION.
-- The convergent route (runs 683-684) rests on two integer facts proved
-- here: (1) the gap window -- a solution 2^x = 3^y + G with
-- 0 < G <= 2000 sits in 3^y < 2^x <= 3^y + 2000, and once 3^y >= 2000
-- (y >= 7) the ratio collapses to 2^x <= 2 * 3^y, the integer form of
-- |x - y*log2(3)| <= 1 that forces x/y to be a convergent for y >= 10;
-- (2) the m=9 t-decomposition -- x = 13122 * (x/13122) + x % 13122 --
-- which, conjoined with an m=9 pinning hypothesis, puts any y >= 9
-- solution on its per-G progression r_G + 13122 * t. Universal (ii)
-- stays OPEN.
import CollatzModular.PrefixResidue683

namespace CollatzLab

theorem gap_window (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG : 0 < G) (hG2 : G <= 2000) :
    3 ^ y < 2 ^ x ∧ 2 ^ x <= 3 ^ y + 2000 := by
  constructor
  · rw [h]; omega
  · rw [h]; omega

theorem gap_ratio7 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 7 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 7 <= 3 ^ y := Nat.pow_le_pow_right (by omega) hy
  have h2 : (3 : Nat) ^ 7 = 2187 := by decide
  have h7 : 2187 <= 3 ^ y := by omega
  rw [h]
  omega

theorem t_form_13122 (x : Nat) : x = 13122 * (x / 13122) + x % 13122 :=
  (Nat.div_add_mod x 13122).symm

theorem pin9_t_form (x G : Nat)
    (hpin : G % 6561 = (2 ^ (x % 13122)) % 6561) :
    G % 6561 = (2 ^ (x % 13122)) % 6561 ∧ x = 13122 * (x / 13122) + x % 13122 :=
  ⟨hpin, t_form_13122 x⟩

end CollatzLab

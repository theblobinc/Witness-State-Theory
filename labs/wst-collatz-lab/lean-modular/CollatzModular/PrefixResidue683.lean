-- PrefixResidue683.lean -- run 683: T-DECOMPOSITION + GAP RATIO BOUND.
-- From pin243 (run 682): a solution 2^x = 3^y + G with y >= 5 has its
-- exponent pinned mod 162. t_form makes the finite t-range explicit:
-- x = 162 * t + (x % 162) with t = x / 162 -- any further solution for
-- the same G lies on the arithmetic progression r_G + 162 * t.
-- gap_ratio: once 3^y >= G, the gap is at most the base: 2^x <= 2 * 3^y,
-- the integer form of |x - y*log2(3)| <= 1 used by the convergent route.
-- Universal (ii) stays OPEN.
import CollatzModular.PrefixResidue682

namespace CollatzLab

theorem t_form (x : Nat) : x = 162 * (x / 162) + x % 162 := (Nat.div_add_mod x 162).symm

theorem pin_t_form (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hy : 5 <= y) :
    G % 243 = (2 ^ (x % 162)) % 243 ∧ x = 162 * (x / 162) + x % 162 :=
  ⟨pin243 x y G h hy, t_form x⟩

theorem gap_ratio (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG : G <= 3 ^ y) :
    2 ^ x <= 2 * 3 ^ y := by
  rw [h]
  omega

theorem gap_pos (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG : 0 < G) :
    3 ^ y < 2 ^ x := by
  rw [h]
  omega

end CollatzLab

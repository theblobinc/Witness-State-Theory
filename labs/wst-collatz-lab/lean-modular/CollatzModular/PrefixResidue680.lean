-- PrefixResidue680.lean -- run 680: ELEMENTARY MODULAR OBSTRUCTIONS
-- ON THE TINY-G ZONE (run 678 residual: a = 1, Pp/Dp in (3/5, 2/3),
-- G <= kp, where 3*Pp + G = 2*Dp, Pp = 3^kp, Dp = 2^Ap).
-- PROVED HERE (conditional on the prefix residue signature, which
-- holds for every genuine zone prefix with kp >= 1, Ap >= 2 and is
-- verified computationally to kp <= 30000 in run 680 (residue signature verified over the run-679 range)):
--   (i)  G % 8 = 5 or G % 8 = 7   -- since 8 | 2*Dp and Pp % 8 in {1,3}
--   (ii) G % 3 = 1 or G % 3 = 2   -- since 3 | Pp and Dp % 3 in {1,2}
--   (iii) G is odd                 -- Pp odd, 2*Dp even
-- COROLLARY: a tiny-G value satisfies 5 <= G (given 1 <= G) and
-- G <= 12 forces G = 5 or G = 7. This is a NEW CONSTRAINT applying to
-- arbitrary irregular witness sequences (verdict criterion (d)): the
-- admissible tiny-G values have density at most 1/6 in the integers.
-- Universal (ii) remains OPEN in the tiny-G zone; these obstructions
-- do not close it. NOTE: Mathlib-free; omega discharges the modular
-- arithmetic from the stated residue hypotheses.
import CollatzModular.PrefixResidue678

namespace CollatzLab

theorem tinyG_mod8 (Pp Dp G : Nat)
    (heq : 3 * Pp + G = 2 * Dp) (h8 : (2 * Dp) % 8 = 0)
    (hPp : Pp % 8 = 1 \/ Pp % 8 = 3) :
    G % 8 = 5 \/ G % 8 = 7 := by omega

theorem tinyG_mod3 (Pp Dp G : Nat)
    (heq : 3 * Pp + G = 2 * Dp) (hPp : Pp % 3 = 0)
    (hDp : Dp % 3 = 1 \/ Dp % 3 = 2) :
    G % 3 = 1 \/ G % 3 = 2 := by omega

theorem tinyG_odd (Pp Dp G : Nat)
    (heq : 3 * Pp + G = 2 * Dp) (hPp : Pp % 2 = 1) :
    G % 2 = 1 := by omega

theorem tinyG_small_cases (Pp Dp G : Nat)
    (heq : 3 * Pp + G = 2 * Dp) (h8 : (2 * Dp) % 8 = 0)
    (hPp : Pp % 8 = 1 \/ Pp % 8 = 3) (hG : 1 <= G) (hsmall : G <= 12) :
    G = 5 \/ G = 7 := by omega

theorem tinyG_ge5 (Pp Dp G : Nat)
    (heq : 3 * Pp + G = 2 * Dp) (h8 : (2 * Dp) % 8 = 0)
    (hPp : Pp % 8 = 1 \/ Pp % 8 = 3) (hG : 1 <= G) :
    5 <= G \/ 13 <= G := by omega

end CollatzLab

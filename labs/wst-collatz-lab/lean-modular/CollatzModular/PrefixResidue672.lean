-- PrefixResidue672.lean -- run 672: exact-case algebra of B', FORMALIZED.
-- Pure-algebra core of run 671's exact case, Nat form, core-only tactics:
-- for naturals with D * m = P * x + S and P < D, descent (m < x) is
-- equivalent to x exceeding U_Q in cross-multiplied form (S < x * (D - P)).
-- This discharges B' whenever the prefix residue's own final step is
-- exact (strict v2 form: 46/106 classes, run 672 correction).
import CollatzModular.CoreArith

namespace CollatzLab

theorem descent_iff_nat (P D S x m : Nat) (hD : 0 < D) (hP : P < D)
    (hm : D * m = P * x + S) : (m < x <-> S < x * (D - P)) := by
  have hsub : x * (D - P) = D * x - P * x := by
    rw [Nat.mul_sub_left_distrib, Nat.mul_comm x D, Nat.mul_comm x P]
  have key : (D * m < D * x <-> m < x) := Nat.mul_lt_mul_left hD
  constructor
  · intro h
    have h1 : D * m < D * x := key.mpr h
    rw [hsub]
    omega
  · intro h
    rw [hsub] at h
    have hlt : D * m < D * x := by omega
    exact key.mp hlt

end CollatzLab

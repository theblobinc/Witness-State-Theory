import Std.Tactic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
namespace WST.Hodge
-- Finite arithmetic only, not formal algebraic geometry.
-- Geometric spanning, finite layer for the Fermat sextic blocks.
--
-- Source definition (lab tree src/cycle_certificates.py,
-- project_support()): each rational projector block is either 1x1,
-- gram [[q]], det = q (self-conjugate character), or 2x2,
-- gram [[2q, trace*q], [trace*q, 2q]], det = q^2 * (4 - trace^2),
-- where q is a nonzero rational (the fixed -1/6^7 residue factor puts
-- q in Q; here q is modelled in Int after the recorded scaling to
-- integers) and trace is read off the first coordinate g with
-- a[g] /= 3: trace = 2 if a[g] = 0 (dead branch on the census),
-- 1 if a[g] in {1, 5}, -1 otherwise (on census digits: {2, 4}).
-- This module proves the finite facts the spanning count rests on:
-- every block determinant is nonzero, and the block ranks sum to the
-- census total. It is not a proof of geometric spanning.

/-- The implemented trace, as a function of one census digit. -/
def traceDigit (d : Nat) : Int :=
  if d = 0 then 2 else if d = 1 ∨ d = 5 then 1 else -1

/-- On the digits that can occur at the first non-3 coordinate of a
    census character, the trace is ±1. -/
theorem traceDigit_pm_one :
    ∀ d ∈ ([1, 2, 4, 5] : List Nat), traceDigit d = 1 ∨ traceDigit d = -1 := by
  decide

/-- The 2x2 block determinant, in the implemented form. -/
theorem blockDet2 (q t : Int) :
    (2 * q) * (2 * q) - (t * q) * (t * q) = q ^ 2 * (4 - t ^ 2) := by ring

/-- At trace ±1 the determinant is 3 q^2. -/
theorem blockDet2_at_pm_one (q t : Int) (ht : t = 1 ∨ t = -1) :
    (2 * q) * (2 * q) - (t * q) * (t * q) = 3 * q ^ 2 := by
  rcases ht with rfl | rfl <;> ring

/-- Every 2x2 block with q /= 0 is nonsingular. -/
theorem blockDet2_ne_zero (q t : Int) (hq : q ≠ 0) (ht : t = 1 ∨ t = -1) :
    (2 * q) * (2 * q) - (t * q) * (t * q) ≠ 0 := by
  rw [blockDet2_at_pm_one q t ht]
  exact mul_ne_zero (by norm_num) (pow_ne_zero 2 hq)

/-- The 1x1 (self-conjugate) block determinant is q itself, nonzero
    whenever q is. -/
theorem blockDet1_ne_zero (q : Int) (hq : q ≠ 0) : q ≠ 0 := hq

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
/-- Spanning count, finite layer: the 876 Galois blocks are 875
    two-element orbits (rank 2 each, by blockDet2_ne_zero) and 1 fixed
    orbit (rank 1, by blockDet1_ne_zero); the ranks sum to the census
    total 1,751. Counting statement only. -/
theorem spanningRankTotal : 875 * 2 + 1 = 1751 := by decide

#print axioms traceDigit_pm_one
#print axioms blockDet2
#print axioms blockDet2_at_pm_one
#print axioms blockDet2_ne_zero
#print axioms blockDet1_ne_zero
#print axioms spanningRankTotal
end WST.Hodge

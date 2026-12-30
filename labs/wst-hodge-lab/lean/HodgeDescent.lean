import Std.Tactic
namespace WST.Hodge
-- Finite arithmetic only, not formal algebraic geometry.
-- Rational/Galois descent, finite layer for the Fermat sextic census.
--
-- Characters are 6-tuples (a1..a6), ai in {1,2,3,4,5}, sum ai = 18
-- (the C1-admitted census of HodgeFinite.countSum: 1,751 tuples).
-- For m = 6 the unit group (Z/6)^x = {1, 5}; the nontrivial Galois
-- action is negation mod 6, acting digitwise as ai |-> 6 - ai.
-- This module counts the orbits of that involution exactly:
-- tuples equal to their negation (the fixed points), tuples
-- lexicographically smaller than their negation, and tuples
-- lexicographically greater. Orbits = smaller + fixed.

/-- Negation mod 6 on a census digit. -/
def negDigit (a : Nat) : Nat := 6 - a

/-- Negation is an involution on the census digits {1,2,3,4,5}. -/
theorem negDigit_involutive :
    ∀ a ∈ ([1, 2, 3, 4, 5] : List Nat), negDigit (negDigit a) = a := by decide

/-- Number of length-n digit strings over {1,2,3,4,5} with digit sum s.
    Same recursion as HodgeFinite.countSum, restated locally so this
    module compiles standalone. -/
def tupleCount : Nat → Nat → Nat
  | 0, s => if s = 0 then 1 else 0
  | n+1, s => ([1, 2, 3, 4, 5] : List Nat).foldl
      (fun acc a => acc + if a ≤ s then tupleCount n (s - a) else 0) 0

/-- Orbit relation counts for length-n digit strings with digit sum s:
    (equal to negation, lex-smaller than negation, lex-greater).
    Lex order is decided by the first digit where tuple and negation
    differ: ai < 3 gives ai < 6 - ai (smaller), ai = 3 gives equality at
    that digit, ai > 3 gives ai > 6 - ai (greater). Once a digit decides
    the relation, every continuation counts toward that relation, which
    is what tupleCount supplies. -/
def orbitCounts : Nat → Nat → Nat × Nat × Nat
  | 0, s => if s = 0 then (1, 0, 0) else (0, 0, 0)
  | n+1, s => ([1, 2, 3, 4, 5] : List Nat).foldl
      (fun acc a =>
        if a ≤ s then
          let (e, l, g) := orbitCounts n (s - a)
          let tot := tupleCount n (s - a)
          if a < 3 then (acc.1, acc.2.1 + tot, acc.2.2)
          else if a = 3 then (acc.1 + e, acc.2.1 + l, acc.2.2 + g)
          else (acc.1, acc.2.1, acc.2.2 + tot)
        else acc) (0, 0, 0)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
/-- Exactly one census character is fixed by negation: (3,3,3,3,3,3). -/
theorem fixedCount : (orbitCounts 6 18).1 = 1 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
/-- 875 census characters are lexicographically smaller than their
    negation; each pairs with a distinct greater partner. -/
theorem lexSmallerCount : (orbitCounts 6 18).2.1 = 875 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
/-- The greater partners: also 875, by the involution. -/
theorem lexGreaterCount : (orbitCounts 6 18).2.2 = 875 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
/-- Galois orbit count on the census: 875 pairs + 1 fixed point = 876.
    This is the finite count behind the 876 rational projector blocks;
    it is a counting statement about the finite census, not a proof of
    rational descent for the geometric cycles. -/
theorem galoisOrbitCount :
    (orbitCounts 6 18).2.1 + (orbitCounts 6 18).1 = 876 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
/-- Census consistency: fixed + smaller + greater = 1,751. -/
theorem censusSplit :
    (orbitCounts 6 18).1 + (orbitCounts 6 18).2.1
      + (orbitCounts 6 18).2.2 = 1751 := by decide

/-- Negation preserves the census sum condition: if six census digits
    sum to 18, their negations also sum to 18 (36 - 18). -/
theorem negSum_preserves (a b c d e f : Nat)
    (ha : a ≤ 5) (hb : b ≤ 5) (hc : c ≤ 5)
    (hd : d ≤ 5) (he : e ≤ 5) (hf : f ≤ 5)
    (h : a + b + c + d + e + f = 18) :
    negDigit a + negDigit b + negDigit c
      + negDigit d + negDigit e + negDigit f = 18 := by
  unfold negDigit
  omega

#print axioms negDigit_involutive
#print axioms fixedCount
#print axioms lexSmallerCount
#print axioms lexGreaterCount
#print axioms galoisOrbitCount
#print axioms censusSplit
#print axioms negSum_preserves
end WST.Hodge

import Std.Tactic
namespace WST.Hodge
-- Finite arithmetic only, not formal algebraic geometry.
-- Residue-cohomology correspondence, finite layer.
--
-- Source definition (lab tree src/cycle_certificates.py, pair()):
-- the primitive cycle pairing couples a monomial exponent tuple e
-- with the complementary tuple (4 - e_1, ..., 4 - e_6), then scales
-- by the fixed factor -1/6^7. Exponent digits range over {0,..,4}
-- (the Jacobian-ring monomial basis of the sextic in 6 variables;
-- socle degree 24, middle degree 12).
-- This module proves the finite facts about that partner map: it is
-- an involution on the exponent digits, it sends digit sum s to
-- 24 - s, and at the middle degree it has exactly one fixed tuple,
-- (2,2,2,2,2,2), the socle monomial. The identification of this
-- finite pairing with the cohomological residue pairing is the
-- cited comparison theorem (JHEP 06 (2024) 046, eqs. 2.7, 2.14-2.19),
-- NOT anything proved here.

/-- Partner digit: complement to 4. -/
def partnerDigit (a : Nat) : Nat := 4 - a

/-- The partner map is an involution on exponent digits {0,..,4}. -/
theorem partnerDigit_involutive :
    ∀ a ∈ ([0, 1, 2, 3, 4] : List Nat),
      partnerDigit (partnerDigit a) = a := by decide

/-- Number of length-n exponent strings over {0,..,4} with sum s. -/
def tupleCount04 : Nat → Nat → Nat
  | 0, s => if s = 0 then 1 else 0
  | n+1, s => ([0, 1, 2, 3, 4] : List Nat).foldl
      (fun acc a => acc + if a ≤ s then tupleCount04 n (s - a) else 0) 0

/-- Orbit relation counts against the partner map, as in
    HodgeDescent.orbitCounts but for digits {0,..,4} with deciding
    digit 2 (a < 2 is lex-smaller than its partner, a = 2 is equal,
    a > 2 is lex-greater). -/
def partnerOrbitCounts : Nat → Nat → Nat × Nat × Nat
  | 0, s => if s = 0 then (1, 0, 0) else (0, 0, 0)
  | n+1, s => ([0, 1, 2, 3, 4] : List Nat).foldl
      (fun acc a =>
        if a ≤ s then
          let (e, l, g) := partnerOrbitCounts n (s - a)
          let tot := tupleCount04 n (s - a)
          if a < 2 then (acc.1, acc.2.1 + tot, acc.2.2)
          else if a = 2 then (acc.1 + e, acc.2.1 + l, acc.2.2 + g)
          else (acc.1, acc.2.1, acc.2.2 + tot)
        else acc) (0, 0, 0)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
/-- At the middle degree 12, exactly one exponent tuple is its own
    partner: (2,2,2,2,2,2). -/
theorem partnerFixedMiddle : (partnerOrbitCounts 6 12).1 = 1 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
/-- Partner orbits at the middle degree:  pairs + 1 fixed point.
    (Values to be confirmed at first compile; the pair counts are
    stated as the computed split of tupleCount04 6 12.) -/
theorem partnerCensusSplit :
    (partnerOrbitCounts 6 12).1 + (partnerOrbitCounts 6 12).2.1
      + (partnerOrbitCounts 6 12).2.2 = tupleCount04 6 12 := by decide

/-- The partner map sends digit sum s to 24 - s on six digits. -/
theorem partnerSum (a b c d e f : Nat)
    (ha : a ≤ 4) (hb : b ≤ 4) (hc : c ≤ 4)
    (hd : d ≤ 4) (he : e ≤ 4) (hf : f ≤ 4) :
    partnerDigit a + partnerDigit b + partnerDigit c
      + partnerDigit d + partnerDigit e + partnerDigit f
      = 24 - (a + b + c + d + e + f) := by
  unfold partnerDigit
  omega

#print axioms partnerDigit_involutive
#print axioms partnerFixedMiddle
#print axioms partnerCensusSplit
#print axioms partnerSum
end WST.Hodge

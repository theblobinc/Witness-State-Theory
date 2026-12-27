import Std
namespace WSQIT.DirectionalWitness
-- Decoded finite polynomial fragment. Coefficients retain cross terms.
structure Quadratic where
  xx : Int
  xy : Int
  yy : Int
  deriving DecidableEq
def restrict (q : Quadratic) (u v : Int) : Int :=
  q.xx*u*u + q.xy*u*v + q.yy*v*v
def plus : Quadratic := ⟨1,0,1⟩
def minus : Quadratic := ⟨1,0,-1⟩
theorem different_leading_forms : plus ≠ minus := by decide
theorem diagonal_distinction : restrict plus 1 1 = 2 ∧ restrict minus 1 1 = 0 := by decide
theorem axis_collision : restrict plus 1 0 = restrict minus 1 0 := rfl
-- A quadratic leading jet may vanish along a line while a higher jet survives.
structure LineJet where
  quadratic : Int
  cubic : Int
  deriving DecidableEq
def lineOrder (j : LineJet) : Option Nat :=
  if j.quadratic != 0 then some 2 else if j.cubic != 0 then some 3 else none
theorem higher_order_survives : lineOrder ⟨0,1⟩ = some 3 := by decide
theorem vanishing_jet_not_identical : lineOrder ⟨0,1⟩ ≠ lineOrder ⟨0,0⟩ := by decide
end WSQIT.DirectionalWitness

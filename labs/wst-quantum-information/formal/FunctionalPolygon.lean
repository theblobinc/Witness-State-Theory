import Std
namespace WSQIT.FunctionalPolygon
-- Small exact fragment: polynomial coefficient records through quadratic order.
-- Decoded integers are not native witness numeral tokens.
structure Jet where
  constant : Int
  linear : Int
  quadratic : Int
  deriving DecidableEq
def evaluateAtReference (j : Jet) : Int := j.constant
def add (a b : Jet) : Jet :=
  ⟨a.constant+b.constant,a.linear+b.linear,a.quadratic+b.quadratic⟩
inductive Vanishing where
  | nonvanishing (c : Int)
  | first (c : Int)
  | second (c : Int)
  | identicallyVanishing
  deriving DecidableEq
def classify (j : Jet) : Vanishing :=
  if j.constant != 0 then .nonvanishing j.constant
  else if j.linear != 0 then .first j.linear
  else if j.quadratic != 0 then .second j.quadratic
  else .identicallyVanishing
theorem evaluation_collision :
  evaluateAtReference ⟨0,1,0⟩ = evaluateAtReference ⟨0,0,1⟩ := rfl
theorem type_distinction :
  classify ⟨0,1,0⟩ ≠ classify ⟨0,0,1⟩ := by decide
theorem sign_distinction :
  classify ⟨0,1,0⟩ ≠ classify ⟨0,-1,0⟩ := by decide
theorem cancellation_recompute :
  classify (add ⟨0,1,1⟩ ⟨0,-1,1⟩) = .second 2 := by decide
theorem identical_vanishing_distinct :
  classify ⟨0,0,0⟩ ≠ classify ⟨0,0,1⟩ := by decide
theorem same_type_distinct_function :
  classify ⟨0,1,1⟩ = classify ⟨0,1,2⟩ ∧
  (⟨0,1,1⟩ : Jet) ≠ ⟨0,1,2⟩ := by decide
end WSQIT.FunctionalPolygon

import Std
namespace WSQIT.FunctionalMeasurement
-- Abstract finite classification of a regular probability germ. Exact
-- positivity and analytic continuation are separate mathematical obligations.
inductive ProbabilityType where
  | identicallyVanishing
  | positiveAtReference
  | positiveOffReference (order : Nat)
  deriving DecidableEq
inductive ConditionalScope where
  | absent
  | regular
  | punctured
  deriving DecidableEq
def scope : ProbabilityType → ConditionalScope
  | .identicallyVanishing => .absent
  | .positiveAtReference => .regular
  | .positiveOffReference _ => .punctured
def referencePossible : ProbabilityType → Bool
  | .positiveAtReference => true
  | _ => false
theorem same_reference_different_scope (n : Nat) :
    referencePossible .identicallyVanishing = referencePossible (.positiveOffReference n) ∧
    scope .identicallyVanishing ≠ scope (.positiveOffReference n) := by
  constructor
  · rfl
  · intro h
    cases h
theorem punctured_not_reference (n : Nat) :
    referencePossible (.positiveOffReference n) = false := rfl
theorem regular_reference : referencePossible .positiveAtReference = true := rfl
end WSQIT.FunctionalMeasurement

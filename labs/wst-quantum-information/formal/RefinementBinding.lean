import Std
namespace WSQIT.RefinementBinding
-- Integer numerator identities for decoded rational affine interpolation.
-- No claim that interpolation produces a physical density coordinate.
def midpointNumerator (a b : Int) : Int := a+b
def quarterNumerator (a b : Int) : Int := 2*a + midpointNumerator a b
theorem midpoint_symmetric (a b : Int) :
    midpointNumerator a b = midpointNumerator b a := by simp [midpointNumerator, Int.add_comm]
theorem quarter_weights (a b : Int) :
    quarterNumerator a b = 3*a+b := by unfold quarterNumerator midpointNumerator; omega
theorem preserve_identical (a : Int) : midpointNumerator a a = 2*a := by unfold midpointNumerator; omega
theorem cancel_opposite (a : Int) : midpointNumerator a (-a) = 0 := by unfold midpointNumerator; omega
inductive Binding where
  | absent
  | derived (numerator : Int)
  deriving DecidableEq
theorem absent_not_derived_identity : Binding.absent ≠ Binding.derived 0 := by decide
end WSQIT.RefinementBinding

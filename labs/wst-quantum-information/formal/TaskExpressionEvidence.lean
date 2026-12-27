import Std
namespace WSQIT.TaskExpressionEvidence
-- Decoded arithmetic model; provenance is retained even when the sum vanishes.
structure Contribution where
  occurrence : Nat
  value : Int
  deriving DecidableEq
def total (a b : Contribution) : Int := a.value + b.value
theorem cancelled_distinct_ancestry :
    total (Contribution.mk 1 3) (Contribution.mk 2 (-3)) = 0 ∧
    Contribution.mk 1 3 ≠ Contribution.mk 2 (-3) := by decide
theorem repeated_occurrence_value (a b : Contribution) (h : a.value = b.value) :
    total a b = 2 * a.value := by
  unfold total
  omega
theorem cancellation_is_not_empty (a b : Contribution) :
    [a,b] ≠ [] := by simp
end WSQIT.TaskExpressionEvidence

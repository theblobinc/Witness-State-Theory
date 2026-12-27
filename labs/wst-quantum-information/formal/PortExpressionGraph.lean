import Std
namespace WSQIT.PortExpressionGraph
-- Abstract source lookup. The actual typed carrier and SHA-256 are external.
structure BoundOccurrence where
  id : Nat
  port : Nat
  value : Int
  deriving DecidableEq
def valid (source : Nat → Option Int) (a : BoundOccurrence) : Prop :=
  source a.port = some a.value
theorem same_port_unique_value (source : Nat → Option Int) (a b : BoundOccurrence)
    (ha : valid source a) (hb : valid source b) (hp : a.port = b.port) :
    a.value = b.value := by
  unfold valid at ha hb
  rw [hp, hb] at ha
  exact (Option.some.inj ha).symm
theorem absent_not_bound (source : Nat → Option Int) (a : BoundOccurrence)
    (h : source a.port = none) : ¬ valid source a := by
  intro hv
  unfold valid at hv
  rw [h] at hv
  contradiction
theorem repeated_port_distinct_occurrence :
    (BoundOccurrence.mk 1 2 3).port = (BoundOccurrence.mk 4 2 3).port ∧
    BoundOccurrence.mk 1 2 3 ≠ BoundOccurrence.mk 4 2 3 := by decide
end WSQIT.PortExpressionGraph

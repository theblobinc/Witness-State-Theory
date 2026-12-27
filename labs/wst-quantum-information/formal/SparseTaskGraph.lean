import Std
namespace WSQIT.SparseTaskGraph
-- Elementary model: occurrence identities are not inferred from value equality.
structure Occurrence where
  id : Nat
  value : Int
  deriving DecidableEq
theorem equal_values_distinct_occurrences :
    (Occurrence.mk 1 2).value = (Occurrence.mk 2 2).value ∧
    Occurrence.mk 1 2 ≠ Occurrence.mk 2 2 := by decide
theorem independent_arrival (a b : Int) : a+b=b+a := by omega
theorem repeated_factor_multiplicity : (3 : Int)*3 ≠ 3 := by decide
end WSQIT.SparseTaskGraph

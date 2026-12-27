import Std
namespace WSQIT.SparseTensorPlanner
-- A structural support candidate does not imply a nonvanishing sum.
theorem support_can_cancel (a : Int) : a + (-a) = 0 := by omega
theorem cancellation_not_absence :
    (some (0 : Int)) ≠ none := by decide
-- Concrete structural work counts for a chain with sparse first factor.
theorem sparse_order_example : (1 + 4 + 4 + 8 + 2 : Nat) < 8 + 16 + 1 + 2 + 2 := by decide
end WSQIT.SparseTensorPlanner

import Std
namespace WSQIT.TensorPlanner
-- Concrete resource-bound example, decoded natural sizes.
def leftFirst : Nat := 64 * 2 * 64
def rightFirst : Nat := 2 * 64 * 2
theorem left_exceeds_cap : 4096 < leftFirst := by decide
theorem right_fits_cap : rightFirst ≤ 4096 := by decide
theorem next_fits_cap : (64 * 2 * 2 : Nat) ≤ 4096 := by decide
theorem sum_product_reorder (a b c d : Int) : a+b+c+d = a+c+b+d := by omega
end WSQIT.TensorPlanner

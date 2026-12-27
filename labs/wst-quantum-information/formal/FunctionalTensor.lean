import Std
namespace WSQIT.FunctionalTensor
-- Decoded integer scalar algebra: distributive contraction of a two-port bond.
theorem two_term_contraction (a b c d e : Int) :
    (a*b+c*d)*e = a*b*e+c*d*e := by
  rw [Int.add_mul]
theorem contraction_order_two_by_two (a b c d : Int) :
    (a+b)+(c+d) = (a+c)+(b+d) := by omega
theorem repeated_factor_is_not_deduplication :
    (2 : Int)*2 ≠ 2 := by decide
end WSQIT.FunctionalTensor

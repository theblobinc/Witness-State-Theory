#check @add_mul
#check @mul_add
#check @left_distrib
#check @right_distrib
#check @Int.add_mul
#check @Int.mul_add
#check @sub_eq_add_neg
example (R X : Int) : (R - 2) * X = R * X - 2 * X := by exact sub_mul R 2 X

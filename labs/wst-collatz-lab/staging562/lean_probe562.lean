#check @Int.add_mul
#check @Int.mul_add
#check @left_distrib
#check @right_distrib
#check @Int.mul_nonneg
#check @add_pos_of_pos_of_nonneg
example (a b c : Int) : (a + b) * c = a * c + b * c := Int.add_mul a b c

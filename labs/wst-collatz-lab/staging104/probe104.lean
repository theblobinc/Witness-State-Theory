theorem p1 (a b c : Nat) : a * (b + c) = a * b + a * c := Nat.mul_add a b c
theorem p2 (a b c : Nat) : a * (b + c) = a * b + a * c := Nat.left_distrib a b c
theorem p3 (a b c : Nat) (h : 0 < a) (h2 : a * b = a * c) : b = c := Nat.eq_of_mul_eq_mul_left h h2
theorem p4 (a b c : Nat) (h2 : a * b = a * c) (h : 0 < a) : b = c := Nat.eq_of_mul_eq_mul_left h2 h
theorem p5 (a b c : Nat) (h : 0 < a) (h2 : a * b = a * c) : b = c := Nat.mul_left_cancel h h2
theorem p6 (a b c : Nat) (h : 0 < a) (h2 : a * b = a * c) : b = c := by exact Nat.eq_of_mul_eq_mul_left h h2
theorem p7 (D u : Nat) : D * (2 * u) = 2 * D * u := by rw [<- Nat.mul_assoc, Nat.mul_comm D 2]
theorem p8 (a b c : Nat) : (a - b) * c = a * c - b * c := Nat.sub_mul a b c

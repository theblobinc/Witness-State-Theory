
#check @Int.ediv_add_emod
#check @Int.div_add_mod
#check @Int.mul_ediv_add_emod
#check @Int.emod_nonneg
#check @Int.emod_lt_of_pos
#check @Int.emod_lt
#check @Int.neg_emod
#check @Int.emod_add_ediv
#check @Int.add_mul_ediv_right
#check @Nat.div_add_mod
#check @Nat.mod_lt
#check @Int.mul_comm
#check @Int.add_comm
theorem probe_nat_div_add_mod (a p : Nat) : a / p * p + a % p = a :=
  Nat.div_add_mod a p
theorem probe_nat_mod_lt (a p : Nat) (hp : 0 < p) : a % p < p :=
  Nat.mod_lt a hp

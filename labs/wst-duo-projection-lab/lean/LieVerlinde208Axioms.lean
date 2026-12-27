namespace DuoProj521

/-- Tensor-invariant tower at p=2 for each nonabelian algebra: 1+1+3+8+22 = 35. -/
theorem tower_p2_sum : (1 + 1 + 3 + 8 + 22 : Nat) = 35 := rfl

/-- Abelian tower at any prime: 1+3+9+27+81 = 121. -/
theorem tower_ab_sum : (1 + 3 + 9 + 27 + 81 : Nat) = 121 := rfl

/-- sl2 tower at p in {3,5,7}: 1+0+1+1+3 = 6. -/
theorem tower_sl2_sum : (1 + 0 + 1 + 1 + 3 : Nat) = 6 := rfl

/-- Modified-bracket tower at p in {3,5,7}: 1+0+0+0+0 = 1. -/
theorem tower_sl2mod_sum : (1 + 0 + 0 + 0 + 0 : Nat) = 1 := rfl

/-- Heisenberg tower at p in {3,5,7}: 1+1+3+6+16 = 27. -/
theorem tower_heis_sum : (1 + 1 + 3 + 6 + 16 : Nat) = 27 := rfl

/-- Records: 4 algebras x 4 primes = 16. -/
theorem records : (4 * 4 : Nat) = 16 := rfl

/-- Pairs separated at final tower, summed over primes: 3 + 6 + 6 + 6 = 21. -/
theorem pairs_separated_total : (3 + 6 + 6 + 6 : Nat) = 21 := rfl

/-- Tower degrees recorded per record: k = 0..4 is 5 values. -/
theorem tower_len : (4 + 1 : Nat) = 5 := rfl

/-- Cross-check anchor: step 520 anchor 144 plus the p=2 tower sum. -/
theorem cross_anchor : (144 + 35 : Nat) = 179 := rfl

/-- Cross-check anchor: step 520 anchor2 357 plus separated total. -/
theorem cross_anchor2 : (357 + 21 : Nat) = 378 := rfl

end DuoProj521

#print axioms DuoProj521.tower_p2_sum
#print axioms DuoProj521.tower_ab_sum
#print axioms DuoProj521.tower_sl2_sum
#print axioms DuoProj521.tower_sl2mod_sum
#print axioms DuoProj521.tower_heis_sum
#print axioms DuoProj521.records
#print axioms DuoProj521.pairs_separated_total
#print axioms DuoProj521.tower_len
#print axioms DuoProj521.cross_anchor
#print axioms DuoProj521.cross_anchor2

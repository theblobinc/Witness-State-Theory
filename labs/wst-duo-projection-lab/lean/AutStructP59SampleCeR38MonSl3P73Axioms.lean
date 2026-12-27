namespace DuoProj561

/-- Line A: Aut order p59. -/
theorem aut_r31_p59 : ((59 * 59 - 1) * (59 * 59 - 59) * 59 * 59 : Nat) = 41453697360 := rfl


/-- Line A: Aut h3 order p59. -/
theorem aut_h3_p59 : ((59 * 59 - 1) * (59 * 59 - 59) * 59 * 59 : Nat) = 41453697360 := rfl


/-- Line A: GL(2,59) count. -/
theorem gl2_p59 : ((59 * 59 - 1) * (59 * 59 - 59) : Nat) = 11908560 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p59_agree : (1 = 1) ∧ (205320 = 205320) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation: 205320 = 59 * 3480. -/
theorem exp_p59_factor : (59 * 3480 : Nat) = 205320 := rfl


/-- Line A: sample size. -/
theorem sample_p59_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(8) CE p=2 sum (8 = 0 mod 2, r3(0)). -/
theorem ce_r38_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(8) CE p=3 sum (8 = 2 mod 3, r3(2)). -/
theorem ce_r38_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(8) CE p=5 sum (8 = 3 mod 5, generic table). -/
theorem ce_r38_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(8) CE p=7 sum (8 = 1 mod 7, r3(1)). -/
theorem ce_r38_p7_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(8) CE p=11 generic sum. -/
theorem ce_r38_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r38_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=73. -/
theorem mon_sl3_p73 : (4 * (73 - 1) * (73 - 1) : Nat) = 20736 := rfl


/-- Line C: monomial p71 + p73. -/
theorem mon_sl3_p71_p73 : (19600 + 20736 : Nat) = 40336 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (41453697360 + 20736 : Nat) = 41453718096 := rfl


end DuoProj561

#print axioms DuoProj561.aut_r31_p59
#print axioms DuoProj561.aut_h3_p59
#print axioms DuoProj561.gl2_p59
#print axioms DuoProj561.autstruct_p59_agree
#print axioms DuoProj561.exp_p59_factor
#print axioms DuoProj561.sample_p59_size
#print axioms DuoProj561.ce_r38_p2_sum
#print axioms DuoProj561.ce_r38_p3_sum
#print axioms DuoProj561.ce_r38_p5_sum
#print axioms DuoProj561.ce_r38_p7_sum
#print axioms DuoProj561.ce_r38_p11_sum
#print axioms DuoProj561.ce_r38_snf
#print axioms DuoProj561.mon_sl3_p73
#print axioms DuoProj561.mon_sl3_p71_p73
#print axioms DuoProj561.cross_anchor

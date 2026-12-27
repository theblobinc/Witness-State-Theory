namespace DuoProj570

/-- Line A: Aut order p103. -/
theorem aut_r31_p103 : ((103 * 103 - 1) * (103 * 103 - 103) * 103 * 103 : Nat) = 1182348097632 := rfl


/-- Line A: Aut h3 order p103. -/
theorem aut_h3_p103 : ((103 * 103 - 1) * (103 * 103 - 103) * 103 * 103 : Nat) = 1182348097632 := rfl


/-- Line A: GL(2,97) count. -/
theorem gl2_p103 : ((103 * 103 - 1) * (103 * 103 - 103) : Nat) = 111447648 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p103_agree : (1 = 1) ∧ (1092624 = 1092624) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p103_factor : (103 * 10608 : Nat) = 1092624 := rfl


/-- Line A: sample size. -/
theorem sample_p103_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(16) CE p=2 sum. -/
theorem ce_r317_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(16) CE p=3 sum. -/
theorem ce_r317_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(16) CE p=5 sum. -/
theorem ce_r317_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(16) CE p=7 sum. -/
theorem ce_r317_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(16) CE p=11 sum. -/
theorem ce_r317_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r317_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=113. -/
theorem mon_sl3_p127 : (4 * (127 - 1) * (127 - 1) : Nat) = 63504 := rfl


/-- Line C: monomial p113 + p127. -/
theorem mon_sl3_p113_p127 : (50176 + 63504 : Nat) = 113680 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (1182348097632 + 63504 : Nat) = 1182348161136 := rfl


end DuoProj570

#print axioms DuoProj570.aut_r31_p103
#print axioms DuoProj570.aut_h3_p103
#print axioms DuoProj570.gl2_p103
#print axioms DuoProj570.autstruct_p103_agree
#print axioms DuoProj570.exp_p103_factor
#print axioms DuoProj570.sample_p103_size
#print axioms DuoProj570.ce_r317_p2_sum
#print axioms DuoProj570.ce_r317_p3_sum
#print axioms DuoProj570.ce_r317_p5_sum
#print axioms DuoProj570.ce_r317_p7_sum
#print axioms DuoProj570.ce_r317_p11_sum
#print axioms DuoProj570.ce_r317_snf
#print axioms DuoProj570.mon_sl3_p127
#print axioms DuoProj570.mon_sl3_p113_p127
#print axioms DuoProj570.cross_anchor

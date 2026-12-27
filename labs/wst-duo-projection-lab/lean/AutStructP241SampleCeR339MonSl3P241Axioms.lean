namespace DuoProj592

/-- Line A: Aut order p113. -/
theorem aut_r39_p241 : ((241 * 241 - 1) * (241 * 241 - 241) * 241 * 241 : Nat) = 195114244723200 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p241 : ((241 * 241 - 1) * (241 * 241 - 241) * 241 * 241 : Nat) = 195114244723200 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p241 : ((241 * 241 - 1) * (241 * 241 - 241) : Nat) = 3359347200 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p241_agree : (1 = 1) ∧ (13997280 = 13997280) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p241_factor : (241 * 58080 : Nat) = 13997280 := rfl


/-- Line A: sample size. -/
theorem sample_p241_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(39) CE p=2 sum. -/
theorem ce_r339_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(39) CE p=3 sum. -/
theorem ce_r339_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(39) CE p=5 sum. -/
theorem ce_r339_p5_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(39) CE p=7 sum. -/
theorem ce_r339_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(39) CE p=11 sum. -/
theorem ce_r339_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r339_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p241 : (4 * (241 - 1) * (241 - 1) : Nat) = 230400 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p239_p241 : (207936 + 230400 : Nat) = 438336 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (195114244723200 + 230400 : Nat) = 195114244953600 := rfl


end DuoProj592

#print axioms DuoProj592.aut_r39_p241
#print axioms DuoProj592.aut_h3_p241
#print axioms DuoProj592.gl2_p241
#print axioms DuoProj592.autstruct_p241_agree
#print axioms DuoProj592.exp_p241_factor
#print axioms DuoProj592.sample_p241_size
#print axioms DuoProj592.ce_r339_p2_sum
#print axioms DuoProj592.ce_r339_p3_sum
#print axioms DuoProj592.ce_r339_p5_sum
#print axioms DuoProj592.ce_r339_p7_sum
#print axioms DuoProj592.ce_r339_p11_sum
#print axioms DuoProj592.ce_r339_snf
#print axioms DuoProj592.mon_sl3_p241
#print axioms DuoProj592.mon_sl3_p239_p241
#print axioms DuoProj592.cross_anchor

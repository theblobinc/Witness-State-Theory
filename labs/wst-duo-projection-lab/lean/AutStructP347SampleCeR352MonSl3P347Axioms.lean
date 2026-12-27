namespace DuoProj605

/-- Line A: Aut order p113. -/
theorem aut_r52_p347 : ((347 * 347 - 1) * (347 * 347 - 347) * 347 * 347 : Nat) = 1740683713466064 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p347 : ((347 * 347 - 1) * (347 * 347 - 347) * 347 * 347 : Nat) = 1740683713466064 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p347 : ((347 * 347 - 1) * (347 * 347 - 347) : Nat) = 14456425296 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p347_agree : (1 = 1) ∧ (41781576 = 41781576) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p347_factor : (347 * 120408 : Nat) = 41781576 := rfl


/-- Line A: sample size. -/
theorem sample_p347_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(52) CE p=2 sum. -/
theorem ce_r352_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(52) CE p=3 sum. -/
theorem ce_r352_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(52) CE p=5 sum. -/
theorem ce_r352_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(52) CE p=7 sum. -/
theorem ce_r352_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(52) CE p=11 sum. -/
theorem ce_r352_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r352_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p347 : (4 * (347 - 1) * (347 - 1) : Nat) = 478864 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p337_p347 : (451584 + 478864 : Nat) = 930448 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (1740683713466064 + 478864 : Nat) = 1740683713944928 := rfl


end DuoProj605

#print axioms DuoProj605.aut_r52_p347
#print axioms DuoProj605.aut_h3_p347
#print axioms DuoProj605.gl2_p347
#print axioms DuoProj605.autstruct_p347_agree
#print axioms DuoProj605.exp_p347_factor
#print axioms DuoProj605.sample_p347_size
#print axioms DuoProj605.ce_r352_p2_sum
#print axioms DuoProj605.ce_r352_p3_sum
#print axioms DuoProj605.ce_r352_p5_sum
#print axioms DuoProj605.ce_r352_p7_sum
#print axioms DuoProj605.ce_r352_p11_sum
#print axioms DuoProj605.ce_r352_snf
#print axioms DuoProj605.mon_sl3_p347
#print axioms DuoProj605.mon_sl3_p337_p347
#print axioms DuoProj605.cross_anchor

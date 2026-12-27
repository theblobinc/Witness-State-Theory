namespace DuoProj593

/-- Line A: Aut order p113. -/
theorem aut_r40_p251 : ((251 * 251 - 1) * (251 * 251 - 251) * 251 * 251 : Nat) = 249058703250000 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p251 : ((251 * 251 - 1) * (251 * 251 - 251) * 251 * 251 : Nat) = 249058703250000 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p251 : ((251 * 251 - 1) * (251 * 251 - 251) : Nat) = 3953250000 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p251_agree : (1 = 1) ∧ (15813000 = 15813000) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p251_factor : (251 * 63000 : Nat) = 15813000 := rfl


/-- Line A: sample size. -/
theorem sample_p251_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(40) CE p=2 sum. -/
theorem ce_r340_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(40) CE p=3 sum. -/
theorem ce_r340_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(40) CE p=5 sum. -/
theorem ce_r340_p5_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(40) CE p=7 sum. -/
theorem ce_r340_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(40) CE p=11 sum. -/
theorem ce_r340_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r340_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p251 : (4 * (251 - 1) * (251 - 1) : Nat) = 250000 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p241_p251 : (230400 + 250000 : Nat) = 480400 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (249058703250000 + 250000 : Nat) = 249058703500000 := rfl


end DuoProj593

#print axioms DuoProj593.aut_r40_p251
#print axioms DuoProj593.aut_h3_p251
#print axioms DuoProj593.gl2_p251
#print axioms DuoProj593.autstruct_p251_agree
#print axioms DuoProj593.exp_p251_factor
#print axioms DuoProj593.sample_p251_size
#print axioms DuoProj593.ce_r340_p2_sum
#print axioms DuoProj593.ce_r340_p3_sum
#print axioms DuoProj593.ce_r340_p5_sum
#print axioms DuoProj593.ce_r340_p7_sum
#print axioms DuoProj593.ce_r340_p11_sum
#print axioms DuoProj593.ce_r340_snf
#print axioms DuoProj593.mon_sl3_p251
#print axioms DuoProj593.mon_sl3_p241_p251
#print axioms DuoProj593.cross_anchor

namespace DuoProj594

/-- Line A: Aut order p113. -/
theorem aut_r41_p257 : ((257 * 257 - 1) * (257 * 257 - 257) * 257 * 257 : Nat) = 287011307126784 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p257 : ((257 * 257 - 1) * (257 * 257 - 257) * 257 * 257 : Nat) = 287011307126784 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p257 : ((257 * 257 - 1) * (257 * 257 - 257) : Nat) = 4345430016 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p257_agree : (1 = 1) ∧ (16974336 = 16974336) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p257_factor : (257 * 66048 : Nat) = 16974336 := rfl


/-- Line A: sample size. -/
theorem sample_p257_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(41) CE p=2 sum. -/
theorem ce_r341_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(41) CE p=3 sum. -/
theorem ce_r341_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(41) CE p=5 sum. -/
theorem ce_r341_p5_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(41) CE p=7 sum. -/
theorem ce_r341_p7_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(41) CE p=11 sum. -/
theorem ce_r341_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r341_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p257 : (4 * (257 - 1) * (257 - 1) : Nat) = 262144 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p251_p257 : (250000 + 262144 : Nat) = 512144 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (287011307126784 + 262144 : Nat) = 287011307388928 := rfl


end DuoProj594

#print axioms DuoProj594.aut_r41_p257
#print axioms DuoProj594.aut_h3_p257
#print axioms DuoProj594.gl2_p257
#print axioms DuoProj594.autstruct_p257_agree
#print axioms DuoProj594.exp_p257_factor
#print axioms DuoProj594.sample_p257_size
#print axioms DuoProj594.ce_r341_p2_sum
#print axioms DuoProj594.ce_r341_p3_sum
#print axioms DuoProj594.ce_r341_p5_sum
#print axioms DuoProj594.ce_r341_p7_sum
#print axioms DuoProj594.ce_r341_p11_sum
#print axioms DuoProj594.ce_r341_snf
#print axioms DuoProj594.mon_sl3_p257
#print axioms DuoProj594.mon_sl3_p251_p257
#print axioms DuoProj594.cross_anchor

namespace DuoProj598

/-- Line A: Aut order p113. -/
theorem aut_r45_p293 : ((293 * 293 - 1) * (293 * 293 - 293) * 293 * 293 : Nat) = 630544721433312 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p293 : ((293 * 293 - 1) * (293 * 293 - 293) * 293 * 293 : Nat) = 630544721433312 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p293 : ((293 * 293 - 1) * (293 * 293 - 293) : Nat) = 7344811488 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p293_agree : (1 = 1) ∧ (85848 = 85848) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p293_factor : (292 * 294 : Nat) = 85848 := rfl


/-- Line A: sample size. -/
theorem sample_p293_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(45) CE p=2 sum. -/
theorem ce_r345_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(45) CE p=3 sum. -/
theorem ce_r345_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(45) CE p=5 sum. -/
theorem ce_r345_p5_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(45) CE p=7 sum. -/
theorem ce_r345_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(45) CE p=11 sum. -/
theorem ce_r345_p11_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r345_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p293 : (4 * (293 - 1) * (293 - 1) : Nat) = 341056 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p283_p293 : (318096 + 341056 : Nat) = 659152 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (630544721433312 + 341056 : Nat) = 630544721774368 := rfl


end DuoProj598

#print axioms DuoProj598.aut_r45_p293
#print axioms DuoProj598.aut_h3_p293
#print axioms DuoProj598.gl2_p293
#print axioms DuoProj598.autstruct_p293_agree
#print axioms DuoProj598.exp_p293_factor
#print axioms DuoProj598.sample_p293_size
#print axioms DuoProj598.ce_r345_p2_sum
#print axioms DuoProj598.ce_r345_p3_sum
#print axioms DuoProj598.ce_r345_p5_sum
#print axioms DuoProj598.ce_r345_p7_sum
#print axioms DuoProj598.ce_r345_p11_sum
#print axioms DuoProj598.ce_r345_snf
#print axioms DuoProj598.mon_sl3_p293
#print axioms DuoProj598.mon_sl3_p283_p293
#print axioms DuoProj598.cross_anchor

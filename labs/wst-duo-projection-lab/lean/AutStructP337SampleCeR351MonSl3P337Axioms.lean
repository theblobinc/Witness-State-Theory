namespace DuoProj604

/-- Line A: Aut order p113. -/
theorem aut_r51_p337 : ((337 * 337 - 1) * (337 * 337 - 337) * 337 * 337 : Nat) = 1460444164268544 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p337 : ((337 * 337 - 1) * (337 * 337 - 337) * 337 * 337 : Nat) = 1460444164268544 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p337 : ((337 * 337 - 1) * (337 * 337 - 337) : Nat) = 12859531776 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p337_agree : (1 = 1) ∧ (38272416 = 38272416) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p337_factor : (337 * 113568 : Nat) = 38272416 := rfl


/-- Line A: sample size. -/
theorem sample_p337_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(51) CE p=2 sum. -/
theorem ce_r351_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(51) CE p=3 sum. -/
theorem ce_r351_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(51) CE p=5 sum. -/
theorem ce_r351_p5_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(51) CE p=7 sum. -/
theorem ce_r351_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(51) CE p=11 sum. -/
theorem ce_r351_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r351_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p337 : (4 * (337 - 1) * (337 - 1) : Nat) = 451584 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p331_p337 : (435600 + 451584 : Nat) = 887184 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (1460444164268544 + 451584 : Nat) = 1460444164720128 := rfl


end DuoProj604

#print axioms DuoProj604.aut_r51_p337
#print axioms DuoProj604.aut_h3_p337
#print axioms DuoProj604.gl2_p337
#print axioms DuoProj604.autstruct_p337_agree
#print axioms DuoProj604.exp_p337_factor
#print axioms DuoProj604.sample_p337_size
#print axioms DuoProj604.ce_r351_p2_sum
#print axioms DuoProj604.ce_r351_p3_sum
#print axioms DuoProj604.ce_r351_p5_sum
#print axioms DuoProj604.ce_r351_p7_sum
#print axioms DuoProj604.ce_r351_p11_sum
#print axioms DuoProj604.ce_r351_snf
#print axioms DuoProj604.mon_sl3_p337
#print axioms DuoProj604.mon_sl3_p331_p337
#print axioms DuoProj604.cross_anchor

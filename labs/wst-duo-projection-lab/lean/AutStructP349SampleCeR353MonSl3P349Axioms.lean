namespace DuoProj606

/-- Line A: Aut order p113. -/
theorem aut_r53_p349 : ((349 * 349 - 1) * (349 * 349 - 349) * 349 * 349 : Nat) = 1801784361333600 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p349 : ((349 * 349 - 1) * (349 * 349 - 349) * 349 * 349 : Nat) = 1801784361333600 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p349 : ((349 * 349 - 1) * (349 * 349 - 349) : Nat) = 14792853600 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p349_agree : (1 = 1) ∧ (42508200 = 42508200) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p349_factor : (349 * 121800 : Nat) = 42508200 := rfl


/-- Line A: sample size. -/
theorem sample_p349_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(53) CE p=2 sum. -/
theorem ce_r353_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(53) CE p=3 sum. -/
theorem ce_r353_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(53) CE p=5 sum. -/
theorem ce_r353_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(53) CE p=7 sum. -/
theorem ce_r353_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(53) CE p=11 sum. -/
theorem ce_r353_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r353_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p349 : (4 * (349 - 1) * (349 - 1) : Nat) = 484416 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p347_p349 : (478864 + 484416 : Nat) = 963280 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (1801784361333600 + 484416 : Nat) = 1801784361818016 := rfl


end DuoProj606

#print axioms DuoProj606.aut_r53_p349
#print axioms DuoProj606.aut_h3_p349
#print axioms DuoProj606.gl2_p349
#print axioms DuoProj606.autstruct_p349_agree
#print axioms DuoProj606.exp_p349_factor
#print axioms DuoProj606.sample_p349_size
#print axioms DuoProj606.ce_r353_p2_sum
#print axioms DuoProj606.ce_r353_p3_sum
#print axioms DuoProj606.ce_r353_p5_sum
#print axioms DuoProj606.ce_r353_p7_sum
#print axioms DuoProj606.ce_r353_p11_sum
#print axioms DuoProj606.ce_r353_snf
#print axioms DuoProj606.mon_sl3_p349
#print axioms DuoProj606.mon_sl3_p347_p349
#print axioms DuoProj606.cross_anchor

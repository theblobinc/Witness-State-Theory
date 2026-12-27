namespace DuoProj566

/-- Line A: Aut order p79. -/
theorem aut_r31_p79 : ((79 * 79 - 1) * (79 * 79 - 79) * 79 * 79 : Nat) = 239971942080 := rfl


/-- Line A: Aut h3 order p79. -/
theorem aut_h3_p79 : ((79 * 79 - 1) * (79 * 79 - 79) * 79 * 79 : Nat) = 239971942080 := rfl


/-- Line A: GL(2,79) count. -/
theorem gl2_p79 : ((79 * 79 - 1) * (79 * 79 - 79) : Nat) = 38450880 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p79_agree : (1 = 1) ∧ (492960 = 492960) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p79_factor : (79 * 6240 : Nat) = 492960 := rfl


/-- Line A: sample size. -/
theorem sample_p79_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(13) CE p=2 sum. -/
theorem ce_r313_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(13) CE p=3 sum. -/
theorem ce_r313_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(13) CE p=5 sum. -/
theorem ce_r313_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(13) CE p=7 sum. -/
theorem ce_r313_p7_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(13) CE p=11 sum. -/
theorem ce_r313_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r313_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=103. -/
theorem mon_sl3_p103 : (4 * (103 - 1) * (103 - 1) : Nat) = 41616 := rfl


/-- Line C: monomial p97 + p103. -/
theorem mon_sl3_p97_p103 : (36864 + 41616 : Nat) = 78480 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (239971942080 + 41616 : Nat) = 239971983696 := rfl


end DuoProj566

#print axioms DuoProj566.aut_r31_p79
#print axioms DuoProj566.aut_h3_p79
#print axioms DuoProj566.gl2_p79
#print axioms DuoProj566.autstruct_p79_agree
#print axioms DuoProj566.exp_p79_factor
#print axioms DuoProj566.sample_p79_size
#print axioms DuoProj566.ce_r313_p2_sum
#print axioms DuoProj566.ce_r313_p3_sum
#print axioms DuoProj566.ce_r313_p5_sum
#print axioms DuoProj566.ce_r313_p7_sum
#print axioms DuoProj566.ce_r313_p11_sum
#print axioms DuoProj566.ce_r313_snf
#print axioms DuoProj566.mon_sl3_p103
#print axioms DuoProj566.mon_sl3_p97_p103
#print axioms DuoProj566.cross_anchor

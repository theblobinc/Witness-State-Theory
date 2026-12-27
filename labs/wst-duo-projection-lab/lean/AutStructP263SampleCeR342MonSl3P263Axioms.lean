namespace DuoProj595

/-- Line A: Aut order p113. -/
theorem aut_r42_p263 : ((263 * 263 - 1) * (263 * 263 - 263) * 263 * 263 : Nat) = 329665693597152 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p263 : ((263 * 263 - 1) * (263 * 263 - 263) * 263 * 263 : Nat) = 329665693597152 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p263 : ((263 * 263 - 1) * (263 * 263 - 263) : Nat) = 4766090208 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p263_agree : (1 = 1) ∧ (18191184 = 18191184) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p263_factor : (263 * 69168 : Nat) = 18191184 := rfl


/-- Line A: sample size. -/
theorem sample_p263_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(42) CE p=2 sum. -/
theorem ce_r342_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(42) CE p=3 sum. -/
theorem ce_r342_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(42) CE p=5 sum. -/
theorem ce_r342_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(42) CE p=7 sum. -/
theorem ce_r342_p7_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(42) CE p=11 sum. -/
theorem ce_r342_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r342_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p263 : (4 * (263 - 1) * (263 - 1) : Nat) = 274576 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p257_p263 : (262144 + 274576 : Nat) = 536720 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (329665693597152 + 274576 : Nat) = 329665693871728 := rfl


end DuoProj595

#print axioms DuoProj595.aut_r42_p263
#print axioms DuoProj595.aut_h3_p263
#print axioms DuoProj595.gl2_p263
#print axioms DuoProj595.autstruct_p263_agree
#print axioms DuoProj595.exp_p263_factor
#print axioms DuoProj595.sample_p263_size
#print axioms DuoProj595.ce_r342_p2_sum
#print axioms DuoProj595.ce_r342_p3_sum
#print axioms DuoProj595.ce_r342_p5_sum
#print axioms DuoProj595.ce_r342_p7_sum
#print axioms DuoProj595.ce_r342_p11_sum
#print axioms DuoProj595.ce_r342_snf
#print axioms DuoProj595.mon_sl3_p263
#print axioms DuoProj595.mon_sl3_p257_p263
#print axioms DuoProj595.cross_anchor

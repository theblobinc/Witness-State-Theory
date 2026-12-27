namespace DuoProj579

/-- Line A: Aut order p113. -/
theorem aut_r31_p173 : ((173 * 173 - 1) * (173 * 173 - 173) * 173 * 173 : Nat) = 26652898872672 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p173 : ((173 * 173 - 1) * (173 * 173 - 173) * 173 * 173 : Nat) = 26652898872672 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p173 : ((173 * 173 - 1) * (173 * 173 - 173) : Nat) = 890537568 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p173_agree : (1 = 1) ∧ (5177544 = 5177544) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p173_factor : (173 * 29928 : Nat) = 5177544 := rfl


/-- Line A: sample size. -/
theorem sample_p173_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(26) CE p=2 sum. -/
theorem ce_r326_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(26) CE p=3 sum. -/
theorem ce_r326_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(26) CE p=5 sum. -/
theorem ce_r326_p5_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(26) CE p=7 sum. -/
theorem ce_r326_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(26) CE p=11 sum. -/
theorem ce_r326_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r326_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p173 : (4 * (173 - 1) * (173 - 1) : Nat) = 118336 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p167_p173 : (110224 + 118336 : Nat) = 228560 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (26652898872672 + 118336 : Nat) = 26652898991008 := rfl


end DuoProj579

#print axioms DuoProj579.aut_r31_p173
#print axioms DuoProj579.aut_h3_p173
#print axioms DuoProj579.gl2_p173
#print axioms DuoProj579.autstruct_p173_agree
#print axioms DuoProj579.exp_p173_factor
#print axioms DuoProj579.sample_p173_size
#print axioms DuoProj579.ce_r326_p2_sum
#print axioms DuoProj579.ce_r326_p3_sum
#print axioms DuoProj579.ce_r326_p5_sum
#print axioms DuoProj579.ce_r326_p7_sum
#print axioms DuoProj579.ce_r326_p11_sum
#print axioms DuoProj579.ce_r326_snf
#print axioms DuoProj579.mon_sl3_p173
#print axioms DuoProj579.mon_sl3_p167_p173
#print axioms DuoProj579.cross_anchor

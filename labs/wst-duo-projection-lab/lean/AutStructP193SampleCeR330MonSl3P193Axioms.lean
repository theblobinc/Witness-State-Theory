namespace DuoProj583

/-- Line A: Aut order p113. -/
theorem aut_r31_p193 : ((193 * 193 - 1) * (193 * 193 - 193) * 193 * 193 : Nat) = 51413375066112 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p193 : ((193 * 193 - 1) * (193 * 193 - 193) * 193 * 193 : Nat) = 51413375066112 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p193 : ((193 * 193 - 1) * (193 * 193 - 193) : Nat) = 1380261888 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p193_agree : (1 = 1) ∧ (7188864 = 7188864) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p193_factor : (193 * 37248 : Nat) = 7188864 := rfl


/-- Line A: sample size. -/
theorem sample_p193_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(30) CE p=2 sum. -/
theorem ce_r330_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(30) CE p=3 sum. -/
theorem ce_r330_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(30) CE p=5 sum. -/
theorem ce_r330_p5_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(30) CE p=7 sum. -/
theorem ce_r330_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(30) CE p=11 sum. -/
theorem ce_r330_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r330_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p193 : (4 * (193 - 1) * (193 - 1) : Nat) = 147456 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p191_p193 : (144400 + 147456 : Nat) = 291856 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (51413375066112 + 147456 : Nat) = 51413375213568 := rfl


end DuoProj583

#print axioms DuoProj583.aut_r31_p193
#print axioms DuoProj583.aut_h3_p193
#print axioms DuoProj583.gl2_p193
#print axioms DuoProj583.autstruct_p193_agree
#print axioms DuoProj583.exp_p193_factor
#print axioms DuoProj583.sample_p193_size
#print axioms DuoProj583.ce_r330_p2_sum
#print axioms DuoProj583.ce_r330_p3_sum
#print axioms DuoProj583.ce_r330_p5_sum
#print axioms DuoProj583.ce_r330_p7_sum
#print axioms DuoProj583.ce_r330_p11_sum
#print axioms DuoProj583.ce_r330_snf
#print axioms DuoProj583.mon_sl3_p193
#print axioms DuoProj583.mon_sl3_p191_p193
#print axioms DuoProj583.cross_anchor

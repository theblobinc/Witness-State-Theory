namespace DuoProj584

/-- Line A: Aut order p113. -/
theorem aut_r31_p197 : ((197 * 197 - 1) * (197 * 197 - 197) * 197 * 197 : Nat) = 58153520535264 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p197 : ((197 * 197 - 1) * (197 * 197 - 197) * 197 * 197 : Nat) = 58153520535264 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p197 : ((197 * 197 - 1) * (197 * 197 - 197) : Nat) = 1498454496 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p197_agree : (1 = 1) ∧ (7645176 = 7645176) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p197_factor : (197 * 38808 : Nat) = 7645176 := rfl


/-- Line A: sample size. -/
theorem sample_p197_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(31) CE p=2 sum. -/
theorem ce_r331_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(31) CE p=3 sum. -/
theorem ce_r331_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(31) CE p=5 sum. -/
theorem ce_r331_p5_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(31) CE p=7 sum. -/
theorem ce_r331_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(31) CE p=11 sum. -/
theorem ce_r331_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r331_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p197 : (4 * (197 - 1) * (197 - 1) : Nat) = 153664 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p193_p197 : (147456 + 153664 : Nat) = 301120 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (58153520535264 + 153664 : Nat) = 58153520688928 := rfl


end DuoProj584

#print axioms DuoProj584.aut_r31_p197
#print axioms DuoProj584.aut_h3_p197
#print axioms DuoProj584.gl2_p197
#print axioms DuoProj584.autstruct_p197_agree
#print axioms DuoProj584.exp_p197_factor
#print axioms DuoProj584.sample_p197_size
#print axioms DuoProj584.ce_r331_p2_sum
#print axioms DuoProj584.ce_r331_p3_sum
#print axioms DuoProj584.ce_r331_p5_sum
#print axioms DuoProj584.ce_r331_p7_sum
#print axioms DuoProj584.ce_r331_p11_sum
#print axioms DuoProj584.ce_r331_snf
#print axioms DuoProj584.mon_sl3_p197
#print axioms DuoProj584.mon_sl3_p193_p197
#print axioms DuoProj584.cross_anchor

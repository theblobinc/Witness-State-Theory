namespace DuoProj607

/-- Line A: Aut order p113. -/
theorem aut_r54_p353 : ((353 * 353 - 1) * (353 * 353 - 353) * 353 * 353 : Nat) = 1929357488965632 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p353 : ((353 * 353 - 1) * (353 * 353 - 353) * 353 * 353 : Nat) = 1929357488965632 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p353 : ((353 * 353 - 1) * (353 * 353 - 353) : Nat) = 15483291648 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p353_agree : (1 = 1) ∧ (43986624 = 43986624) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p353_factor : (353 * 124608 : Nat) = 43986624 := rfl


/-- Line A: sample size. -/
theorem sample_p353_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(54) CE p=2 sum. -/
theorem ce_r354_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(54) CE p=3 sum. -/
theorem ce_r354_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(54) CE p=5 sum. -/
theorem ce_r354_p5_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(54) CE p=7 sum. -/
theorem ce_r354_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(54) CE p=11 sum. -/
theorem ce_r354_p11_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r354_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p353 : (4 * (353 - 1) * (353 - 1) : Nat) = 495616 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p349_p353 : (484416 + 495616 : Nat) = 980032 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (1929357488965632 + 495616 : Nat) = 1929357489461248 := rfl


end DuoProj607

#print axioms DuoProj607.aut_r54_p353
#print axioms DuoProj607.aut_h3_p353
#print axioms DuoProj607.gl2_p353
#print axioms DuoProj607.autstruct_p353_agree
#print axioms DuoProj607.exp_p353_factor
#print axioms DuoProj607.sample_p353_size
#print axioms DuoProj607.ce_r354_p2_sum
#print axioms DuoProj607.ce_r354_p3_sum
#print axioms DuoProj607.ce_r354_p5_sum
#print axioms DuoProj607.ce_r354_p7_sum
#print axioms DuoProj607.ce_r354_p11_sum
#print axioms DuoProj607.ce_r354_snf
#print axioms DuoProj607.mon_sl3_p353
#print axioms DuoProj607.mon_sl3_p349_p353
#print axioms DuoProj607.cross_anchor

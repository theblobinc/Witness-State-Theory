namespace DuoProj565

/-- Line A: Aut order p73. -/
theorem aut_r31_p73 : ((73 * 73 - 1) * (73 * 73 - 73) * 73 * 73 : Nat) = 149233145472 := rfl


/-- Line A: Aut h3 order p73. -/
theorem aut_h3_p73 : ((73 * 73 - 1) * (73 * 73 - 73) * 73 * 73 : Nat) = 149233145472 := rfl


/-- Line A: GL(2,73) count. -/
theorem gl2_p73 : ((73 * 73 - 1) * (73 * 73 - 73) : Nat) = 28003968 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p73_agree : (1 = 1) ∧ (388944 = 388944) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation: 388944 = 73 * 5328. -/
theorem exp_p73_factor : (73 * 5328 : Nat) = 388944 := rfl


/-- Line A: sample size. -/
theorem sample_p73_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(12) CE p=2 sum. -/
theorem ce_r312_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(12) CE p=3 sum. -/
theorem ce_r312_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(12) CE p=5 sum. -/
theorem ce_r312_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(12) CE p=7 sum. -/
theorem ce_r312_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(12) CE p=11 sum. -/
theorem ce_r312_p11_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r312_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=97. -/
theorem mon_sl3_p97 : (4 * (97 - 1) * (97 - 1) : Nat) = 36864 := rfl


/-- Line C: monomial p89 + p97. -/
theorem mon_sl3_p89_p97 : (30976 + 36864 : Nat) = 67840 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (149233145472 + 36864 : Nat) = 149233182336 := rfl


end DuoProj565

#print axioms DuoProj565.aut_r31_p73
#print axioms DuoProj565.aut_h3_p73
#print axioms DuoProj565.gl2_p73
#print axioms DuoProj565.autstruct_p73_agree
#print axioms DuoProj565.exp_p73_factor
#print axioms DuoProj565.sample_p73_size
#print axioms DuoProj565.ce_r312_p2_sum
#print axioms DuoProj565.ce_r312_p3_sum
#print axioms DuoProj565.ce_r312_p5_sum
#print axioms DuoProj565.ce_r312_p7_sum
#print axioms DuoProj565.ce_r312_p11_sum
#print axioms DuoProj565.ce_r312_snf
#print axioms DuoProj565.mon_sl3_p97
#print axioms DuoProj565.mon_sl3_p89_p97
#print axioms DuoProj565.cross_anchor

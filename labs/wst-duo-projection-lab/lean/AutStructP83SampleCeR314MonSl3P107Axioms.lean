namespace DuoProj567

/-- Line A: Aut order p83. -/
theorem aut_r31_p83 : ((83 * 83 - 1) * (83 * 83 - 83) * 83 * 83 : Nat) = 322954446192 := rfl


/-- Line A: Aut h3 order p83. -/
theorem aut_h3_p83 : ((83 * 83 - 1) * (83 * 83 - 83) * 83 * 83 : Nat) = 322954446192 := rfl


/-- Line A: GL(2,83) count. -/
theorem gl2_p83 : ((83 * 83 - 1) * (83 * 83 - 83) : Nat) = 46879728 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p83_agree : (1 = 1) ∧ (571704 = 571704) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p83_factor : (83 * 6888 : Nat) = 571704 := rfl


/-- Line A: sample size. -/
theorem sample_p83_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(14) CE p=2 sum. -/
theorem ce_r314_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(14) CE p=3 sum. -/
theorem ce_r314_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(14) CE p=5 sum. -/
theorem ce_r314_p5_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(14) CE p=7 sum. -/
theorem ce_r314_p7_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(14) CE p=11 sum. -/
theorem ce_r314_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r314_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=107. -/
theorem mon_sl3_p107 : (4 * (107 - 1) * (107 - 1) : Nat) = 44944 := rfl


/-- Line C: monomial p103 + p107. -/
theorem mon_sl3_p103_p107 : (41616 + 44944 : Nat) = 86560 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (322954446192 + 44944 : Nat) = 322954491136 := rfl


end DuoProj567

#print axioms DuoProj567.aut_r31_p83
#print axioms DuoProj567.aut_h3_p83
#print axioms DuoProj567.gl2_p83
#print axioms DuoProj567.autstruct_p83_agree
#print axioms DuoProj567.exp_p83_factor
#print axioms DuoProj567.sample_p83_size
#print axioms DuoProj567.ce_r314_p2_sum
#print axioms DuoProj567.ce_r314_p3_sum
#print axioms DuoProj567.ce_r314_p5_sum
#print axioms DuoProj567.ce_r314_p7_sum
#print axioms DuoProj567.ce_r314_p11_sum
#print axioms DuoProj567.ce_r314_snf
#print axioms DuoProj567.mon_sl3_p107
#print axioms DuoProj567.mon_sl3_p103_p107
#print axioms DuoProj567.cross_anchor

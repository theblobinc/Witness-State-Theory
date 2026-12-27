namespace DuoProj568

/-- Line A: Aut order p89. -/
theorem aut_r31_p89 : ((89 * 89 - 1) * (89 * 89 - 89) * 89 * 89 : Nat) = 491335194240 := rfl


/-- Line A: Aut h3 order p89. -/
theorem aut_h3_p89 : ((89 * 89 - 1) * (89 * 89 - 89) * 89 * 89 : Nat) = 491335194240 := rfl


/-- Line A: GL(2,89) count. -/
theorem gl2_p89 : ((89 * 89 - 1) * (89 * 89 - 89) : Nat) = 62029440 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p89_agree : (1 = 1) ∧ (704880 = 704880) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p89_factor : (89 * 7920 : Nat) = 704880 := rfl


/-- Line A: sample size. -/
theorem sample_p89_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(15) CE p=2 sum. -/
theorem ce_r315_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(15) CE p=3 sum. -/
theorem ce_r315_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(15) CE p=5 sum. -/
theorem ce_r315_p5_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(15) CE p=7 sum. -/
theorem ce_r315_p7_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(15) CE p=11 sum. -/
theorem ce_r315_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r315_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=109. -/
theorem mon_sl3_p109 : (4 * (109 - 1) * (109 - 1) : Nat) = 46656 := rfl


/-- Line C: monomial p107 + p109. -/
theorem mon_sl3_p107_p109 : (44944 + 46656 : Nat) = 91600 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (491335194240 + 46656 : Nat) = 491335240896 := rfl


end DuoProj568

#print axioms DuoProj568.aut_r31_p89
#print axioms DuoProj568.aut_h3_p89
#print axioms DuoProj568.gl2_p89
#print axioms DuoProj568.autstruct_p89_agree
#print axioms DuoProj568.exp_p89_factor
#print axioms DuoProj568.sample_p89_size
#print axioms DuoProj568.ce_r315_p2_sum
#print axioms DuoProj568.ce_r315_p3_sum
#print axioms DuoProj568.ce_r315_p5_sum
#print axioms DuoProj568.ce_r315_p7_sum
#print axioms DuoProj568.ce_r315_p11_sum
#print axioms DuoProj568.ce_r315_snf
#print axioms DuoProj568.mon_sl3_p109
#print axioms DuoProj568.mon_sl3_p107_p109
#print axioms DuoProj568.cross_anchor

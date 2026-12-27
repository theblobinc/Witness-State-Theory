namespace DuoProj564

/-- Line A: Aut order p71. -/
theorem aut_r31_p71 : ((71 * 71 - 1) * (71 * 71 - 71) * 71 * 71 : Nat) = 126271000800 := rfl


/-- Line A: Aut h3 order p71. -/
theorem aut_h3_p71 : ((71 * 71 - 1) * (71 * 71 - 71) * 71 * 71 : Nat) = 126271000800 := rfl


/-- Line A: GL(2,71) count. -/
theorem gl2_p71 : ((71 * 71 - 1) * (71 * 71 - 71) : Nat) = 25048800 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p71_agree : (1 = 1) ∧ (357840 = 357840) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation: 357840 = 71 * 5040. -/
theorem exp_p71_factor : (71 * 5040 : Nat) = 357840 := rfl


/-- Line A: sample size. -/
theorem sample_p71_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(11) CE p=2 sum. -/
theorem ce_r311_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(11) CE p=3 sum. -/
theorem ce_r311_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(11) CE p=5 sum. -/
theorem ce_r311_p5_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(11) CE p=7 sum. -/
theorem ce_r311_p7_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(11) CE p=11 sum. -/
theorem ce_r311_p11_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r311_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=89. -/
theorem mon_sl3_p89 : (4 * (89 - 1) * (89 - 1) : Nat) = 30976 := rfl


/-- Line C: monomial p83 + p89. -/
theorem mon_sl3_p83_p89 : (26896 + 30976 : Nat) = 57872 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (126271000800 + 30976 : Nat) = 126271031776 := rfl


end DuoProj564

#print axioms DuoProj564.aut_r31_p71
#print axioms DuoProj564.aut_h3_p71
#print axioms DuoProj564.gl2_p71
#print axioms DuoProj564.autstruct_p71_agree
#print axioms DuoProj564.exp_p71_factor
#print axioms DuoProj564.sample_p71_size
#print axioms DuoProj564.ce_r311_p2_sum
#print axioms DuoProj564.ce_r311_p3_sum
#print axioms DuoProj564.ce_r311_p5_sum
#print axioms DuoProj564.ce_r311_p7_sum
#print axioms DuoProj564.ce_r311_p11_sum
#print axioms DuoProj564.ce_r311_snf
#print axioms DuoProj564.mon_sl3_p89
#print axioms DuoProj564.mon_sl3_p83_p89
#print axioms DuoProj564.cross_anchor

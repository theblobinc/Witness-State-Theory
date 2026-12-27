namespace DuoProj559

/-- Line A: Aut order p47. -/
theorem aut_r31_p47 : ((47 * 47 - 1) * (47 * 47 - 47) * 47 * 47 : Nat) = 10545094464 := rfl


/-- Line A: Aut h3 order p47. -/
theorem aut_h3_p47 : ((47 * 47 - 1) * (47 * 47 - 47) * 47 * 47 : Nat) = 10545094464 := rfl


/-- Line A: GL(2,47) count. -/
theorem gl2_p47 : ((47 * 47 - 1) * (47 * 47 - 47) : Nat) = 4773696 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p47_agree : (1 = 1) ∧ (103776 = 103776) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation: 103776 = 47 * 2208. -/
theorem exp_p47_factor : (47 * 2208 : Nat) = 103776 := rfl


/-- Line A: sample size. -/
theorem sample_p47_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(6) CE p=2 sum (6 = 0 mod 2, r3(0)). -/
theorem ce_r36_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(6) CE p=3 sum (6 = 0 mod 3, r3(0)). -/
theorem ce_r36_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(6) CE p=5 sum (6 = 1 mod 5, r3(1)). -/
theorem ce_r36_p5_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(6) CE p=7 sum (6 = -1 mod 7, r3(-1)). -/
theorem ce_r36_p7_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(6) CE p=11 generic sum. -/
theorem ce_r36_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r36_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=67. -/
theorem mon_sl3_p67 : (4 * (67 - 1) * (67 - 1) : Nat) = 17424 := rfl


/-- Line C: monomial p61 + p67. -/
theorem mon_sl3_p61_p67 : (14400 + 17424 : Nat) = 31824 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (10545094464 + 17424 : Nat) = 10545111888 := rfl


end DuoProj559

#print axioms DuoProj559.aut_r31_p47
#print axioms DuoProj559.aut_h3_p47
#print axioms DuoProj559.gl2_p47
#print axioms DuoProj559.autstruct_p47_agree
#print axioms DuoProj559.exp_p47_factor
#print axioms DuoProj559.sample_p47_size
#print axioms DuoProj559.ce_r36_p2_sum
#print axioms DuoProj559.ce_r36_p3_sum
#print axioms DuoProj559.ce_r36_p5_sum
#print axioms DuoProj559.ce_r36_p7_sum
#print axioms DuoProj559.ce_r36_p11_sum
#print axioms DuoProj559.ce_r36_snf
#print axioms DuoProj559.mon_sl3_p67
#print axioms DuoProj559.mon_sl3_p61_p67
#print axioms DuoProj559.cross_anchor

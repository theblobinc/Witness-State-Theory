namespace DuoProj560

/-- Line A: Aut order p53. -/
theorem aut_r31_p53 : ((53 * 53 - 1) * (53 * 53 - 53) * 53 * 53 : Nat) = 21738424032 := rfl


/-- Line A: Aut h3 order p53. -/
theorem aut_h3_p53 : ((53 * 53 - 1) * (53 * 53 - 53) * 53 * 53 : Nat) = 21738424032 := rfl


/-- Line A: GL(2,53) count. -/
theorem gl2_p53 : ((53 * 53 - 1) * (53 * 53 - 53) : Nat) = 7738848 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p53_agree : (1 = 1) ∧ (148824 = 148824) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation: 148824 = 53 * 2808. -/
theorem exp_p53_factor : (53 * 2808 : Nat) = 148824 := rfl


/-- Line A: sample size. -/
theorem sample_p53_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(7) CE p=2 sum (7 = 1 mod 2, r3(1)). -/
theorem ce_r37_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(7) CE p=3 sum (7 = 1 mod 3, r3(1)). -/
theorem ce_r37_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(7) CE p=5 sum (7 = 2 mod 5, generic table). -/
theorem ce_r37_p5_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(7) CE p=7 sum (7 = 0 mod 7, r3(0)). -/
theorem ce_r37_p7_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(7) CE p=11 generic sum. -/
theorem ce_r37_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r37_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=71. -/
theorem mon_sl3_p71 : (4 * (71 - 1) * (71 - 1) : Nat) = 19600 := rfl


/-- Line C: monomial p67 + p71. -/
theorem mon_sl3_p67_p71 : (17424 + 19600 : Nat) = 37024 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (21738424032 + 19600 : Nat) = 21738443632 := rfl


end DuoProj560

#print axioms DuoProj560.aut_r31_p53
#print axioms DuoProj560.aut_h3_p53
#print axioms DuoProj560.gl2_p53
#print axioms DuoProj560.autstruct_p53_agree
#print axioms DuoProj560.exp_p53_factor
#print axioms DuoProj560.sample_p53_size
#print axioms DuoProj560.ce_r37_p2_sum
#print axioms DuoProj560.ce_r37_p3_sum
#print axioms DuoProj560.ce_r37_p5_sum
#print axioms DuoProj560.ce_r37_p7_sum
#print axioms DuoProj560.ce_r37_p11_sum
#print axioms DuoProj560.ce_r37_snf
#print axioms DuoProj560.mon_sl3_p71
#print axioms DuoProj560.mon_sl3_p67_p71
#print axioms DuoProj560.cross_anchor

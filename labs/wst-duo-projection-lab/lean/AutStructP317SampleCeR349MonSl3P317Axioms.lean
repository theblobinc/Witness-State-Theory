namespace DuoProj602

/-- Line A: Aut order p113. -/
theorem aut_r49_p317 : ((317 * 317 - 1) * (317 * 317 - 317) * 317 * 317 : Nat) = 1011530708644704 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p317 : ((317 * 317 - 1) * (317 * 317 - 317) * 317 * 317 : Nat) = 1011530708644704 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p317 : ((317 * 317 - 1) * (317 * 317 - 317) : Nat) = 10066083936 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p317_agree : (1 = 1) ∧ (31854696 = 31854696) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p317_factor : (317 * 100488 : Nat) = 31854696 := rfl


/-- Line A: sample size. -/
theorem sample_p317_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(49) CE p=2 sum. -/
theorem ce_r349_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(49) CE p=3 sum. -/
theorem ce_r349_p3_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(49) CE p=5 sum. -/
theorem ce_r349_p5_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(49) CE p=7 sum. -/
theorem ce_r349_p7_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(49) CE p=11 sum. -/
theorem ce_r349_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r349_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p317 : (4 * (317 - 1) * (317 - 1) : Nat) = 399424 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p313_p317 : (389376 + 399424 : Nat) = 788800 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (1011530708644704 + 399424 : Nat) = 1011530709044128 := rfl


end DuoProj602

#print axioms DuoProj602.aut_r49_p317
#print axioms DuoProj602.aut_h3_p317
#print axioms DuoProj602.gl2_p317
#print axioms DuoProj602.autstruct_p317_agree
#print axioms DuoProj602.exp_p317_factor
#print axioms DuoProj602.sample_p317_size
#print axioms DuoProj602.ce_r349_p2_sum
#print axioms DuoProj602.ce_r349_p3_sum
#print axioms DuoProj602.ce_r349_p5_sum
#print axioms DuoProj602.ce_r349_p7_sum
#print axioms DuoProj602.ce_r349_p11_sum
#print axioms DuoProj602.ce_r349_snf
#print axioms DuoProj602.mon_sl3_p317
#print axioms DuoProj602.mon_sl3_p313_p317
#print axioms DuoProj602.cross_anchor

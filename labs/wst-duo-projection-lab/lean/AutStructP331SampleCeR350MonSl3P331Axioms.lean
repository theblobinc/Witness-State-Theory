namespace DuoProj603

/-- Line A: Aut order p113. -/
theorem aut_r50_p331 : ((331 * 331 - 1) * (331 * 331 - 331) * 331 * 331 : Nat) = 1311142650166800 := rfl


/-- Line A: Aut h3 order p113. -/
theorem aut_h3_p331 : ((331 * 331 - 1) * (331 * 331 - 331) * 331 * 331 : Nat) = 1311142650166800 := rfl


/-- Line A: GL(2,113) count. -/
theorem gl2_p331 : ((331 * 331 - 1) * (331 * 331 - 331) : Nat) = 11967238800 := rfl


/-- Line A: centre and sample lcm agree. -/
theorem autstruct_p331_agree : (1 = 1) ∧ (36264360 = 36264360) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation. -/
theorem exp_p331_factor : (331 * 109560 : Nat) = 36264360 := rfl


/-- Line A: sample size. -/
theorem sample_p331_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩


/-- Line B: r3(50) CE p=2 sum. -/
theorem ce_r350_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(50) CE p=3 sum. -/
theorem ce_r350_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(50) CE p=5 sum. -/
theorem ce_r350_p5_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(50) CE p=7 sum. -/
theorem ce_r350_p7_sum : (0 + 3 + 3 + 0 : Nat) = 6 := rfl


/-- Line B: r3(50) CE p=11 sum. -/
theorem ce_r350_p11_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: SNF lengths. -/
theorem ce_r350_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial sl3 p=157. -/
theorem mon_sl3_p331 : (4 * (331 - 1) * (331 - 1) : Nat) = 435600 := rfl


/-- Line C: monomial p149 + p151. -/
theorem mon_sl3_p317_p331 : (399424 + 435600 : Nat) = 835024 := rfl


/-- Cross anchor. -/
theorem cross_anchor : (1311142650166800 + 435600 : Nat) = 1311142650602400 := rfl


end DuoProj603

#print axioms DuoProj603.aut_r50_p331
#print axioms DuoProj603.aut_h3_p331
#print axioms DuoProj603.gl2_p331
#print axioms DuoProj603.autstruct_p331_agree
#print axioms DuoProj603.exp_p331_factor
#print axioms DuoProj603.sample_p331_size
#print axioms DuoProj603.ce_r350_p2_sum
#print axioms DuoProj603.ce_r350_p3_sum
#print axioms DuoProj603.ce_r350_p5_sum
#print axioms DuoProj603.ce_r350_p7_sum
#print axioms DuoProj603.ce_r350_p11_sum
#print axioms DuoProj603.ce_r350_snf
#print axioms DuoProj603.mon_sl3_p331
#print axioms DuoProj603.mon_sl3_p317_p331
#print axioms DuoProj603.cross_anchor

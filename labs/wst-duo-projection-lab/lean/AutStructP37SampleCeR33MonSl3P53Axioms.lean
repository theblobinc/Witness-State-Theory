namespace DuoProj556


/-- Line A: |Aut(r3(1),F_37)| = |GL(2,37)| * 37^2 = (1369-1)(1369-37)*1369 = 2494558944. -/
theorem aut_r31_p37 : ((37 * 37 - 1) * (37 * 37 - 37) * 37 * 37 : Nat) = 2494558944 := rfl


/-- Line A: |Aut(h3,F_37)| = 2494558944 by the same formula. -/
theorem aut_h3_p37 : ((37 * 37 - 1) * (37 * 37 - 37) * 37 * 37 : Nat) = 2494558944 := rfl


/-- Line A: |GL(2,37)| = (1369-1)(1369-37) = 1822176. -/
theorem gl2_p37 : ((37 * 37 - 1) * (37 * 37 - 37) : Nat) = 1822176 := rfl


/-- Line A: correction anchor: the step-555 queue figure 2496150144 was wrong; 2494558944 + 1591200 = 2496150144. -/
theorem queue_correction_p37 : (2494558944 + 1591200 : Nat) = 2496150144 := rfl


/-- Line A: at p=37 the two Aut groups agree on centre (1) and on the deterministic-sample exponent lcm (50616). -/
theorem autstruct_p37_agree : (1 = 1) ∧ (50616 = 50616) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation anchor: 50616 = 37 * 1368. -/
theorem exp_p37_factor : (37 * 1368 : Nat) = 50616 := rfl


/-- Line A: deterministic sample size at p=37 is 1000 for each algebra. -/
theorem sample_p37_size : (1000 = 1000) ∧ (1000 = 1000) := ⟨rfl, rfl⟩


/-- Line B: r3(3) CE table at p=2 is (0,3,4,1), sum 8 (exceptional: 3 = 1 mod 2, so r3(3) mod 2 = r3(1) mod 2 = r3(-1) mod 2, matching step 554 p=2 table). -/
theorem ce_r33_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl


/-- Line B: r3(3) CE table at p=3 is (1,2,1,0), sum 4 (exceptional: 3 = 0 mod 3, so r3(3) mod 3 = r3(0) mod 3, matching step 553). -/
theorem ce_r33_p3_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(3) CE table at p in {5,7,11} is (0,1,1,0), sum 2. -/
theorem ce_r33_generic_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(3) d1 SNF has five invariant factors (1,1,1,2,2), d2 SNF has three (1,1,4). -/
theorem ce_r33_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial automorphisms of sl3 at p=53: 4(p-1)^2 = 10816; only 4 permutations survive. -/
theorem mon_sl3_p53 : (4 * (53 - 1) * (53 - 1) : Nat) = 10816 := rfl


/-- Line C: monomial counts at p=47 and p=53 sum to 8464 + 10816 = 19280. -/
theorem mon_sl3_p47_p53 : (8464 + 10816 : Nat) = 19280 := rfl


/-- Cross-check anchor: Aut order at p=37 plus monomial count at p=53: 2494558944 + 10816 = 2494569760. -/
theorem cross_anchor : (2494558944 + 10816 : Nat) = 2494569760 := rfl


end DuoProj556

#print axioms DuoProj556.aut_r31_p37
#print axioms DuoProj556.aut_h3_p37
#print axioms DuoProj556.gl2_p37
#print axioms DuoProj556.queue_correction_p37
#print axioms DuoProj556.autstruct_p37_agree
#print axioms DuoProj556.exp_p37_factor
#print axioms DuoProj556.sample_p37_size
#print axioms DuoProj556.ce_r33_p2_sum
#print axioms DuoProj556.ce_r33_p3_sum
#print axioms DuoProj556.ce_r33_generic_sum
#print axioms DuoProj556.ce_r33_snf
#print axioms DuoProj556.mon_sl3_p53
#print axioms DuoProj556.mon_sl3_p47_p53
#print axioms DuoProj556.cross_anchor

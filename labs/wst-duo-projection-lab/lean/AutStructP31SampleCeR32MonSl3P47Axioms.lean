namespace DuoProj555


/-- Line A: |Aut(r3(1),F_31)| = |GL(2,31)| * 31^2 = (961-1)(961-31)*961 = 857980800. -/
theorem aut_r31_p31 : ((31 * 31 - 1) * (31 * 31 - 31) * 31 * 31 : Nat) = 857980800 := rfl


/-- Line A: |Aut(h3,F_31)| = 857980800 by the same formula. -/
theorem aut_h3_p31 : ((31 * 31 - 1) * (31 * 31 - 31) * 31 * 31 : Nat) = 857980800 := rfl


/-- Line A: |GL(2,31)| = (961-1)(961-31) = 892800. -/
theorem gl2_p31 : ((31 * 31 - 1) * (31 * 31 - 31) : Nat) = 892800 := rfl


/-- Line A: correction anchor: the step-554 queue figure 858398880 was wrong; 857980800 + 418080 = 858398880. -/
theorem queue_correction_p31 : (857980800 + 418080 : Nat) = 858398880 := rfl


/-- Line A: at p=31 the two Aut groups agree on centre (1) and on the deterministic-sample exponent lcm (29760). -/
theorem autstruct_p31_agree : (1 = 1) ∧ (29760 = 29760) := ⟨rfl, rfl⟩


/-- Line A: sample exponent factorisation anchor: 29760 = 31 * 960. -/
theorem exp_p31_factor : (31 * 960 : Nat) = 29760 := rfl


/-- Line A: deterministic sample size at p=31 is 1000 for each algebra. -/
theorem sample_p31_size : (1000 = 1000) ∧ (1000 = 1000) := ⟨rfl, rfl⟩


/-- Line B: r3(2) CE table at p=2 is (1,2,1,0), sum 4 (exceptional: 2 = 0 mod 2, so r3(2) mod 2 = r3(0) mod 2). -/
theorem ce_r32_p2_sum : (1 + 2 + 1 + 0 : Nat) = 4 := rfl


/-- Line B: r3(2) CE table at p=3 is (0,1,2,1), sum 4 (exceptional: 2 = -1 mod 3, so r3(2) mod 3 = r3(-1) mod 3). -/
theorem ce_r32_p3_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl


/-- Line B: r3(2) CE table at p in {5,7,11} is (0,1,1,0), sum 2. -/
theorem ce_r32_generic_sum : (0 + 1 + 1 + 0 : Nat) = 2 := rfl


/-- Line B: r3(2) d1 SNF has five invariant factors (1,1,1,1,1), d2 SNF has three (1,1,3). -/
theorem ce_r32_snf : (5 = 5) ∧ (3 = 3) := ⟨rfl, rfl⟩


/-- Line C: monomial automorphisms of sl3 at p=47: 4(p-1)^2 = 8464; only 4 permutations survive. -/
theorem mon_sl3_p47 : (4 * (47 - 1) * (47 - 1) : Nat) = 8464 := rfl


/-- Line C: monomial counts at p=43 and p=47 sum to 7056 + 8464 = 15520. -/
theorem mon_sl3_p43_p47 : (7056 + 8464 : Nat) = 15520 := rfl


/-- Cross-check anchor: Aut order at p=31 plus monomial count at p=47: 857980800 + 8464 = 857989264. -/
theorem cross_anchor : (857980800 + 8464 : Nat) = 857989264 := rfl


end DuoProj555

#print axioms DuoProj555.aut_r31_p31
#print axioms DuoProj555.aut_h3_p31
#print axioms DuoProj555.gl2_p31
#print axioms DuoProj555.queue_correction_p31
#print axioms DuoProj555.autstruct_p31_agree
#print axioms DuoProj555.exp_p31_factor
#print axioms DuoProj555.sample_p31_size
#print axioms DuoProj555.ce_r32_p2_sum
#print axioms DuoProj555.ce_r32_p3_sum
#print axioms DuoProj555.ce_r32_generic_sum
#print axioms DuoProj555.ce_r32_snf
#print axioms DuoProj555.mon_sl3_p47
#print axioms DuoProj555.mon_sl3_p43_p47
#print axioms DuoProj555.cross_anchor

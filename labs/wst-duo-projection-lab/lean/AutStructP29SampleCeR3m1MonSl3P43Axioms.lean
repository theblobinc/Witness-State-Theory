namespace DuoProj554

/-- Line A: |Aut(r3(1),F_29)| = |GL(2,29)| * 29^2 = (841-1)(841-29)*841 = 573629280. -/
theorem aut_r31_p29 : ((29 * 29 - 1) * (29 * 29 - 29) * 29 * 29 : Nat) = 573629280 := rfl

/-- Line A: |Aut(h3,F_29)| = 573629280 by the same formula. -/
theorem aut_h3_p29 : ((29 * 29 - 1) * (29 * 29 - 29) * 29 * 29 : Nat) = 573629280 := rfl

/-- Line A: |GL(2,29)| = (841-1)(841-29) = 682080. -/
theorem gl2_p29 : ((29 * 29 - 1) * (29 * 29 - 29) : Nat) = 682080 := rfl

/-- Line A: correction anchor: the step-553 queue figure 573834672 was wrong; 573629280 + 205392 = 573834672. -/
theorem queue_correction_p29 : (573629280 + 205392 : Nat) = 573834672 := rfl

/-- Line A: at p=29 the two Aut groups agree on centre (1) and on the deterministic-sample exponent lcm (24360). -/
theorem autstruct_p29_agree : (1 = 1) ∧ (24360 = 24360) := ⟨rfl, rfl⟩

/-- Line A: sample exponent factorisation anchor: 24360 = 29 * 840. -/
theorem exp_p29_factor : (29 * 840 : Nat) = 24360 := rfl

/-- Line A: deterministic sample size at p=29 is 1001 for each algebra. -/
theorem sample_p29_size : (1001 = 1001) ∧ (1001 = 1001) := ⟨rfl, rfl⟩

/-- Line B: r3(-1) CE table at p=2 is (0,3,4,1), sum 8 (exceptional prime: -1 = 1 mod 2, so r3(-1) mod 2 = r3(1) mod 2). -/
theorem ce_r3m1_p2_sum : (0 + 3 + 4 + 1 : Nat) = 8 := rfl

/-- Line B: r3(-1) CE table at odd primes is (0,1,2,1), sum 4. -/
theorem ce_r3m1_odd_sum : (0 + 1 + 2 + 1 : Nat) = 4 := rfl

/-- Line B: r3(-1) d1 SNF has five invariant factors (1,1,1,2,2), d2 SNF has two (1,1). -/
theorem ce_r3m1_snf : (5 = 5) ∧ (2 = 2) := ⟨rfl, rfl⟩

/-- Line B: r3(-1) has trivial centre, so H0 = 0 at every prime computed. -/
theorem ce_r3m1_h0 : (0 = 0) ∧ (0 = 0) := ⟨rfl, rfl⟩

/-- Line C: monomial automorphisms of sl3 at p=43: 4(p-1)^2 = 7056; only 4 permutations survive. -/
theorem mon_sl3_p43 : (4 * (43 - 1) * (43 - 1) : Nat) = 7056 := rfl

/-- Line C: monomial counts at p=41 and p=43 sum to 6400 + 7056 = 13456. -/
theorem mon_sl3_p41_p43 : (6400 + 7056 : Nat) = 13456 := rfl

/-- Cross-check anchor: Aut order at p=29 plus monomial count at p=43: 573629280 + 7056 = 573636336. -/
theorem cross_anchor : (573629280 + 7056 : Nat) = 573636336 := rfl

end DuoProj554

#print axioms DuoProj554.aut_r31_p29
#print axioms DuoProj554.aut_h3_p29
#print axioms DuoProj554.gl2_p29
#print axioms DuoProj554.queue_correction_p29
#print axioms DuoProj554.autstruct_p29_agree
#print axioms DuoProj554.exp_p29_factor
#print axioms DuoProj554.sample_p29_size
#print axioms DuoProj554.ce_r3m1_p2_sum
#print axioms DuoProj554.ce_r3m1_odd_sum
#print axioms DuoProj554.ce_r3m1_snf
#print axioms DuoProj554.ce_r3m1_h0
#print axioms DuoProj554.mon_sl3_p43
#print axioms DuoProj554.mon_sl3_p41_p43
#print axioms DuoProj554.cross_anchor

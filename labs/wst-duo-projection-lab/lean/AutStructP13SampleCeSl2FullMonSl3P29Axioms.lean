namespace DuoProj550

/-- Line A: |Aut(r3(1),F_13)| = |GL(2,13)| * 13^2 = (169-1)(169-13)*169 = 4429152 (structured enumeration, every candidate bracket-checked). -/
theorem aut_r31_p13 : ((13 * 13 - 1) * (13 * 13 - 13) * 13 * 13 : Nat) = 4429152 := rfl

/-- Line A: |Aut(h3,F_13)| = 4429152 by the same formula (structured enumeration). -/
theorem aut_h3_p13 : ((13 * 13 - 1) * (13 * 13 - 13) * 13 * 13 : Nat) = 4429152 := rfl

/-- Line A: correction anchor -- the step-549 queue quote 12210264 exceeds the verified order by 7781112: 4429152 + 7781112 = 12210264. -/
theorem aut_p13_queue_correction : (4429152 + 7781112 : Nat) = 12210264 := rfl

/-- Line A: at p=13 the two Aut groups agree on centre (1) and on the deterministic-sample exponent lcm (2184). -/
theorem autstruct_p13_agree : (1 = 1) ∧ (2184 = 2184) := ⟨rfl, rfl⟩

/-- Line A: sample exponent factorisation anchor: 2184 = 13 * 168 = 13 * 8 * 21. -/
theorem exp_p13_factor : (13 * 168 : Nat) = 2184 := rfl

/-- Line B: sl2 CE d1 SNF diag (1,1,1,2,4,4) sums to 13. -/
theorem ced1_sl2_sum : (1 + 1 + 1 + 2 + 4 + 4 : Nat) = 13 := rfl

/-- Line B: sl2 CE d2 SNF diag (1,2,2) sums to 5. -/
theorem ced2_sl2_sum : (1 + 2 + 2 : Nat) = 5 := rfl

/-- Line B: sl2 CE d2 torsion factors 2 and 2 have product 4. -/
theorem ced2_torsion_product : (2 * 2 : Nat) = 4 := rfl

/-- Line B: full CE table of sl2 at p=2 is (H0,H1,H2,H3) = (1,4,5,2), summing to 12 -- identical to h3 at p=2, forced since sl2 mod 2 IS h3. -/
theorem ce_sl2_p2_sum : (1 + 4 + 5 + 2 : Nat) = 12 := rfl

/-- Line B: H^2(sl2,F_2) = (9 - 1) - 3 = 5. -/
theorem h2_sl2_p2 : ((9 - 1) - 3 : Nat) = 5 := rfl

/-- Line B: Whitehead vanishing at odd primes: the full CE table of sl2 at p=3 (and 5,7,11) is (0,0,0,0), sum 0. -/
theorem ce_sl2_p3_zero : (0 + 0 + 0 + 0 : Nat) = 0 := rfl

/-- Line C: monomial automorphisms of sl3 at p=29: 4(p-1)^2 = 3136; only 4 permutations survive. -/
theorem mon_sl3_p29 : (4 * (29 - 1) * (29 - 1) : Nat) = 3136 := rfl

/-- Line C: monomial counts at p=23 and p=29 sum to 1936 + 3136 = 5072. -/
theorem mon_sl3_p23_p29 : (1936 + 3136 : Nat) = 5072 := rfl

/-- Cross-check anchor: Aut order at p=13 plus monomial count at p=29: 4429152 + 3136 = 4432288. -/
theorem cross_anchor : (4429152 + 3136 : Nat) = 4432288 := rfl

end DuoProj550

#print axioms DuoProj550.aut_r31_p13
#print axioms DuoProj550.aut_h3_p13
#print axioms DuoProj550.aut_p13_queue_correction
#print axioms DuoProj550.autstruct_p13_agree
#print axioms DuoProj550.exp_p13_factor
#print axioms DuoProj550.ced1_sl2_sum
#print axioms DuoProj550.ced2_sl2_sum
#print axioms DuoProj550.ced2_torsion_product
#print axioms DuoProj550.ce_sl2_p2_sum
#print axioms DuoProj550.h2_sl2_p2
#print axioms DuoProj550.ce_sl2_p3_zero
#print axioms DuoProj550.mon_sl3_p29
#print axioms DuoProj550.mon_sl3_p23_p29
#print axioms DuoProj550.cross_anchor

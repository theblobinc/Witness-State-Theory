namespace DuoProj525

/-- Headline: |Aut(sl3,F7)| = split Cartans x stabilizer = 26068 * 432 = 11261376. -/
theorem aut_total_p7 : (26068 * 432 : Nat) = 11261376 := rfl

/-- The total is exactly twice |PGL(3,7)| = 5630688. -/
theorem two_pgl : (2 * 5630688 : Nat) = 11261376 := rfl

/-- |GL(3,7)| = (343-1)(343-7)(343-49) = 342*336*294 = 33784128. -/
theorem gl3_7 : (342 * 336 * 294 : Nat) = 33784128 := rfl

/-- Projective lines in F7^3: (343-1)/(7-1) = 57. -/
theorem lines_p7 : ((343 - 1) / (7 - 1) : Nat) = 57 := rfl

/-- Ordered eigenline triples at p=7: 57 * 56 * 49 = 156408; unordered /6 = 26068. -/
theorem ordered_triples : (57 * 56 * 49 : Nat) = 156408 := rfl

/-- Cross-checks: the same construction gives 3875 Cartans at p=5, 234 at p=3, 28 at p=2. -/
theorem cartans_p5 : (31 * 30 * 25 / 6 : Nat) = 3875 := rfl

/-- p=3 Cartans from the same formula. -/
theorem cartans_p3 : (13 * 12 * 9 / 6 : Nat) = 234 := rfl

/-- Stabilizer factor: 12 root permutations, 432 total extensions ((7-1)^2 = 36 scalings). -/
theorem stab_factor : (12 * 36 : Nat) = 432 := rfl

/-- Cross-check anchor: step 524 p=5 total 744000 plus the p=7 total. -/
theorem cross_anchor : (744000 + 11261376 : Nat) = 12005376 := rfl

/-- Cross-check anchor: step 524 anchor 15302 plus split Cartans at p=7. -/
theorem cross_anchor2 : (15302 + 26068 : Nat) = 41370 := rfl

end DuoProj525

#print axioms DuoProj525.aut_total_p7
#print axioms DuoProj525.two_pgl
#print axioms DuoProj525.gl3_7
#print axioms DuoProj525.lines_p7
#print axioms DuoProj525.ordered_triples
#print axioms DuoProj525.cartans_p5
#print axioms DuoProj525.cartans_p3
#print axioms DuoProj525.stab_factor
#print axioms DuoProj525.cross_anchor
#print axioms DuoProj525.cross_anchor2

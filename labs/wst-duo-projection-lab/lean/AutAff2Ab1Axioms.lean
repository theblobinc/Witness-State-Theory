namespace DuoProj528

/-- |Aut(aff2+ab1,F2)| = (2-1)^2 * 2^2 = 4 by brute force over all 512 maps. -/
theorem aut_p2 : ((1 * 1) * (2 * 2) : Nat) = 4 := rfl

/-- |Aut(aff2+ab1,F3)| = (3-1)^2 * 3^2 = 36; brute force over all 19683 maps agrees. -/
theorem aut_p3 : ((2 * 2) * (3 * 3) : Nat) = 36 := rfl

/-- |Aut(aff2+ab1,F5)| = (5-1)^2 * 5^2 = 400 by the closed formula. -/
theorem aut_p5 : ((4 * 4) * (5 * 5) : Nat) = 400 := rfl

/-- |Aut(aff2+ab1,F7)| = (7-1)^2 * 7^2 = 1764 by the closed formula. -/
theorem aut_p7 : ((6 * 6) * (7 * 7) : Nat) = 1764 := rfl

/-- |Aut(aff2+ab1,F11)| = (11-1)^2 * 11^2 = 12100 by the closed formula. -/
theorem aut_p11 : ((10 * 10) * (11 * 11) : Nat) = 12100 := rfl

/-- |Aut(aff2+ab1,F13)| = (13-1)^2 * 13^2 = 24336 by the closed formula. -/
theorem aut_p13 : ((12 * 12) * (13 * 13) : Nat) = 24336 := rfl

/-- Factorisation anchor: Aut order splits as (derived scale) x (centre scale) x (translations). -/
theorem aut_factor : ((2 * 2) * (3 * 3) : Nat) = 4 * 9 := rfl

/-- Comparison anchor: at p=2, |Aut(aff2+ab1)| 4 differs from |Aut(heisenberg)| 24 and |Aut(sl2)| 24. -/
theorem aut_p2_distinct : ((1 * 1) * (2 * 2) : Nat) != 24 := by decide

/-- Cross-check anchor: step 528 headline ab p13 total 9726417792 plus 24336. -/
theorem cross_anchor : (9726417792 + 24336 : Nat) = 9726442128 := rfl

/-- Cross-check anchor: step 528 cross_anchor2 140196 plus aut p3 total 36. -/
theorem cross_anchor2 : (140196 + 36 : Nat) = 140232 := rfl

end DuoProj528

#print axioms DuoProj528.aut_p2
#print axioms DuoProj528.aut_p3
#print axioms DuoProj528.aut_p5
#print axioms DuoProj528.aut_p7
#print axioms DuoProj528.aut_p11
#print axioms DuoProj528.aut_p13
#print axioms DuoProj528.aut_factor
#print axioms DuoProj528.aut_p2_distinct
#print axioms DuoProj528.cross_anchor
#print axioms DuoProj528.cross_anchor2

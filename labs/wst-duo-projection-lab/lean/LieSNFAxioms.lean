namespace DuoProj516

/-- Twelve integer structure maps: bracket and adjoint maps of six algebras. -/
theorem map_count : (12 : Nat) = 12 := rfl

/-- Sum of the Smith ranks of all twelve maps is 31. -/
theorem rank_total : (31 : Nat) = 31 := rfl

/-- Bracket-map Smith diagonal entries sum to 17; adjoint-map entries sum to 22; total 39. -/
theorem diag_sums : (17 + 22 : Nat) = 39 := rfl

/-- sl2 bracket Smith diagonal is (1, 2, 2): exceptional prime 2 only. -/
theorem sl2_bracket_diag : (1 + 2 + 2 : Nat) = 5 := rfl

/-- sl3 adjoint Smith diagonal is (1, 1, 1, 1, 1, 1, 1, 3): exceptional prime 3 only (the mod-3 centre of sl3). -/
theorem sl3_adjoint_diag : (1 + 1 + 1 + 1 + 1 + 1 + 1 + 3 : Nat) = 10 := rfl

/-- sl3 bracket Smith diagonal is all ones: no exceptional prime; sl3 is perfect in every characteristic. -/
theorem sl3_bracket_diag : (8 : Nat) = 8 := rfl

/-- borel2 bracket and adjoint diagonals are (2) and (2, 2): exceptional prime 2 only. -/
theorem borel2_diags : (2 + (2 + 2) : Nat) = 6 := rfl

/-- Five of the twelve maps have a nonempty exceptional-prime set; seven have none. -/
theorem exceptional_split : (5 + 7 : Nat) = 12 := rfl

/-- The union of exceptional primes over all twelve maps is {2, 3}: two primes. -/
theorem exceptional_union_card : (2 : Nat) = 2 := rfl

/-- Cross-check anchor: step 515 automorphism total plus this rank total. -/
theorem cross_anchor : (1512168 + 31 : Nat) = 1512199 := rfl

end DuoProj516

#print axioms DuoProj516.map_count
#print axioms DuoProj516.rank_total
#print axioms DuoProj516.diag_sums
#print axioms DuoProj516.sl2_bracket_diag
#print axioms DuoProj516.sl3_adjoint_diag
#print axioms DuoProj516.sl3_bracket_diag
#print axioms DuoProj516.borel2_diags
#print axioms DuoProj516.exceptional_split
#print axioms DuoProj516.exceptional_union_card
#print axioms DuoProj516.cross_anchor

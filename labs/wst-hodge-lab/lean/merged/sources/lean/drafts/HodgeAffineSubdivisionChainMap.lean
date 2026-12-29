import HodgeAffineSubdivision

/-! Universal ordered-vertex evaluation proof of all-degree subdivision
chain compatibility. Coning is applied to vertex tuples before evaluation;
no unjustified cone map on a quotient of singular representatives.
The final specialization uses the actual integral singular differential.
No subdivision homotopy, mesh bound or excision assertion. -/

namespace WST.Hodge.AffineSubdivisionChainMap
open CategoryTheory AlgebraicTopology
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary WST.Hodge.AffineSubdivision
noncomputable section

/-- Swap the two omitted vertices, keeping indices in the smaller face. -/
def swapFaces {n : ℕ} (p : Fin (n+3) × Fin (n+2)) :
    Fin (n+3) × Fin (n+2) :=
  (p.1.succAbove p.2, p.2.predAbove p.1)

lemma swapFaces_involutive {n : ℕ} (p : Fin (n+3) × Fin (n+2)) :
    swapFaces (swapFaces p) = p := by
  exact Prod.ext (Fin.succAbove_succAbove_predAbove p.1 p.2)
    (Fin.predAbove_predAbove_succAbove p.1 p.2)

lemma swapFaces_ne {n : ℕ} (p : Fin (n+3) × Fin (n+2)) :
    swapFaces p ≠ p := by
  intro h
  exact Fin.succAbove_ne p.1 p.2 (congrArg Prod.fst h)

/-- Both orders give literally the same ordered tuple of remaining vertices. -/
lemma swapFaces_delete {m n : ℕ} (v : Fin (n+3) → Δ m)
    (p : Fin (n+3) × Fin (n+2)) :
    deleteVertex (deleteVertex v (swapFaces p).1) (swapFaces p).2 =
      deleteVertex (deleteVertex v p.1) p.2 := by
  funext k
  exact congrArg v (Fin.succAbove_succAbove_succAbove_predAbove p.1 p.2 k)

lemma swapFaces_sign {n : ℕ} (p : Fin (n+3) × Fin (n+2)) :
    (-1 : ℤ)^(swapFaces p).1.val * (-1 : ℤ)^(swapFaces p).2.val =
      -((-1 : ℤ)^p.1.val * (-1 : ℤ)^p.2.val) := by
  rcases p with ⟨i,j⟩
  change (-1 : ℤ)^(i.succAbove j).val * (-1 : ℤ)^(j.predAbove i).val =
    -((-1 : ℤ)^i.val * (-1 : ℤ)^j.val)
  rw [← pow_add, ← pow_add]
  rcases Fin.lt_or_le j.castSucc i with h | h
  · have hj : j.val < i.val := h
    rw [Fin.succAbove_of_castSucc_lt _ _ h, Fin.predAbove_of_castSucc_lt _ _ h]
    simp only [Fin.val_castSucc, Fin.val_pred]
    have he : i.val + j.val = j.val + (i.val - 1) + 1 := by omega
    rw [he, pow_succ]
    simp
  · rw [Fin.succAbove_of_le_castSucc _ _ h, Fin.predAbove_of_le_castSucc _ _ h]
    simp only [Fin.val_succ, Fin.coe_castPred]
    have he : j.val + 1 + i.val = i.val + j.val + 1 := by omega
    rw [he, pow_succ]
    simp

/-- Codimension-two face cancellation for any evaluation into any
abelian group, not just a torsion-free group: the pairing is fixed-point-free. -/
theorem doubleDelete_sum_zero {m n : ℕ} {M : Type*} [AddCommGroup M]
    (v : Fin (n+3) → Δ m) (F : (Fin (n+1) → Δ m) → M) :
    (∑ j : Fin (n+3), ∑ k : Fin (n+2),
      ((-1 : ℤ)^j.val * (-1 : ℤ)^k.val) •
        F (deleteVertex (deleteVertex v j) k)) = 0 := by
  rw [← Fintype.sum_prod_type' (fun (j : Fin (n+3)) (k : Fin (n+2)) =>
    ((-1 : ℤ)^j.val * (-1 : ℤ)^k.val) • F (deleteVertex (deleteVertex v j) k))]
  change (∑ p : Fin (n+3) × Fin (n+2),
      ((-1 : ℤ)^p.1.val * (-1 : ℤ)^p.2.val) •
        F (deleteVertex (deleteVertex v p.1) p.2)) = 0
  refine Finset.sum_ninvolution swapFaces ?_ ?_ ?_ ?_
  · intro p
    rw [swapFaces_sign, swapFaces_delete, neg_smul, add_neg_cancel]
  · intro p _
    exact swapFaces_ne p
  · intro p
    exact Finset.mem_univ _
  · exact swapFaces_involutive

/-- Universal additive evaluation of the existing qualified recursive pieces. -/
def evalSubdivision {m : ℕ} {M : Type*} [AddCommGroup M]
    (n : ℕ) (v : Fin (n+1) → Δ m) (F : (Fin (n+1) → Δ m) → M) : M :=
  ∑ p : PieceIndex n, pieceWeight n p • F (piece m n v p)

lemma eval_zero {m : ℕ} {M : Type*} [AddCommGroup M]
    (v : Fin 1 → Δ m) (F : (Fin 1 → Δ m) → M) :
    evalSubdivision 0 v F = F v := by
  change (∑ _ : Unit, (1 : ℤ) • F v) = _
  simp

lemma eval_succ {m n : ℕ} {M : Type*} [AddCommGroup M]
    (v : Fin (n+2) → Δ m) (F : (Fin (n+2) → Δ m) → M) :
    evalSubdivision (n+1) v F =
      ∑ j : Fin (n+2), (-1 : ℤ)^j.val •
        evalSubdivision n (deleteVertex v j) (fun w => F (coneVertices (center v) w)) := by
  unfold evalSubdivision
  change (∑ p : Fin (n+2) × PieceIndex n,
    ((-1 : ℤ)^p.1.val * pieceWeight n p.2) •
      F (coneVertices (center v) (piece m n (deleteVertex v p.1) p.2))) = _
  rw [Fintype.sum_prod_type]
  simp_rw [mul_smul, Finset.smul_sum]

lemma eval_sub {m n : ℕ} {M : Type*} [AddCommGroup M]
    (v : Fin (n+1) → Δ m) (F G : (Fin (n+1) → Δ m) → M) :
    evalSubdivision n v (fun w => F w - G w) =
      evalSubdivision n v F - evalSubdivision n v G := by
  simp [evalSubdivision, zsmul_sub, Finset.sum_sub_distrib]

lemma eval_boundary_cone_zero {m : ℕ} {M : Type*} [AddCommGroup M]
    (b : Δ m) (v : Fin 1 → Δ m) (F : (Fin 1 → Δ m) → M) :
    (∑ j : Fin 2, (-1 : ℤ)^j.val • F (deleteVertex (coneVertices b v) j)) =
      F v - F (point b) := by
  rw [Fin.sum_univ_two, cone_delete_zero, cone_delete_one]
  simp [sub_eq_add_neg]

lemma eval_boundary_cone_succ {m n : ℕ} {M : Type*} [AddCommGroup M]
    (b : Δ m) (v : Fin (n+2) → Δ m) (F : (Fin (n+2) → Δ m) → M) :
    (∑ j : Fin (n+3), (-1 : ℤ)^j.val • F (deleteVertex (coneVertices b v) j)) =
      F v - ∑ j : Fin (n+2), (-1 : ℤ)^j.val • F (coneVertices b (deleteVertex v j)) := by
  rw [Fin.sum_univ_succ]
  simp only [cone_delete_zero, cone_delete_succ, Fin.val_zero, pow_zero,
    one_zsmul, Fin.val_succ, pow_succ, mul_neg, mul_one, neg_smul,
    Finset.sum_neg_distrib, sub_eq_add_neg]

/-- All-degree universal face-boundary identity for the literal
recursive affine subdivision. The induction hypothesis is quantified
over evaluators, so coning in the next step changes the evaluator,
not a singular-chain representative in a quotient. -/
theorem eval_boundary_subdivision {m : ℕ} {M : Type*} [AddCommGroup M] :
    ∀ (n : ℕ) (v : Fin (n+2) → Δ m) (F : (Fin (n+1) → Δ m) → M),
      evalSubdivision (n+1) v
        (fun w => ∑ j : Fin (n+2), (-1 : ℤ)^j.val • F (deleteVertex w j)) =
      ∑ j : Fin (n+2), (-1 : ℤ)^j.val • evalSubdivision n (deleteVertex v j) F := by
  intro n
  induction n with
  | zero =>
    intro v F
    rw [eval_succ]
    simp only [eval_zero]
    simp [Fin.sum_univ_two, cone_delete_zero, cone_delete_one, sub_eq_add_neg]
    <;> abel
  | succ n ih =>
    intro v F
    rw [eval_succ]
    simp_rw [eval_boundary_cone_succ, eval_sub]
    have step (j : Fin (n+3)) :
        evalSubdivision (n+1) (deleteVertex v j) (fun w =>
          ∑ k : Fin (n+2), (-1 : ℤ)^k.val • F (coneVertices (center v) (deleteVertex w k))) =
        ∑ k : Fin (n+2), (-1 : ℤ)^k.val •
          evalSubdivision n (deleteVertex (deleteVertex v j) k)
            (fun w => F (coneVertices (center v) w)) :=
      ih (deleteVertex v j) (fun w => F (coneVertices (center v) w))
    simp_rw [step]
    simp_rw [zsmul_sub, Finset.sum_sub_distrib, Finset.smul_sum, ← mul_smul]
    rw [doubleDelete_sum_zero v (fun w =>
      evalSubdivision n w (fun z => F (coneVertices (center v) z)))]
    simp

/-- In every positive degree, actual integral singular boundary
commutes with the qualified recursively defined subdivision on
arbitrary ordered affine vertex tuples after actual continuous
postcomposition. This is the all-degree generator identity. -/
theorem subdivision_boundary_all {m n : ℕ} {X : TopCat} (σ : C(Δ m, X))
    (v : Fin (n+2) → Δ m) :
    subdividedChain σ (n+1) v ≫ (chains X).d (n+1) n =
      ∑ j : Fin (n+2), (-1 : ℤ)^j.val • subdividedChain σ n (deleteVertex v j) := by
  calc
    _ = evalSubdivision (n+1) v (fun w =>
        ∑ k : Fin (n+2), (-1 : ℤ)^k.val •
          gen (realizeSingular σ (deleteVertex w k))) := by
      unfold subdividedChain evalSubdivision
      rw [Preadditive.sum_comp]
      apply Finset.sum_congr rfl
      intro p _
      rw [Preadditive.zsmul_comp]
      unfold gen
      rw [SSet.ιChainComplex_d]
      simp only [actual_affine_face]
    _ = _ := eval_boundary_subdivision n v (fun w => gen (realizeSingular σ w))

#print axioms swapFaces_involutive
#print axioms swapFaces_ne
#print axioms swapFaces_delete
#print axioms swapFaces_sign
#print axioms doubleDelete_sum_zero
#print axioms eval_zero
#print axioms eval_succ
#print axioms eval_sub
#print axioms eval_boundary_cone_zero
#print axioms eval_boundary_cone_succ
#print axioms eval_boundary_subdivision
#print axioms subdivision_boundary_all

end
end WST.Hodge.AffineSubdivisionChainMap

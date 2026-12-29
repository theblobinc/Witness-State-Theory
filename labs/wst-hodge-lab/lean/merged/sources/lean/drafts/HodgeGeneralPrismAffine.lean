import HodgeRelativeSimplexCycle

/-! UNQUALIFIED DRAFT: general all-degree singular prism affine representatives,
ordered face deletion and raw integer-index identities. This is not a verified
chain homotopy or a relative homology comparison. The signed reindexing and
subspace quotient descent remain separate. -/
namespace WST.Hodge.GeneralPrismAffine
open CategoryTheory Convexity AlgebraicTopology
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology
noncomputable section

-- Unbounded natural-number index forms of the ordered vertices:
-- bottom vertices through k, then top vertices starting at k.
def timeIndex (k j : ℕ) : Fin 2 := if j ≤ k then 0 else 1
def spaceIndex (k j : ℕ) : ℕ := if j ≤ k then j else j - 1
def deleteIndex (i j : ℕ) : ℕ := if j < i then j else j + 1

theorem diagonal_time (k j : ℕ) (hk : 0 < k) :
    timeIndex k (deleteIndex k j) = timeIndex (k - 1) (deleteIndex k j) := by
  unfold timeIndex deleteIndex
  split_ifs <;> first | rfl | omega

theorem diagonal_space (k j : ℕ) (hk : 0 < k) :
    spaceIndex k (deleteIndex k j) = spaceIndex (k - 1) (deleteIndex k j) := by
  unfold spaceIndex deleteIndex
  split_ifs <;> first | rfl | omega

theorem bottom_side_time (k i j : ℕ) (hik : i < k) :
    timeIndex k (deleteIndex i j) = timeIndex (k - 1) j := by
  unfold timeIndex deleteIndex
  split_ifs <;> first | rfl | omega

theorem bottom_side_space (k i j : ℕ) (hik : i < k) :
    spaceIndex k (deleteIndex i j) = deleteIndex i (spaceIndex (k - 1) j) := by
  unfold spaceIndex deleteIndex
  split_ifs <;> first | rfl | omega

theorem top_side_time (k i j : ℕ) (hki : k + 1 < i) :
    timeIndex k (deleteIndex i j) = timeIndex k j := by
  unfold timeIndex deleteIndex
  split_ifs <;> first | rfl | omega

theorem top_side_space (k i j : ℕ) (hki : k + 1 < i) :
    spaceIndex k (deleteIndex i j) = deleteIndex (i - 1) (spaceIndex k j) := by
  unfold spaceIndex deleteIndex
  split_ifs <;> first | rfl | omega

theorem top_endpoint_time (j : ℕ) : timeIndex 0 (deleteIndex 0 j) = 1 := by
  unfold timeIndex deleteIndex
  split_ifs <;> first | rfl | omega

theorem top_endpoint_space (j : ℕ) : spaceIndex 0 (deleteIndex 0 j) = j := by
  unfold spaceIndex deleteIndex
  split_ifs <;> first | rfl | omega

theorem bottom_endpoint_time (n j : ℕ) (hj : j ≤ n) :
    timeIndex n (deleteIndex (n+1) j) = 0 := by
  unfold timeIndex deleteIndex
  split_ifs <;> first | rfl | omega

theorem bottom_endpoint_space (n j : ℕ) (hj : j ≤ n) :
    spaceIndex n (deleteIndex (n+1) j) = j := by
  unfold spaceIndex deleteIndex
  split_ifs <;> first | rfl | omega

def prismSpaceIndex {n : ℕ} (k : Fin (n+1)) (j : Fin (n+2)) : Fin (n+1) :=
  ⟨spaceIndex k.val j.val,by
    unfold spaceIndex
    split_ifs <;> first | rfl | omega⟩

def prismTimeVertices {n : ℕ} (k : Fin (n+1)) : Fin (n+2) → Δ 1 :=
  fun j => StdSimplex.single (timeIndex k.val j.val)

def prismSpaceVertices {n : ℕ} (k : Fin (n+1)) : Fin (n+2) → Δ n :=
  fun j => StdSimplex.single (prismSpaceIndex k j)

theorem succAbove_val_eq_delete {n : ℕ} (i : Fin (n+1)) (j : Fin n) :
    (i.succAbove j).val = deleteIndex i.val j.val := by
  by_cases h : j.val < i.val
  · rw [Fin.succAbove_of_castSucc_lt i j h]
    simp [deleteIndex,h]
  · rw [Fin.succAbove_of_le_castSucc i j (Nat.le_of_not_gt h)]
    simp [deleteIndex,h]

def previousSplit {n : ℕ} (k : Fin (n+1)) : Fin (n+1) :=
  ⟨k.val-1,by omega⟩

theorem diagonal_time_vertices {n : ℕ} (k : Fin (n+1)) (hk : 0 < k.val) :
    deleteVertex (prismTimeVertices k) k.castSucc =
      deleteVertex (prismTimeVertices (previousSplit k)) k.castSucc := by
  funext j
  apply congrArg (StdSimplex.single (R := ℝ))
  change timeIndex k.val (k.castSucc.succAbove j).val =
    timeIndex (k.val-1) (k.castSucc.succAbove j).val
  rw [succAbove_val_eq_delete]
  exact diagonal_time k.val j.val hk

theorem diagonal_space_vertices {n : ℕ} (k : Fin (n+1)) (hk : 0 < k.val) :
    deleteVertex (prismSpaceVertices k) k.castSucc =
      deleteVertex (prismSpaceVertices (previousSplit k)) k.castSucc := by
  funext j
  apply congrArg (StdSimplex.single (R := ℝ))
  apply Fin.ext
  change spaceIndex k.val (k.castSucc.succAbove j).val =
    spaceIndex (k.val-1) (k.castSucc.succAbove j).val
  rw [succAbove_val_eq_delete]
  exact diagonal_space k.val j.val hk

def bottomSplit {n : ℕ} (k : Fin (n+2)) (i : Fin (n+3)) (h : i.val < k.val) :
    Fin (n+1) := ⟨k.val-1,by omega⟩
def bottomFaceIndex {n : ℕ} (k : Fin (n+2)) (i : Fin (n+3)) (h : i.val < k.val) :
    Fin (n+2) := ⟨i.val,by omega⟩
def topSplit {n : ℕ} (k : Fin (n+2)) (i : Fin (n+3)) (h : k.val+1 < i.val) :
    Fin (n+1) := ⟨k.val,by omega⟩
def topFaceIndex {n : ℕ} (k : Fin (n+2)) (i : Fin (n+3)) (h : k.val+1 < i.val) :
    Fin (n+2) := ⟨i.val-1,by omega⟩

theorem bottom_side_time_vertices {n : ℕ} (k : Fin (n+2)) (i : Fin (n+3))
    (h : i.val < k.val) :
    deleteVertex (prismTimeVertices k) i = prismTimeVertices (bottomSplit k i h) := by
  funext j
  apply congrArg (StdSimplex.single (R := ℝ))
  change timeIndex k.val (i.succAbove j).val = timeIndex (k.val-1) j.val
  rw [succAbove_val_eq_delete]
  exact bottom_side_time k.val i.val j.val h

theorem bottom_side_space_vertices {n : ℕ} (k : Fin (n+2)) (i : Fin (n+3))
    (h : i.val < k.val) :
    deleteVertex (prismSpaceVertices k) i =
      fun j => StdSimplex.single ((bottomFaceIndex k i h).succAbove
        (prismSpaceIndex (bottomSplit k i h) j)) := by
  funext j
  apply congrArg (StdSimplex.single (R := ℝ))
  apply Fin.ext
  change spaceIndex k.val (i.succAbove j).val =
    ((bottomFaceIndex k i h).succAbove (prismSpaceIndex (bottomSplit k i h) j)).val
  rw [succAbove_val_eq_delete,succAbove_val_eq_delete]
  exact bottom_side_space k.val i.val j.val h

theorem top_side_time_vertices {n : ℕ} (k : Fin (n+2)) (i : Fin (n+3))
    (h : k.val+1 < i.val) :
    deleteVertex (prismTimeVertices k) i = prismTimeVertices (topSplit k i h) := by
  funext j
  apply congrArg (StdSimplex.single (R := ℝ))
  change timeIndex k.val (i.succAbove j).val = timeIndex k.val j.val
  rw [succAbove_val_eq_delete]
  exact top_side_time k.val i.val j.val h

theorem top_side_space_vertices {n : ℕ} (k : Fin (n+2)) (i : Fin (n+3))
    (h : k.val+1 < i.val) :
    deleteVertex (prismSpaceVertices k) i =
      fun j => StdSimplex.single ((topFaceIndex k i h).succAbove
        (prismSpaceIndex (topSplit k i h) j)) := by
  funext j
  apply congrArg (StdSimplex.single (R := ℝ))
  apply Fin.ext
  change spaceIndex k.val (i.succAbove j).val =
    ((topFaceIndex k i h).succAbove (prismSpaceIndex (topSplit k i h) j)).val
  rw [succAbove_val_eq_delete,succAbove_val_eq_delete]
  exact top_side_space k.val i.val j.val h

theorem top_endpoint_time_vertices (n : ℕ) :
    deleteVertex (prismTimeVertices (0 : Fin (n+1))) (0 : Fin (n+2)) =
      fun _ => StdSimplex.single (1 : Fin 2) := by
  funext j
  apply congrArg (StdSimplex.single (R := ℝ))
  change timeIndex 0 ((0 : Fin (n+2)).succAbove j).val = 1
  rw [succAbove_val_eq_delete]
  exact top_endpoint_time j.val

theorem top_endpoint_space_vertices (n : ℕ) :
    deleteVertex (prismSpaceVertices (0 : Fin (n+1))) (0 : Fin (n+2)) =
      fun j => StdSimplex.single j := by
  funext j
  apply congrArg (StdSimplex.single (R := ℝ))
  apply Fin.ext
  change spaceIndex 0 ((0 : Fin (n+2)).succAbove j).val = j.val
  rw [succAbove_val_eq_delete]
  exact top_endpoint_space j.val

theorem bottom_endpoint_time_vertices (n : ℕ) :
    deleteVertex (prismTimeVertices (Fin.last n)) (Fin.last (n+1)) =
      fun _ => StdSimplex.single (0 : Fin 2) := by
  funext j
  apply congrArg (StdSimplex.single (R := ℝ))
  change timeIndex n ((Fin.last (n+1)).succAbove j).val = 0
  rw [succAbove_val_eq_delete]
  exact bottom_endpoint_time n j.val (by omega)

theorem bottom_endpoint_space_vertices (n : ℕ) :
    deleteVertex (prismSpaceVertices (Fin.last n)) (Fin.last (n+1)) =
      fun j => StdSimplex.single j := by
  funext j
  apply congrArg (StdSimplex.single (R := ℝ))
  apply Fin.ext
  change spaceIndex n ((Fin.last (n+1)).succAbove j).val = j.val
  rw [succAbove_val_eq_delete]
  exact bottom_endpoint_space n j.val (by omega)

def prismAffine {n : ℕ} (k : Fin (n+1)) : C(Δ (n+1), Δ 1 × Δ n) :=
  ⟨fun w => (affineMap (prismTimeVertices k) w,affineMap (prismSpaceVertices k) w),
    (affineMap (prismTimeVertices k)).continuous.prodMk
      (affineMap (prismSpaceVertices k)).continuous⟩

theorem prismAffine_vertex {n : ℕ} (k : Fin (n+1)) (j : Fin (n+2)) :
    prismAffine k (StdSimplex.single (R := ℝ) j) =
      (prismTimeVertices k j,prismSpaceVertices k j) := by
  apply Prod.ext
  · exact affine_vertex (prismTimeVertices k) j
  · exact affine_vertex (prismSpaceVertices k) j

def prismRep {X Y : TopCat} {m n : ℕ} (H : C(Δ 1 × X,Y)) (σ : C(Δ m,X))
    (ts : Fin (n+1) → Δ 1) (xs : Fin (n+1) → Δ m) : C(Δ n,Y) :=
  H.comp ⟨fun w => (affineMap ts w,σ (affineMap xs w)),
    (affineMap ts).continuous.prodMk (σ.continuous.comp (affineMap xs).continuous)⟩

theorem prismRep_face {X Y : TopCat} {m n : ℕ} (H : C(Δ 1 × X,Y)) (σ : C(Δ m,X))
    (ts : Fin (n+2) → Δ 1) (xs : Fin (n+2) → Δ m) (j : Fin (n+2)) :
    (prismRep H σ ts xs).comp (faceEmbedding j) =
      prismRep H σ (deleteVertex ts j) (deleteVertex xs j) := by
  ext w : 1
  change H (affineMap ts (faceEmbedding j w),σ (affineMap xs (faceEmbedding j w))) =
    H (affineMap (deleteVertex ts j) w,σ (affineMap (deleteVertex xs j) w))
  exact congrArg H (Prod.ext
    (congrArg (fun f : C(Δ n,Δ 1) => f w) (affine_face ts j))
    (congrArg (fun f : C(Δ n,Δ m) => σ (f w)) (affine_face xs j)))

def singularRep {X : TopCat} {n : ℕ} (s : SingularSimplex X n) : C(Δ n,X) :=
  TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s

def ofSingularRep {X : TopCat} {n : ℕ} (σ : C(Δ n,X)) : SingularSimplex X n :=
  (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n))).symm σ

theorem singularRep_ofRep {X : TopCat} {n : ℕ} (σ : C(Δ n,X)) :
    singularRep (ofSingularRep σ) = σ := Equiv.apply_symm_apply _ _

def prismSimplex {X Y : TopCat} {n : ℕ} (H : C(Δ 1 × X,Y))
    (s : SingularSimplex X n) (k : Fin (n+1)) : SingularSimplex Y (n+1) :=
  ofSingularRep (prismRep H (singularRep s) (prismTimeVertices k) (prismSpaceVertices k))

theorem prismSimplex_face {X Y : TopCat} {n : ℕ} (H : C(Δ 1 × X,Y))
    (s : SingularSimplex X n) (k : Fin (n+1)) (j : Fin (n+2)) :
    (singularSet Y).δ j (prismSimplex H s k) =
      ofSingularRep (prismRep H (singularRep s)
        (deleteVertex (prismTimeVertices k) j) (deleteVertex (prismSpaceVertices k) j)) := by
  rw [← representativeFace_eq_delta]
  change ofSingularRep ((singularRep (ofSingularRep (prismRep H (singularRep s)
    (prismTimeVertices k) (prismSpaceVertices k)))).comp (faceEmbedding j)) = _
  rw [singularRep_ofRep,prismRep_face]

-- Qualification boundary: signed chain reindexing, pair support and quotient descent.
#print axioms diagonal_time_vertices
#print axioms diagonal_space_vertices
#print axioms bottom_side_time_vertices
#print axioms bottom_side_space_vertices
#print axioms top_side_time_vertices
#print axioms top_side_space_vertices
#print axioms top_endpoint_time_vertices
#print axioms top_endpoint_space_vertices
#print axioms bottom_endpoint_time_vertices
#print axioms bottom_endpoint_space_vertices
#print axioms prismAffine_vertex
#print axioms prismRep_face
#print axioms prismSimplex_face
end
end WST.Hodge.GeneralPrismAffine

import HodgeGeneralPrismAffine

/-! Arbitrary-degree actual singular prism faces: endpoint, common
diagonal, and lower/upper side prisms on actual singular faces. -/
namespace WST.Hodge.GeneralPrismFaces
open CategoryTheory Convexity AlgebraicTopology
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.GeneralPrismAffine
noncomputable section

abbrev time0 : Δ 1 := StdSimplex.single 0
abbrev time1 : Δ 1 := StdSimplex.single 1

theorem affine_single_id {n : ℕ} (w : Δ n) :
    affineMap (fun i : Fin (n+1) => StdSimplex.single i) w = w := by
  apply StdSimplex.ext
  ext j
  change (iConvexComb w (fun i : Fin (n+1) => StdSimplex.single i)).weights j = w.weights j
  rw [affine_coord]
  simp [Finsupp.single_apply, mul_ite]

theorem affine_const_time {n : ℕ} (t : Δ 1) (w : Δ n) :
    affineMap (fun _ : Fin (n+1) => t) w = t := by
  exact iConvexComb_const w t

theorem affine_single_map {m n : ℕ} (f : Fin (n+1) → Fin (m+1)) (w : Δ n) :
    affineMap (fun i => StdSimplex.single (f i)) w = StdSimplex.map f w := by
  change iConvexComb w (fun i => StdSimplex.single (f i)) = StdSimplex.map f w
  rw [← iConvexComb_map w f (fun j => StdSimplex.single j)]
  exact affine_single_id (StdSimplex.map f w)

theorem simplex_map_comp {l m n : ℕ} (f : Fin (n+1) → Fin (m+1))
    (g : Fin (m+1) → Fin (l+1)) (w : Δ n) :
    StdSimplex.map (fun j => g (f j)) w = StdSimplex.map g (StdSimplex.map f w) := by
  calc
    _ = affineMap (fun j => StdSimplex.single (g (f j))) w :=
      (affine_single_map (fun j => g (f j)) w).symm
    _ = affineMap (fun j => StdSimplex.single (g j)) (StdSimplex.map f w) :=
      (iConvexComb_map w f (fun j => StdSimplex.single (g j))).symm
    _ = _ := affine_single_map g (StdSimplex.map f w)

def endpoint {X Y : TopCat} (H : C(Δ 1 × X,Y)) (t : Δ 1) : X ⟶ Y :=
  TopCat.ofHom (H.comp ⟨fun x => (t,x),continuous_const.prodMk continuous_id⟩)

theorem singularRep_map {X Y : TopCat} {n : ℕ} (f : X ⟶ Y) (s : SingularSimplex X n) :
    singularRep ((TopCat.toSSet.map f).app (Opposite.op (SimplexCategory.mk n)) s) =
      f.hom.comp (singularRep s) := by
  rfl

theorem prism_top_face {X Y : TopCat} {n : ℕ} (H : C(Δ 1 × X,Y)) (s : SingularSimplex X n) :
    (singularSet Y).δ 0 (prismSimplex H s 0) =
      (TopCat.toSSet.map (endpoint H time1)).app (Opposite.op (SimplexCategory.mk n)) s := by
  rw [prismSimplex_face,top_endpoint_time_vertices,top_endpoint_space_vertices]
  apply (TopCat.toSSetObjEquiv Y (Opposite.op (SimplexCategory.mk n))).injective
  change singularRep (ofSingularRep _) = singularRep _
  rw [singularRep_ofRep,singularRep_map]
  ext w : 1
  change H (affineMap (fun _ : Fin (n+1) => time1) w,
    singularRep s (affineMap (fun i : Fin (n+1) => StdSimplex.single i) w)) =
      H (time1,singularRep s w)
  rw [affine_const_time,affine_single_id]

theorem prism_bottom_face {X Y : TopCat} {n : ℕ} (H : C(Δ 1 × X,Y)) (s : SingularSimplex X n) :
    (singularSet Y).δ (Fin.last (n+1)) (prismSimplex H s (Fin.last n)) =
      (TopCat.toSSet.map (endpoint H time0)).app (Opposite.op (SimplexCategory.mk n)) s := by
  rw [prismSimplex_face,bottom_endpoint_time_vertices,bottom_endpoint_space_vertices]
  apply (TopCat.toSSetObjEquiv Y (Opposite.op (SimplexCategory.mk n))).injective
  change singularRep (ofSingularRep _) = singularRep _
  rw [singularRep_ofRep,singularRep_map]
  ext w : 1
  change H (affineMap (fun _ : Fin (n+1) => time0) w,
    singularRep s (affineMap (fun i : Fin (n+1) => StdSimplex.single i) w)) =
      H (time0,singularRep s w)
  rw [affine_const_time,affine_single_id]

theorem prism_diagonal_face {X Y : TopCat} {n : ℕ} (H : C(Δ 1 × X,Y)) (s : SingularSimplex X n)
    (k : Fin (n+1)) (hk : 0 < k.val) :
    (singularSet Y).δ k.castSucc (prismSimplex H s k) =
      (singularSet Y).δ k.castSucc (prismSimplex H s (previousSplit k)) := by
  rw [prismSimplex_face,prismSimplex_face,diagonal_time_vertices k hk,diagonal_space_vertices k hk]

theorem singularRep_face {X : TopCat} {n : ℕ} (s : SingularSimplex X (n+1)) (i : Fin (n+2)) :
    singularRep ((singularSet X).δ i s) = (singularRep s).comp (faceEmbedding i) := by
  rw [← representativeFace_eq_delta]
  exact singularRep_ofRep ((singularRep s).comp (faceEmbedding i))

theorem prism_bottom_side_face {X Y : TopCat} {n : ℕ} (H : C(Δ 1 × X,Y)) (s : SingularSimplex X (n+1))
    (k : Fin (n+2)) (i : Fin (n+3)) (h : i.val < k.val) :
    (singularSet Y).δ i (prismSimplex H s k) =
      prismSimplex H ((singularSet X).δ (bottomFaceIndex k i h) s) (bottomSplit k i h) := by
  rw [prismSimplex_face,bottom_side_time_vertices k i h,bottom_side_space_vertices k i h]
  unfold prismSimplex
  congr 1
  ext w : 1
  rw [singularRep_face]
  change H (affineMap (prismTimeVertices (bottomSplit k i h)) w,
    singularRep s (affineMap (fun j => StdSimplex.single
      ((bottomFaceIndex k i h).succAbove (prismSpaceIndex (bottomSplit k i h) j))) w)) =
    H (affineMap (prismTimeVertices (bottomSplit k i h)) w,
      singularRep s (StdSimplex.map (bottomFaceIndex k i h).succAbove
        (affineMap (prismSpaceVertices (bottomSplit k i h)) w)))
  rw [affine_single_map]
  change H (_,singularRep s (StdSimplex.map
    (fun j => (bottomFaceIndex k i h).succAbove (prismSpaceIndex (bottomSplit k i h) j)) w)) =
    H (_,singularRep s (StdSimplex.map (bottomFaceIndex k i h).succAbove
      (affineMap (prismSpaceVertices (bottomSplit k i h)) w)))
  unfold prismSpaceVertices
  rw [affine_single_map,simplex_map_comp]

theorem prism_top_side_face {X Y : TopCat} {n : ℕ} (H : C(Δ 1 × X,Y)) (s : SingularSimplex X (n+1))
    (k : Fin (n+2)) (i : Fin (n+3)) (h : k.val+1 < i.val) :
    (singularSet Y).δ i (prismSimplex H s k) =
      prismSimplex H ((singularSet X).δ (topFaceIndex k i h) s) (topSplit k i h) := by
  rw [prismSimplex_face,top_side_time_vertices k i h,top_side_space_vertices k i h]
  unfold prismSimplex
  congr 1
  ext w : 1
  rw [singularRep_face]
  change H (affineMap (prismTimeVertices (topSplit k i h)) w,
    singularRep s (affineMap (fun j => StdSimplex.single
      ((topFaceIndex k i h).succAbove (prismSpaceIndex (topSplit k i h) j))) w)) =
    H (affineMap (prismTimeVertices (topSplit k i h)) w,
      singularRep s (StdSimplex.map (topFaceIndex k i h).succAbove
        (affineMap (prismSpaceVertices (topSplit k i h)) w)))
  rw [affine_single_map]
  unfold prismSpaceVertices
  rw [affine_single_map,simplex_map_comp]

#print axioms affine_single_id
#print axioms affine_single_map
#print axioms singularRep_map
#print axioms prism_top_face
#print axioms prism_bottom_face
#print axioms prism_diagonal_face
#print axioms prism_bottom_side_face
#print axioms prism_top_side_face
end
end WST.Hodge.GeneralPrismFaces

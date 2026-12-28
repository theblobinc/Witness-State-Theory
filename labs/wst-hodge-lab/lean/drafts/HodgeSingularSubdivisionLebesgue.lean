import HodgeSingularSubdivisionPowers
import HodgeSingularSubdivisionNaturality
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.MetricSpace.Pseudo.Pi
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.Order.Compact
import Mathlib.Algebra.Order.Archimedean.Basic

/-! Actual finite-coordinate model of the real standard simplex,
compactness and a positive Lebesgue number for open pullback covers.
The bound is applied to every actual PathIndex summand of the
qualified N-fold singular subdivision expansion. Also actual
subspace lift for a singular simplex with image inside a set.
Finite ambient chain support, quotient nilpotence and excision remain. -/

namespace WST.Hodge.SingularSubdivisionLebesgue
open CategoryTheory AlgebraicTopology Convexity Set Metric
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.AffineSubdivision WST.Hodge.AffineSubdivisionMesh
open WST.Hodge.SingularSubdivisionMap WST.Hodge.SingularSubdivisionPowers
open WST.Hodge.SingularSubdivisionNaturality WST.Hodge.RelativeSingularCohomology
noncomputable section

/-- The actual finite real-weight coordinate vector. -/
def coords (n : ℕ) (w : Δ n) : Fin (n+1) → ℝ := fun i => w.weights i

abbrev coordRange (n : ℕ) : Set (Fin (n+1) → ℝ) := Set.range (coords n)
abbrev CoordModel (n : ℕ) := ↥(coordRange n)

/-- The actual topology of Mathlib's standard simplex agrees with its
weight-coordinate image, with the finite real product's topology. -/
def coordsHomeo (n : ℕ) : Δ n ≃ₜ CoordModel n :=
  (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n+1))).toHomeomorph

lemma coordsHomeo_coe (n : ℕ) (w : Δ n) :
    ((coordsHomeo n w : CoordModel n) : Fin (n+1) → ℝ) = coords n w := rfl

/-- The actual coordinate image is a closed subset of the compact
finite product of unit intervals. -/
theorem compactCoordRange (n : ℕ) : IsCompact (coordRange n) := by
  have hK : IsCompact (Set.pi Set.univ (fun _ : Fin (n+1) => Set.Icc (0:ℝ) 1)) :=
    isCompact_univ_pi (fun _ => isCompact_Icc)
  have hc : IsClosed (coordRange n) :=
    (StdSimplex.isClosedEmbedding_toFun_comp_weights ℝ (Fin (n+1))).isClosed_range
  apply hK.of_isClosed_subset hc
  rintro y ⟨w,rfl⟩
  intro i _
  exact ⟨w.weights_nonneg i, w.weights_apply_le_one i⟩

instance coordModelCompact (n : ℕ) : CompactSpace (CoordModel n) :=
  isCompact_iff_compactSpace.mp (compactCoordRange n)

/-- A quantitative Lebesgue number stated directly in the actual
simplex's barycentric coordinates. The metric used on CoordModel
is the finite-coordinate sup metric; no topology is changed on Δ. -/
theorem coordinateLebesgue {n : ℕ} {ι : Type*} (C : ι → Set (Δ n))
    (hopen : ∀ i, IsOpen (C i)) (hcover : Set.univ ⊆ ⋃ i, C i) :
    ∃ δ > (0 : ℝ), ∀ a : Δ n, ∃ i : ι, ∀ b : Δ n,
      (∀ k : Fin (n+1), |b.weights k - a.weights k| < δ) → b ∈ C i := by
  let V : ι → Set (CoordModel n) := fun i => (coordsHomeo n).symm ⁻¹' C i
  have hv : ∀ i, IsOpen (V i) := fun i =>
    (hopen i).preimage (coordsHomeo n).symm.continuous
  have hc : (Set.univ : Set (CoordModel n)) ⊆ ⋃ i, V i := by
    intro x _
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp (hcover (Set.mem_univ ((coordsHomeo n).symm x)))
    exact Set.mem_iUnion.mpr ⟨i,hi⟩
  obtain ⟨δ,hδ,hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ hv hc
  refine ⟨δ,hδ,fun a => ?_⟩
  obtain ⟨i,hi⟩ := hball (coordsHomeo n a) (Set.mem_univ _)
  refine ⟨i,fun b hb => ?_⟩
  have hd : dist (coordsHomeo n b) (coordsHomeo n a) < δ := by
    change dist (coords n b) (coords n a) < δ
    apply (dist_pi_lt_iff hδ).2
    intro k
    simpa [coords, Real.dist_eq] using hb k
  have hm := hi (Metric.mem_ball.mpr hd)
  change (coordsHomeo n).symm (coordsHomeo n b) ∈ C i at hm
  simpa using hm

/-- Every affine path piece of a sufficiently high subdivision of a
genuine continuous singular simplex maps inside one open cover
member. The same iteration count works simultaneously for ALL
indices in the qualified explicit PathIndex expansion. -/
theorem canonical_paths_small {n : ℕ} {X : TopCat.{0}} {ι : Type*}
    (σ : C(Δ n, X)) (U : ι → Set X)
    (hopen : ∀ i, IsOpen (U i)) (hcover : Set.univ ⊆ ⋃ i, U i) :
    ∃ N : ℕ, ∀ p : PathIndex n N, ∃ i : ι,
      Set.range (realized σ (pathTuple n n N (canonicalVertices n) p)) ⊆ U i := by
  let C : ι → Set (Δ n) := fun i => σ ⁻¹' U i
  have hc₁ : ∀ i, IsOpen (C i) := fun i => (hopen i).preimage σ.continuous
  have hc₂ : (Set.univ : Set (Δ n)) ⊆ ⋃ i, C i := by
    intro w _
    obtain ⟨i,hi⟩ := Set.mem_iUnion.mp (hcover (Set.mem_univ (σ w)))
    exact Set.mem_iUnion.mpr ⟨i,hi⟩
  obtain ⟨δ,hδ,hL⟩ := coordinateLebesgue C hc₁ hc₂
  obtain ⟨N,hN⟩ := exists_pow_lt_of_lt_one hδ (meshFactor_lt_one n)
  refine ⟨N,fun p => ?_⟩
  let v := pathTuple n n N (canonicalVertices n) p
  let a := affineMap v (canonicalVertices n 0)
  obtain ⟨i,hi⟩ := hL a
  refine ⟨i,?_⟩
  rintro y ⟨w,rfl⟩
  change σ (affineMap v w) ∈ U i
  exact hi (affineMap v w) (fun k =>
    (canonical_path_image_mesh n N p w (canonicalVertices n 0) k).trans_lt hN)

/-- Actual continuous image containment yields an actual subspace
singular lift; the inclusion is the original topology-carrying map. -/
theorem singular_lift_of_image {n : ℕ} {X : TopCat.{0}}
    (s : SingularSimplex X n) (B : Set X)
    (h : Set.range (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s) ⊆ B) :
    ∃ t : SingularSimplex (TopCat.of B) n, postSingular (inclusion X B) t = s := by
  let σ := TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s
  let τ : C(Δ n, TopCat.of B) :=
    { toFun := fun w => ⟨σ w, h ⟨w,rfl⟩⟩
      continuous_toFun := σ.continuous.subtype_mk _ }
  let t := (TopCat.toSSetObjEquiv (TopCat.of B) (Opposite.op (SimplexCategory.mk n))).symm τ
  refine ⟨t,?_⟩
  apply (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n))).injective
  rw [postSingular_rep]
  change (inclusion X B).hom.comp
    (TopCat.toSSetObjEquiv (TopCat.of B) (Opposite.op (SimplexCategory.mk n)) t) = σ
  rw [show TopCat.toSSetObjEquiv (TopCat.of B) (Opposite.op (SimplexCategory.mk n)) t = τ
    from Equiv.apply_symm_apply _ _]
  ext w : 1
  rfl

/-- The actual singular generator expansion has subspace lifts for
every path term after one common finite subdivision count. -/
theorem singular_paths_lift {n : ℕ} {X : TopCat.{0}} {ι : Type*}
    (s : SingularSimplex X n) (U : ι → Set X)
    (hopen : ∀ i, IsOpen (U i)) (hcover : Set.univ ⊆ ⋃ i, U i) :
    ∃ N : ℕ, ∀ p : PathIndex n N, ∃ i : ι,
      ∃ t : SingularSimplex (TopCat.of (U i)) n,
        postSingular (inclusion X (U i)) t =
          realizeSingular
            (TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s)
            (pathTuple n n N (canonicalVertices n) p) := by
  let σ := TopCat.toSSetObjEquiv X (Opposite.op (SimplexCategory.mk n)) s
  obtain ⟨N,hN⟩ := canonical_paths_small σ U hopen hcover
  refine ⟨N,fun p => ?_⟩
  obtain ⟨i,hi⟩ := hN p
  refine ⟨i,?_⟩
  apply singular_lift_of_image
  rw [realizeSingular_rep]
  exact hi

#print axioms coordsHomeo_coe
#print axioms compactCoordRange
#print axioms coordModelCompact
#print axioms coordinateLebesgue
#print axioms canonical_paths_small
#print axioms singular_lift_of_image
#print axioms singular_paths_lift

end
end WST.Hodge.SingularSubdivisionLebesgue

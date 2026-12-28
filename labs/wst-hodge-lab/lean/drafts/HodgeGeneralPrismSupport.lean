import HodgeGeneralPrismHomotopy

/-! Actual arbitrary homotopy preserving a marked subspace induces
a prism on the actual relative chain quotient: support, naturality,
degreewise quotient descent. -/
namespace WST.Hodge.GeneralPrismSupport
open CategoryTheory Limits AlgebraicTopology Convexity
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativeSimplexCycle
open WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.GeneralPrismAffine WST.Hodge.GeneralPrismFaces
open WST.Hodge.GeneralPrismGenerator WST.Hodge.GeneralPrismOperator
open WST.Hodge.GeneralPrismHomotopy
open Set Finset
noncomputable section

variable {X Y : TopCat.{0}} {A : Set X} {B : Set Y}
variable (H : C(Δ 1 × X,Y))
variable (h : ∀ (t : Δ 1) (x : X), x ∈ A → H (t,x) ∈ B)

def restrictedHomotopy : C(Δ 1 × TopCat.of A, TopCat.of B) where
  toFun z := ⟨H (z.1,z.2.val), h z.1 z.2.val z.2.property⟩
  continuous_toFun := (H.continuous.comp
    (continuous_fst.prodMk (continuous_subtype_val.comp continuous_snd))).subtype_mk _

theorem prism_subspace_simplex {n : ℕ} (s : SingularSimplex (TopCat.of A) n) (k : Fin (n+1)) :
    (TopCat.toSSet.map (inclusion Y B)).app (Opposite.op (SimplexCategory.mk (n+1)))
      (prismSimplex (restrictedHomotopy H h) s k) =
      prismSimplex H ((TopCat.toSSet.map (inclusion X A)).app (Opposite.op (SimplexCategory.mk n)) s) k := by
  apply (TopCat.toSSetObjEquiv Y (Opposite.op (SimplexCategory.mk (n+1)))).injective
  change singularRep ((TopCat.toSSet.map (inclusion Y B)).app _
    (ofSingularRep (prismRep (restrictedHomotopy H h) (singularRep s)
      (prismTimeVertices k) (prismSpaceVertices k)))) =
    singularRep (ofSingularRep (prismRep H (singularRep ((TopCat.toSSet.map (inclusion X A)).app _ s))
      (prismTimeVertices k) (prismSpaceVertices k)))
  rw [singularRep_map,singularRep_ofRep,singularRep_ofRep,singularRep_map]
  ext w : 1
  rfl

theorem prism_inclusion_natural (n : ℕ) :
    prismOp (restrictedHomotopy H h) n ≫ inc Y B (n+1) =
      inc X A n ≫ prismOp H n := by
  apply SSet.chainComplex_hom_ext
  intro s
  change absGen s ≫ (prismOp (restrictedHomotopy H h) n ≫ inc Y B (n+1)) =
    absGen s ≫ (inc X A n ≫ prismOp H n)
  rw [← Category.assoc,absGen_prism,← Category.assoc]
  change prismGen (restrictedHomotopy H h) s ≫ (singularF.map (inclusion Y B)).f (n+1) =
    (absGen s ≫ (singularF.map (inclusion X A)).f n) ≫ prismOp H n
  rw [absGen_map,absGen_prism]
  unfold prismGen
  rw [Preadditive.sum_comp]
  apply sum_congr rfl
  intro k hk
  rw [Preadditive.zsmul_comp,absGen_map,prism_subspace_simplex H h]

include h in
theorem prism_image_preserved (n : ℕ) :
    imageSub X A n ≤ (imageSub Y B (n+1)).comap (prismOp H n).hom := by
  rintro z ⟨x,rfl⟩
  exact ⟨prismOp (restrictedHomotopy H h) n x,
    congrArg (fun f : (subC X A).X n ⟶ (absC Y).X (n+1) => f x)
      (prism_inclusion_natural H h n)⟩


#print axioms prism_subspace_simplex
#print axioms prism_inclusion_natural
#print axioms prism_image_preserved
end
end WST.Hodge.GeneralPrismSupport

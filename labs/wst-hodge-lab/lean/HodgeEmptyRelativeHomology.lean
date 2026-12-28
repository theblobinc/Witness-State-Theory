import HodgeRelativeSimplexCycle

/-! The actual integral singular relative complex for empty subspace
is canonically the actual absolute singular complex. This supplies
the final absolute homology interpretation of whole-space support. -/
namespace WST.Hodge.EmptyRelativeHomology
open CategoryTheory CategoryTheory.Limits AlgebraicTopology Convexity
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.RelativeSimplexCycle
noncomputable section

variable (X : TopCat.{0})

theorem empty_simplex_false (n : ℕ) (s : SingularSimplex (TopCat.of (∅ : Set X)) n) : False := by
  let f := TopCat.toSSetObjEquiv (TopCat.of (∅ : Set X)) (Opposite.op (SimplexCategory.mk n)) s
  let p : Δ n := StdSimplex.single (R := ℝ) 0
  exact (f p).property

theorem empty_inc_zero (n : ℕ) : inc X (∅ : Set X) n = 0 := by
  apply SSet.chainComplex_hom_ext
  intro s
  exact False.elim (empty_simplex_false X n s)

theorem empty_image (n : ℕ) : imageSub X (∅ : Set X) n = ⊥ := by
  change LinearMap.range (inc X (∅ : Set X) n).hom = ⊥
  rw [show (inc X (∅ : Set X) n).hom = 0 by rw [empty_inc_zero]; rfl]
  exact LinearMap.range_zero

local instance relMod (n : ℕ) : Module ℤ (relChains X (∅ : Set X) n) :=
  Submodule.Quotient.module (imageSub X (∅ : Set X) n)

def emptyInverseDegree (n : ℕ) :
    relChains X (∅ : Set X) n →ₗ[ℤ] (absC X).X n :=
  (imageSub X (∅ : Set X) n).liftQ LinearMap.id (by rw [empty_image]; exact bot_le)

theorem emptyInverse_mkQ (n : ℕ) (c : (absC X).X n) :
    emptyInverseDegree X n ((imageSub X (∅ : Set X) n).mkQ c) = c := rfl

def emptyInverseChains : relativeComplex X (∅ : Set X) ⟶ absC X where
  f n := ModuleCat.ofHom (emptyInverseDegree X n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    obtain ⟨c,rfl⟩ := (imageSub X (∅ : Set X) i).mkQ_surjective x
    rfl

def absoluteRelativeEmptyIso : absC X ≅ relativeComplex X (∅ : Set X) where
  hom := projectionChains X ∅
  inv := emptyInverseChains X
  hom_inv_id := by
    apply HomologicalComplex.hom_f_injective
    funext n
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl
  inv_hom_id := by
    apply HomologicalComplex.hom_f_injective
    funext n
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    obtain ⟨c,rfl⟩ := (imageSub X (∅ : Set X) n).mkQ_surjective x
    rfl

def absoluteRelativeEmptyHomologyIso (n : ℕ) :
    (absC X).homology n ≅ relativeHomology X (∅ : Set X) n :=
  HomologicalComplex.homologyMapIso (absoluteRelativeEmptyIso X) n

theorem absolute_restrict_chain (A : Set X) :
    (absoluteRelativeEmptyIso X).hom ≫ tripleRightChains X ∅ A (Set.empty_subset A) =
      projectionChains X A := by
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

theorem absolute_restrict_homology (A : Set X) (n : ℕ) :
    (absoluteRelativeEmptyHomologyIso X n).hom ≫
      HomologicalComplex.homologyMap (tripleRightChains X ∅ A (Set.empty_subset A)) n =
      HomologicalComplex.homologyMap (projectionChains X A) n := by
  change HomologicalComplex.homologyMap (absoluteRelativeEmptyIso X).hom n ≫ _ = _
  rw [← HomologicalComplex.homologyMap_comp,absolute_restrict_chain]

#print axioms empty_simplex_false
#print axioms empty_inc_zero
#print axioms empty_image
#print axioms emptyInverseDegree
#print axioms emptyInverse_mkQ
#print axioms emptyInverseChains
#print axioms absoluteRelativeEmptyIso
#print axioms absoluteRelativeEmptyHomologyIso
#print axioms absolute_restrict_chain
#print axioms absolute_restrict_homology
end
end WST.Hodge.EmptyRelativeHomology

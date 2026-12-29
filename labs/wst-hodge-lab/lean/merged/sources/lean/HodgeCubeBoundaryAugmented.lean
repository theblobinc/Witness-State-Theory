import HodgeSphereZeroReduced

/-! Actual augmented chain and homology equivalences induced by genuine
homeomorphisms, specialized to the boundary of every positive-dimensional
cube and its Euclidean sphere model. No rank is assumed or asserted. -/
namespace WST.Hodge.CubeBoundaryAugmented
open CategoryTheory
open WST.Hodge.CubeRadialPair WST.Hodge.CubeEuclideanSphere
open WST.Hodge.AugmentedSingularComplex WST.Hodge.SphereZeroReduced
noncomputable section

def homeoTo {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : TopCat.of X ⟶ TopCat.of Y :=
  TopCat.ofHom ⟨e,e.continuous_toFun⟩

theorem homeo_comp_symm {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : homeoTo e ≫ homeoTo e.symm = 𝟙 (TopCat.of X) := by
  ext x : 1
  exact e.symm_apply_apply x

theorem homeo_symm_comp {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : homeoTo e.symm ≫ homeoTo e = 𝟙 (TopCat.of Y) := by
  ext y : 1
  exact e.apply_symm_apply y

def augmentedHomeoIso {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : augmented (TopCat.of X) ≅ augmented (TopCat.of Y) where
  hom := augMap (homeoTo e)
  inv := augMap (homeoTo e.symm)
  hom_inv_id := by
    rw [← actual_aug_comp,homeo_comp_symm,actual_aug_id]
  inv_hom_id := by
    rw [← actual_aug_comp,homeo_symm_comp,actual_aug_id]

def cubeBoundaryAugmentedIso (n : ℕ) :
    augmented (TopCat.of (cubeBoundary (n+1))) ≅ augmented (TopCat.of (euclideanSphere n)) :=
  augmentedHomeoIso (cubeBoundaryEuclideanHomeomorph n)

def cubeBoundaryReducedIso (n k : ℕ) :
    (augmented (TopCat.of (cubeBoundary (n+1)))).homology k ≅
      (augmented (TopCat.of (euclideanSphere n))).homology k :=
  HomologicalComplex.homologyMapIso (cubeBoundaryAugmentedIso n) k

def cubeBoundaryReducedEquiv (n k : ℕ) :
    (augmented (TopCat.of (cubeBoundary (n+1)))).homology k ≃ₗ[ℤ]
      (augmented (TopCat.of (euclideanSphere n))).homology k :=
  moduleIsoLinear (cubeBoundaryReducedIso n k)

#print axioms homeo_comp_symm
#print axioms homeo_symm_comp
#print axioms augmentedHomeoIso
#print axioms cubeBoundaryAugmentedIso
#print axioms cubeBoundaryReducedIso
#print axioms cubeBoundaryReducedEquiv
end
end WST.Hodge.CubeBoundaryAugmented

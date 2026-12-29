import HodgeSphereZeroModel
import HodgeAugmentedSingularComplex

/-! The actual augmented singular homology in degree 1 (reduced
degree-zero homology) of the two-point standard interval boundary
and the zero sphere. The signed ordered boundary difference is an
actual generator, not an assumed rank; higher spheres are separate. -/

namespace WST.Hodge.SphereZeroReduced
open CategoryTheory Limits AlgebraicTopology
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativeSimplexCycle
open WST.Hodge.IntervalBoundary WST.Hodge.RelativeIntervalConnecting
open WST.Hodge.SphereZeroModel
open WST.Hodge.AugmentedSingularComplex
noncomputable section

abbrev D := augmented BTop

theorem boundary_augmentation_eq :
    WST.Hodge.AugmentedSingularComplex.augmentation BTop =
      ModuleCat.ofHom WST.Hodge.IntervalBoundary.augmentation := by
  apply SSet.chainComplex_hom_ext
  intro s
  change absGen s ≫ WST.Hodge.AugmentedSingularComplex.augmentation BTop =
    absGen s ≫ ModuleCat.ofHom WST.Hodge.IntervalBoundary.augmentation
  ext z
  change WST.Hodge.AugmentedSingularComplex.augmentation BTop (absGen s 1) =
    WST.Hodge.IntervalBoundary.augmentation (absGen s 1)
  have h₁ : WST.Hodge.AugmentedSingularComplex.augmentation BTop (absGen s 1) = 1 :=
    augmentation_generator BTop s
  have h₂ := congrArg (fun f : Coeff ⟶ Coeff => f 1) (boundaryAug_gen s)
  exact h₁.trans h₂.symm

theorem boundary_aug_d21_zero : D.d 2 1 = 0 := by
  rw [augD_succ_succ]
  exact boundary_d10_zero

def orderedGenerator : Coeff ⟶ D.X 1 :=
  absGen (vertexSimplex 1) - absGen (vertexSimplex 0)

theorem orderedGenerator_one : orderedGenerator 1 = orderedBoundary := by
  rw [orderedBoundary,face_zero_is_vertex_one,face_one_is_vertex_zero]
  rfl

theorem orderedGenerator_cycle : orderedGenerator ≫ D.d 1 0 = 0 := by
  rw [augD_one_zero,boundary_augmentation_eq]
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro a
  change WST.Hodge.IntervalBoundary.augmentation
    (absGen (vertexSimplex 1) a - absGen (vertexSimplex 0) a) = 0
  have h₁ : WST.Hodge.IntervalBoundary.augmentation (absGen (vertexSimplex 1) a) = a :=
    congrArg (fun f : Coeff ⟶ Coeff => f a) (boundaryAug_gen (vertexSimplex 1))
  have h₀ : WST.Hodge.IntervalBoundary.augmentation (absGen (vertexSimplex 0) a) = a :=
    congrArg (fun f : Coeff ⟶ Coeff => f a) (boundaryAug_gen (vertexSimplex 0))
  rw [map_sub,h₁,h₀,sub_self]

def orderedCycleMap : Coeff ⟶ D.cycles 1 :=
  D.liftCycles' orderedGenerator 0 (by rfl) orderedGenerator_cycle

theorem orderedCycleMap_beta : orderedCycleMap ≫ D.iCycles 1 = orderedGenerator := by
  unfold orderedCycleMap
  apply HomologicalComplex.liftCycles_i

def orderedCycle : D.cycles 1 := orderedCycleMap 1

theorem orderedCycle_inclusion : D.iCycles 1 orderedCycle = orderedBoundary := by
  have h := congrArg (fun f : Coeff ⟶ D.X 1 => f 1) orderedCycleMap_beta
  exact h.trans orderedGenerator_one

theorem cycles_are_aug_zero (x : D.cycles 1) :
    WST.Hodge.IntervalBoundary.augmentation (D.iCycles 1 x) = 0 := by
  have h := congrArg (fun f : D.cycles 1 ⟶ D.X 0 => f x) (D.iCycles_d 1 0)
  change D.d 1 0 (D.iCycles 1 x) = 0 at h
  rw [augD_one_zero,boundary_augmentation_eq] at h
  exact h

def cycleEval : D.cycles 1 →ₗ[ℤ] ℤ :=
  (coeffAt 1).hom.comp (D.iCycles 1).hom

theorem orderedCycle_eval : cycleEval orderedCycle = 1 := by
  change (encode0 (D.iCycles 1 orderedCycle)).2 = 1
  rw [orderedCycle_inclusion,orderedBoundary_encode]

theorem cycle_generator (x : D.cycles 1) :
    ∃ k : ℤ, x = k • orderedCycle := by
  obtain ⟨k,hk⟩ := augmentation_kernel_generator (D.iCycles 1 x) (cycles_are_aug_zero x)
  refine ⟨k,?_⟩
  apply (ModuleCat.mono_iff_injective (D.iCycles 1)).mp inferInstance
  rw [map_zsmul,orderedCycle_inclusion]
  exact hk

theorem cycleEval_multiple (k : ℤ) : cycleEval (k • orderedCycle) = k := by
  rw [map_zsmul,orderedCycle_eval]
  simp

theorem cycleEval_bijective : Function.Bijective cycleEval := by
  constructor
  · intro x y h
    obtain ⟨k,rfl⟩ := cycle_generator x
    obtain ⟨l,rfl⟩ := cycle_generator y
    rw [cycleEval_multiple,cycleEval_multiple] at h
    rw [h]
  · intro k
    exact ⟨k • orderedCycle,cycleEval_multiple k⟩

def boundaryCycleEquiv : D.cycles 1 ≃ₗ[ℤ] ℤ :=
  LinearEquiv.ofBijective cycleEval cycleEval_bijective

def boundaryHomologyIso : D.cycles 1 ≅ D.homology 1 :=
  D.isoHomologyπ 2 1
    ((ComplexShape.down ℕ).prev_eq' (show (ComplexShape.down ℕ).Rel 2 1 from rfl))
    boundary_aug_d21_zero

def moduleIsoLinear {M N : ModuleCat.{0} ℤ} (e : M ≅ N) : M ≃ₗ[ℤ] N where
  toLinearMap := e.hom.hom
  invFun := e.inv
  left_inv := fun x => congrArg (fun f : M ⟶ M => f x) e.hom_inv_id
  right_inv := fun x => congrArg (fun f : N ⟶ N => f x) e.inv_hom_id

def boundaryReducedEquiv : D.homology 1 ≃ₗ[ℤ] ℤ :=
  (moduleIsoLinear boundaryHomologyIso.symm).trans boundaryCycleEquiv

def orderedClass : D.homology 1 := boundaryHomologyIso.hom orderedCycle

theorem orderedClass_eval : boundaryReducedEquiv orderedClass = 1 := by
  change cycleEval (boundaryHomologyIso.inv (boundaryHomologyIso.hom orderedCycle)) = 1
  have h : boundaryHomologyIso.inv (boundaryHomologyIso.hom orderedCycle) = orderedCycle :=
    congrArg (fun f : D.cycles 1 ⟶ D.cycles 1 => f orderedCycle)
      boundaryHomologyIso.hom_inv_id
  rw [h]
  exact orderedCycle_eval

def boundaryToSphere : BTop ⟶ S0Top :=
  TopCat.ofHom ⟨boundarySphereZeroHomeomorph,boundarySphereZeroHomeomorph.continuous_toFun⟩

def sphereToBoundary : S0Top ⟶ BTop :=
  TopCat.ofHom ⟨boundarySphereZeroHomeomorph.symm,boundarySphereZeroHomeomorph.continuous_invFun⟩

theorem boundary_sphere_inv : boundaryToSphere ≫ sphereToBoundary = 𝟙 _ := by
  ext x : 1
  exact boundarySphereZeroHomeomorph.symm_apply_apply x

theorem sphere_boundary_inv : sphereToBoundary ≫ boundaryToSphere = 𝟙 _ := by
  ext x : 1
  exact boundarySphereZeroHomeomorph.apply_symm_apply x

theorem actual_aug_id (X : TopCat.{0}) : augMap (𝟙 X) = 𝟙 (augmented X) := by
  apply HomologicalComplex.hom_f_injective
  funext n
  cases n with
  | zero => rfl
  | succ n =>
    change (singularF.map (𝟙 X)).f n = 𝟙 ((absC X).X n)
    rw [singularF.map_id]
    rfl

theorem actual_aug_comp {X Y Z : TopCat.{0}} (f : X ⟶ Y) (g : Y ⟶ Z) :
    augMap (f ≫ g) = augMap f ≫ augMap g := by
  apply HomologicalComplex.hom_f_injective
  funext n
  cases n with
  | zero =>
    change 𝟙 Coeff = 𝟙 Coeff ≫ 𝟙 Coeff
    simp
  | succ n =>
    change (singularF.map (f ≫ g)).f n = (singularF.map f ≫ singularF.map g).f n
    rw [singularF.map_comp]

def augmentedSphereIso : augmented BTop ≅ augmented S0Top where
  hom := augMap boundaryToSphere
  inv := augMap sphereToBoundary
  hom_inv_id := by
    rw [← actual_aug_comp,boundary_sphere_inv,actual_aug_id]
  inv_hom_id := by
    rw [← actual_aug_comp,sphere_boundary_inv,actual_aug_id]

def sphereReducedIso : D.homology 1 ≅ (augmented S0Top).homology 1 :=
  HomologicalComplex.homologyMapIso augmentedSphereIso 1

def sphereReducedEquiv : (augmented S0Top).homology 1 ≃ₗ[ℤ] ℤ :=
  (moduleIsoLinear sphereReducedIso.symm).trans boundaryReducedEquiv

def sphereOrderedClass : (augmented S0Top).homology 1 :=
  sphereReducedIso.hom orderedClass

theorem sphereOrderedClass_eval : sphereReducedEquiv sphereOrderedClass = 1 := by
  change boundaryReducedEquiv (sphereReducedIso.inv (sphereReducedIso.hom orderedClass)) = 1
  have h : sphereReducedIso.inv (sphereReducedIso.hom orderedClass) = orderedClass :=
    congrArg (fun f : D.homology 1 ⟶ D.homology 1 => f orderedClass)
      sphereReducedIso.hom_inv_id
  rw [h]
  exact orderedClass_eval

#print axioms boundary_augmentation_eq
#print axioms boundary_aug_d21_zero
#print axioms orderedGenerator_cycle
#print axioms orderedCycle_inclusion
#print axioms cycles_are_aug_zero
#print axioms orderedCycle_eval
#print axioms cycle_generator
#print axioms cycleEval_bijective
#print axioms boundaryReducedEquiv
#print axioms orderedClass_eval
#print axioms actual_aug_id
#print axioms actual_aug_comp
#print axioms augmentedSphereIso
#print axioms sphereReducedEquiv
#print axioms sphereOrderedClass_eval
end
end WST.Hodge.SphereZeroReduced

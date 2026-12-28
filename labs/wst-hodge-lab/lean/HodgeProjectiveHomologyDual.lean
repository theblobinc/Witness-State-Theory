import HodgeProjectiveHomologySplitting
import HodgeSmallRelativeIntegralCochains

/-! Bounded-below integral chain complexes with projective chain and
homology modules are homotopy equivalent to their actual homology
complex with zero differential. This avoids a general theorem asserting
infinite-rank PID submodules are free, and gives the actual dual
cohomology evaluation equivalence. -/
namespace WST.Hodge.ProjectiveHomologyDual
open CategoryTheory Limits
open WST.Hodge.ModuleCatConnecting WST.Hodge.ProjectiveHomologySplitting
open WST.Hodge.SmallRelativeIntegralCochains
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

variable (C : ZChain.{0})
variable (hC : ∀ n, Module.Projective ℤ (C.X n))
variable (hH : ∀ n, Module.Projective ℤ (C.homology n))

local instance boundaryModule (n : ℕ) : Module ℤ (B C n) := (B C n).module

include hH in
def homologySection (n : ℕ) : C.homology n ⟶ C.cycles n := by
  letI : Module.Projective ℤ (C.homology n) := hH n
  exact ModuleCat.ofHom (@sectionOfSurj (C.cycles n) (C.homology n) _ _ _ _ (hH n) (C.homologyπ n).hom (homologyπ_surjective C n))

theorem homologySection_spec (n : ℕ) : homologySection C hH n ≫ C.homologyπ n = 𝟙 _ := by
  letI := hH n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro z
  exact @sectionOfSurj_spec (C.cycles n) (C.homology n) _ _ _ _ (hH n) (C.homologyπ n).hom (homologyπ_surjective C n) z

include hH in
def boundaryProjector (n : ℕ) : C.cycles n →ₗ[ℤ] B C n :=
  (LinearMap.id - (homologySection C hH n).hom.comp (C.homologyπ n).hom).codRestrict _
    (fun z => by
      change C.homologyπ n (z-homologySection C hH n (C.homologyπ n z)) = 0
      rw [map_sub]
      have h := congrArg (fun f : C.homology n ⟶ C.homology n => f (C.homologyπ n z))
        (homologySection_spec C hH n)
      exact sub_eq_zero.mpr h.symm)

theorem boundaryProjector_val (n : ℕ) (z : C.cycles n) :
    (boundaryProjector C hH n z).val = z-homologySection C hH n (C.homologyπ n z) := rfl

def zeroHomologyComplex : ZChain.{0} where
  X n := C.homology n
  d _ _ := 0
  shape _ _ _ := rfl
  d_comp_d' _ _ _ _ _ := by simp

include hC hH in
def projectHomology : C ⟶ zeroHomologyComplex C where
  f n := cyclesRetraction C hC hH n ≫ C.homologyπ n
  comm' i j _ := by
    symm
    change C.d i j ≫ (cyclesRetraction C hC hH j ≫ C.homologyπ j) =
      (cyclesRetraction C hC hH i ≫ C.homologyπ i) ≫ 0
    rw [comp_zero,← C.toCycles_i i j,Category.assoc,
      ← Category.assoc (C.iCycles j),cyclesRetraction_id,Category.id_comp,
      C.toCycles_comp_homologyπ]

include hH in
def includeHomology : zeroHomologyComplex C ⟶ C where
  f n := homologySection C hH n ≫ C.iCycles n
  comm' i j _ := by
    symm
    change (0 : C.homology i ⟶ C.homology j) ≫
      (homologySection C hH j ≫ C.iCycles j) =
      (homologySection C hH i ≫ C.iCycles i) ≫ C.d i j
    rw [zero_comp,Category.assoc,C.iCycles_d,comp_zero]

theorem include_project :
    includeHomology C hH ≫ projectHomology C hC hH = 𝟙 _ := by
  apply HomologicalComplex.hom_f_injective
  funext n
  change (homologySection C hH n ≫ C.iCycles n) ≫
    (cyclesRetraction C hC hH n ≫ C.homologyπ n) = 𝟙 _
  rw [Category.assoc,← Category.assoc (C.iCycles n),cyclesRetraction_id,
    Category.id_comp,homologySection_spec]

include hC hH in
def hAt (n : ℕ) : C.X n ⟶ C.X (n+1) :=
  cyclesRetraction C hC hH n ≫ ModuleCat.ofHom
    ((boundarySection C n (projective_boundaries_all C hC hH n)).comp (boundaryProjector C hH n))

theorem hAt_boundary (n : ℕ) (x : C.X n) :
    C.d (n+1) n (hAt C hC hH n x) =
      C.iCycles n (cyclesRetraction C hC hH n x -
        homologySection C hH n (C.homologyπ n (cyclesRetraction C hC hH n x))) := by
  let z := boundaryProjector C hH n (cyclesRetraction C hC hH n x)
  have he := congrArg Subtype.val
    (boundarySection_spec C n (projective_boundaries_all C hC hH n) z)
  change C.toCycles (n+1) n (hAt C hC hH n x) = z.val at he
  have hd := congrArg (fun f : C.X (n+1) ⟶ C.X n => f (hAt C hC hH n x))
    (C.toCycles_i (n+1) n)
  change C.iCycles n (C.toCycles (n+1) n (hAt C hC hH n x)) =
    C.d (n+1) n (hAt C hC hH n x) at hd
  rw [← hd,he]
  rfl

theorem boundary_hAt (n : ℕ) (x : C.X (n+1)) :
    hAt C hC hH n (C.d (n+1) n x) =
      boundarySection C n (projective_boundaries_all C hC hH n) (boundaryTo C n x) := by
  have hd := congrArg (fun f : C.X (n+1) ⟶ C.X n => f x) (C.toCycles_i (n+1) n)
  change C.iCycles n (C.toCycles (n+1) n x) = C.d (n+1) n x at hd
  have hr := congrArg (fun f : C.cycles n ⟶ C.cycles n => f (C.toCycles (n+1) n x))
    (cyclesRetraction_id C hC hH n)
  change cyclesRetraction C hC hH n (C.iCycles n (C.toCycles (n+1) n x)) =
    C.toCycles (n+1) n x at hr
  have hz := congrArg (fun f : C.X (n+1) ⟶ C.homology n => f x)
    (C.toCycles_comp_homologyπ (n+1) n)
  change C.homologyπ n (C.toCycles (n+1) n x) = 0 at hz
  change boundarySection C n _ (boundaryProjector C hH n
    (cyclesRetraction C hC hH n (C.d (n+1) n x))) = _
  rw [← hd,hr]
  congr 1
  apply Subtype.ext
  rw [boundaryProjector_val,hz,map_zero,sub_zero]
  rfl

theorem cycle_ret_projection (n : ℕ) (x : C.X (n+1)) :
    C.iCycles (n+1) (cyclesRetraction C hC hH (n+1) x) =
      x-boundarySection C n (projective_boundaries_all C hC hH n) (boundaryTo C n x) := by
  change C.iCycles (n+1) (nextCycleRetraction C n _ x) = _
  have he : nextCycleRetraction C n (projective_boundaries_all C hC hH n) ≫ C.iCycles (n+1) =
      nextCycleProjector C n (projective_boundaries_all C hC hH n) := by
    unfold nextCycleRetraction
    apply HomologicalComplex.liftCycles_i
  exact congrArg (fun f : C.X (n+1) ⟶ C.X (n+1) => f x) he

include hC hH in
def hFamily (i j : ℕ) : C.X i ⟶ C.X j :=
  if h : j=i+1 then by subst j; exact hAt C hC hH i else 0

theorem hFamily_adj (n : ℕ) : hFamily C hC hH n (n+1) = hAt C hC hH n := by
  simp [hFamily]

def splitHomotopy : Homotopy (𝟙 C) (projectHomology C hC hH ≫ includeHomology C hH) where
  hom := hFamily C hC hH
  zero i j h := by
    have hn : j ≠ i+1 := by
      intro hh
      apply h
      simp [ComplexShape.down_Rel,hh]
    simp [hFamily,hn]
  comm n := by
    cases n with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex,hFamily_adj,zero_add]
      apply ModuleCat.hom_ext
      apply LinearMap.ext
      intro x
      change x = C.d 1 0 (hAt C hC hH 0 x) +
        C.iCycles 0 (homologySection C hH 0 (C.homologyπ 0 (cyclesRetraction C hC hH 0 x)))
      rw [hAt_boundary,map_sub,sub_add_cancel]
      exact (congrArg (fun f : C.X 0 ⟶ C.X 0 => f x)
        (C.iCyclesIso 0 0 (by simp) (by simp)).inv_hom_id).symm
    | succ n =>
      rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex,hFamily_adj,hFamily_adj]
      apply ModuleCat.hom_ext
      apply LinearMap.ext
      intro x
      change x = hAt C hC hH n (C.d (n+1) n x) +
        C.d (n+2) (n+1) (hAt C hC hH (n+1) x) +
        C.iCycles (n+1) (homologySection C hH (n+1)
          (C.homologyπ (n+1) (cyclesRetraction C hC hH (n+1) x)))
      rw [boundary_hAt,hAt_boundary,map_sub,cycle_ret_projection]
      abel

include hC hH in
def homologySplitEquiv : HomotopyEquiv C (zeroHomologyComplex C) where
  hom := projectHomology C hC hH
  inv := includeHomology C hH
  homotopyHomInvId := (splitHomotopy C hC hH).symm
  homotopyInvHomId := Homotopy.ofEq (include_project C hC hH)

def dualZeroHomologyIso (n : ℕ) :
    (dualComplex (zeroHomologyComplex C)).homology n ≅ dualObj (C.homology n) :=
  ((dualComplex (zeroHomologyComplex C)).isoHomologyπ ((ComplexShape.up ℕ).prev n) n rfl
    (precomp_zero _ _)).symm ≪≫
    (dualComplex (zeroHomologyComplex C)).iCyclesIso n ((ComplexShape.up ℕ).next n) rfl
      (precomp_zero _ _)

include hC hH in
def actualCohomologyDualIso (n : ℕ) :
    (dualComplex C).homology n ≅ dualObj (C.homology n) :=
  (dualHomotopyEquiv (homologySplitEquiv C hC hH)).symm.toHomologyIso n ≪≫
    dualZeroHomologyIso C n

#print axioms homologySection_spec
#print axioms boundaryProjector_val
#print axioms projectHomology
#print axioms includeHomology
#print axioms include_project
#print axioms hAt_boundary
#print axioms boundary_hAt
#print axioms cycle_ret_projection
#print axioms splitHomotopy
#print axioms homologySplitEquiv
#print axioms dualZeroHomologyIso
#print axioms actualCohomologyDualIso
end
end WST.Hodge.ProjectiveHomologyDual

import HodgeCubeLocalConcentration
import HodgeSmallQuotientFreeCore
import HodgeProjectiveCycleSection

/-! Actual relative chains are projective in arbitrary degree; arbitrary
bounded-below integral chain complexes with projective terms and
homology have projective actual cycle/boundary modules and split
cycle inclusions. No general infinite-rank PID subgroup hypothesis. -/
namespace WST.Hodge.ProjectiveHomologySplitting
open CategoryTheory Limits
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.SmallQuotientFreeCore
open WST.Hodge.ModuleCatConnecting
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

local instance quotientMod (M : Type) [AddCommGroup M] [Module ℤ M] (D : Submodule ℤ M) :
    Module ℤ (M ⧸ D) := Submodule.Quotient.module D

theorem relative_degree_projective (T : TopCat.{0}) (A : Set T) (n : ℕ) :
    Module.Projective ℤ ((relativeComplex T A).X n) := by
  letI := quotientProjective T A A A n
  have he : denominator T A A A n = imageSub T A n := by simp [denominator]
  let e := Submodule.quotEquivOfEq _ _ he
  exact Module.Projective.of_split e.symm.toLinearMap e.toLinearMap
    (by ext x; exact e.apply_symm_apply x)

variable (C : ZChain.{0})
abbrev B (n : ℕ) := (C.homologyπ n).hom.ker
local instance boundaryModule (n : ℕ) : Module ℤ (B C n) := (B C n).module

def boundaryTo (n : ℕ) : C.X (n+1) →ₗ[ℤ] B C n :=
  (C.toCycles (n+1) n).hom.codRestrict _ (fun x =>
    congrArg (fun f : C.X (n+1) ⟶ C.homology n => f x)
      (C.toCycles_comp_homologyπ (n+1) n))

theorem boundaryTo_surjective (n : ℕ) : Function.Surjective (boundaryTo C n) := by
  let f := C.toCycles (n+1) n
  let M := ModuleCat.of ℤ (C.cycles n ⧸ LinearMap.range f.hom)
  let q : C.cycles n ⟶ M := ModuleCat.ofHom (LinearMap.range f.hom).mkQ
  have hq : f ≫ q = 0 := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    change (LinearMap.range f.hom).mkQ (f x) = 0
    rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
    exact ⟨x,rfl⟩
  let w := CokernelCofork.ofπ q hq
  let hc := C.homologyIsCokernel (i := n+1) (j := n)
    ((ComplexShape.down ℕ).prev_eq' (by rfl))
  let g := hc.desc w
  have hg : C.homologyπ n ≫ g = q := hc.fac w WalkingParallelPair.one
  intro z
  have hz := congrArg (fun k : C.cycles n ⟶ M => k z.val) hg
  change g (C.homologyπ n z.val) = q z.val at hz
  rw [show C.homologyπ n z.val = 0 from z.property,map_zero] at hz
  have hm : z.val ∈ LinearMap.range f.hom := by
    rw [← Submodule.ker_mkQ (LinearMap.range f.hom)]
    exact hz.symm
  obtain ⟨y,hy⟩ := hm
  exact ⟨y,Subtype.ext hy⟩

theorem homologyπ_surjective (n : ℕ) : Function.Surjective (C.homologyπ n) :=
  (ModuleCat.epi_iff_surjective _).mp inferInstance

def sectionOfSurj {M N : Type} [AddCommGroup M] [Module ℤ M]
    [AddCommGroup N] [Module ℤ N] [Module.Projective ℤ N]
    (f : M →ₗ[ℤ] N) (h : Function.Surjective f) : N →ₗ[ℤ] M :=
  Classical.choose (f.exists_rightInverse_of_surjective (LinearMap.range_eq_top.2 h))

theorem sectionOfSurj_spec {M N : Type} [AddCommGroup M] [Module ℤ M]
    [AddCommGroup N] [Module ℤ N] [Module.Projective ℤ N]
    (f : M →ₗ[ℤ] N) (h : Function.Surjective f) (z : N) :
    f (sectionOfSurj f h z) = z :=
  LinearMap.congr_fun (Classical.choose_spec
    (f.exists_rightInverse_of_surjective (LinearMap.range_eq_top.2 h))) z

variable (hC : ∀ n, Module.Projective ℤ (C.X n))
variable (hH : ∀ n, Module.Projective ℤ (C.homology n))

def boundarySection (n : ℕ) (hB : Module.Projective ℤ (B C n)) :
    B C n →ₗ[ℤ] C.X (n+1) := by
  letI := hB
  exact sectionOfSurj (boundaryTo C n) (boundaryTo_surjective C n)

theorem boundarySection_spec (n : ℕ) (hB : Module.Projective ℤ (B C n))
    (z : B C n) : boundaryTo C n (boundarySection C n hB z) = z := by
  letI := hB
  exact sectionOfSurj_spec (boundaryTo C n) (boundaryTo_surjective C n) z

def nextCycleProjector (n : ℕ) (hB : Module.Projective ℤ (B C n)) :
    C.X (n+1) ⟶ C.X (n+1) :=
  ModuleCat.ofHom (LinearMap.id - (boundarySection C n hB).comp (boundaryTo C n))

theorem nextCycleProjector_closed (n : ℕ) (hB : Module.Projective ℤ (B C n)) :
    nextCycleProjector C n hB ≫ C.d (n+1) n = 0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  have hq := boundarySection_spec C n hB (boundaryTo C n x)
  have he : C.toCycles (n+1) n (boundarySection C n hB (boundaryTo C n x)) =
      C.toCycles (n+1) n x := by
    exact congrArg Subtype.val hq
  have hd (y : C.X (n+1)) : C.iCycles n (C.toCycles (n+1) n y) = C.d (n+1) n y :=
    congrArg (fun f : C.X (n+1) ⟶ C.X n => f y) (C.toCycles_i (n+1) n)
  change C.d (n+1) n (x-boundarySection C n hB (boundaryTo C n x))=0
  rw [map_sub,← hd x,← hd _,he,sub_self]

def nextCycleRetraction (n : ℕ) (hB : Module.Projective ℤ (B C n)) :
    C.X (n+1) ⟶ C.cycles (n+1) :=
  C.liftCycles' (nextCycleProjector C n hB) n rfl (nextCycleProjector_closed C n hB)

theorem nextCycleRetraction_id (n : ℕ) (hB : Module.Projective ℤ (B C n)) :
    C.iCycles (n+1) ≫ nextCycleRetraction C n hB = 𝟙 _ := by
  apply (cancel_mono (C.iCycles (n+1))).mp
  have hr : nextCycleRetraction C n hB ≫ C.iCycles (n+1) = nextCycleProjector C n hB := by
    unfold nextCycleRetraction
    apply HomologicalComplex.liftCycles_i
  rw [Category.assoc,hr]
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro z
  have hd : C.d (n+1) n (C.iCycles (n+1) z) = 0 :=
    congrArg (fun f : C.cycles (n+1) ⟶ C.X n => f z) (C.iCycles_d (n+1) n)
  have ht : C.toCycles (n+1) n (C.iCycles (n+1) z)=0 := by
    apply (ModuleCat.mono_iff_injective (C.iCycles n)).mp inferInstance
    rw [map_zero]
    exact (congrArg (fun f : C.X (n+1) ⟶ C.X n => f (C.iCycles (n+1) z))
      (C.toCycles_i (n+1) n)).trans hd
  have hb : boundaryTo C n (C.iCycles (n+1) z)=0 := Subtype.ext ht
  change C.iCycles (n+1) z-boundarySection C n hB (boundaryTo C n (C.iCycles (n+1) z)) = _
  rw [hb,map_zero,sub_zero]
  rfl

include hC hH in
theorem projective_cycles_all (n : ℕ) : Module.Projective ℤ (C.cycles n) := by
  induction n with
  | zero =>
    letI := hC 0
    let e := (C.iCyclesIso 0 0 (by simp) (by simp))
    exact Module.Projective.of_split e.hom.hom e.inv.hom (by
      ext x
      exact congrArg (fun f : C.cycles 0 ⟶ C.cycles 0 => f x) e.hom_inv_id)
  | succ n ih =>
    letI := ih
    letI := hH n
    let hB := WST.Hodge.projective_ker_of_surjective (C.homologyπ n).hom
      (homologyπ_surjective C n)
    letI := hC (n+1)
    exact Module.Projective.of_split (C.iCycles (n+1)).hom
      (nextCycleRetraction C n hB).hom (by
        ext z
        exact congrArg (fun f : C.cycles (n+1) ⟶ C.cycles (n+1) => f z)
          (nextCycleRetraction_id C n hB))

include hC hH in
theorem projective_boundaries_all (n : ℕ) : Module.Projective ℤ (B C n) := by
  letI := projective_cycles_all C hC hH n
  letI := hH n
  exact WST.Hodge.projective_ker_of_surjective _ (homologyπ_surjective C n)

def cyclesRetraction (n : ℕ) : C.X n ⟶ C.cycles n :=
  match n with
  | 0 => (C.iCyclesIso 0 0 (by simp) (by simp)).inv
  | k+1 => nextCycleRetraction C k (projective_boundaries_all C hC hH k)

theorem cyclesRetraction_id (n : ℕ) : C.iCycles n ≫ cyclesRetraction C hC hH n = 𝟙 _ := by
  cases n with
  | zero => exact (C.iCyclesIso 0 0 (by simp) (by simp)).hom_inv_id
  | succ n => exact nextCycleRetraction_id C n _

#print axioms relative_degree_projective
#print axioms boundaryTo_surjective
#print axioms homologyπ_surjective
#print axioms sectionOfSurj_spec
#print axioms boundarySection_spec
#print axioms nextCycleProjector_closed
#print axioms nextCycleRetraction_id
#print axioms projective_cycles_all
#print axioms projective_boundaries_all
#print axioms cyclesRetraction_id
end
end WST.Hodge.ProjectiveHomologySplitting

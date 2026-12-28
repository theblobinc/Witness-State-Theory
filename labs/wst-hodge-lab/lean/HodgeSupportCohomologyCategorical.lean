import HodgeSupportLongExact
import HodgeProjectiveHomologySplitting

/-! The positive-degree explicit kernel/boundary quotient used in
supported homology gluing is canonically the categorical homology of
the same actual integral dual cochain complex. The comparison
commutes with actual cochain maps on cycle representatives. -/
namespace WST.Hodge.SupportCohomologyCategorical
open CategoryTheory Limits
open WST.Hodge.SupportConnecting WST.Hodge.SupportConnectingQuotient WST.Hodge.SupportLongExact
open WST.Hodge.ProjectiveHomologySplitting
noncomputable section

local instance zMod (K : CC) (n : ℕ) : Module ℤ (Z K n) := (Z K n).module
local instance boundaryMod (K : CC) (n : ℕ) : Module ℤ ((K.homologyπ (n+1)).hom.ker) :=
  ((K.homologyπ (n+1)).hom.ker).module

local instance qMod (K : CC) (n : ℕ) (D : Submodule ℤ (K.cycles (n+1))) :
    Module ℤ (K.cycles (n+1) ⧸ D) := Submodule.Quotient.module D

local instance hMod (K : CC) (n : ℕ) : Module ℤ (H K n) :=
  Submodule.Quotient.module (Bnd K n)

def previousBoundary (K : CC) (n : ℕ) : K.X n →ₗ[ℤ] (K.homologyπ (n+1)).hom.ker :=
  (K.toCycles n (n+1)).hom.codRestrict _ (fun x =>
    congrArg (fun f : K.X n ⟶ K.homology (n+1) => f x)
      (K.toCycles_comp_homologyπ n (n+1)))

theorem previousBoundary_surjective (K : CC) (n : ℕ) : Function.Surjective (previousBoundary K n) := by
  let f := K.toCycles n (n+1)
  let M := ModuleCat.of ℤ (K.cycles (n+1) ⧸ LinearMap.range f.hom)
  let q : K.cycles (n+1) ⟶ M := ModuleCat.ofHom (LinearMap.range f.hom).mkQ
  have hq : f ≫ q = 0 := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    change (LinearMap.range f.hom).mkQ (f x) = 0
    rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
    exact ⟨x,rfl⟩
  let w := CokernelCofork.ofπ q hq
  let hc := K.homologyIsCokernel (i := n) (j := n+1)
    ((ComplexShape.up ℕ).prev_eq' (by rfl))
  let g := hc.desc w
  have hg : K.homologyπ (n+1) ≫ g = q := hc.fac w WalkingParallelPair.one
  intro z
  have hz := congrArg (fun k : K.cycles (n+1) ⟶ M => k z.val) hg
  change g (K.homologyπ (n+1) z.val) = q z.val at hz
  rw [show K.homologyπ (n+1) z.val = 0 from z.property,map_zero] at hz
  have hm : z.val ∈ LinearMap.range f.hom := by
    rw [← Submodule.ker_mkQ (LinearMap.range f.hom)]
    exact hz.symm
  obtain ⟨y,hy⟩ := hm
  exact ⟨y,Subtype.ext hy⟩

def liftCycle (K : CC) (n : ℕ) : ModuleCat.of ℤ (Z K (n+1)) ⟶ K.cycles (n+1) :=
  K.liftCycles' (ModuleCat.ofHom (Z K (n+1)).subtype) (n+2) (by rfl) (by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    exact z.property)

theorem liftCycle_i (K : CC) (n : ℕ) :
    liftCycle K n ≫ K.iCycles (n+1) = ModuleCat.ofHom (Z K (n+1)).subtype := by
  unfold liftCycle
  exact HomologicalComplex.liftCycles_i _ _ _ _ _

theorem liftCycle_val (K : CC) (n : ℕ) (z : Z K (n+1)) :
    K.iCycles (n+1) (liftCycle K n z) = z.val :=
  congrArg (fun f : ModuleCat.of ℤ (Z K (n+1)) ⟶ K.X (n+1) => f z) (liftCycle_i K n)

theorem liftCycle_injective (K : CC) (n : ℕ) : Function.Injective (liftCycle K n) := by
  intro x y h
  apply Subtype.ext
  rw [← liftCycle_val K n x,← liftCycle_val K n y,h]

theorem liftCycle_surjective (K : CC) (n : ℕ) : Function.Surjective (liftCycle K n) := by
  intro z
  let x : Z K (n+1) := ⟨K.iCycles (n+1) z,
    congrArg (fun f : K.cycles (n+1) ⟶ K.X (n+2) => f z) (K.iCycles_d (n+1) (n+2))⟩
  refine ⟨x,?_⟩
  apply (ModuleCat.mono_iff_injective (K.iCycles (n+1))).mp inferInstance
  rw [liftCycle_val]

theorem liftCycle_intoZ (K : CC) (n : ℕ) (x : K.X n) :
    liftCycle K n (intoZ K n x) = K.toCycles n (n+1) x := by
  apply (ModuleCat.mono_iff_injective (K.iCycles (n+1))).mp inferInstance
  rw [liftCycle_val]
  exact (congrArg (fun f : K.X n ⟶ K.X (n+1) => f x) (K.toCycles_i n (n+1))).symm

def quotientMap (K : CC) (n : ℕ) : H K n →ₗ[ℤ] K.homology (n+1) :=
  (Bnd K n).liftQ ((K.homologyπ (n+1)).hom.comp (liftCycle K n).hom) (by
    rintro z ⟨x,rfl⟩
    change K.homologyπ (n+1) (liftCycle K n (intoZ K n x)) = 0
    rw [liftCycle_intoZ]
    exact congrArg (fun f : K.X n ⟶ K.homology (n+1) => f x)
      (K.toCycles_comp_homologyπ n (n+1)))

theorem quotientMap_mk (K : CC) (n : ℕ) (z : Z K (n+1)) :
    quotientMap K n ((Bnd K n).mkQ z) = K.homologyπ (n+1) (liftCycle K n z) := rfl

theorem quotientMap_injective (K : CC) (n : ℕ) : Function.Injective (quotientMap K n) := by
  apply LinearMap.ker_eq_bot.mp
  rw [Submodule.eq_bot_iff]
  intro z hz
  obtain ⟨x,rfl⟩ := (Bnd K n).mkQ_surjective z
  change K.homologyπ (n+1) (liftCycle K n x) = 0 at hz
  obtain ⟨y,hy⟩ := previousBoundary_surjective K n ⟨liftCycle K n x,hz⟩
  have hy' : K.toCycles n (n+1) y = liftCycle K n x := congrArg Subtype.val hy
  have he : intoZ K n y = x :=
    liftCycle_injective K n ((liftCycle_intoZ K n y).trans hy')
  exact (bnd_iff K n x).mpr ⟨y,congrArg Subtype.val he⟩

theorem quotientMap_surjective (K : CC) (n : ℕ) : Function.Surjective (quotientMap K n) := by
  intro z
  obtain ⟨x,rfl⟩ := ((ModuleCat.epi_iff_surjective (K.homologyπ (n+1))).mp inferInstance) z
  obtain ⟨y,rfl⟩ := liftCycle_surjective K n x
  exact ⟨(Bnd K n).mkQ y, quotientMap_mk K n y⟩

def explicitCohomologyEquiv (K : CC) (n : ℕ) : H K n ≃ₗ[ℤ] K.homology (n+1) :=
  LinearEquiv.ofBijective (quotientMap K n) ⟨quotientMap_injective K n,quotientMap_surjective K n⟩

theorem liftCycle_natural {K M : CC} (f : K ⟶ M) (n : ℕ) (z : Z K (n+1)) :
    liftCycle M n (mapZ f (n+1) z) = HomologicalComplex.cyclesMap f (n+1) (liftCycle K n z) := by
  apply (ModuleCat.mono_iff_injective (M.iCycles (n+1))).mp inferInstance
  rw [liftCycle_val]
  have h := congrArg (fun g : K.cycles (n+1) ⟶ M.X (n+1) => g (liftCycle K n z))
    (HomologicalComplex.cyclesMap_i f (n+1))
  change M.iCycles (n+1) (HomologicalComplex.cyclesMap f (n+1) (liftCycle K n z)) =
    f.f (n+1) (K.iCycles (n+1) (liftCycle K n z)) at h
  rw [liftCycle_val] at h
  exact h.symm

theorem explicitCohomologyEquiv_natural {K M : CC} (f : K ⟶ M) (n : ℕ) (z : H K n) :
    explicitCohomologyEquiv M n (mapH f n z) =
      HomologicalComplex.homologyMap f (n+1) (explicitCohomologyEquiv K n z) := by
  obtain ⟨x,rfl⟩ := (Bnd K n).mkQ_surjective z
  change quotientMap M n (mapH f n ((Bnd K n).mkQ x)) =
    HomologicalComplex.homologyMap f (n+1) (quotientMap K n ((Bnd K n).mkQ x))
  rw [mapH_mk,quotientMap_mk,quotientMap_mk,liftCycle_natural]
  exact congrArg (fun g : K.cycles (n+1) ⟶ M.homology (n+1) => g (liftCycle K n x))
    (HomologicalComplex.homologyπ_naturality f (n+1)).symm

theorem explicitCohomology_zero_of_isZero (K : CC) (n : ℕ) (h : IsZero (K.homology (n+1))) :
    ∀ z : H K n, z = 0 := by
  intro z
  apply (explicitCohomologyEquiv K n).injective
  have he := congrArg (fun f : K.homology (n+1) ⟶ K.homology (n+1) =>
    f (explicitCohomologyEquiv K n z)) ((IsZero.iff_id_eq_zero _).mp h)
  exact he.trans (map_zero _).symm

#print axioms previousBoundary_surjective
#print axioms liftCycle_i
#print axioms liftCycle_surjective
#print axioms liftCycle_intoZ
#print axioms quotientMap_mk
#print axioms quotientMap_injective
#print axioms quotientMap_surjective
#print axioms explicitCohomologyEquiv
#print axioms explicitCohomologyEquiv_natural
#print axioms explicitCohomology_zero_of_isZero
end
end WST.Hodge.SupportCohomologyCategorical

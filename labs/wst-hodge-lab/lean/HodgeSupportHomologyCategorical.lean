import HodgeSupportHomologyGluing
import HodgeProjectiveHomologySplitting

/-! The positive-degree explicit kernel/boundary quotient used in
supported homology gluing is canonically the categorical homology of
the same actual integral singular chain complex. The comparison
commutes with actual chain maps on cycle representatives. -/
namespace WST.Hodge.SupportHomologyCategorical
open CategoryTheory Limits
open WST.Hodge.SupportHomologyGluing
open WST.Hodge.ProjectiveHomologySplitting
noncomputable section

local instance zMod (K : CC) (n : ℕ) : Module ℤ (Z K n) := (Z K n).module
local instance hMod (K : CC) (n : ℕ) : Module ℤ (H K n) :=
  Submodule.Quotient.module (Bnd K n)

def liftCycle (K : CC) (n : ℕ) : ModuleCat.of ℤ (Z K n) ⟶ K.cycles (n+1) :=
  K.liftCycles' (ModuleCat.ofHom (Z K n).subtype) n (by rfl) (by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    exact z.property)

theorem liftCycle_i (K : CC) (n : ℕ) :
    liftCycle K n ≫ K.iCycles (n+1) = ModuleCat.ofHom (Z K n).subtype := by
  unfold liftCycle
  exact HomologicalComplex.liftCycles_i _ _ _ _ _

theorem liftCycle_val (K : CC) (n : ℕ) (z : Z K n) :
    K.iCycles (n+1) (liftCycle K n z) = z.val :=
  congrArg (fun f : ModuleCat.of ℤ (Z K n) ⟶ K.X (n+1) => f z) (liftCycle_i K n)

theorem liftCycle_injective (K : CC) (n : ℕ) : Function.Injective (liftCycle K n) := by
  intro x y h
  apply Subtype.ext
  rw [← liftCycle_val K n x,← liftCycle_val K n y,h]

theorem liftCycle_surjective (K : CC) (n : ℕ) : Function.Surjective (liftCycle K n) := by
  intro z
  let x : Z K n := ⟨K.iCycles (n+1) z,
    congrArg (fun f : K.cycles (n+1) ⟶ K.X n => f z) (K.iCycles_d (n+1) n)⟩
  refine ⟨x,?_⟩
  apply (ModuleCat.mono_iff_injective (K.iCycles (n+1))).mp inferInstance
  rw [liftCycle_val]

theorem liftCycle_intoZ (K : CC) (n : ℕ) (x : K.X (n+2)) :
    liftCycle K n (intoZ K n x) = K.toCycles (n+2) (n+1) x := by
  apply (ModuleCat.mono_iff_injective (K.iCycles (n+1))).mp inferInstance
  rw [liftCycle_val]
  exact (congrArg (fun f : K.X (n+2) ⟶ K.X (n+1) => f x) (K.toCycles_i (n+2) (n+1))).symm

def quotientMap (K : CC) (n : ℕ) : H K n →ₗ[ℤ] K.homology (n+1) :=
  (Bnd K n).liftQ ((K.homologyπ (n+1)).hom.comp (liftCycle K n).hom) (by
    rintro z ⟨x,rfl⟩
    change K.homologyπ (n+1) (liftCycle K n (intoZ K n x)) = 0
    rw [liftCycle_intoZ]
    exact congrArg (fun f : K.X (n+2) ⟶ K.homology (n+1) => f x)
      (K.toCycles_comp_homologyπ (n+2) (n+1)))

theorem quotientMap_mk (K : CC) (n : ℕ) (z : Z K n) :
    quotientMap K n ((Bnd K n).mkQ z) = K.homologyπ (n+1) (liftCycle K n z) := rfl

theorem quotientMap_injective (K : CC) (n : ℕ) : Function.Injective (quotientMap K n) := by
  apply LinearMap.ker_eq_bot.mp
  rw [Submodule.eq_bot_iff]
  intro z hz
  obtain ⟨x,rfl⟩ := (Bnd K n).mkQ_surjective z
  change K.homologyπ (n+1) (liftCycle K n x) = 0 at hz
  obtain ⟨y,hy⟩ := boundaryTo_surjective K (n+1) ⟨liftCycle K n x,hz⟩
  have hy' : K.toCycles (n+2) (n+1) y = liftCycle K n x := congrArg Subtype.val hy
  have he : intoZ K n y = x :=
    liftCycle_injective K n ((liftCycle_intoZ K n y).trans hy')
  exact (bnd_iff K n x).mpr ⟨y,congrArg Subtype.val he⟩

theorem quotientMap_surjective (K : CC) (n : ℕ) : Function.Surjective (quotientMap K n) := by
  intro z
  obtain ⟨x,rfl⟩ := homologyπ_surjective K (n+1) z
  obtain ⟨y,rfl⟩ := liftCycle_surjective K n x
  exact ⟨(Bnd K n).mkQ y, quotientMap_mk K n y⟩

def explicitHomologyEquiv (K : CC) (n : ℕ) : H K n ≃ₗ[ℤ] K.homology (n+1) :=
  LinearEquiv.ofBijective (quotientMap K n) ⟨quotientMap_injective K n,quotientMap_surjective K n⟩

theorem liftCycle_natural {K M : CC} (f : K ⟶ M) (n : ℕ) (z : Z K n) :
    liftCycle M n (mapZ f n z) = HomologicalComplex.cyclesMap f (n+1) (liftCycle K n z) := by
  apply (ModuleCat.mono_iff_injective (M.iCycles (n+1))).mp inferInstance
  rw [liftCycle_val]
  have h := congrArg (fun g : K.cycles (n+1) ⟶ M.X (n+1) => g (liftCycle K n z))
    (HomologicalComplex.cyclesMap_i f (n+1))
  change M.iCycles (n+1) (HomologicalComplex.cyclesMap f (n+1) (liftCycle K n z)) =
    f.f (n+1) (K.iCycles (n+1) (liftCycle K n z)) at h
  rw [liftCycle_val] at h
  exact h.symm

theorem explicitHomologyEquiv_natural {K M : CC} (f : K ⟶ M) (n : ℕ) (z : H K n) :
    explicitHomologyEquiv M n (mapH f n z) =
      HomologicalComplex.homologyMap f (n+1) (explicitHomologyEquiv K n z) := by
  obtain ⟨x,rfl⟩ := (Bnd K n).mkQ_surjective z
  change quotientMap M n (mapH f n ((Bnd K n).mkQ x)) =
    HomologicalComplex.homologyMap f (n+1) (quotientMap K n ((Bnd K n).mkQ x))
  rw [mapH_mk,quotientMap_mk,quotientMap_mk,liftCycle_natural]
  exact congrArg (fun g : K.cycles (n+1) ⟶ M.homology (n+1) => g (liftCycle K n x))
    (HomologicalComplex.homologyπ_naturality f (n+1)).symm

theorem explicitHomology_zero_of_isZero (K : CC) (n : ℕ) (h : IsZero (K.homology (n+1))) :
    ∀ z : H K n, z = 0 := by
  intro z
  apply (explicitHomologyEquiv K n).injective
  have he := congrArg (fun f : K.homology (n+1) ⟶ K.homology (n+1) =>
    f (explicitHomologyEquiv K n z)) ((IsZero.iff_id_eq_zero _).mp h)
  exact he.trans (map_zero _).symm

#print axioms liftCycle_i
#print axioms liftCycle_surjective
#print axioms liftCycle_intoZ
#print axioms quotientMap_mk
#print axioms quotientMap_injective
#print axioms quotientMap_surjective
#print axioms explicitHomologyEquiv
#print axioms explicitHomologyEquiv_natural
#print axioms explicitHomology_zero_of_isZero
end
end WST.Hodge.SupportHomologyCategorical

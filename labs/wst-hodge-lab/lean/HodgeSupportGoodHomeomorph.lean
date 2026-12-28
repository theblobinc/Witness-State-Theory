import HodgeSupportGoodOpenNeighborhood

/-! Good relative homology support transport across actual ambient
homeomorphisms. Support and point maps are the literal continuous
pair maps, with a kernel-checked natural restriction square. -/
noncomputable section
namespace WST.Hodge.SupportGoodHomeomorph
open CategoryTheory Set
open WST.Hodge.FiniteSupportGluing WST.Hodge.SupportHomologyGluing
open WST.Hodge.SupportHomologyComparison WST.Hodge.SupportGoodOpenNeighborhood
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.RelativePairMap

local instance zMod (K : CC) (n : ℕ) : Module ℤ (Z K n) := (Z K n).module
local instance hMod (K : CC) (n : ℕ) : Module ℤ (H K n) :=
  Submodule.Quotient.module (Bnd K n)

variable {X Y : TopCat.{0}} (e : X ≃ₜ Y) (M : Set Y)

def homeoIso : X ≅ Y where
  hom := TopCat.ofHom ⟨e,e.continuous⟩
  inv := TopCat.ofHom ⟨e.symm,e.symm.continuous⟩
  hom_inv_id := by ext x; exact e.symm_apply_apply x
  inv_hom_id := by ext y; exact e.apply_symm_apply y

def supportPair : PairMap X (e ⁻¹' M)ᶜ Y Mᶜ :=
  ⟨(homeoIso e).hom,fun _ hx => hx⟩

def supportIso : supportC X (e ⁻¹' M) ≅ supportC Y M :=
  relativeChainIso (homeoIso e) (fun _ hx => hx) (by
    intro y hy h
    change e (e.symm y) ∈ M at h
    exact hy (by simpa using h))

def supportEquiv (n : ℕ) : supportH X (e ⁻¹' M) n ≃ₗ[ℤ] supportH Y M n :=
  mapHEquiv (HomotopyEquiv.ofIso (supportIso e M)) n

theorem supportEquiv_hom (n : ℕ) :
    (supportEquiv e M n).toLinearMap = mapH (relativeChainMap (supportPair e M)) n := rfl

def pointPair (x : X) : PairMap X ({x} : Set X)ᶜ Y ({e x} : Set Y)ᶜ :=
  ⟨(homeoIso e).hom,fun _ hy h => hy (e.injective h)⟩

theorem pointPair_bijective (x : X) (n : ℕ) :
    Function.Bijective (mapH (relativeChainMap (pointPair e x)) n) := by
  let i : supportC X ({x} : Set X) ≅ supportC Y ({e x} : Set Y) :=
    relativeChainIso (homeoIso e) (fun _ hy h => hy (e.injective h))
      (fun y hy h => hy (by
        change e.symm y = x at h
        exact (e.apply_symm_apply y).symm.trans (congrArg e h)))
  exact (mapHEquiv (HomotopyEquiv.ofIso i) n).bijective

theorem point_square (x : X) (hx : x ∈ e ⁻¹' M) (n : ℕ)
    (z : supportH X (e ⁻¹' M) n) :
    mapH (relativeChainMap (pointPair e x)) n (pointRestr X hx n z) =
      pointRestr Y (show e x ∈ M from hx) n
        (mapH (relativeChainMap (supportPair e M)) n z) := by
  let h1 := compl_subset_compl.mpr (singleton_subset_iff.mpr hx)
  let h2 := compl_subset_compl.mpr (singleton_subset_iff.mpr (show e x ∈ M from hx))
  have he : PairMap.comp (⟨𝟙 _,h1⟩ : PairMap X (e ⁻¹' M)ᶜ X ({x} : Set X)ᶜ)
        (pointPair e x) =
      PairMap.comp (supportPair e M)
        (⟨𝟙 _,h2⟩ : PairMap Y Mᶜ Y ({e x} : Set Y)ᶜ) := by
    apply PairMap.ext_hom
    simp [PairMap.comp,pointPair,supportPair]
  change ((mapH (relativeChainMap (pointPair e x)) n).comp
      (mapH (tripleRightChains X _ _ h1) n)) z =
    ((mapH (tripleRightChains Y _ _ h2) n).comp
      (mapH (relativeChainMap (supportPair e M)) n)) z
  rw [← relativeRestriction_identity _ h1,← relativeRestriction_identity _ h2,
    ← mapH_comp,← mapH_comp,← relativeChainMap_comp,← relativeChainMap_comp,he]

theorem good_preimage (D : ℕ) (g : Good Y D M) :
    Good X D (e ⁻¹' M) := by
  constructor
  · intro n hn z
    let E := supportEquiv e M n
    exact E.injective ((g.1 n hn (E z)).trans (map_zero E).symm)
  · intro a ha
    let E := supportEquiv e M D
    apply E.injective
    rw [map_zero]
    apply g.2
    intro y hy
    let x := e.symm y
    have hx : x ∈ e ⁻¹' M := by change e (e.symm y) ∈ M; rwa [e.apply_symm_apply]
    have he : e x = y := e.apply_symm_apply y
    have h : pointRestr Y (show e x ∈ M from hx) D (E a) = 0 := by
      change pointRestr Y (show e x ∈ M from hx) D ((supportEquiv e M D).toLinearMap a) = 0
      rw [supportEquiv_hom,← point_square e M x hx D a,ha x hx,map_zero]
    have aux (t : Y) (ht : t ∈ M) (heq : t = e x) : pointRestr Y ht D (E a) = 0 := by
      subst t
      exact h
    exact aux y hy he.symm

#print axioms homeoIso
#print axioms supportIso
#print axioms supportEquiv
#print axioms supportEquiv_hom
#print axioms pointPair_bijective
#print axioms point_square
#print axioms good_preimage
end WST.Hodge.SupportGoodHomeomorph

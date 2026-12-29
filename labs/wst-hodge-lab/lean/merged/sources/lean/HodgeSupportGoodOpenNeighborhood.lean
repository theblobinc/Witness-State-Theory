import HodgeFiniteSupportGluing
import HodgeOpenNeighborhoodExcision
import HodgeRelativePairMap

/-! Good support transfer along actual open-neighborhood excision.
The support and point restrictions commute with the literal pair maps.
This theorem applies in both directions and needs only closed support
inside an open neighborhood, not a compactness or manifold premise. -/
noncomputable section
namespace WST.Hodge.SupportGoodOpenNeighborhood
open CategoryTheory Set
open WST.Hodge.FiniteSupportGluing WST.Hodge.SupportHomologyGluing
open WST.Hodge.SupportHomologyComparison
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.RelativePairMap WST.Hodge.OpenNeighborhoodExcision
open WST.Hodge.OpenFamilyKernel

local instance zMod (K : CC) (n : ℕ) : Module ℤ (Z K n) := (Z K n).module
local instance hMod (K : CC) (n : ℕ) : Module ℤ (H K n) :=
  Submodule.Quotient.module (Bnd K n)

variable (X : TopCat.{0}) (U K : Set X)
abbrev Y := TopCat.of U
def localK : Set (Y X U) := Subtype.val ⁻¹' K

theorem support_cover (hKU : K ⊆ U) : U ∪ Kᶜ = Set.univ := by
  ext x
  simp only [Set.mem_union,Set.mem_compl_iff,Set.mem_univ,iff_true]
  by_cases hx : x ∈ K
  · exact Or.inl (hKU hx)
  · exact Or.inr hx

def localPair : PairMap (Y X U) (localK X U K)ᶜ X Kᶜ :=
  ⟨inclusion X U,fun x hx => hx⟩

theorem localPair_chain : relativeChainMap (localPair X U K) = j X U Kᶜ := rfl

def supportEquiv (hU : IsOpen U) (hK : IsClosed K) (hKU : K ⊆ U) (n : ℕ) :
    supportH (Y X U) (localK X U K) n ≃ₗ[ℤ] supportH X K n :=
  mapHEquiv (neighborhoodEquiv X U Kᶜ hU hK.isOpen_compl (support_cover X U K hKU)) n

theorem supportEquiv_hom (hU : IsOpen U) (hK : IsClosed K) (hKU : K ⊆ U) (n : ℕ) :
    (supportEquiv X U K hU hK hKU n).toLinearMap =
      mapH (relativeChainMap (localPair X U K)) n := by
  change mapH (neighborhoodEquiv X U Kᶜ hU hK.isOpen_compl
    (support_cover X U K hKU)).hom n = _
  rw [neighborhoodEquiv_hom,localPair_chain]
  rfl

def singletonLocalPair (x : Y X U) :
    PairMap (Y X U) ({x} : Set (Y X U))ᶜ X ({x.val} : Set X)ᶜ :=
  ⟨inclusion X U,fun y hy h => hy (Subtype.ext h)⟩

theorem singletonLocal_eq (x : Y X U) :
    localK X U ({x.val} : Set X) = ({x} : Set (Y X U)) := by
  ext y
  exact ⟨fun h => Subtype.ext h,fun h => congrArg Subtype.val h⟩

theorem singletonLocal_iso (hU : IsOpen U) (hclosed : ∀ x : X, IsClosed ({x} : Set X))
    (x : Y X U) (n : ℕ) :
    Function.Bijective (mapH (relativeChainMap (singletonLocalPair X U x)) n) := by
  have h := (supportEquiv X U ({x.val} : Set X) hU (hclosed x.val)
    (singleton_subset_iff.mpr x.property) n).bijective
  rw [← LinearEquiv.coe_toLinearMap,supportEquiv_hom] at h
  have aux (S : Set (Y X U)) (he : S = localK X U ({x.val} : Set X))
      (f : PairMap (Y X U) Sᶜ X ({x.val} : Set X)ᶜ)
      (hf : f.hom = inclusion X U) :
      Function.Bijective (mapH (relativeChainMap f) n) := by
    subst S
    have h' : f = localPair X U ({x.val} : Set X) := PairMap.ext_hom hf
    rwa [h']
  exact aux _ (singletonLocal_eq X U x).symm _ rfl

theorem relativeRestriction_identity {A B : Set X} (h : A ⊆ B) :
    relativeChainMap (⟨𝟙 X,h⟩ : PairMap X A X B) =
      tripleRightChains X A B h := by
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro z
  obtain ⟨a,rfl⟩ := (imageSub X A n).mkQ_surjective z
  change relativeMapDegree (⟨𝟙 X,h⟩ : PairMap X A X B) n ((imageSub X A n).mkQ a) = (imageSub X B n).mkQ a
  rw [relativeMap_mkQ,singularF.map_id]
  rfl

theorem point_square (x : Y X U) (hx : x ∈ localK X U K) (n : ℕ)
    (z : supportH (Y X U) (localK X U K) n) :
    mapH (relativeChainMap (singletonLocalPair X U x)) n
        (pointRestr (Y X U) hx n z) =
      pointRestr X (show x.val ∈ K from hx) n
        (mapH (relativeChainMap (localPair X U K)) n z) := by
  let h1 := compl_subset_compl.mpr (singleton_subset_iff.mpr hx)
  let h2 := compl_subset_compl.mpr (singleton_subset_iff.mpr (show x.val ∈ K from hx))
  have he : PairMap.comp (⟨𝟙 _,h1⟩ : PairMap (Y X U) (localK X U K)ᶜ (Y X U) ({x} : Set (Y X U))ᶜ)
        (singletonLocalPair X U x) =
      PairMap.comp (localPair X U K)
        (⟨𝟙 _,h2⟩ : PairMap X Kᶜ X ({x.val} : Set X)ᶜ) := by
    apply PairMap.ext_hom
    simp [PairMap.comp,singletonLocalPair,localPair]
  change ((mapH (relativeChainMap (singletonLocalPair X U x)) n).comp
      (mapH (tripleRightChains (Y X U) _ _ h1) n)) z =
    ((mapH (tripleRightChains X _ _ h2) n).comp
      (mapH (relativeChainMap (localPair X U K)) n)) z
  rw [← relativeRestriction_identity _ h1,← relativeRestriction_identity _ h2,
    ← mapH_comp,← mapH_comp,← relativeChainMap_comp,← relativeChainMap_comp,he]

theorem good_open_iff (D : ℕ) (hU : IsOpen U) (hK : IsClosed K) (hKU : K ⊆ U)
    (hclosed : ∀ x : X, IsClosed ({x} : Set X)) :
    Good (Y X U) D (localK X U K) ↔ Good X D K := by
  constructor
  · intro g
    constructor
    · intro n hn z
      let e := supportEquiv X U K hU hK hKU n
      obtain ⟨a,ha⟩ := e.surjective z
      rw [← ha,g.1 n hn a,map_zero]
    · intro z hz
      let e := supportEquiv X U K hU hK hKU D
      obtain ⟨a,ha⟩ := e.surjective z
      have ha0 : a = 0 := by
        apply g.2
        intro x hx
        apply (singletonLocal_iso X U hU hclosed x D).1
        rw [point_square]
        have he : mapH (relativeChainMap (localPair X U K)) D a = z := by
          rw [← supportEquiv_hom X U K hU hK hKU]
          exact ha
        rw [he,hz x.val hx,map_zero]
      rw [← ha,ha0,map_zero]
  · intro g
    constructor
    · intro n hn z
      let e := supportEquiv X U K hU hK hKU n
      exact e.injective ((g.1 n hn (e z)).trans (map_zero e).symm)
    · intro a ha
      let e := supportEquiv X U K hU hK hKU D
      apply e.injective
      rw [map_zero]
      apply g.2
      intro x hx
      let y : Y X U := ⟨x,hKU hx⟩
      have hy : y ∈ localK X U K := hx
      change pointRestr X hx D ((supportEquiv X U K hU hK hKU D).toLinearMap a) = 0
      rw [supportEquiv_hom]
      rw [← point_square X U K y hy D a,ha y hy,map_zero]

#print axioms support_cover
#print axioms supportEquiv
#print axioms supportEquiv_hom
#print axioms singletonLocal_eq
#print axioms singletonLocal_iso
#print axioms relativeRestriction_identity
#print axioms point_square
#print axioms good_open_iff
end WST.Hodge.SupportGoodOpenNeighborhood

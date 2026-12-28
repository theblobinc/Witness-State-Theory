import HodgeFermatFundamentalClass

/-! Actual global orientation naturality. The point-restriction square
commutes for every continuous injective self-map of the genuine Fermat
space. Surjectivity and preservation of the ordered point generators then
imply preservation of the qualified absolute fundamental class. The local
orientation-preservation premise is explicit, not asserted for every map. -/
namespace WST.Hodge.FermatFundamentalNaturality
open CategoryTheory Set
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.FermatPointChartHomology WST.Hodge.FermatAmbientPointOrientation
open WST.Hodge.FermatLocalSupportedOrientation WST.Hodge.FermatFundamentalClass
noncomputable section

def pointMap (f : fermatTop ⟶ fermatTop) (hf : Function.Injective f)
    (x : fermatTop) :
    PairMap fermatTop ({x} : Set fermatTop)ᶜ fermatTop ({f x} : Set fermatTop)ᶜ :=
  ⟨f, by
    intro y hy hey
    exact hy (Set.mem_singleton_iff.mpr (hf (Set.mem_singleton_iff.mp hey)))⟩

theorem restriction_chain_natural (f : fermatTop ⟶ fermatTop)
    (hf : Function.Injective f) (x : fermatTop) :
    projectionChains fermatTop ({x} : Set fermatTop)ᶜ ≫
      relativeChainMap (pointMap f hf x) =
    singularF.map f ≫ projectionChains fermatTop ({f x} : Set fermatTop)ᶜ := by
  apply HomologicalComplex.hom_f_injective
  funext n
  exact relativeProjection_natural (pointMap f hf x) n

theorem restriction_homology_natural (f : fermatTop ⟶ fermatTop)
    (hf : Function.Injective f) (x : fermatTop) (n : ℕ) :
    HomologicalComplex.homologyMap (projectionChains fermatTop ({x} : Set fermatTop)ᶜ) n ≫
      relativeHomologyMap (pointMap f hf x) n =
    HomologicalComplex.homologyMap (singularF.map f) n ≫
      HomologicalComplex.homologyMap (projectionChains fermatTop ({f x} : Set fermatTop)ᶜ) n := by
  unfold relativeHomologyMap
  rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp,
    restriction_chain_natural f hf x]

theorem fundamentalClass_map_of_local (f : fermatTop ⟶ fermatTop)
    (hf : Function.Injective f) (hs : Function.Surjective f)
    (hLocal : ∀ x : fermatTop,
      relativeHomologyMap (pointMap f hf x) 8
        (fermatPointOrientedClass x collar collar_pos collar_lt_half) =
      fermatPointOrientedClass (f x) collar collar_pos collar_lt_half) :
    HomologicalComplex.homologyMap (singularF.map f) 8 fundamentalClass =
      fundamentalClass := by
  apply fundamentalClass_unique
  intro y
  obtain ⟨x,rfl⟩ := hs y
  have h := congrArg (fun g => g fundamentalClass)
    (restriction_homology_natural f hf x 8)
  change relativeHomologyMap (pointMap f hf x) 8
    (HomologicalComplex.homologyMap (projectionChains fermatTop ({x} : Set fermatTop)ᶜ)
      8 fundamentalClass) =
    HomologicalComplex.homologyMap (projectionChains fermatTop ({f x} : Set fermatTop)ᶜ)
      8 (HomologicalComplex.homologyMap (singularF.map f) 8 fundamentalClass) at h
  rw [fundamentalClass_restrict,hLocal x] at h
  exact h.symm

#print axioms pointMap
#print axioms restriction_chain_natural
#print axioms restriction_homology_natural
#print axioms fundamentalClass_map_of_local
end
end WST.Hodge.FermatFundamentalNaturality

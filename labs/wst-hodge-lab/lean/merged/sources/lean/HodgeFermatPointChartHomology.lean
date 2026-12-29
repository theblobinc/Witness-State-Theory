import HodgeFermatChartLocalHomology

/-! Actual global Fermat point relative homology via the genuine open
four-coordinate chart. Closed singleton is deduced from the open chart
cover; no global Hausdorff, smoothness or orientation is assumed.
The chart neighborhood and parameter neighborhood are removed by
the canonical open-neighborhood excision isomorphisms. -/
namespace WST.Hodge.FermatPointChartHomology
open CategoryTheory Limits AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.OpenNeighborhoodExcision WST.Hodge.SmallCoverIntersection WST.Hodge.OpenFamilyKernel
open WST.Hodge.FermatChartLinearizationHomology
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts
open Set
noncomputable section

abbrev fermatTop := TopCat.of FermatX

theorem fermat_singleton_closed (p : FermatX) : IsClosed ({p} : Set FermatX) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro q hq
  obtain ⟨j,k,a,hjk,ha,hop,hqU,_⟩ := fermat_local_four_cover q
  by_cases hpU : p ∈ fermatLocalOpen j k a
  · let e := fermatOpenFourHomeomorph hjk ha
    let p' : FermatLocal j k a := ⟨p,hpU⟩
    let S : Set (FermatLocal j k a) := e ⁻¹' ({e p'} : Set (FourParam hjk a))ᶜ
    have hS : IsOpen S := isClosed_singleton.isOpen_compl.preimage e.continuous
    let O : Set FermatX := Subtype.val '' S
    have hO : IsOpen O := hop.isOpenMap_subtype_val S hS
    have hqO : q ∈ O := by
      refine ⟨⟨q,hqU⟩,?_,rfl⟩
      intro he
      have he' : e (⟨q,hqU⟩ : FermatLocal j k a) = e p' := he
      exact hq (congrArg Subtype.val (e.injective he'))
    have hsub : O ⊆ ({p}:Set FermatX)ᶜ := by
      rintro y ⟨z,hz,rfl⟩ he
      have hz' : z.val = p := he
      exact hz (congrArg e (Subtype.ext hz' : z = p'))
    exact Filter.mem_of_superset (hO.mem_nhds hqO) hsub
  · exact Filter.mem_of_superset (hop.mem_nhds hqU) (by
      intro q hqU he
      exact hpU (show p ∈ fermatLocalOpen j k a from he ▸ hqU))

def homeoIso {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    TopCat.of X ≅ TopCat.of Y where
  hom := TopCat.ofHom ⟨e,e.continuous⟩
  inv := TopCat.ofHom ⟨e.symm,e.symm.continuous⟩
  hom_inv_id := by ext x : 1; exact e.symm_apply_apply x
  inv_hom_id := by ext y : 1; exact e.apply_symm_apply y

def pointComplement (X : TopCat.{0}) (p : X) : Set X := ({p} : Set X)ᶜ

def chartPointIso {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (p : FermatLocal j k a) (n : ℕ) :
    relativeHomology fermatTop (pointComplement fermatTop p.val) n ≅
      relativeHomology ambientTop
        (pointComplement ambientTop (fermatOpenFourHomeomorph hjk ha p).val) n := by
  let U : Set fermatTop := fermatLocalOpen j k a
  let P : Set ambientTop := parameterOpenFour hjk a
  let e := fermatOpenFourHomeomorph hjk ha
  let z := e p
  let i := homeoIso e
  let I := pointNeighborhoodHomologyIso fermatTop U p.val p.property
    (fermatLocalOpen_isOpen j k a) (fermat_singleton_closed p.val) n
  let J := pointNeighborhoodHomologyIso ambientTop P z.val z.property
    (parameterOpenFour_isOpen hjk a) isClosed_singleton n
  have hAB : Set.MapsTo i.hom (pull fermatTop U ({p.val} : Set fermatTop)ᶜ)
      (pull ambientTop P ({z.val} : Set ambientTop)ᶜ) := by
    intro x hx he
    have he' : (e x).val = z.val := he
    have he'' : x = p := e.injective (Subtype.ext he')
    exact hx (congrArg Subtype.val he'')
  have hBA : Set.MapsTo i.inv (pull ambientTop P ({z.val} : Set ambientTop)ᶜ)
      (pull fermatTop U ({p.val} : Set fermatTop)ᶜ) := by
    intro x hx he
    have he' : (e.symm x).val = p.val := he
    have he'' : e.symm x = p := Subtype.ext he'
    exact hx (congrArg Subtype.val ((e.apply_symm_apply x).symm.trans (congrArg e he'')))
  exact I.symm.trans ((relativeHomologyIso i hAB hBA n).trans J)

theorem fermat_every_point_has_chartHomology (p : FermatX) (n : ℕ) :
    ∃ v : W, Nonempty (relativeHomology fermatTop (pointComplement fermatTop p) n ≅
      relativeHomology ambientTop (pointComplement ambientTop v) n) := by
  obtain ⟨j,k,a,hjk,ha,_,hp,_⟩ := fermat_local_four_cover p
  exact ⟨(fermatOpenFourHomeomorph hjk ha ⟨p,hp⟩).val,
    ⟨chartPointIso hjk ha ⟨p,hp⟩ n⟩⟩

#print axioms fermat_singleton_closed
#print axioms homeoIso
#print axioms chartPointIso
#print axioms fermat_every_point_has_chartHomology
end
end WST.Hodge.FermatPointChartHomology

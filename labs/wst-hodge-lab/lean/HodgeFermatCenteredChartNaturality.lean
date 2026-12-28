import HodgeFermatPointChartHomology

/-! Naturality of the actual global point-neighborhood coordinate
isomorphism with the literal centered coordinate map on its open
chart. The common chart transition can therefore be bound to the
canonical global point homology map, without choosing orientations. -/
namespace WST.Hodge.FermatCenteredChartNaturality
open CategoryTheory Limits AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.OpenNeighborhoodExcision WST.Hodge.OpenFamilyKernel
open WST.Hodge.FermatChartLinearizationHomology
open WST.Hodge.FermatChartLocalHomology WST.Hodge.FermatPointChartHomology
open WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts
open Set
noncomputable section

def centerHomeo (v : W) : W ≃ₜ W where
  toFun x := x-v
  invFun x := x+v
  left_inv x := sub_add_cancel x v
  right_inv x := add_sub_cancel_right x v
  continuous_toFun := continuous_id.sub continuous_const
  continuous_invFun := continuous_id.add continuous_const

def centerPair (v : W) : PairMap ambientTop (pointComplement ambientTop v)
    ambientTop ambientPuncture :=
  ⟨(homeoIso (centerHomeo v)).hom,by
    intro x hx h
    change x-v=0 at h
    exact hx (sub_eq_zero.mp h)⟩

def centerIso (v : W) (n : ℕ) :
    relativeHomology ambientTop (pointComplement ambientTop v) n ≅
      relativeHomology ambientTop ambientPuncture n :=
  relativeHomologyIso (homeoIso (centerHomeo v)) (centerPair v).mapsTo (by
    intro x hx h
    change x+v=v at h
    exact hx (add_eq_right.mp h)) n

theorem centerIso_hom (v : W) (n : ℕ) :
    (centerIso v n).hom = relativeHomologyMap (centerPair v) n := rfl

variable {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
variable (p : FermatLocal j k a)

abbrev chartTop := TopCat.of (FermatLocal j k a)
def chartPuncture : Set (chartTop (j:=j) (k:=k) (a:=a)) :=
  pull fermatTop (fermatLocalOpen j k a) ({p.val} : Set fermatTop)ᶜ

def chartInclusion : PairMap chartTop (chartPuncture p) fermatTop (pointComplement fermatTop p.val) :=
  neighborhoodPair fermatTop (fermatLocalOpen j k a) ({p.val} : Set fermatTop)ᶜ

def chartCoordinatePair : PairMap chartTop (chartPuncture p)
    ambientTop ambientPuncture :=
  ⟨TopCat.ofHom ⟨fun x => (fermatOpenFourHomeomorph hjk ha x).val -
    (fermatOpenFourHomeomorph hjk ha p).val,
    (continuous_subtype_val.comp (fermatOpenFourHomeomorph hjk ha).continuous).sub continuous_const⟩,by
    intro x hx hz
    change (fermatOpenFourHomeomorph hjk ha x).val -
      (fermatOpenFourHomeomorph hjk ha p).val = 0 at hz
    have he := (fermatOpenFourHomeomorph hjk ha).injective
      (Subtype.ext (sub_eq_zero.mp hz))
    exact hx (congrArg Subtype.val he)⟩

def centeredChartIso (n : ℕ) :
    relativeHomology fermatTop (pointComplement fermatTop p.val) n ≅
      relativeHomology ambientTop ambientPuncture n :=
  (chartPointIso hjk ha p n).trans (centerIso (fermatOpenFourHomeomorph hjk ha p).val n)

theorem centeredChartIso_natural (n : ℕ) :
    relativeHomologyMap (chartInclusion p) n ≫ (centeredChartIso hjk ha p n).hom =
      relativeHomologyMap (chartCoordinatePair hjk ha p) n := by
  let U : Set fermatTop := fermatLocalOpen j k a
  let P : Set ambientTop := parameterOpenFour hjk a
  let e := fermatOpenFourHomeomorph hjk ha
  let z := e p
  let I := pointNeighborhoodHomologyIso fermatTop U p.val p.property
    (fermatLocalOpen_isOpen j k a) (fermat_singleton_closed p.val) n
  let J := pointNeighborhoodHomologyIso ambientTop P z.val z.property
    (parameterOpenFour_isOpen hjk a) isClosed_singleton n
  have hI : I.hom = relativeHomologyMap (chartInclusion p) n := by
    change HomologicalComplex.homologyMap
      (neighborhoodEquiv fermatTop U ({p.val} : Set fermatTop)ᶜ
        (fermatLocalOpen_isOpen j k a) (fermat_singleton_closed p.val).isOpen_compl
        (neighborhood_point_cover fermatTop U p.val p.property)).hom n = _
    rw [neighborhoodEquiv_hom]
    rfl
  have hJ : J.hom = relativeHomologyMap
      (neighborhoodPair ambientTop P ({z.val} : Set ambientTop)ᶜ) n := by
    change HomologicalComplex.homologyMap
      (neighborhoodEquiv ambientTop P ({z.val} : Set ambientTop)ᶜ
        (parameterOpenFour_isOpen hjk a) isClosed_singleton.isOpen_compl
        (neighborhood_point_cover ambientTop P z.val z.property)).hom n = _
    rw [neighborhoodEquiv_hom]
    rfl
  have hAB : Set.MapsTo (homeoIso e).hom (chartPuncture p)
      (pull ambientTop P ({z.val} : Set ambientTop)ᶜ) := by
    intro x hx he
    have he' : (e x).val = z.val := he
    exact hx (congrArg Subtype.val (e.injective (Subtype.ext he')))
  let F : PairMap chartTop (chartPuncture p) (TopCat.of P)
      (pull ambientTop P ({z.val} : Set ambientTop)ᶜ) := ⟨(homeoIso e).hom,hAB⟩
  have hcoord : PairMap.comp (PairMap.comp F
      (neighborhoodPair ambientTop P ({z.val} : Set ambientTop)ᶜ)) (centerPair z.val) =
      chartCoordinatePair hjk ha p := by
    apply PairMap.ext_hom
    ext x : 1
    rfl
  have hC : (centeredChartIso hjk ha p n).hom =
      I.inv ≫ relativeHomologyMap F n ≫ J.hom ≫ (centerIso z.val n).hom := by
    unfold centeredChartIso chartPointIso F
    rfl
  have hcancel : I.hom ≫ I.inv ≫ (relativeHomologyMap F n ≫ J.hom ≫ (centerIso z.val n).hom) =
      relativeHomologyMap F n ≫ J.hom ≫ (centerIso z.val n).hom :=
    Iso.hom_inv_id_assoc I _
  have hfact : relativeHomologyMap F n ≫ J.hom ≫ (centerIso z.val n).hom =
      relativeHomologyMap (chartCoordinatePair hjk ha p) n := by
    rw [hJ,centerIso_hom]
    let G := neighborhoodPair ambientTop P ({z.val} : Set ambientTop)ᶜ
    let K := centerPair z.val
    have hassoc := (Category.assoc (relativeHomologyMap F n)
      (relativeHomologyMap G n) (relativeHomologyMap K n)).symm
    have hfg := congrArg (fun x => x ≫ relativeHomologyMap K n)
      (relativeHomologyMap_comp F G n).symm
    have hfgk := (relativeHomologyMap_comp (PairMap.comp F G) K n).symm
    exact hassoc.trans (hfg.trans (hfgk.trans
      (congrArg (fun f => relativeHomologyMap f n) hcoord)))
  rw [← hI,hC]
  exact hcancel.trans hfact

#print axioms centerIso_hom
#print axioms chartCoordinatePair
#print axioms centeredChartIso_natural
end
end WST.Hodge.FermatCenteredChartNaturality

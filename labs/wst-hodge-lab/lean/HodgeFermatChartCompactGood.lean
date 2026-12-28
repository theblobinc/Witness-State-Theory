import HodgeFermatArbitraryCompactSupport
import HodgeSupportGoodHomeomorph
import HodgeFermatCompactHausdorff

/-! Actual compact support Good transfer from C4 to any compact
subset of a Fermat coordinate chart, by two literal open-neighborhood
excision equivalences and the actual chart homeomorphism. -/
noncomputable section
namespace WST.Hodge.FermatChartCompactGood
open CategoryTheory Set
open WST.Hodge.FiniteSupportGluing
open WST.Hodge.SupportGoodOpenNeighborhood WST.Hodge.SupportGoodHomeomorph
open WST.Hodge.FermatArbitraryCompactSupport
open WST.Hodge.FermatChartLinearizationHomology
open WST.Hodge.FermatFourCharts WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatPointChartHomology WST.Hodge.FermatCompactHausdorff

variable {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
variable (K : Set (↑fermatTop)) (hc : IsCompact K) (hKU : K ⊆ fermatLocalOpen j k a)

def liftedSupport (_hjk : j ≠ k) (_ha : a ≠ 0) (K : Set (↑fermatTop)) : Set (FermatLocal j k a) :=
  Subtype.val ⁻¹' K

include hc hKU in
theorem liftedSupport_compact : IsCompact (liftedSupport hjk ha K) := by
  letI : CompactSpace K := isCompact_iff_compactSpace.mp hc
  let f : K → FermatLocal j k a := fun x => ⟨x.val,hKU x.property⟩
  have hf : Continuous f := continuous_subtype_val.subtype_mk _
  have he : Set.range f = liftedSupport hjk ha K := by
    ext x
    constructor
    · rintro ⟨y,rfl⟩
      exact y.property
    · intro hx
      exact ⟨⟨x.val,hx⟩,Subtype.ext rfl⟩
  rw [← he]
  exact isCompact_range hf

def chartSupport : Set W :=
  Subtype.val '' ((fermatOpenFourHomeomorph hjk ha) '' liftedSupport hjk ha K)

include hc hKU in
theorem chartSupport_compact : IsCompact (chartSupport hjk ha K) :=
  ((liftedSupport_compact hjk ha K hc hKU).image
    (fermatOpenFourHomeomorph hjk ha).continuous).image continuous_subtype_val

theorem chartSupport_subset : chartSupport hjk ha K ⊆ parameterOpenFour hjk a := by
  rintro x ⟨y,hy,rfl⟩
  exact y.property

theorem chartSupport_preimage :
    (fermatOpenFourHomeomorph hjk ha) ⁻¹'
      (localK ambientTop (parameterOpenFour hjk a) (chartSupport hjk ha K)) =
      liftedSupport hjk ha K := by
  ext x
  constructor
  · rintro ⟨y,⟨z,hz,hy⟩,hxy⟩
    have hh : y = fermatOpenFourHomeomorph hjk ha x := Subtype.ext hxy
    have he : z = x := (fermatOpenFourHomeomorph hjk ha).injective (hy.trans hh)
    exact he ▸ hz
  · intro hx
    exact ⟨fermatOpenFourHomeomorph hjk ha x,⟨x,hx,rfl⟩,rfl⟩

include hjk ha hc hKU in
theorem chart_compact_good : Good fermatTop 7 K := by
  letI : T2Space (↑fermatTop) := fermat_t2
  let M := chartSupport hjk ha K
  have hM : IsCompact M := chartSupport_compact hjk ha K hc hKU
  have gM := ambientCompactGood M hM
  have gV := (good_open_iff ambientTop (parameterOpenFour hjk a) M 7
    (parameterOpenFour_isOpen hjk a) hM.isClosed (chartSupport_subset hjk ha K)
    (fun _ => isClosed_singleton)).2 gM
  let e : TopCat.of (fermatLocalOpen j k a) ≃ₜ TopCat.of (parameterOpenFour hjk a) :=
    fermatOpenFourHomeomorph hjk ha
  have gU := good_preimage e (localK ambientTop (parameterOpenFour hjk a) M) 7 gV
  change Good (TopCat.of (fermatLocalOpen j k a)) 7
    ((fermatOpenFourHomeomorph hjk ha) ⁻¹'
      localK ambientTop (parameterOpenFour hjk a) (chartSupport hjk ha K)) at gU
  rw [chartSupport_preimage] at gU
  exact (good_open_iff fermatTop (fermatLocalOpen j k a) K 7
    (fermatLocalOpen_isOpen j k a) hc.isClosed hKU (fun _ => isClosed_singleton)).1 gU

#print axioms liftedSupport_compact
#print axioms chartSupport_compact
#print axioms chartSupport_subset
#print axioms chartSupport_preimage
#print axioms chart_compact_good
end WST.Hodge.FermatChartCompactGood

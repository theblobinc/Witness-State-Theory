import HodgeFermatFundamentalUniqueness
import HodgeFermatChartCompactGood

/-! Unconditional geometric integral fundamental class of the actual
compact Fermat sextic fourfold. All compact chart-support Good premises
are discharged by actual open-neighborhood excision and the actual C4
compact-support detection theorem. The class is an element of actual
absolute integral singular H8 and is uniquely characterized by its
literal restrictions to the canonical oriented point-support generators.

This theorem is a topology milestone, not the Hodge conjecture or
a Chow-to-Betti or residue correspondence theorem. -/
namespace WST.Hodge.FermatFundamentalClass
open CategoryTheory Set
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.FiniteSupportGluing WST.Hodge.FiniteOrientationGluing
open WST.Hodge.FermatPointChartHomology WST.Hodge.FermatAmbientPointOrientation
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatFourCharts
open WST.Hodge.FermatFiniteCompactChartCover WST.Hodge.FermatFiniteChartAssembly
open WST.Hodge.FermatLocalSupportedOrientation
open WST.Hodge.FermatFundamentalAssembly WST.Hodge.FermatFundamentalUniqueness
open WST.Hodge.FermatChartCompactGood
noncomputable section

theorem chartPiece_good (K : Set fermatTop) (h : ChartPiece K) : Good fermatTop 7 K := by
  obtain ⟨x,hx⟩ := h.2
  let p := patch x
  have hKU : K ⊆ fermatLocalOpen p.chart.j p.chart.k p.chart.a := by
    intro y hy
    obtain ⟨q,hq,rfl⟩ := hx hy
    exact q.property
  exact chart_compact_good p.chart.hjk p.chart.ha K h.1 hKU

theorem fermat_compact_support_good (K : Set fermatTop) (hK : IsCompact K) :
    Good fermatTop 7 K :=
  all_compact_good chartPiece_good K hK

def fundamentalClass : (absC fermatTop).homology 8 :=
  absoluteFundamentalClass chartPiece_good

theorem fundamentalClass_restrict (x : fermatTop) :
    HomologicalComplex.homologyMap (projectionChains fermatTop ({x} : Set fermatTop)ᶜ) 8
      fundamentalClass =
      fermatPointOrientedClass x collar collar_pos collar_lt_half :=
  absoluteFundamentalClass_point chartPiece_good x

theorem fundamentalClass_unit (x : fermatTop) :
    (fermatPointOrientedIso x collar collar_pos collar_lt_half).hom
      (HomologicalComplex.homologyMap (projectionChains fermatTop ({x} : Set fermatTop)ᶜ) 8 fundamentalClass) = 1 := by
  rw [fundamentalClass_restrict,fermatPointOrientedClass_unit]

theorem fundamentalClass_ne_zero (x : fermatTop) : fundamentalClass ≠ 0 := by
  intro h
  have hu := fundamentalClass_unit x
  rw [h,map_zero] at hu
  change (fermatPointOrientedIso x collar collar_pos collar_lt_half).hom
    (0 : relativeHomology fermatTop (pointComplement fermatTop x) 8) = 1 at hu
  rw [map_zero] at hu
  exact zero_ne_one hu

theorem fundamentalClass_unique (z : (absC fermatTop).homology 8)
    (hz : ∀ x : fermatTop,
      HomologicalComplex.homologyMap (projectionChains fermatTop ({x} : Set fermatTop)ᶜ) 8 z =
        fermatPointOrientedClass x collar collar_pos collar_lt_half) :
    z = fundamentalClass :=
  absoluteFundamentalClass_unique chartPiece_good z hz

theorem fundamentalClass_unique_exists :
    ∃! z : (absC fermatTop).homology 8, ∀ x : fermatTop,
      HomologicalComplex.homologyMap (projectionChains fermatTop ({x} : Set fermatTop)ᶜ) 8 z =
        fermatPointOrientedClass x collar collar_pos collar_lt_half :=
  absoluteFundamentalClass_unique_exists chartPiece_good

#print axioms chartPiece_good
#print axioms fermat_compact_support_good
#print axioms fundamentalClass
#print axioms fundamentalClass_restrict
#print axioms fundamentalClass_unit
#print axioms fundamentalClass_ne_zero
#print axioms fundamentalClass_unique
#print axioms fundamentalClass_unique_exists
end
end WST.Hodge.FermatFundamentalClass

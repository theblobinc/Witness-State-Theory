import HodgeFermatFundamentalAssembly

/-! Characterization of the actual Fermat absolute fundamental class:
the canonical integral point restrictions determine the absolute
class uniquely. The remaining chart Good input is the same as in
HodgeFermatFundamentalAssembly. -/
namespace WST.Hodge.FermatFundamentalUniqueness
open CategoryTheory Set
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.SupportHomologyGluing WST.Hodge.FiniteSupportGluing
open WST.Hodge.SupportHomologyCategorical WST.Hodge.FiniteOrientationGluing
open WST.Hodge.FermatPointChartHomology WST.Hodge.FermatAmbientPointOrientation
open WST.Hodge.FermatFiniteChartAssembly WST.Hodge.FermatLocalSupportedOrientation
open WST.Hodge.FermatFundamentalAssembly
noncomputable section

def absoluteToWhole (z : (absC fermatTop).homology 8) :
    supportH fermatTop Set.univ 7 :=
  (explicitHomologyEquiv (supportC fermatTop Set.univ) 7).symm (wholeAbsoluteIso.hom z)

theorem absoluteToWhole_categorical (z : (absC fermatTop).homology 8) :
    explicitHomologyEquiv (supportC fermatTop Set.univ) 7 (absoluteToWhole z) =
      wholeAbsoluteIso.hom z :=
  LinearEquiv.apply_symm_apply _ _

theorem absoluteToWhole_point (z : (absC fermatTop).homology 8) (x : fermatTop) :
    explicitHomologyEquiv (supportC fermatTop ({x} : Set fermatTop)) 7
      (pointRestr fermatTop (Set.mem_univ x) 7 (absoluteToWhole z)) =
      HomologicalComplex.homologyMap (projectionChains fermatTop ({x} : Set fermatTop)ᶜ) 8 z := by
  have h := explicitHomologyEquiv_natural
    (restrict fermatTop (Set.subset_univ ({x} : Set fermatTop))) 7 (absoluteToWhole z)
  change explicitHomologyEquiv (supportC fermatTop ({x} : Set fermatTop)) 7
      (pointRestr fermatTop (Set.mem_univ x) 7 (absoluteToWhole z)) =
    HomologicalComplex.homologyMap
      (restrict fermatTop (Set.subset_univ ({x} : Set fermatTop))) 8
      (explicitHomologyEquiv (supportC fermatTop Set.univ) 7 (absoluteToWhole z)) at h
  rw [absoluteToWhole_categorical] at h
  have he := congrArg (fun f => f z)
    (absoluteNoMarkIso_restrict fermatTop ((Set.univ : Set fermatTop)ᶜ) ({x} : Set fermatTop)ᶜ
      compl_univ (compl_subset_compl.mpr (Set.subset_univ ({x} : Set fermatTop))) 8)
  exact h.trans he

theorem absoluteToWhole_injective : Function.Injective absoluteToWhole := by
  intro z w h
  have he := congrArg (explicitHomologyEquiv (supportC fermatTop Set.univ) 7) h
  rw [absoluteToWhole_categorical,absoluteToWhole_categorical] at he
  have hz := congrArg (fun f => f z) wholeAbsoluteIso.hom_inv_id
  have hw := congrArg (fun f => f w) wholeAbsoluteIso.hom_inv_id
  exact hz.symm.trans ((congrArg (fun t => wholeAbsoluteIso.inv t) he).trans hw)

theorem absoluteToWhole_fundamental
    (goodLocal : ∀ K : Set fermatTop, ChartPiece K → Good fermatTop 7 K) :
    absoluteToWhole (absoluteFundamentalClass goodLocal) = wholeSupportClass goodLocal := by
  apply (explicitHomologyEquiv (supportC fermatTop Set.univ) 7).injective
  rw [absoluteToWhole_categorical,absoluteFundamentalClass_relative]

theorem absoluteFundamentalClass_unique
    (goodLocal : ∀ K : Set fermatTop, ChartPiece K → Good fermatTop 7 K)
    (z : (absC fermatTop).homology 8)
    (hz : ∀ x : fermatTop,
      HomologicalComplex.homologyMap (projectionChains fermatTop ({x} : Set fermatTop)ᶜ) 8 z =
        fermatPointOrientedClass x collar collar_pos collar_lt_half) :
    z = absoluteFundamentalClass goodLocal := by
  apply absoluteToWhole_injective
  rw [absoluteToWhole_fundamental]
  apply wholeSupportClass_unique goodLocal
  intro x hx
  apply (explicitHomologyEquiv (supportC fermatTop ({x} : Set fermatTop)) 7).injective
  rw [absoluteToWhole_point,pointOrientation_categorical,hz]

theorem absoluteFundamentalClass_unique_exists
    (goodLocal : ∀ K : Set fermatTop, ChartPiece K → Good fermatTop 7 K) :
    ∃! z : (absC fermatTop).homology 8, ∀ x : fermatTop,
      HomologicalComplex.homologyMap (projectionChains fermatTop ({x} : Set fermatTop)ᶜ) 8 z =
        fermatPointOrientedClass x collar collar_pos collar_lt_half :=
  ⟨absoluteFundamentalClass goodLocal,absoluteFundamentalClass_point goodLocal,
    fun z hz => absoluteFundamentalClass_unique goodLocal z hz⟩

#print axioms absoluteToWhole
#print axioms absoluteToWhole_categorical
#print axioms absoluteToWhole_point
#print axioms absoluteToWhole_injective
#print axioms absoluteToWhole_fundamental
#print axioms absoluteFundamentalClass_unique
#print axioms absoluteFundamentalClass_unique_exists
end
end WST.Hodge.FermatFundamentalUniqueness

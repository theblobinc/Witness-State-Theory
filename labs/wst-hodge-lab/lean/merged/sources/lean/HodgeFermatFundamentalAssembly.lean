import HodgeEmptyRelativeHomology
import HodgeFermatFiniteChartAssembly
import HodgeFermatLocalSupportedOrientation

/-! The actual global Fermat fundamental class in integral absolute
singular homology. All compact chart geometry and finite orientation
assembly are concrete. The remaining input is the Good property on
compact chart subsets (obtained by Euclidean support excision). -/
namespace WST.Hodge.FermatFundamentalAssembly
open CategoryTheory Set
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.SupportHomologyGluing WST.Hodge.FiniteSupportGluing
open WST.Hodge.SupportHomologyCategorical WST.Hodge.FiniteOrientationGluing
open WST.Hodge.FermatPointChartHomology WST.Hodge.FermatAmbientPointOrientation
open WST.Hodge.FermatFiniteCompactChartCover WST.Hodge.FermatFiniteChartAssembly
open WST.Hodge.FermatLocalSupportedOrientation WST.Hodge.EmptyRelativeHomology
noncomputable section

theorem chartPiece_oriented (K : Set fermatTop) (h : ChartPiece K) :
    ∃ z : supportH fermatTop K 7, Oriented fermatTop 7 pointOrientation K z := by
  obtain ⟨x,hx⟩ := h.2
  exact localSupportedClass_exists (patch x) K hx

variable (goodLocal : ∀ K : Set fermatTop, ChartPiece K → Good fermatTop 7 K)

def wholeSupportClass : supportH fermatTop Set.univ 7 :=
  Classical.choose (whole_oriented goodLocal pointOrientation chartPiece_oriented).exists

theorem wholeSupportClass_oriented :
    Oriented fermatTop 7 pointOrientation Set.univ (wholeSupportClass goodLocal) :=
  Classical.choose_spec (whole_oriented goodLocal pointOrientation chartPiece_oriented).exists

theorem wholeSupportClass_unique (z : supportH fermatTop Set.univ 7)
    (hz : Oriented fermatTop 7 pointOrientation Set.univ z) :
    z = wholeSupportClass goodLocal := by
  letI : CompactSpace (↑fermatTop) := WST.Hodge.FermatCompactHausdorff.fermat_compact
  exact oriented_unique fermatTop 7 pointOrientation (all_compact_good goodLocal Set.univ isCompact_univ)
    hz (wholeSupportClass_oriented goodLocal)

def absoluteNoMarkIso (X : TopCat.{0}) (A : Set X) (hA : A = ∅) (n : ℕ) :
    (absC X).homology n ≅ relativeHomology X A n := by
  subst A
  exact absoluteRelativeEmptyHomologyIso X n

theorem absoluteNoMarkIso_restrict (X : TopCat.{0}) (A B : Set X)
    (hA : A = ∅) (hAB : A ⊆ B) (n : ℕ) :
    (absoluteNoMarkIso X A hA n).hom ≫
      HomologicalComplex.homologyMap (tripleRightChains X A B hAB) n =
      HomologicalComplex.homologyMap (projectionChains X B) n := by
  subst A
  exact absolute_restrict_homology X B n

def wholeAbsoluteIso :
    (absC fermatTop).homology 8 ≅ relativeHomology fermatTop ((Set.univ : Set fermatTop)ᶜ) 8 :=
  absoluteNoMarkIso fermatTop _ compl_univ 8

def absoluteFundamentalClass : (absC fermatTop).homology 8 :=
  wholeAbsoluteIso.inv
    (explicitHomologyEquiv (supportC fermatTop Set.univ) 7 (wholeSupportClass goodLocal))

theorem absoluteFundamentalClass_relative :
    wholeAbsoluteIso.hom (absoluteFundamentalClass goodLocal) =
      explicitHomologyEquiv (supportC fermatTop Set.univ) 7 (wholeSupportClass goodLocal) :=
  congrArg (fun f => f (explicitHomologyEquiv (supportC fermatTop Set.univ) 7
    (wholeSupportClass goodLocal))) wholeAbsoluteIso.inv_hom_id

theorem absoluteFundamentalClass_point (x : fermatTop) :
    HomologicalComplex.homologyMap (projectionChains fermatTop ({x} : Set fermatTop)ᶜ) 8
      (absoluteFundamentalClass goodLocal) =
      fermatPointOrientedClass x collar collar_pos collar_lt_half := by
  have h := wholeSupportClass_oriented goodLocal x (Set.mem_univ x)
  have hh := explicitHomologyEquiv_natural
    (restrict fermatTop (Set.subset_univ ({x} : Set fermatTop))) 7 (wholeSupportClass goodLocal)
  change explicitHomologyEquiv (supportC fermatTop ({x} : Set fermatTop)) 7
      (pointRestr fermatTop (Set.mem_univ x) 7 (wholeSupportClass goodLocal)) =
    HomologicalComplex.homologyMap
      (restrict fermatTop (Set.subset_univ ({x} : Set fermatTop))) 8
      (explicitHomologyEquiv (supportC fermatTop Set.univ) 7 (wholeSupportClass goodLocal)) at hh
  rw [h,pointOrientation_categorical] at hh
  have he := congrArg (fun f => f (absoluteFundamentalClass goodLocal))
    (absoluteNoMarkIso_restrict fermatTop ((Set.univ : Set fermatTop)ᶜ) ({x} : Set fermatTop)ᶜ
      compl_univ (compl_subset_compl.mpr (Set.subset_univ ({x} : Set fermatTop))) 8)
  change HomologicalComplex.homologyMap
      (restrict fermatTop (Set.subset_univ ({x} : Set fermatTop))) 8
      (wholeAbsoluteIso.hom (absoluteFundamentalClass goodLocal)) = _ at he
  rw [absoluteFundamentalClass_relative] at he
  exact he.symm.trans hh.symm

#print axioms chartPiece_oriented
#print axioms wholeSupportClass
#print axioms wholeSupportClass_oriented
#print axioms wholeSupportClass_unique
#print axioms absoluteNoMarkIso
#print axioms absoluteNoMarkIso_restrict
#print axioms wholeAbsoluteIso
#print axioms absoluteFundamentalClass
#print axioms absoluteFundamentalClass_relative
#print axioms absoluteFundamentalClass_point
end
end WST.Hodge.FermatFundamentalAssembly

import HodgeFiniteOrientationGluing
import HodgeSupportHomologyCategorical
import HodgeFermatFiniteCompactChartCover

/-! The actual local Fermat fundamental classes, transported into the
explicit integral supported homology quotient used in finite gluing.
A fixed admissible collar parameter defines a canonical point family.
Every subset of a larger chart interior, in particular every compact
chart piece, inherits a common class restricting to that point family. -/
namespace WST.Hodge.FermatLocalSupportedOrientation
open CategoryTheory Set
open WST.Hodge.SupportHomologyGluing WST.Hodge.FiniteSupportGluing
open WST.Hodge.SupportHomologyCategorical WST.Hodge.FiniteOrientationGluing
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.RelativePairMap
open WST.Hodge.FermatPointChartHomology WST.Hodge.FermatAmbientPointOrientation
open WST.Hodge.FermatCompactChartCube WST.Hodge.FermatChartLocalFundamental
open WST.Hodge.FermatFiniteCompactChartCover
noncomputable section
set_option maxHeartbeats 2000000

/-- Canonical identity map for the inclusion of actual complements. -/
def restrictionPair (X : TopCat.{0}) {K L : Set X} (h : L ⊆ K) :
    PairMap X Kᶜ X Lᶜ :=
  ⟨𝟙 X,fun x hx => (compl_subset_compl.mpr h) hx⟩

theorem restrict_chain (X : TopCat.{0}) {K L : Set X} (h : L ⊆ K) :
    restrict X h = relativeChainMap (restrictionPair X h) := by
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  obtain ⟨z,rfl⟩ := (imageSub X Kᶜ n).mkQ_surjective x
  change (imageSub X Lᶜ n).mkQ z =
    relativeMapDegree (restrictionPair X h) n ((imageSub X Kᶜ n).mkQ z)
  rw [relativeMap_mkQ]
  change (imageSub X Lᶜ n).mkQ z =
    (imageSub X Lᶜ n).mkQ ((singularF.map (𝟙 X)).f n z)
  rw [singularF.map_id]
  rfl

theorem categorical_restr (X : TopCat.{0}) {K L : Set X} (h : L ⊆ K)
    (n : ℕ) (z : supportH X K n) :
    explicitHomologyEquiv (supportC X L) n (restr X h n z) =
      relativeHomologyMap (restrictionPair X h) (n+1)
        (explicitHomologyEquiv (supportC X K) n z) := by
  unfold restr
  rw [explicitHomologyEquiv_natural,restrict_chain]
  rfl

def collar : ℝ := 1/4
theorem collar_pos : 0 < collar := by norm_num [collar]
theorem collar_lt_half : collar < 1/2 := by norm_num [collar]

def pointOrientation (x : fermatTop) : supportH fermatTop ({x} : Set fermatTop) 7 :=
  (explicitHomologyEquiv (supportC fermatTop ({x} : Set fermatTop)) 7).symm
    (fermatPointOrientedClass x collar collar_pos collar_lt_half)

theorem pointOrientation_categorical (x : fermatTop) :
    explicitHomologyEquiv (supportC fermatTop ({x} : Set fermatTop)) 7 (pointOrientation x) =
      fermatPointOrientedClass x collar collar_pos collar_lt_half :=
  LinearEquiv.apply_symm_apply _ _

variable {x : fermatTop} (p : Patch x)

def patchOrientation : supportH fermatTop (bigInterior p) 7 :=
  (explicitHomologyEquiv (supportC fermatTop (bigInterior p)) 7).symm
    (localFundamentalClass p.chart.hjk p.chart.ha (parameter p.chart) p.r p.hr p.bigFit
      collar collar_pos collar_lt_half)

theorem patchOrientation_categorical :
    explicitHomologyEquiv (supportC fermatTop (bigInterior p)) 7 (patchOrientation p) =
      localFundamentalClass p.chart.hjk p.chart.ha (parameter p.chart) p.r p.hr p.bigFit
        collar collar_pos collar_lt_half :=
  LinearEquiv.apply_symm_apply _ _

theorem pointPair_eq (y : fermatTop) (hy : y ∈ bigInterior p) :
    restrictionPair fermatTop (singleton_subset_iff.mpr hy) =
      restrictToPoint p.chart.hjk p.chart.ha (parameter p.chart) p.r y hy := by
  apply PairMap.ext_hom
  rfl

theorem patchOrientation_oriented :
    Oriented fermatTop 7 pointOrientation (bigInterior p) (patchOrientation p) := by
  intro y hy
  apply (explicitHomologyEquiv (supportC fermatTop ({y} : Set fermatTop)) 7).injective
  change explicitHomologyEquiv (supportC fermatTop ({y} : Set fermatTop)) 7
      (restr fermatTop (singleton_subset_iff.mpr hy) 7 (patchOrientation p)) =
    explicitHomologyEquiv (supportC fermatTop ({y} : Set fermatTop)) 7 (pointOrientation y)
  rw [categorical_restr,patchOrientation_categorical,pointOrientation_categorical,pointPair_eq]
  exact localFundamentalClass_restrict p.chart.hjk p.chart.ha (parameter p.chart) p.r p.hr p.bigFit
    y hy collar collar_pos collar_lt_half

def localSupportedClass (L : Set fermatTop) (hL : L ⊆ bigInterior p) :
    supportH fermatTop L 7 :=
  restr fermatTop hL 7 (patchOrientation p)

theorem localSupportedClass_oriented (L : Set fermatTop) (hL : L ⊆ bigInterior p) :
    Oriented fermatTop 7 pointOrientation L (localSupportedClass p L hL) :=
  oriented_restriction fermatTop 7 pointOrientation hL (patchOrientation_oriented p)

theorem localSupportedClass_exists (L : Set fermatTop) (hL : L ⊆ bigInterior p) :
    ∃ z : supportH fermatTop L 7, Oriented fermatTop 7 pointOrientation L z :=
  ⟨localSupportedClass p L hL,localSupportedClass_oriented p L hL⟩

def pieceOrientation (K : Set fermatTop) :
    supportH fermatTop (piece p K) 7 :=
  localSupportedClass p (piece p K) (piece_subset_big p K)

theorem pieceOrientation_oriented (K : Set fermatTop) :
    Oriented fermatTop 7 pointOrientation (piece p K) (pieceOrientation p K) :=
  localSupportedClass_oriented p _ _

#print axioms restrict_chain
#print axioms categorical_restr
#print axioms pointOrientation
#print axioms pointOrientation_categorical
#print axioms patchOrientation_categorical
#print axioms pointPair_eq
#print axioms patchOrientation_oriented
#print axioms localSupportedClass_oriented
#print axioms localSupportedClass_exists
#print axioms pieceOrientation_oriented
end
end WST.Hodge.FermatLocalSupportedOrientation

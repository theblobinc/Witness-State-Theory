import HodgeFermatNormalPairPointwise
import HodgeGeneralPrismRelative

/-! Actual normal-box relative deformation data in TopCat. The source
uses the already-qualified pointwise pair maps; generic relative prism
supplies the endpoint chain homotopy. -/
namespace WST.Hodge.FermatNormalRelativeData
open CategoryTheory Limits Convexity AlgebraicTopology
open Set Topology Metric
open WST.Hodge.AffineSimplex WST.Hodge.RelativePairMap
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismRelative
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts WST.Hodge.FermatHyperplaneSquare
open WST.Hodge.FermatCommonSurface WST.Hodge.FermatNormalBox
open WST.Hodge.FermatNormalDeformation WST.Hodge.FermatNormalPairPointwise
noncomputable section

def simplexTime (w : Δ 1) : Time :=
  ⟨w.weights 1,StdSimplex.weights_nonneg 1,StdSimplex.weights_apply_le_one w 1⟩

theorem simplexTime_continuous : Continuous simplexTime := by
  apply Continuous.subtype_mk
  have hw : Continuous (fun w : Δ 1 => fun i : Fin 2 => w.weights i) :=
    (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin 2)).continuous
  exact (continuous_apply 1).comp hw

theorem simplexTime_zero : simplexTime time0 = timeZero := by
  apply Subtype.ext
  simp [simplexTime,time0,timeZero,Finsupp.single_apply]

theorem simplexTime_one : simplexTime time1 = timeOne := by
  apply Subtype.ext
  simp [simplexTime,time1,timeOne,Finsupp.single_apply]

def reparamTime {T : Type} [TopologicalSpace T] (f : C(Time × T,T)) : C(Δ 1 × T,T) :=
  f.comp ⟨fun z => (simplexTime z.1,z.2),
    (simplexTime_continuous.comp continuous_fst).prodMk continuous_snd⟩

section Normal
variable {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (c : Tangent) (e : ℝ)
    (hs : Metric.ball c e ×ˢ Metric.ball (0 : Normal) e ⊆
      splitOpen hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)))

abbrev BoxT := TopCat.of (ActualBox hjk ha h0 h1 c e)
abbrev NormalT := TopCat.of (NormalBall e)
def markedBox : Set (BoxT hjk ha h0 h1 c e) := {p | p.val.val ∉ commonZero}
def markedNormal : Set (NormalT e) := {n | n.val ≠ 0}

def projectPair : PairMap (BoxT hjk ha h0 h1 c e) (markedBox hjk ha h0 h1 c e)
    (NormalT e) (markedNormal e) :=
  ⟨TopCat.ofHom ⟨actualProject hjk ha h0 h1 c e hs,
    actualProject_continuous hjk ha h0 h1 c e hs⟩,
    fun p hp => (actual_projection_complement hjk ha h0 h1 c e hs p).mpr hp⟩

def includePair (he : 0 < e) : PairMap (NormalT e) (markedNormal e)
    (BoxT hjk ha h0 h1 c e) (markedBox hjk ha h0 h1 c e) :=
  ⟨TopCat.ofHom ⟨actualInclude hjk ha h0 h1 c e hs he,
    actualInclude_continuous hjk ha h0 h1 c e hs he⟩,
    fun n hn => (actual_inclusion_complement hjk ha h0 h1 c e hs he n).mpr hn⟩

theorem project_after_include (he : 0 < e) :
    PairMap.comp (includePair hjk ha h0 h1 c e hs he) (projectPair hjk ha h0 h1 c e hs) =
      PairMap.id (NormalT e) (markedNormal e) := by
  apply PairMap.ext_hom
  ext n : 1
  exact actual_project_include hjk ha h0 h1 c e hs he n

set_option maxHeartbeats 500000 in
def normalPairH : C(Δ 1 × BoxT hjk ha h0 h1 c e, BoxT hjk ha h0 h1 c e) :=
  reparamTime (⟨fun z : Time × ActualBox hjk ha h0 h1 c e =>
      actualContract hjk ha h0 h1 c e hs z.1 z.2,
    actualContract_continuous hjk ha h0 h1 c e hs⟩ :
      C(Time × ActualBox hjk ha h0 h1 c e, ActualBox hjk ha h0 h1 c e))

theorem normalPairH_support (t : Δ 1) (p : BoxT hjk ha h0 h1 c e)
    (hp : p ∈ markedBox hjk ha h0 h1 c e) :
    normalPairH hjk ha h0 h1 c e hs (t,p) ∈ markedBox hjk ha h0 h1 c e :=
  (actual_contract_complement hjk ha h0 h1 c e hs (simplexTime t) p).mpr hp

theorem normalPairH_bottom :
    endpointPair (normalPairH hjk ha h0 h1 c e hs) (normalPairH_support hjk ha h0 h1 c e hs) time0 =
      PairMap.id (BoxT hjk ha h0 h1 c e) (markedBox hjk ha h0 h1 c e) := by
  apply PairMap.ext_hom
  ext p : 1
  change actualContract hjk ha h0 h1 c e hs (simplexTime time0) p = p
  rw [simplexTime_zero,actual_contract_endpoint_zero]

theorem normalPairH_top (he : 0 < e) :
    endpointPair (normalPairH hjk ha h0 h1 c e hs) (normalPairH_support hjk ha h0 h1 c e hs) time1 =
      PairMap.comp (projectPair hjk ha h0 h1 c e hs) (includePair hjk ha h0 h1 c e hs he) := by
  apply PairMap.ext_hom
  ext p : 1
  change actualContract hjk ha h0 h1 c e hs (simplexTime time1) p =
    actualInclude hjk ha h0 h1 c e hs he (actualProject hjk ha h0 h1 c e hs p)
  rw [simplexTime_one,actual_include_project]

def normalPairChainHomotopy (he : 0 < e) :
    Homotopy (relativeChainMap (PairMap.comp (projectPair hjk ha h0 h1 c e hs)
      (includePair hjk ha h0 h1 c e hs he)))
      (relativeChainMap (PairMap.id (BoxT hjk ha h0 h1 c e) (markedBox hjk ha h0 h1 c e))) := by
  rw [← normalPairH_bottom hjk ha h0 h1 c e hs, ← normalPairH_top hjk ha h0 h1 c e hs he]
  exact actualRelativeHomotopy (normalPairH hjk ha h0 h1 c e hs) (normalPairH_support hjk ha h0 h1 c e hs)

end Normal

#print axioms simplexTime_continuous
#print axioms project_after_include
#print axioms normalPairH_support
#print axioms normalPairH_bottom
#print axioms normalPairH_top
#print axioms normalPairChainHomotopy
end
end WST.Hodge.FermatNormalRelativeData

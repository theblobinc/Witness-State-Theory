import HodgeFermatNormalRelativeData

/-! Actual relative homology isomorphism of a pair deformation retract,
and its direct application to the Fermat common-surface normal box.
This computes a comparison isomorphism, not the normal homology rank or
a primitive Thom generator. -/
namespace WST.Hodge.FermatNormalRelativeIso
open CategoryTheory Limits
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts WST.Hodge.FermatHyperplaneSquare
open WST.Hodge.FermatCommonSurface WST.Hodge.FermatNormalBox
open WST.Hodge.FermatNormalDeformation WST.Hodge.FermatNormalPairPointwise
open WST.Hodge.FermatNormalRelativeData
open Set Topology Metric
noncomputable section

def pairRetractionHomologyIso {X Y : TopCat.{0}} {A : Set X} {B : Set Y}
    (f : PairMap X A Y B) (g : PairMap Y B X A)
    (hstrict : PairMap.comp g f = PairMap.id Y B)
    (hhom : Homotopy (relativeChainMap (PairMap.comp f g))
      (relativeChainMap (PairMap.id X A))) (n : ℕ) :
    relativeHomology X A n ≅ relativeHomology Y B n where
  hom := relativeHomologyMap f n
  inv := relativeHomologyMap g n
  hom_inv_id := by
    rw [← relativeHomologyMap_comp]
    have h : relativeHomologyMap (PairMap.comp f g) n =
        relativeHomologyMap (PairMap.id X A) n := hhom.homologyMap_eq n
    rw [h,relativeHomologyMap_id]
  inv_hom_id := by
    rw [← relativeHomologyMap_comp,hstrict,relativeHomologyMap_id]

def normalRelativeHomologyIso {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (c : Tangent) (e : ℝ)
    (hs : Metric.ball c e ×ˢ Metric.ball (0 : Normal) e ⊆
      splitOpen hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)))
    (he : 0 < e) (n : ℕ) :
    relativeHomology (BoxT hjk ha h0 h1 c e) (markedBox hjk ha h0 h1 c e) n ≅
      relativeHomology (NormalT e) (markedNormal e) n :=
  pairRetractionHomologyIso (projectPair hjk ha h0 h1 c e hs)
    (includePair hjk ha h0 h1 c e hs he)
    (project_after_include hjk ha h0 h1 c e hs he)
    (normalPairChainHomotopy hjk ha h0 h1 c e hs he) n

#print axioms pairRetractionHomologyIso
#print axioms normalRelativeHomologyIso
end
end WST.Hodge.FermatNormalRelativeIso

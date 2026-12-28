import HodgeFermatNormalCohomology
import HodgeCubeLocalOrderedCohomology

/-! The genuine local Thom cohomology generator in the actual
normal pair. Its normalization is the literal closed ordered
cube cocycle pulled back along the actual cube inclusion.
Independent positive radii and collar parameters give the same
ambient class, and actual overlapping normal projections induce
equal pullbacks on the common normal box. -/
namespace WST.Hodge.FermatLocalThomClass
open CategoryTheory Limits AlgebraicTopology Set Metric
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.SmallRelativeIntegralCochains
open WST.Hodge.FermatNormalHomology WST.Hodge.FermatNormalRadius
open WST.Hodge.FermatNormalBox WST.Hodge.FermatNormalRelativeData
open WST.Hodge.FermatNormalBoxCohomology WST.Hodge.FermatNormalCohomology
open WST.Hodge.NormalCubeRelativeIso WST.Hodge.CubeLocalOrderedCohomology
open WST.Hodge.CubeLocalCohomologyConcentration WST.Hodge.CubePuncturePrimitive
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
open WST.Hodge.ModuleCatConnecting
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatFourCharts
open WST.Hodge.FermatNormalSliceHomology WST.Hodge.FermatNormalBoxOverlap
open WST.Hodge.FermatTransitionPair WST.Hodge.FermatHyperplaneSquare
noncomputable section

theorem fullNormalCohomologyIso_hom (r : ℝ) (hr : 0 < r) (n : ℕ) :
    (fullNormalCohomologyIso r hr n).hom = pairCohomologyMap (cubeInFull r hr) n := by
  change (fullNormalBallCohomologyIso r hr n).hom ≫ pairCohomologyMap (cubeToNormalPair r hr) n = _
  rw [fullNormalBallCohomologyIso_hom,← pairCohomologyMap_comp]
  rfl

theorem fullNormalCohomologyIso_radius (e f : ℝ) (he : 0 < e) (hf : 0 < f) (n : ℕ) :
    fullNormalCohomologyIso e he n = fullNormalCohomologyIso f hf n := by
  apply Iso.ext
  rw [fullNormalCohomologyIso_hom,fullNormalCohomologyIso_hom,cubeInFull_scale e f he hf,
    pairCohomologyMap_comp,scalarPair_cohomology_id,Category.id_comp]

def fullNormalThomClassAt (e : ℝ) (he : 0 < e) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    PairCohomology normalTop puncture 4 :=
  (fullNormalCohomologyIso e he 4).inv (orderedTopClass 3 ε hp hε)

theorem fullNormalThomClassAt_independent (e f : ℝ) (he : 0 < e) (hf : 0 < f)
    (ε δ : ℝ) (hp : 0 < ε) (hε : ε < 1/2) (hq : 0 < δ) (hδ : δ < 1/2) :
    fullNormalThomClassAt e he ε hp hε = fullNormalThomClassAt f hf δ hq hδ := by
  unfold fullNormalThomClassAt
  rw [fullNormalCohomologyIso_radius e f he hf,
    orderedTopClass_independent_radius 3 ε δ hp hε hq hδ]

def fullNormalThomClass : PairCohomology normalTop puncture 4 :=
  fullNormalThomClassAt 1 (by norm_num) (1/4) (by norm_num) (by norm_num)

theorem fullNormalThomClass_pullback (e : ℝ) (he : 0 < e)
    (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    pairCohomologyMap (cubeInFull e he) 4 fullNormalThomClass = orderedTopClass 3 ε hp hε := by
  rw [← fullNormalCohomologyIso_hom e he 4]
  have heq : fullNormalThomClass = fullNormalThomClassAt e he ε hp hε :=
    fullNormalThomClassAt_independent 1 e (by norm_num) he (1/4) ε (by norm_num) (by norm_num) hp hε
  rw [heq]
  exact congrArg (fun f => f (orderedTopClass 3 ε hp hε)) (fullNormalCohomologyIso e he 4).inv_hom_id

theorem fullNormalThomClass_ordered_eval (e : ℝ) (he : 0 < e)
    (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (localDualIso 3 4).hom (pairCohomologyMap (cubeInFull e he) 4 fullNormalThomClass)
      (punctureClass 3 ε hp hε) = 1 := by
  rw [fullNormalThomClass_pullback e he ε hp hε]
  exact orderedTopClass_eval 3 ε hp hε

theorem fullNormalThomClass_unique (e : ℝ) (he : 0 < e)
    (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2)
    (x : PairCohomology normalTop puncture 4)
    (hx : (localDualIso 3 4).hom (pairCohomologyMap (cubeInFull e he) 4 x)
      (punctureClass 3 ε hp hε) = 1) :
    x = fullNormalThomClass := by
  apply (ModuleCat.mono_iff_injective (fullNormalCohomologyIso e he 4).hom).mp inferInstance
  rw [fullNormalCohomologyIso_hom e he 4,fullNormalThomClass_pullback e he ε hp hε]
  exact orderedTopClass_unique 3 ε hp hε _ hx

section Box
variable {j k : Fin 6} {a : ℂ}
variable (hjk : j ≠ k) (ha : a ≠ 0)
variable (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
variable (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k)
variable (c : Tangent) (r : ℝ) (hr : 0 < r)
variable (hs : Metric.ball c r ×ˢ Metric.ball (0 : Normal) r ⊆
      splitOpen hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)))

def boxThomClass : PairCohomology (BoxT hjk ha h0 h1 c r) (markedBox hjk ha h0 h1 c r) 4 :=
  (fullNormalBoxCohomologyIso hjk ha h0 h1 c r hr hs 4).hom fullNormalThomClass

def cubeIntoBox : PairMap (cubeTop 4) (puncturedSet 3)
    (BoxT hjk ha h0 h1 c r) (markedBox hjk ha h0 h1 c r) :=
  PairMap.comp (cubeToNormalPair r hr) (includePair hjk ha h0 h1 c r hs hr)

theorem cubeIntoBox_pullback (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    pairCohomologyMap (cubeIntoBox hjk ha h0 h1 c r hr hs) 4
      (boxThomClass hjk ha h0 h1 c r hr hs) = orderedTopClass 3 ε hp hε := by
  have he : pairCohomologyMap (cubeIntoBox hjk ha h0 h1 c r hr hs) 4 =
      (boxBallCohomologyIso hjk ha h0 h1 c r hr hs 4).hom ≫
        (normalBallCohomologyIso r hr 4).hom := by
    unfold cubeIntoBox
    rw [pairCohomologyMap_comp]
    rfl
  rw [he]
  change (normalBallCohomologyIso r hr 4).hom
    ((boxBallCohomologyIso hjk ha h0 h1 c r hr hs 4).hom
      ((boxBallCohomologyIso hjk ha h0 h1 c r hr hs 4).inv
        ((fullNormalBallCohomologyIso r hr 4).hom fullNormalThomClass))) = _
  have h := congrArg (fun f => f ((fullNormalBallCohomologyIso r hr 4).hom fullNormalThomClass))
    (boxBallCohomologyIso hjk ha h0 h1 c r hr hs 4).inv_hom_id
  change (boxBallCohomologyIso hjk ha h0 h1 c r hr hs 4).hom
    ((boxBallCohomologyIso hjk ha h0 h1 c r hr hs 4).inv
      ((fullNormalBallCohomologyIso r hr 4).hom fullNormalThomClass)) =
      (fullNormalBallCohomologyIso r hr 4).hom fullNormalThomClass at h
  rw [h]
  change (fullNormalCohomologyIso r hr 4).hom fullNormalThomClass = _
  rw [fullNormalCohomologyIso_hom]
  exact fullNormalThomClass_pullback r hr ε hp hε

theorem boxThomClass_ordered_eval (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (localDualIso 3 4).hom (pairCohomologyMap (cubeIntoBox hjk ha h0 h1 c r hr hs) 4
      (boxThomClass hjk ha h0 h1 c r hr hs)) (punctureClass 3 ε hp hε) = 1 := by
  rw [cubeIntoBox_pullback hjk ha h0 h1 c r hr hs ε hp hε]
  exact orderedTopClass_eval 3 ε hp hε
end Box

section Overlap
variable {j k l m : Fin 6} {a b : ℂ}
variable (hjk : j ≠ k) (ha : a ≠ 0)
variable (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
variable (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k)
variable (v : FourParam hjk a)
variable (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
variable (hsurf : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ commonZero)
variable (r : ℝ) (hr : 0 < r)
variable (hop : ∀ w : BoxSpace,
    w ∈ Metric.ball (tangentCenter hjk h0 h1 v) r ×ˢ Metric.ball (0 : Normal) r →
      join (sepIndex hjk h0 h1) w ∈ sourceOverlap hjk ha l m b)
variable (hlm : l ≠ m) (hb : b ≠ 0)
variable (h0' : (0 : Fin 6) ≠ l ∧ (0 : Fin 6) ≠ m)
variable (h1' : (1 : Fin 6) ≠ l ∧ (1 : Fin 6) ≠ m)

include hv hsurf in
theorem boxThomClass_overlap :
    pairCohomologyMap (boxTargetPair hjk ha h0 h1 v r hop hlm hb h0' h1') 4 fullNormalThomClass =
    boxThomClass hjk ha h0 h1 (tangentCenter hjk h0 h1 v) r hr (boxSubset hjk ha h0 h1 v r hop) := by
  rw [actualBox_target_cohomology_iso hjk ha h0 h1 v hv hsurf r hr hop hlm hb h0' h1']
  rfl
end Overlap

#print axioms fullNormalCohomologyIso_hom
#print axioms fullNormalCohomologyIso_radius
#print axioms fullNormalThomClassAt_independent
#print axioms fullNormalThomClass_pullback
#print axioms fullNormalThomClass_ordered_eval
#print axioms fullNormalThomClass_unique
#print axioms cubeIntoBox_pullback
#print axioms boxThomClass_ordered_eval
#print axioms boxThomClass_overlap
end
end WST.Hodge.FermatLocalThomClass

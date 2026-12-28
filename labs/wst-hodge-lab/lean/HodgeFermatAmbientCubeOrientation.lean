import HodgeCubeInteriorOrientation
import HodgeFermatAmbientPointOrientation

/-! Genuine recentered moving-cube homotopy in complex four-space.
The same actual ordered boundary-relative eight-cube class maps to
the canonical translated ambient point class at every interior point.
This is the local constancy certificate on a closed coordinate cube,
not yet a global manifold fundamental class. -/
namespace WST.Hodge.FermatAmbientCubeOrientation
open CategoryTheory AlgebraicTopology
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary WST.Hodge.IntervalPrism
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
open WST.Hodge.CubeRealCoordinates WST.Hodge.CubeMoveCenter WST.Hodge.CubeInteriorOrientation
open WST.Hodge.CubePuncturePairSupport WST.Hodge.CubePuncturePrimitive
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismRelative WST.Hodge.RelativeHomotopyNaturality
open WST.Hodge.FermatChartLinearizationHomology WST.Hodge.FermatAmbientLocalRankOne
open WST.Hodge.FermatAmbientPointOrientation WST.Hodge.FermatCenteredChartNaturality
open WST.Hodge.FermatPointChartHomology
noncomputable section

variable (a : RealCoordinates 8) (ha : ∀ i, |a i| < 1)

theorem fromCube_injective : Function.Injective fromCube := by
  intro x y h
  have he := congrArg toCube h
  rw [to_from,to_from] at he
  exact he

theorem cubeMove_time (t : Δ 1) (x : Cube 8) :
    cubeMoveHomotopy a ha (t,x) =
      cubeMoveHomeomorph (fun i => t.weights 1 * a i) (moveParam_bound a ha t) x := rfl

def recenteredMove : C(Δ 1 × cubeTop 8, ambientTop) where
  toFun p := fromCube (cubeMoveHomotopy a ha (p.1,p.2)) -
    fromCube (cubeMoveHomotopy a ha (p.1,centerCube 7))
  continuous_toFun := by
    exact (fromCube_continuous.comp (cubeMoveHomotopy a ha).continuous).sub
      (fromCube_continuous.comp ((cubeMoveHomotopy a ha).continuous.comp
        (continuous_fst.prodMk continuous_const)))

theorem recenteredMove_support (t : Δ 1) (x : cubeTop 8) (hx : x ∈ puncturedSet 7) :
    recenteredMove a ha (t,x) ∈ ambientPuncture := by
  intro he
  change fromCube (cubeMoveHomotopy a ha (t,x)) -
    fromCube (cubeMoveHomotopy a ha (t,centerCube 7)) = 0 at he
  have h := fromCube_injective (sub_eq_zero.mp he)
  rw [cubeMove_time a ha,cubeMove_time a ha] at h
  have h' := (cubeMoveHomeomorph (fun i => t.weights 1 * a i) (moveParam_bound a ha t)).injective h
  rw [punctured_eq_compl_center] at hx
  exact hx h'

def cubeAtPointPair :
    PairMap (cubeTop 8) (interiorPuncture 7 a ha) ambientTop
      (pointComplement ambientTop (fromCube (interiorPoint 7 a ha))) :=
  ⟨fromCubePair.hom,fun x hx he => hx (fromCube_injective he)⟩

theorem recenteredMove_bottom :
    endpointPair (recenteredMove a ha) (recenteredMove_support a ha) time0 = fromCubePair := by
  apply PairMap.ext_hom
  ext x : 1
  change fromCube (cubeMoveHomotopy a ha (v0,x)) -
    fromCube (cubeMoveHomotopy a ha (v0,centerCube 7)) = fromCube x
  rw [cubeMoveHomotopy_bottom,cubeMoveHomotopy_bottom,
    (fromCube_center_iff _).mpr rfl,sub_zero]

theorem recenteredMove_top :
    endpointPair (recenteredMove a ha) (recenteredMove_support a ha) time1 =
      PairMap.comp (movePointPair 7 a ha)
        (PairMap.comp (cubeAtPointPair a ha) (centerPair (fromCube (interiorPoint 7 a ha)))) := by
  apply PairMap.ext_hom
  ext x : 1
  change fromCube (cubeMoveHomotopy a ha (v1,x)) -
    fromCube (cubeMoveHomotopy a ha (v1,centerCube 7)) =
    fromCube (cubeMoveHomeomorph a ha x) - fromCube (interiorPoint 7 a ha)
  rw [cubeMoveHomotopy_top,cubeMoveHomotopy_top,cubeMove_center]
  rfl

theorem recenteredMove_homology (k : ℕ) :
    (movePointIso 7 a ha k).hom ≫ relativeHomologyMap (cubeAtPointPair a ha) k ≫
      (centerIso (fromCube (interiorPoint 7 a ha)) k).hom = relativeHomologyMap fromCubePair k := by
  have h := relativeEndpointMap_eq (recenteredMove a ha) (recenteredMove_support a ha)
    fromCubePair _ (recenteredMove_bottom a ha) (recenteredMove_top a ha) k
  rw [relativeHomologyMap_comp,relativeHomologyMap_comp] at h
  exact h

theorem interiorClass_ambient (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomologyMap (cubeAtPointPair a ha) 8 (interiorOrderedClass 7 a ha ε hp hε) =
      atPointOrientedClass (fromCube (interiorPoint 7 a ha)) ε hp hε := by
  let I := centerIso (fromCube (interiorPoint 7 a ha)) 8
  have h := congrArg (fun f => f (punctureClass 7 ε hp hε)) (recenteredMove_homology a ha 8)
  change I.hom (relativeHomologyMap (cubeAtPointPair a ha) 8
    (interiorOrderedClass 7 a ha ε hp hε)) = ambientOrientedClass ε hp hε at h
  rw [← atPointOrientedClass_center (fromCube (interiorPoint 7 a ha)) ε hp hε] at h
  have hinj : Function.Injective I.hom := by
    intro x y he
    have he' := congrArg (fun z => I.inv z) he
    have hx := congrArg (fun f => f x) I.hom_inv_id
    have hy := congrArg (fun f => f y) I.hom_inv_id
    exact hx.symm.trans (he'.trans hy)
  exact hinj h

theorem commonBoundaryClass_ambient (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomologyMap (PairMap.comp (pointIncl 7 a ha) (cubeAtPointPair a ha)) 8
      (commonBoundaryClass 7 ε hp hε) =
      atPointOrientedClass (fromCube (interiorPoint 7 a ha)) ε hp hε := by
  rw [relativeHomologyMap_comp]
  change relativeHomologyMap (cubeAtPointPair a ha) 8
    (relativeHomologyMap (pointIncl 7 a ha) 8 (commonBoundaryClass 7 ε hp hε)) = _
  rw [commonBoundaryClass_restrict,interiorClass_ambient]

#print axioms fromCube_injective
#print axioms cubeMove_time
#print axioms recenteredMove
#print axioms recenteredMove_support
#print axioms cubeAtPointPair
#print axioms recenteredMove_bottom
#print axioms recenteredMove_top
#print axioms recenteredMove_homology
#print axioms interiorClass_ambient
#print axioms commonBoundaryClass_ambient
end
end WST.Hodge.FermatAmbientCubeOrientation

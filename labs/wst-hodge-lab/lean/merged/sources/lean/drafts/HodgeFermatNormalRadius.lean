import HodgeFermatNormalLocalRankOne
import HodgeOpenNeighborhoodExcision
import HodgeFermatNormalHomology

/-! Canonical inclusion of every positive normal ball into the full ordered
complex two-space puncture pair is an actual integral excision isomorphism.
The ordered local generator has the same ambient image at every positive
radius, by the actual nonzero complex scalar homotopy. -/
namespace WST.Hodge.FermatNormalRadius
open Set Metric CategoryTheory Limits
open WST.Hodge.AffineSingularBoundary WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairMap WST.Hodge.OpenNeighborhoodExcision
open WST.Hodge.FermatNormalBox WST.Hodge.FermatNormalPairPointwise
open WST.Hodge.FermatNormalRelativeData WST.Hodge.FermatNormalRelativeIso
open WST.Hodge.FermatNormalHomology WST.Hodge.FermatNormalLocalRankOne
open WST.Hodge.NormalCubeRelativeIso WST.Hodge.NormalCubeCoordinates
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
open WST.Hodge.CubePuncturePrimitive
set_option maxHeartbeats 2000000
noncomputable section

def ballInclusion (e : ℝ) : PairMap (NormalT e) (markedNormal e) normalTop puncture :=
  ⟨TopCat.ofHom ⟨Subtype.val,continuous_subtype_val⟩, fun _ hz => hz⟩

def normalBallExcisionIso (e : ℝ) (he : 0 < e) (n : ℕ) :
    relativeHomology (NormalT e) (markedNormal e) n ≅
      relativeHomology normalTop puncture n :=
  pointNeighborhoodHomologyIso normalTop (Metric.ball (0 : Normal) e) 0
    (Metric.mem_ball_self he) Metric.isOpen_ball isClosed_singleton n

theorem normalBallExcisionIso_hom (e : ℝ) (he : 0 < e) (n : ℕ) :
    (normalBallExcisionIso e he n).hom = relativeHomologyMap (ballInclusion e) n := by
  change HomologicalComplex.homologyMap
    (neighborhoodEquiv normalTop (Metric.ball (0 : Normal) e) ({(0 : normalTop)} : Set normalTop)ᶜ
      Metric.isOpen_ball isClosed_singleton.isOpen_compl
      (neighborhood_point_cover normalTop _ 0 (Metric.mem_ball_self he))).hom n = _
  have h := neighborhoodEquiv_hom normalTop (Metric.ball (0 : Normal) e)
    ({(0 : normalTop)} : Set normalTop)ᶜ Metric.isOpen_ball isClosed_singleton.isOpen_compl
    (neighborhood_point_cover normalTop _ 0 (Metric.mem_ball_self he))
  exact congrArg (fun g => HomologicalComplex.homologyMap g n) h

def cubeInFull (e : ℝ) (he : 0 < e) :
    PairMap (cubeTop 4) (puncturedSet 3) normalTop puncture :=
  PairMap.comp (cubeToNormalPair e he) (ballInclusion e)

theorem cubeInFull_coord (e : ℝ) (he : 0 < e) (x : Cube 4) :
    coord ((cubeInFull e he).hom x) = cubeCoords e x :=
  cubeIntoBall_coord e he x

theorem complexReal_coord (r : ℝ) (z : Normal) (i : Fin 4) :
    coord ((r : ℂ) • z) i = r * coord z i := by
  fin_cases i <;> simp [coord,Complex.mul_re,Complex.mul_im]

theorem cubeInFull_scale (e f : ℝ) (he : 0 < e) (hf : 0 < f) :
    cubeInFull f hf =
      PairMap.comp (cubeInFull e he)
        (scalarPair ((f/e : ℝ) : ℂ) (by exact_mod_cast div_ne_zero hf.ne' he.ne')) := by
  apply PairMap.ext_hom
  ext x : 1
  apply normalRealHomeomorph.injective
  change coord ((cubeInFull f hf).hom x) = coord (((f/e : ℝ) : ℂ) • (cubeInFull e he).hom x)
  funext i
  rw [complexReal_coord,cubeInFull_coord,cubeInFull_coord]
  unfold cubeCoords
  field_simp [ne_of_gt he]

theorem cubeInFull_homology_radius (e f : ℝ) (he : 0 < e) (hf : 0 < f) (n : ℕ) :
    relativeHomologyMap (cubeInFull e he) n =
      relativeHomologyMap (cubeInFull f hf) n := by
  rw [cubeInFull_scale e f he hf,relativeHomologyMap_comp,scalarPair_homology_id,Category.comp_id]

def fullNormalClass (e : ℝ) (he : 0 < e) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomology normalTop puncture 4 :=
  (normalBallExcisionIso e he 4).hom (normalOrientedClass e he ε hp hε)

theorem fullNormalClass_cube (e : ℝ) (he : 0 < e) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    fullNormalClass e he ε hp hε =
      relativeHomologyMap (cubeInFull e he) 4 (punctureClass 3 ε hp hε) := by
  unfold fullNormalClass normalOrientedClass cubeInFull
  rw [normalBallExcisionIso_hom,relativeHomologyMap_comp]
  rfl

theorem fullNormalClass_radius (e f : ℝ) (he : 0 < e) (hf : 0 < f)
    (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    fullNormalClass e he ε hp hε = fullNormalClass f hf ε hp hε := by
  rw [fullNormalClass_cube,fullNormalClass_cube,cubeInFull_homology_radius e f he hf]

def fullNormalOrientedIso (e : ℝ) (he : 0 < e) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomology normalTop puncture 4 ≅ Coeff :=
  (normalBallExcisionIso e he 4).symm ≪≫ normalOrientedIso e he ε hp hε

theorem fullNormalOrientedIso_unit (e f : ℝ) (he : 0 < e) (hf : 0 < f)
    (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (fullNormalOrientedIso e he ε hp hε).hom (fullNormalClass f hf ε hp hε) = 1 := by
  rw [← fullNormalClass_radius e f he hf ε hp hε]
  change (normalOrientedIso e he ε hp hε).hom
    ((normalBallExcisionIso e he 4).inv
      ((normalBallExcisionIso e he 4).hom (normalOrientedClass e he ε hp hε))) = 1
  have h := congrArg (fun g => g (normalOrientedClass e he ε hp hε))
    (normalBallExcisionIso e he 4).hom_inv_id
  change (normalBallExcisionIso e he 4).inv
      ((normalBallExcisionIso e he 4).hom (normalOrientedClass e he ε hp hε)) =
        normalOrientedClass e he ε hp hε at h
  rw [h,normalOrientedClass_unit]

#print axioms normalBallExcisionIso
#print axioms normalBallExcisionIso_hom
#print axioms cubeInFull_coord
#print axioms complexReal_coord
#print axioms cubeInFull_scale
#print axioms cubeInFull_homology_radius
#print axioms fullNormalClass_cube
#print axioms fullNormalClass_radius
#print axioms fullNormalOrientedIso
#print axioms fullNormalOrientedIso_unit
end
end WST.Hodge.FermatNormalRadius

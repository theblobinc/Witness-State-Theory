import HodgeNormalCubeRelativeIso
import HodgeCubeLocalRankOne

/-! Rank one and ordered orientation on the actual normal ball and Fermat
normal box. The unit is the transport of the actual ordered signed cube
generator, not a rank hypothesis or an independently chosen basis.
No global Thom class or overlap compatibility is asserted. -/
namespace WST.Hodge.FermatNormalLocalRankOne
open Set Metric CategoryTheory Limits
open WST.Hodge.AffineSingularBoundary WST.Hodge.RelativeSingularCohomology
open WST.Hodge.CubePuncturePrimitive WST.Hodge.CubeLocalRankOne
open WST.Hodge.FermatNormalBox WST.Hodge.FermatNormalPairPointwise
open WST.Hodge.FermatNormalRelativeData WST.Hodge.FermatNormalRelativeIso
open WST.Hodge.NormalCubeRelativeIso WST.Hodge.FermatCommonSurface
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatFourCharts
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatHyperplaneSquare
open WST.Hodge.FermatNormalDeformation
set_option maxHeartbeats 2000000
noncomputable section

def normalOrientedIso (e : ℝ) (he : 0 < e) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomology (NormalT e) (markedNormal e) 4 ≅ Coeff :=
  normalCubeRelativeIso e he 4 ≪≫ actualLocalOrientedIso 3 ε hp hε

def normalOrientedClass (e : ℝ) (he : 0 < e) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomology (NormalT e) (markedNormal e) 4 :=
  (normalCubeRelativeIso e he 4).inv (punctureClass 3 ε hp hε)

theorem normalOrientedClass_cube (e : ℝ) (he : 0 < e) (ε : ℝ) (hp : 0 < ε)
    (hε : ε < 1/2) :
    (normalCubeRelativeIso e he 4).hom (normalOrientedClass e he ε hp hε) =
      punctureClass 3 ε hp hε := by
  unfold normalOrientedClass
  exact congrArg (fun f => f (punctureClass 3 ε hp hε))
    (normalCubeRelativeIso e he 4).inv_hom_id

theorem normalOrientedClass_unit (e : ℝ) (he : 0 < e) (ε : ℝ) (hp : 0 < ε)
    (hε : ε < 1/2) :
    (normalOrientedIso e he ε hp hε).hom (normalOrientedClass e he ε hp hε) = 1 := by
  change (actualLocalOrientedIso 3 ε hp hε).hom
    ((normalCubeRelativeIso e he 4).hom (normalOrientedClass e he ε hp hε)) = 1
  rw [normalOrientedClass_cube,actualLocalOrientedIso_unit]

variable {j k : Fin 6} {a : ℂ}
variable (hjk : j ≠ k) (ha : a ≠ 0)
variable (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
variable (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (c : Tangent) (e : ℝ)
variable (hs : Metric.ball c e ×ˢ Metric.ball (0 : Normal) e ⊆
  splitOpen hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)))
variable (he : 0 < e) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2)

def boxOrientedIso :
    relativeHomology (BoxT hjk ha h0 h1 c e) (markedBox hjk ha h0 h1 c e) 4 ≅ Coeff :=
  normalRelativeHomologyIso hjk ha h0 h1 c e hs he 4 ≪≫ normalOrientedIso e he ε hp hε

def boxOrientedClass :
    relativeHomology (BoxT hjk ha h0 h1 c e) (markedBox hjk ha h0 h1 c e) 4 :=
  (normalRelativeHomologyIso hjk ha h0 h1 c e hs he 4).inv
    (normalOrientedClass e he ε hp hε)

theorem boxOrientedClass_normal :
    (normalRelativeHomologyIso hjk ha h0 h1 c e hs he 4).hom
      (boxOrientedClass hjk ha h0 h1 c e hs he ε hp hε) =
      normalOrientedClass e he ε hp hε := by
  unfold boxOrientedClass
  exact congrArg (fun f => f (normalOrientedClass e he ε hp hε))
    (normalRelativeHomologyIso hjk ha h0 h1 c e hs he 4).inv_hom_id

theorem boxOrientedClass_unit :
    (boxOrientedIso hjk ha h0 h1 c e hs he ε hp hε).hom
      (boxOrientedClass hjk ha h0 h1 c e hs he ε hp hε) = 1 := by
  change (normalOrientedIso e he ε hp hε).hom
    ((normalRelativeHomologyIso hjk ha h0 h1 c e hs he 4).hom
      (boxOrientedClass hjk ha h0 h1 c e hs he ε hp hε)) = 1
  rw [boxOrientedClass_normal,normalOrientedClass_unit]

#print axioms normalOrientedIso
#print axioms normalOrientedClass
#print axioms normalOrientedClass_cube
#print axioms normalOrientedClass_unit
#print axioms boxOrientedIso
#print axioms boxOrientedClass
#print axioms boxOrientedClass_normal
#print axioms boxOrientedClass_unit
end
end WST.Hodge.FermatNormalLocalRankOne

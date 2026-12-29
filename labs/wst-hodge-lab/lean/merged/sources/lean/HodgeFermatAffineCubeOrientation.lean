import HodgeFermatAmbientCubeOrientation

/-! Positive dilation and arbitrary translation preserve the actual
canonical centered ambient local orientation class. Consequently every
translated and positively rescaled closed real eight-cube has a common
boundary-relative orientation restricting to the canonical ambient
local class at each interior point. -/
namespace WST.Hodge.FermatAffineCubeOrientation
open CategoryTheory AlgebraicTopology
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary WST.Hodge.IntervalPrism
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeRadialHomotopy WST.Hodge.CubeRealCoordinates
open WST.Hodge.CubeInteriorOrientation WST.Hodge.CubePuncturePairSupport
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismRelative WST.Hodge.RelativeHomotopyNaturality
open WST.Hodge.FermatChartLinearizationHomology WST.Hodge.FermatAmbientLocalRankOne
open WST.Hodge.FermatAmbientPointOrientation WST.Hodge.FermatCenteredChartNaturality
open WST.Hodge.FermatPointChartHomology WST.Hodge.FermatAmbientCubeOrientation
noncomputable section

variable (r : ℝ) (hr : 0 < r)

def scalePair : PairMap ambientTop ambientPuncture ambientTop ambientPuncture :=
  ⟨TopCat.ofHom ⟨fun z : W => r • z,by fun_prop⟩,
    fun z hz he => hz ((smul_eq_zero.mp he).resolve_left (ne_of_gt hr))⟩

def scaleWeight (t : Δ 1) : ℝ := t.weights 0 + t.weights 1 * r

include hr in
theorem scaleWeight_pos (t : Δ 1) : 0 < scaleWeight r t := by
  unfold scaleWeight
  have h0 := t.weights_nonneg 0
  have h1 := t.weights_nonneg 1
  have hs := t.total_fin_two
  by_cases h : 0 < t.weights 0
  · exact add_pos_of_pos_of_nonneg h (mul_nonneg h1 hr.le)
  · have h' : t.weights 1 = 1 := by linarith
    rw [h',one_mul]
    linarith

def scaleHomotopy : C(Δ 1 × ambientTop, ambientTop) where
  toFun p := scaleWeight r p.1 • p.2
  continuous_toFun := by
    have h : Continuous (fun p : Δ 1 × ambientTop => scaleWeight r p.1) := by
      unfold scaleWeight
      fun_prop
    exact h.smul continuous_snd

include hr in
theorem scaleHomotopy_support (t : Δ 1) (z : ambientTop) (hz : z ∈ ambientPuncture) :
    scaleHomotopy r (t,z) ∈ ambientPuncture := by
  intro he
  change scaleWeight r t • z = 0 at he
  exact hz ((smul_eq_zero.mp he).resolve_left (ne_of_gt (scaleWeight_pos r hr t)))

theorem scaleHomotopy_bottom :
    endpointPair (scaleHomotopy r) (scaleHomotopy_support r hr) time0 =
      PairMap.id ambientTop ambientPuncture := by
  apply PairMap.ext_hom
  ext z : 1
  change scaleWeight r v0 • z = z
  simp [scaleWeight,v0]

theorem scaleHomotopy_top :
    endpointPair (scaleHomotopy r) (scaleHomotopy_support r hr) time1 = scalePair r hr := by
  apply PairMap.ext_hom
  ext z : 1
  change scaleWeight r v1 • z = r • z
  simp [scaleWeight,v1]

theorem scaleHomology_id (k : ℕ) :
    relativeHomologyMap (scalePair r hr) k = 𝟙 _ := by
  rw [relativeEndpointMap_eq (scaleHomotopy r) (scaleHomotopy_support r hr) _ _
    (scaleHomotopy_bottom r hr) (scaleHomotopy_top r hr) k,relativeHomologyMap_id]

variable (v : W) (a : RealCoordinates 8) (ha : ∀ i, |a i| < 1)

def affineCube (x : Cube 8) : W := v + r • fromCube x

theorem affineCube_continuous : Continuous (affineCube r v) :=
  (continuous_const : Continuous (fun _ : Cube 8 => v)).add
    ((continuous_const : Continuous (fun _ : Cube 8 => r)).smul fromCube_continuous)

include hr in
theorem affineCube_injective : Function.Injective (affineCube r v) := by
  intro x y he
  apply fromCube_injective
  have h : r • (fromCube x - fromCube y) = 0 := by
    rw [smul_sub,sub_eq_zero]
    exact add_left_cancel he
  exact sub_eq_zero.mp ((smul_eq_zero.mp h).resolve_left (ne_of_gt hr))

def affineAtPointPair :
    PairMap (cubeTop 8) (interiorPuncture 7 a ha) ambientTop
      (pointComplement ambientTop (affineCube r v (interiorPoint 7 a ha))) :=
  ⟨TopCat.ofHom ⟨affineCube r v,affineCube_continuous r v⟩,
    fun _ hx he => hx (affineCube_injective r hr v he)⟩

theorem affine_center_pair :
    PairMap.comp (affineAtPointPair r hr v a ha)
      (centerPair (affineCube r v (interiorPoint 7 a ha))) =
      PairMap.comp (PairMap.comp (cubeAtPointPair a ha)
        (centerPair (fromCube (interiorPoint 7 a ha)))) (scalePair r hr) := by
  apply PairMap.ext_hom
  ext x : 1
  change v + r • fromCube x - (v + r • fromCube (interiorPoint 7 a ha)) =
    r • (fromCube x - fromCube (interiorPoint 7 a ha))
  rw [smul_sub]
  abel

theorem affine_center_homology (k : ℕ) :
    relativeHomologyMap (affineAtPointPair r hr v a ha) k ≫
      (centerIso (affineCube r v (interiorPoint 7 a ha)) k).hom =
      relativeHomologyMap (cubeAtPointPair a ha) k ≫
      (centerIso (fromCube (interiorPoint 7 a ha)) k).hom := by
  have h := congrArg (fun f => relativeHomologyMap f k) (affine_center_pair r hr v a ha)
  rw [relativeHomologyMap_comp,relativeHomologyMap_comp,relativeHomologyMap_comp,
    scaleHomology_id,Category.comp_id] at h
  exact h

theorem affineInteriorClass_ambient (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomologyMap (affineAtPointPair r hr v a ha) 8
      (interiorOrderedClass 7 a ha ε hp hε) =
      atPointOrientedClass (affineCube r v (interiorPoint 7 a ha)) ε hp hε := by
  let I := centerIso (affineCube r v (interiorPoint 7 a ha)) 8
  have h := congrArg (fun f => f (interiorOrderedClass 7 a ha ε hp hε))
    (affine_center_homology r hr v a ha 8)
  change I.hom (relativeHomologyMap (affineAtPointPair r hr v a ha) 8
      (interiorOrderedClass 7 a ha ε hp hε)) =
    (centerIso (fromCube (interiorPoint 7 a ha)) 8).hom
      (relativeHomologyMap (cubeAtPointPair a ha) 8 (interiorOrderedClass 7 a ha ε hp hε)) at h
  rw [interiorClass_ambient,atPointOrientedClass_center] at h
  rw [← atPointOrientedClass_center (affineCube r v (interiorPoint 7 a ha)) ε hp hε] at h
  have hinj : Function.Injective I.hom := by
    intro x y he
    have he' := congrArg (fun z => I.inv z) he
    have hx := congrArg (fun f => f x) I.hom_inv_id
    have hy := congrArg (fun f => f y) I.hom_inv_id
    exact hx.symm.trans (he'.trans hy)
  exact hinj h

theorem affineBoundaryClass_ambient (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomologyMap (PairMap.comp (pointIncl 7 a ha) (affineAtPointPair r hr v a ha)) 8
      (commonBoundaryClass 7 ε hp hε) =
      atPointOrientedClass (affineCube r v (interiorPoint 7 a ha)) ε hp hε := by
  rw [relativeHomologyMap_comp]
  change relativeHomologyMap (affineAtPointPair r hr v a ha) 8
    (relativeHomologyMap (pointIncl 7 a ha) 8 (commonBoundaryClass 7 ε hp hε)) = _
  rw [commonBoundaryClass_restrict,affineInteriorClass_ambient]

#print axioms scaleWeight_pos
#print axioms scalePair
#print axioms scaleHomotopy
#print axioms scaleHomotopy_support
#print axioms scaleHomotopy_bottom
#print axioms scaleHomotopy_top
#print axioms scaleHomology_id
#print axioms affineCube_continuous
#print axioms affineCube_injective
#print axioms affineAtPointPair
#print axioms affine_center_pair
#print axioms affine_center_homology
#print axioms affineInteriorClass_ambient
#print axioms affineBoundaryClass_ambient
end
end WST.Hodge.FermatAffineCubeOrientation

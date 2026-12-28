import HodgeFermatCompactChartCube
import HodgeFermatAffineCubeOrientation
import HodgeFermatAmbientPointOrientation

/-! Actual compact chart local fundamental class. The pushforward of the
single signed cube boundary-relative class restricts at every interior
point to the chart-independent actual Fermat point generator. This
qualifies a genuine local orientation family, not a global fundamental
class or a gluing theorem. -/
namespace WST.Hodge.FermatChartLocalFundamental
open CategoryTheory Set
open WST.Hodge.AffineSingularBoundary WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairMap WST.Hodge.CubeSimplexGeometry
open WST.Hodge.CubeRealCoordinates WST.Hodge.CubeRadialPair
open WST.Hodge.CubeInteriorOrientation WST.Hodge.FermatChartLinearizationHomology
open WST.Hodge.FermatCenteredChartNaturality WST.Hodge.FermatPointChartHomology
open WST.Hodge.FermatPointOrientationTransport WST.Hodge.FermatAmbientPointOrientation
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatFourCharts
open WST.Hodge.FermatCompactChartCube
noncomputable section
set_option maxHeartbeats 600000
#check relativeHomologyMap

variable {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
variable (v : FourParam hjk a) (r : ℝ) (hr : 0 < r)
variable (hfit : ∀ x : Cube 8, affineCube v.val r x ∈ parameterOpenFour hjk a)

def localFundamentalClass (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomology fermatTop (supportInterior hjk ha v r)ᶜ 8 :=
  relativeHomologyMap (supportPair hjk ha v r hr hfit) 8 (commonBoundaryClass 7 ε hp hε)

#check localFundamentalClass

variable (u : RealCoordinates 8) (hu : ∀ i, |u i| < 1)

def localCubePoint : FermatLocal j k a :=
  chartCubeLocal hjk ha v r hfit (interiorPoint 7 u hu)

include hr in
theorem localCubePoint_interior :
    (localCubePoint hjk ha v r hfit u hu).val ∈ supportInterior hjk ha v r := by
  apply (chartCube_interior_iff hjk ha v r hr hfit _).2
  intro i
  change |centered (realToCube 8 ⟨u,fun i => le_of_lt (hu i)⟩ i)| < 1
  rw [realToCube_centered]
  exact hu i

def localCubePair :
    PairMap (cubeTop 8) (cubeBoundary 8) (chartTop (j:=j) (k:=k) (a:=a))
      (chartPuncture (localCubePoint hjk ha v r hfit u hu)) :=
  ⟨TopCat.ofHom ⟨chartCubeLocal hjk ha v r hfit,
    chartCubeLocal_continuous hjk ha v r hfit⟩,by
    intro x hx h
    change (chartCubeLocal hjk ha v r hfit x).val =
      (localCubePoint hjk ha v r hfit u hu).val at h
    have hc : chartCube hjk ha v r hfit x ∈ supportInterior hjk ha v r := by
      change (chartCubeLocal hjk ha v r hfit x).val ∈ supportInterior hjk ha v r
      rw [h]
      exact localCubePoint_interior hjk ha v r hr hfit u hu
    exact boundary_maps_outside hjk ha v r hr hfit x hx hc⟩

#check localCubePair

theorem localCubePair_inclusion :
    PairMap.comp (localCubePair hjk ha v r hr hfit u hu)
      (chartInclusion (localCubePoint hjk ha v r hfit u hu)) =
    cubePointPair hjk ha v r hr hfit (localCubePoint hjk ha v r hfit u hu).val
      (localCubePoint_interior hjk ha v r hr hfit u hu) := by
  apply PairMap.ext_hom
  ext x : 1
  rfl

theorem localCubePair_centered :
    PairMap.comp (localCubePair hjk ha v r hr hfit u hu)
      (chartCoordinatePair hjk ha (localCubePoint hjk ha v r hfit u hu)) =
    PairMap.comp
      (PairMap.comp (pointIncl 7 u hu)
        (WST.Hodge.FermatAffineCubeOrientation.affineAtPointPair r hr v.val u hu))
      (centerPair (WST.Hodge.FermatAffineCubeOrientation.affineCube r v.val (interiorPoint 7 u hu))) := by
  apply PairMap.ext_hom
  ext x : 1
  change (fermatOpenFourHomeomorph hjk ha (chartCubeLocal hjk ha v r hfit x)).val -
      (fermatOpenFourHomeomorph hjk ha (localCubePoint hjk ha v r hfit u hu)).val =
    WST.Hodge.FermatAffineCubeOrientation.affineCube r v.val x -
      WST.Hodge.FermatAffineCubeOrientation.affineCube r v.val (interiorPoint 7 u hu)
  simp only [localCubePoint,chartCubeLocal,Homeomorph.apply_symm_apply]
  rfl

#check localCubePair_centered

theorem localCubePoint_centered_homology (n : ℕ) :
    relativeHomologyMap (cubePointPair hjk ha v r hr hfit
      (localCubePoint hjk ha v r hfit u hu).val (localCubePoint_interior hjk ha v r hr hfit u hu)) n ≫
      (centeredChartIso hjk ha (localCubePoint hjk ha v r hfit u hu) n).hom =
    relativeHomologyMap (PairMap.comp (pointIncl 7 u hu)
      (WST.Hodge.FermatAffineCubeOrientation.affineAtPointPair r hr v.val u hu)) n ≫
      (centerIso (WST.Hodge.FermatAffineCubeOrientation.affineCube r v.val (interiorPoint 7 u hu)) n).hom := by
  rw [← localCubePair_inclusion,relativeHomologyMap_comp,Category.assoc,centeredChartIso_natural,
    ← relativeHomologyMap_comp,localCubePair_centered,relativeHomologyMap_comp,← centerIso_hom]

#check localCubePoint_centered_homology

theorem localCubePoint_restrict (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomologyMap (cubePointPair hjk ha v r hr hfit
      (localCubePoint hjk ha v r hfit u hu).val (localCubePoint_interior hjk ha v r hr hfit u hu)) 8
      (commonBoundaryClass 7 ε hp hε) =
    fermatPointOrientedClass (localCubePoint hjk ha v r hfit u hu).val ε hp hε := by
  let q := localCubePoint hjk ha v r hfit u hu
  let c : ChartAt q.val := ⟨j,k,a,hjk,ha,q.property⟩
  have he : c.pointIso 8 = centeredChartIso hjk ha q 8 := by
    rfl
  have hI : pointIso q.val 8 = centeredChartIso hjk ha q 8 :=
    (pointIso_eq_chart c 8).trans he
  let I := centeredChartIso hjk ha q 8
  have h := congrArg (fun f => f (commonBoundaryClass 7 ε hp hε))
    (localCubePoint_centered_homology hjk ha v r hr hfit u hu 8)
  change I.hom (relativeHomologyMap (cubePointPair hjk ha v r hr hfit
      q.val (localCubePoint_interior hjk ha v r hr hfit u hu)) 8
      (commonBoundaryClass 7 ε hp hε)) =
    (centerIso (WST.Hodge.FermatAffineCubeOrientation.affineCube r v.val (interiorPoint 7 u hu)) 8).hom
      (relativeHomologyMap (PairMap.comp (pointIncl 7 u hu)
        (WST.Hodge.FermatAffineCubeOrientation.affineAtPointPair r hr v.val u hu)) 8
        (commonBoundaryClass 7 ε hp hε)) at h
  rw [WST.Hodge.FermatAffineCubeOrientation.affineBoundaryClass_ambient,
    atPointOrientedClass_center] at h
  have hu' := fermatPointOrientedClass_center q.val ε hp hε
  rw [hI] at hu'
  have hinj : Function.Injective I.hom := by
    intro x y he
    have he' := congrArg (fun z => I.inv z) he
    have hx := congrArg (fun f => f x) I.hom_inv_id
    have hy := congrArg (fun f => f y) I.hom_inv_id
    exact hx.symm.trans (he'.trans hy)
  exact hinj (h.trans hu'.symm)

#check localCubePoint_restrict

set_option maxHeartbeats 2000000 in
theorem localFundamentalClass_restrict (y : fermatTop)
    (hy : y ∈ supportInterior hjk ha v r) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomologyMap (restrictToPoint hjk ha v r y hy) 8
      (localFundamentalClass hjk ha v r hr hfit ε hp hε) =
    fermatPointOrientedClass y ε hp hε := by
  obtain ⟨x,hx⟩ := supportInterior_subset hjk ha v r hr hfit hy
  change chartCube hjk ha v r hfit x = y at hx
  subst y
  let u := centeredCoordinates 8 x
  have hu : ∀ i, |u i| < 1 := (chartCube_interior_iff hjk ha v r hr hfit x).mp hy
  have hx' : interiorPoint 7 u hu = x := by
    funext i
    apply centered_injective
    exact realToCube_centered 8 _ i
  let P (z : Cube 8) : Prop :=
    ∀ hz : chartCube hjk ha v r hfit z ∈ supportInterior hjk ha v r,
      relativeHomologyMap (restrictToPoint hjk ha v r (chartCube hjk ha v r hfit z) hz) 8
        (localFundamentalClass hjk ha v r hr hfit ε hp hε) =
      fermatPointOrientedClass (chartCube hjk ha v r hfit z) ε hp hε
  have hP : P (interiorPoint 7 u hu) := by
    intro hz
    unfold localFundamentalClass
    change (relativeHomologyMap (supportPair hjk ha v r hr hfit) 8 ≫
      relativeHomologyMap (restrictToPoint hjk ha v r _ hz) 8) (commonBoundaryClass 7 ε hp hε) = _
    rw [← support_restrict_factor hjk ha v r hr hfit _ hz 8]
    exact localCubePoint_restrict hjk ha v r hr hfit u hu ε hp hε
  have hPx : P x := hx' ▸ hP
  exact hPx hy

#print axioms localFundamentalClass
#print axioms localCubePoint_interior
#print axioms localCubePair
#print axioms localCubePair_inclusion
#print axioms localCubePair_centered
#print axioms localCubePoint_centered_homology
#print axioms localCubePoint_restrict
#print axioms localFundamentalClass_restrict
end
end WST.Hodge.FermatChartLocalFundamental

import HodgeFermatAmbientLocalRankOne
import HodgeFermatPointOrientationTransport
import HodgeCubeRealCoordinates

/-! A genuine embedded closed real eight-cube in any given actual Fermat
complex chart, centered at its specified point. Its compact image contains
an open chart-coordinate cube, with actual cubical boundary mapping into
the complement. The corresponding relative restriction maps to points are
literal maps of actual topological pairs; orientation comparison is a
separate theorem. -/
namespace WST.Hodge.FermatCompactChartCube
open CategoryTheory Set Metric
open WST.Hodge.AffineSingularBoundary WST.Hodge.RelativeSingularCohomology
open WST.Hodge.RelativePairMap
open WST.Hodge.FermatChartLinearizationHomology
open WST.Hodge.FermatAmbientLocalRankOne
open WST.Hodge.FermatPointChartHomology WST.Hodge.FermatPointOrientationTransport
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatFourCharts
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
open WST.Hodge.CubeRealCoordinates
noncomputable section
set_option maxHeartbeats 2000000

theorem fromCube_norm_bound (x : Cube 8) : ‖fromCube x‖ ≤ 2 := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 2)).2
  intro i
  have hb (b c : Fin 8) : ‖(centered (x b) : ℂ) + (centered (x c) : ℂ)*Complex.I‖ ≤ 2 := by
    calc
      _ ≤ |centered (x b)| + |centered (x c)| := by
        simpa [Complex.norm_real,Real.norm_eq_abs,norm_mul] using
          norm_add_le (centered (x b) : ℂ) ((centered (x c) : ℂ)*Complex.I)
      _ ≤ 2 := by linarith [centered_bound (x b),centered_bound (x c)]
  fin_cases i
  · exact hb 0 1
  · exact hb 2 3
  · exact hb 4 5
  · exact hb 6 7

def affineCube (v : W) (r : ℝ) (x : Cube 8) : W := v + r • fromCube x

theorem affineCube_continuous (v : W) (r : ℝ) : Continuous (affineCube v r) := by
  unfold affineCube
  exact (continuous_const : Continuous (fun _ : Cube 8 => v)).add
    ((continuous_const : Continuous (fun _ : Cube 8 => r)).smul fromCube_continuous)

theorem affineCube_injective (v : W) (r : ℝ) (hr : 0 < r) :
    Function.Injective (affineCube v r) := by
  intro x y h
  have he : r • fromCube x = r • fromCube y := add_left_cancel h
  have he' : fromCube x = fromCube y := (smul_right_injective W (ne_of_gt hr)) he
  rw [← to_from x,← to_from y,he']

theorem affineCube_center (v : W) (r : ℝ) : affineCube v r (centerCube 7) = v := by
  rw [affineCube,(fromCube_center_iff _).2 rfl,smul_zero,add_zero]

variable {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
variable (v : FourParam hjk a)

theorem exists_cube_in_chart :
    ∃ r : ℝ, 0 < r ∧ ∀ x : Cube 8, affineCube v.val r x ∈ parameterOpenFour hjk a := by
  obtain ⟨δ,hδ,hball⟩ := Metric.isOpen_iff.mp (parameterOpenFour_isOpen hjk a) v.val v.property
  refine ⟨δ/4,by linarith,?_⟩
  intro x
  apply hball
  rw [Metric.mem_ball,dist_eq_norm]
  change ‖v.val + (δ/4) • fromCube x - v.val‖ < δ
  rw [add_sub_cancel_left,norm_smul,Real.norm_of_nonneg (by linarith : 0 ≤ δ/4)]
  have h := mul_le_mul_of_nonneg_left (fromCube_norm_bound x) (by linarith : 0 ≤ δ/4)
  linarith

variable (r : ℝ) (hr : 0 < r)
variable (hfit : ∀ x : Cube 8, affineCube v.val r x ∈ parameterOpenFour hjk a)

def chartCubeLocal (x : Cube 8) : FermatLocal j k a :=
  (fermatOpenFourHomeomorph hjk ha).symm ⟨affineCube v.val r x,hfit x⟩

def chartCube (x : Cube 8) : fermatTop := (chartCubeLocal hjk ha v r hfit x).val

theorem chartCubeLocal_continuous : Continuous (chartCubeLocal hjk ha v r hfit) :=
  (fermatOpenFourHomeomorph hjk ha).symm.continuous.comp
    ((affineCube_continuous v.val r).subtype_mk _)

theorem chartCube_continuous : Continuous (chartCube hjk ha v r hfit) :=
  continuous_subtype_val.comp (chartCubeLocal_continuous hjk ha v r hfit)

include hr in
theorem chartCube_injective : Function.Injective (chartCube hjk ha v r hfit) := by
  intro x y he
  have hh : chartCubeLocal hjk ha v r hfit x = chartCubeLocal hjk ha v r hfit y :=
    Subtype.ext he
  exact affineCube_injective v.val r hr
    (congrArg Subtype.val ((fermatOpenFourHomeomorph hjk ha).symm.injective hh))

theorem chartCube_center :
    chartCube hjk ha v r hfit (centerCube 7) = ((fermatOpenFourHomeomorph hjk ha).symm v).val := by
  unfold chartCube chartCubeLocal
  apply congrArg Subtype.val
  apply congrArg (fermatOpenFourHomeomorph hjk ha).symm
  exact Subtype.ext (affineCube_center v.val r)

def supportK : Set fermatTop := Set.range (chartCube hjk ha v r hfit)

theorem supportK_compact : IsCompact (supportK hjk ha v r hfit) := by
  have hs : realCube 8 = {z : RealCoordinates 8 | ∀ i, z i ∈ Set.Icc (-1 : ℝ) 1} := by
    ext z
    simp only [realCube,Set.mem_setOf_eq,Set.mem_Icc,abs_le]
  letI : CompactSpace (realCube 8) :=
    isCompact_iff_compactSpace.mp (by rw [hs]; exact isCompact_pi_infinite (fun _ => isCompact_Icc))
  have h := isCompact_range ((chartCube_continuous hjk ha v r hfit).comp
    (cubeRealHomeomorph 8).symm.continuous)
  have he : Set.range (chartCube hjk ha v r hfit ∘ (cubeRealHomeomorph 8).symm) =
    supportK hjk ha v r hfit := by
    ext y
    constructor
    · rintro ⟨z,rfl⟩
      exact ⟨_,rfl⟩
    · rintro ⟨x,rfl⟩
      exact ⟨cubeRealHomeomorph 8 x,by simp⟩
  rwa [he] at h

def normalized (q : FermatLocal j k a) : W :=
  (1/r) • ((fermatOpenFourHomeomorph hjk ha q).val-v.val)

theorem normalized_continuous : Continuous (normalized hjk ha v r) := by
  unfold normalized
  exact (continuous_const : Continuous (fun _ : FermatLocal j k a => (1/r : ℝ))).smul
    ((continuous_subtype_val.comp (fermatOpenFourHomeomorph hjk ha).continuous).sub continuous_const)

def localInterior : Set (FermatLocal j k a) :=
  {q | ∀ i : Fin 8, |coord (normalized hjk ha v r q) i| < 1}

theorem localInterior_open : IsOpen (localInterior hjk ha v r) := by
  have he : localInterior hjk ha v r = (⋂ i : Fin 8, {q | |coord (normalized hjk ha v r q) i| < 1}) := by
    ext q
    simp [localInterior]
  rw [he]
  apply isOpen_iInter_of_finite
  intro i
  exact isOpen_lt (((continuous_apply i).comp (coord_continuous.comp
    (normalized_continuous hjk ha v r))).abs) continuous_const

def supportInterior : Set fermatTop :=
  Subtype.val '' localInterior hjk ha v r

theorem supportInterior_open : IsOpen (supportInterior hjk ha v r) :=
  (fermatLocalOpen_isOpen j k a).isOpenMap_subtype_val _
    (localInterior_open hjk ha v r)

include hr in
theorem normalized_cube (x : Cube 8) :
    normalized hjk ha v r (chartCubeLocal hjk ha v r hfit x) = fromCube x := by
  unfold normalized chartCubeLocal
  rw [Homeomorph.apply_symm_apply]
  change (1/r) • (v.val + r • fromCube x-v.val) = fromCube x
  rw [add_sub_cancel_left,smul_smul,one_div,inv_mul_cancel₀ (ne_of_gt hr),one_smul]

include hr in
theorem chartCube_interior_iff (x : Cube 8) :
    chartCube hjk ha v r hfit x ∈ supportInterior hjk ha v r ↔
      ∀ i : Fin 8, |centered (x i)| < 1 := by
  constructor
  · rintro ⟨q,hq,he⟩
    have he' : q = chartCubeLocal hjk ha v r hfit x := Subtype.ext he
    subst q
    change ∀ i : Fin 8, |coord (normalized hjk ha v r (chartCubeLocal hjk ha v r hfit x)) i| < 1 at hq
    rw [normalized_cube hjk ha v r hr hfit,fromCube_coord] at hq
    exact hq
  · intro hx
    refine ⟨chartCubeLocal hjk ha v r hfit x,?_,rfl⟩
    change ∀ i : Fin 8, |coord (normalized hjk ha v r (chartCubeLocal hjk ha v r hfit x)) i| < 1
    rw [normalized_cube hjk ha v r hr hfit,fromCube_coord]
    exact hx

include hr in
theorem supportInterior_subset : supportInterior hjk ha v r ⊆ supportK hjk ha v r hfit := by
  rintro y ⟨q,hq,rfl⟩
  let z := normalized hjk ha v r q
  let u : realCube 8 := ⟨coord z,fun i => le_of_lt (hq i)⟩
  let x := realToCube 8 u
  have hx : fromCube x = z := by
    apply eightRealHomeo.injective
    change coord (fromCube x) = coord z
    rw [fromCube_coord]
    funext i
    exact realToCube_centered 8 u i
  refine ⟨x,?_⟩
  change (chartCubeLocal hjk ha v r hfit x).val = q.val
  apply congrArg Subtype.val
  apply (fermatOpenFourHomeomorph hjk ha).injective
  unfold chartCubeLocal
  rw [Homeomorph.apply_symm_apply]
  apply Subtype.ext
  change v.val + r • fromCube x = (fermatOpenFourHomeomorph hjk ha q).val
  rw [hx]
  change v.val + r • ((1/r) • ((fermatOpenFourHomeomorph hjk ha q).val-v.val)) = _
  rw [smul_smul,one_div,mul_inv_cancel₀ (ne_of_gt hr),one_smul]
  abel

theorem center_mem_supportInterior :
    ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ supportInterior hjk ha v r := by
  refine ⟨(fermatOpenFourHomeomorph hjk ha).symm v,?_,rfl⟩
  intro i
  unfold normalized
  rw [Homeomorph.apply_symm_apply,sub_self,smul_zero,coord_zero]
  norm_num

include hr in
theorem boundary_maps_outside (x : Cube 8) (hx : x ∈ cubeBoundary 8) :
    chartCube hjk ha v r hfit x ∉ supportInterior hjk ha v r := by
  intro h
  have hh := (chartCube_interior_iff hjk ha v r hr hfit x).mp h
  have hrad := (radius_eq_one_iff_boundary x).2 hx
  obtain ⟨i,hi⟩ := radius_attained x
  exact (ne_of_lt (hh i)) (hi.symm.trans hrad)

def supportPair : PairMap (cubeTop 8) (cubeBoundary 8) fermatTop
    (supportInterior hjk ha v r)ᶜ :=
  ⟨TopCat.ofHom ⟨chartCube hjk ha v r hfit,chartCube_continuous hjk ha v r hfit⟩,
    boundary_maps_outside hjk ha v r hr hfit⟩

def restrictToPoint (y : fermatTop) (hy : y ∈ supportInterior hjk ha v r) :
    PairMap fermatTop (supportInterior hjk ha v r)ᶜ fermatTop (pointComplement fermatTop y) :=
  ⟨𝟙 _,by
    intro z hz he
    change z = y at he
    subst z
    exact hz hy⟩

def cubePointPair (y : fermatTop) (hy : y ∈ supportInterior hjk ha v r) :
    PairMap (cubeTop 8) (cubeBoundary 8) fermatTop (pointComplement fermatTop y) :=
  PairMap.comp (supportPair hjk ha v r hr hfit) (restrictToPoint hjk ha v r y hy)

theorem support_restrict_factor (y : fermatTop) (hy : y ∈ supportInterior hjk ha v r) (n : ℕ) :
    relativeHomologyMap (cubePointPair hjk ha v r hr hfit y hy) n =
      relativeHomologyMap (supportPair hjk ha v r hr hfit) n ≫
        relativeHomologyMap (restrictToPoint hjk ha v r y hy) n :=
  relativeHomologyMap_comp _ _ n

#print axioms exists_cube_in_chart
#print axioms chartCube_injective
#print axioms chartCube_center
#print axioms supportK_compact
#print axioms supportInterior_open
#print axioms chartCube_interior_iff
#print axioms supportInterior_subset
#print axioms center_mem_supportInterior
#print axioms boundary_maps_outside
#print axioms supportPair
#print axioms restrictToPoint
#print axioms support_restrict_factor
end
end WST.Hodge.FermatCompactChartCube

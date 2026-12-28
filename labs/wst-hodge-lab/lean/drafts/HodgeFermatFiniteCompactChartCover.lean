import HodgeFermatCompactHausdorff
import HodgeFermatChartLocalFundamental

/-! Every compact subset of the actual Fermat fourfold is a finite union
of compact chart pieces. The pieces are intersections with smaller
closed chart-cubes lying inside the larger chart orientation interiors.
This is actual compact geometry, not the global homology gluing theorem. -/
namespace WST.Hodge.FermatFiniteCompactChartCover
open Set CategoryTheory Metric
open WST.Hodge.FermatPointChartHomology WST.Hodge.FermatPointOrientationTransport
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatFourCharts
open WST.Hodge.FermatCompactChartCube WST.Hodge.FermatCompactHausdorff
open WST.Hodge.FermatChartLinearizationHomology WST.Hodge.FermatAmbientLocalRankOne
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeRadialPair
open WST.Hodge.FermatChartLocalFundamental
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
noncomputable section
set_option maxHeartbeats 2000000

def parameter {x : fermatTop} (c : ChartAt x) : FourParam c.hjk c.a :=
  fermatOpenFourHomeomorph c.hjk c.ha c.localPoint

structure Patch (x : fermatTop) where
  chart : ChartAt x
  r : ℝ
  hr : 0 < r
  bigFit : ∀ z : Cube 8, affineCube (parameter chart).val r z ∈
    parameterOpenFour chart.hjk chart.a
  smallFit : ∀ z : Cube 8, affineCube (parameter chart).val (r/2) z ∈
    parameterOpenFour chart.hjk chart.a

theorem patch_nonempty (x : fermatTop) : Nonempty (Patch x) := by
  let c := Classical.choice (chartAt_nonempty x)
  let v := parameter c
  obtain ⟨δ,hδ,hball⟩ := Metric.isOpen_iff.mp
    (parameterOpenFour_isOpen c.hjk c.a) v.val v.property
  have hf (r : ℝ) (hr : 0 ≤ r) (hsmall : r ≤ δ/4) (z : Cube 8) :
      affineCube v.val r z ∈ parameterOpenFour c.hjk c.a := by
    apply hball
    rw [Metric.mem_ball,dist_eq_norm]
    change ‖v.val + r • fromCube z - v.val‖ < δ
    rw [add_sub_cancel_left,norm_smul,Real.norm_of_nonneg hr]
    have h := mul_le_mul_of_nonneg_left (fromCube_norm_bound z) hr
    linarith
  refine ⟨⟨c,δ/4,by linarith,hf (δ/4) (by linarith) le_rfl,?_⟩⟩
  exact hf (δ/4/2) (by linarith) (by linarith)

def patch (x : fermatTop) : Patch x := Classical.choice (patch_nonempty x)

variable {x : fermatTop} (p : Patch x)

def bigInterior : Set fermatTop :=
  supportInterior p.chart.hjk p.chart.ha (parameter p.chart) p.r

def smallInterior : Set fermatTop :=
  supportInterior p.chart.hjk p.chart.ha (parameter p.chart) (p.r/2)

def smallClosed : Set fermatTop :=
  supportK p.chart.hjk p.chart.ha (parameter p.chart) (p.r/2) p.smallFit

theorem smallInterior_open : IsOpen (smallInterior p) :=
  supportInterior_open _ _ _ _

theorem bigInterior_open : IsOpen (bigInterior p) :=
  supportInterior_open _ _ _ _

theorem smallClosed_compact : IsCompact (smallClosed p) :=
  supportK_compact _ _ _ _ _

theorem center_mem_smallInterior : x ∈ smallInterior p := by
  have h := center_mem_supportInterior p.chart.hjk p.chart.ha (parameter p.chart) (p.r/2)
  unfold parameter at h
  rw [Homeomorph.symm_apply_apply] at h
  exact h

theorem smallInterior_subset : smallInterior p ⊆ smallClosed p :=
  supportInterior_subset _ _ _ _ (by linarith [p.hr]) p.smallFit

theorem smallClosed_subset_bigInterior : smallClosed p ⊆ bigInterior p := by
  rintro y ⟨z,rfl⟩
  let q := chartCubeLocal p.chart.hjk p.chart.ha (parameter p.chart) (p.r/2) p.smallFit z
  refine ⟨q,?_,rfl⟩
  have h : normalized p.chart.hjk p.chart.ha (parameter p.chart) p.r q =
      (1/2 : ℝ) • fromCube z := by
    unfold q normalized chartCubeLocal
    rw [Homeomorph.apply_symm_apply]
    change (1/p.r) • ((parameter p.chart).val + (p.r/2) • fromCube z -
      (parameter p.chart).val) = _
    rw [add_sub_cancel_left,smul_smul]
    have he : 1/p.r*(p.r/2) = (1/2 : ℝ) := by field_simp [ne_of_gt p.hr]
    rw [he]
  intro i
  rw [h,coord_smul,fromCube_coord,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ) ≤ 1/2)]
  have hb := centered_bound (z i)
  linarith

def piece (K : Set fermatTop) : Set fermatTop := K ∩ smallClosed p

theorem piece_compact (K : Set fermatTop) (hK : IsCompact K) :
    IsCompact (piece p K) := by
  letI : T2Space (↑fermatTop) := fermat_t2
  exact hK.inter_right (smallClosed_compact p).isClosed

theorem piece_subset_big (K : Set fermatTop) : piece p K ⊆ bigInterior p :=
  fun _ hz => smallClosed_subset_bigInterior p hz.2

theorem finite_compact_chart_cover (K : Set fermatTop) (hK : IsCompact K) :
    ∃ S : Finset fermatTop,
      (∀ x ∈ S, IsCompact (piece (patch x) K) ∧ piece (patch x) K ⊆ bigInterior (patch x)) ∧
      K = ⋃ x ∈ S, piece (patch x) K := by
  let U := fun x : fermatTop => smallInterior (patch x)
  have hcover : K ⊆ ⋃ x, U x := by
    intro x hx
    exact mem_iUnion.mpr ⟨x,center_mem_smallInterior (patch x)⟩
  obtain ⟨S,hS⟩ := hK.elim_finite_subcover U (fun x => smallInterior_open (patch x)) hcover
  refine ⟨S,fun x hx => ⟨piece_compact _ K hK,piece_subset_big _ K⟩,?_⟩
  apply le_antisymm
  · intro x hx
    obtain ⟨y,hy⟩ := mem_iUnion.mp (hS hx)
    obtain ⟨hyS,hyU⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨y,mem_iUnion.mpr ⟨hyS,⟨hx,smallInterior_subset (patch y) hyU⟩⟩⟩
  · intro x hx
    obtain ⟨y,hy⟩ := mem_iUnion.mp hx
    obtain ⟨hyS,hyK⟩ := mem_iUnion.mp hy
    exact hyK.1

#print axioms patch_nonempty
#print axioms center_mem_smallInterior
#print axioms smallClosed_compact
#print axioms smallClosed_subset_bigInterior
#print axioms piece_compact
#print axioms piece_subset_big
#print axioms finite_compact_chart_cover
end
end WST.Hodge.FermatFiniteCompactChartCover

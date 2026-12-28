import HodgeFermatDualLine
import HodgeFermatFourCharts

/-! Actual normalized coordinate hyperplane sections in local Fermat
four-coordinate charts. The common zero locus is locally a coordinate
subspace, without asserting smoothness, Thom classes or Chern classes. -/
namespace WST.Hodge.FermatHyperplaneSquare
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatProjectorAction WST.Hodge.FermatDualLine
open WST.Hodge.FermatLocalRootCore WST.Hodge.FermatLocalGraph WST.Hodge.FermatFourCharts
open Set Function Topology
noncomputable section

def coordinateRow (i : Fin 6) : Vec := fun k => if k = i then 1 else 0

theorem pair_coordinateRow (i : Fin 6) (v : Vec) :
    pair (coordinateRow i) v = v i := by
  simp [pair, coordinateRow]

def commonZero : Set FermatX :=
  {p | (hyperplaneSection (coordinateRow 0) p).val.2 = 0 ∧
       (hyperplaneSection (coordinateRow 1) p).val.2 = 0}

theorem section_zero_iff_coordinate (i j : Fin 6) (p : Chart j) :
    (hyperplaneSection (coordinateRow i) p.val).val.2 = 0 ↔ frame j p i = 0 := by
  rw [hyperplaneSection_zero, pair_coordinateRow]

theorem commonZero_iff_frame (j : Fin 6) (p : Chart j) :
    p.val ∈ commonZero ↔ frame j p 0 = 0 ∧ frame j p 1 = 0 := by
  unfold commonZero
  change ((hyperplaneSection (coordinateRow 0) p.val).val.2 = 0 ∧
      (hyperplaneSection (coordinateRow 1) p.val).val.2 = 0) ↔ _
  rw [section_zero_iff_coordinate, section_zero_iff_coordinate]

def freePosition {j k : Fin 6} (hjk : j ≠ k) (i : Fin 6)
    (hi : i ≠ j ∧ i ≠ k) : Fin 4 :=
  (fourIndices hjk).symm ⟨i,hi⟩

theorem freePosition_ne {j k : Fin 6} (hjk : j ≠ k) (i l : Fin 6)
    (hi : i ≠ j ∧ i ≠ k) (hl : l ≠ j ∧ l ≠ k) (hil : i ≠ l) :
    freePosition hjk i hi ≠ freePosition hjk l hl := by
  intro h
  exact hil (congrArg Subtype.val ((fourIndices hjk).symm.injective h))

theorem chart_free_coordinate {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (p : FermatLocal j k a) (i : Fin 6) (hi : i ≠ j ∧ i ≠ k) :
    (fermatOpenFourHomeomorph hjk ha p).val (freePosition hjk i hi) =
      frame j (liftChart j k a p) i := by
  change (drop j k (chartNormalize j (liftChart j k a p))).val
      ((fourIndices hjk) ((fourIndices hjk).symm ⟨i,hi⟩)).val = _
  rw [Equiv.apply_symm_apply]
  simp [drop, hi.1, hi.2, frame]

theorem chart_section_scalar {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (p : FermatLocal j k a) (i : Fin 6) (hi : i ≠ j ∧ i ≠ k) :
    pair (coordinateRow i) (frame j (liftChart j k a p)) =
      (fermatOpenFourHomeomorph hjk ha p).val (freePosition hjk i hi) := by
  rw [pair_coordinateRow, chart_free_coordinate]

theorem chart_commonZero_iff {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (p : FermatLocal j k a) (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) :
    p.val ∈ commonZero ↔
      (fermatOpenFourHomeomorph hjk ha p).val (freePosition hjk 0 h0) = 0 ∧
      (fermatOpenFourHomeomorph hjk ha p).val (freePosition hjk 1 h1) = 0 := by
  rw [chart_free_coordinate, chart_free_coordinate]
  exact commonZero_iff_frame j (liftChart j k a p)

theorem commonZero_chart_cover (p : FermatX) (hp : p ∈ commonZero) :
    ∃ (j k : Fin 6) (a : ℂ) (hjk : j ≠ k) (ha : a ≠ 0)
      (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
      (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k),
      p ∈ fermatLocalOpen j k a ∧ IsOpen (fermatLocalOpen j k a) ∧
      IsOpen (parameterOpenFour hjk a) ∧
      freePosition hjk 0 h0 ≠ freePosition hjk 1 h1 := by
  obtain ⟨j, hj⟩ := coordinates_cover p
  let p' : Chart j := ⟨p,hj⟩
  let x : Slice j := chartNormalize j p'
  have hz := (commonZero_iff_frame j p').mp hp
  have hj0 : (0 : Fin 6) ≠ j := by
    intro h
    have hn : frame j p' 0 = 1 := by rw [h, frame_coordinate]
    exact zero_ne_one (hz.1.symm.trans hn)
  have hj1 : (1 : Fin 6) ≠ j := by
    intro h
    have hn : frame j p' 1 = 1 := by rw [h, frame_coordinate]
    exact zero_ne_one (hz.2.symm.trans hn)
  obtain ⟨k,hjk,ha,hx⟩ := local_graph_cover j x
  have hk0 : (0 : Fin 6) ≠ k := by
    intro h
    apply ha
    rw [← h]
    exact hz.1
  have hk1 : (1 : Fin 6) ≠ k := by
    intro h
    apply ha
    rw [← h]
    exact hz.2
  let h0 := And.intro hj0 hk0
  let h1 := And.intro hj1 hk1
  exact ⟨j,k,x.val.val k,hjk,ha,h0,h1,⟨p',hx,rfl⟩,
    fermatLocalOpen_isOpen j k _, parameterOpenFour_isOpen hjk _,
    freePosition_ne hjk 0 1 h0 h1 (by decide)⟩

#print axioms pair_coordinateRow
#print axioms section_zero_iff_coordinate
#print axioms commonZero_iff_frame
#print axioms freePosition_ne
#print axioms chart_free_coordinate
#print axioms chart_section_scalar
#print axioms chart_commonZero_iff
#print axioms commonZero_chart_cover
end
end WST.Hodge.FermatHyperplaneSquare

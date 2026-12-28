import HodgeFermatTransitionPair
import HodgeFermatHyperplaneSquare

/-! Ordered normal coordinates for the two fixed ambient coordinate
sections indexed by 0 and 1. On overlapping charts where both are free,
the actual normal-coordinate transition is the same scalar in both
slots; at their common zero so is the ordered normal coefficient.
The scalar path is continuous in time at a fixed base point only.
No global normal bundle, Thom or orientation homology theorem. -/
namespace WST.Hodge.FermatNormalTransition
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatLocalRootCore WST.Hodge.FermatFourCharts
open WST.Hodge.FermatRatioRemainder WST.Hodge.FermatChartTransition
open WST.Hodge.FermatTangentNormalization WST.Hodge.FermatTransitionInverse
open WST.Hodge.FermatHyperplaneSquare
open Set Function Topology
noncomputable section

def normalPosition {j k : Fin 6} (hjk : j ≠ k) (i : Fin 6)
    (hi : i ≠ j ∧ i ≠ k) : Fin 4 := (fourIndices hjk).symm ⟨i,hi⟩

theorem normalPosition_index {j k : Fin 6} (hjk : j ≠ k) (i : Fin 6)
    (hi : i ≠ j ∧ i ≠ k) :
    ((fourIndices hjk) (normalPosition hjk i hi)).val = i :=
  congrArg Subtype.val ((fourIndices hjk).apply_symm_apply ⟨i,hi⟩)

theorem graphCoord_free {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v : V)
    (i : Fin 6) (hi : i ≠ j ∧ i ≠ k) :
    graphCoord hjk a v i = v (normalPosition hjk i hi) := by
  simp only [graphCoord,insertVector,if_neg hi.1,if_neg hi.2]
  have he := congrFun (restrict_extend hjk v) (normalPosition hjk i hi)
  change (extendFour hjk v).val ((fourIndices hjk) (normalPosition hjk i hi)).val = _ at he
  rw [normalPosition_index] at he
  exact he

theorem graphLinear_normal {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (v h : V)
    (i : Fin 6) (hi : i ≠ j ∧ i ≠ k) :
    graphLinear hjk a v h i = h (normalPosition hjk i hi) := by
  have he := graphLinear_free hjk a v h (normalPosition hjk i hi)
  rw [normalPosition_index] at he
  exact he

def orderedNormal {j k : Fin 6} (hjk : j ≠ k)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (v : V) : ℂ × ℂ :=
  (v (normalPosition hjk 0 h0), v (normalPosition hjk 1 h1))

theorem actualNormal_coordinate {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
    (i : Fin 6) (hi : i ≠ j ∧ i ≠ k) (hi' : i ≠ l ∧ i ≠ m) :
    (targetParam hjk hlm ha hb v hv).val (normalPosition hlm i hi') =
      (graphCoord hjk a v.val l)⁻¹ * v.val (normalPosition hjk i hi) := by
  change ((fermatOpenFourHomeomorph hlm hb) (overlapPoint hjk ha v hv)).val
    (normalPosition hlm i hi') = _
  rw [actualOverlap_ratio hjk hlm ha hb v hv]
  change coordRatio hjk a v.val ((fourIndices hlm) (normalPosition hlm i hi')).val l = _
  rw [normalPosition_index,coordRatio,graphCoord_free hjk a v.val i hi,div_eq_mul_inv,mul_comm]

theorem actualOrderedNormal_coordinate {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0) (hb : b ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k)
    (h0' : (0 : Fin 6) ≠ l ∧ (0 : Fin 6) ≠ m)
    (h1' : (1 : Fin 6) ≠ l ∧ (1 : Fin 6) ≠ m) :
    orderedNormal hlm h0' h1' (targetParam hjk hlm ha hb v hv).val =
      (graphCoord hjk a v.val l)⁻¹ • orderedNormal hjk h0 h1 v.val := by
  apply Prod.ext
  · exact actualNormal_coordinate hjk hlm ha hb v hv 0 h0 h0'
  · exact actualNormal_coordinate hjk hlm ha hb v hv 1 h1 h1'

theorem actualNormal_coefficient {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
    (i : Fin 6) (hi : i ≠ j ∧ i ≠ k) (hi' : i ≠ l ∧ i ≠ m)
    (hz : v.val (normalPosition hjk i hi) = 0) (h : V) :
    transitionLinear hjk hlm a v.val h (normalPosition hlm i hi') =
      (graphCoord hjk a v.val l)⁻¹ * h (normalPosition hjk i hi) := by
  have hn := overlap_denom_ne hjk ha v hv
  change ratioLinear hjk a v.val h ((fourIndices hlm) (normalPosition hlm i hi')).val l = _
  rw [normalPosition_index,ratioLinear,graphCoord_free hjk a v.val i hi,hz,
    graphLinear_normal hjk a v.val h i hi,zero_mul,sub_zero]
  field_simp [hn]

theorem actualOrderedNormal_coefficient {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k)
    (h0' : (0 : Fin 6) ≠ l ∧ (0 : Fin 6) ≠ m)
    (h1' : (1 : Fin 6) ≠ l ∧ (1 : Fin 6) ≠ m)
    (hz : orderedNormal hjk h0 h1 v.val = 0) (h : V) :
    orderedNormal hlm h0' h1' (transitionLinear hjk hlm a v.val h) =
      (graphCoord hjk a v.val l)⁻¹ • orderedNormal hjk h0 h1 h := by
  apply Prod.ext
  · exact actualNormal_coefficient hjk hlm ha v hv 0 h0 h0' (congrArg Prod.fst hz) h
  · exact actualNormal_coefficient hjk hlm ha v hv 1 h1 h1' (congrArg Prod.snd hz) h

theorem actualCommonZero_normal_coefficient {j k l m : Fin 6} {a b : ℂ}
    (hjk : j ≠ k) (hlm : l ≠ m) (ha : a ≠ 0)
    (v : FourParam hjk a)
    (hv : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ fermatLocalOpen l m b)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k)
    (h0' : (0 : Fin 6) ≠ l ∧ (0 : Fin 6) ≠ m)
    (h1' : (1 : Fin 6) ≠ l ∧ (1 : Fin 6) ≠ m)
    (hsurf : ((fermatOpenFourHomeomorph hjk ha).symm v).val ∈ commonZero) (h : V) :
    orderedNormal hlm h0' h1' (transitionLinear hjk hlm a v.val h) =
      (graphCoord hjk a v.val l)⁻¹ • orderedNormal hjk h0 h1 h := by
  have he := (chart_commonZero_iff hjk ha ((fermatOpenFourHomeomorph hjk ha).symm v) h0 h1).mp hsurf
  rw [Homeomorph.apply_symm_apply] at he
  exact actualOrderedNormal_coefficient hjk hlm ha v hv h0 h1 h0' h1'
    (Prod.ext he.1 he.2) h

def scalarPath (c : ℂ) (t : ℝ) : ℂ := Complex.exp ((t : ℂ)*Complex.log c)

theorem scalarPath_continuous (c : ℂ) : Continuous (scalarPath c) :=
  Complex.continuous_exp.comp (Complex.continuous_ofReal.mul continuous_const)

theorem scalarPath_start (c : ℂ) : scalarPath c 0 = 1 := by simp [scalarPath]

theorem scalarPath_finish {c : ℂ} (hc : c ≠ 0) : scalarPath c 1 = c := by
  simp [scalarPath, Complex.exp_log hc]

theorem scalarPath_ne_zero (c : ℂ) (t : ℝ) : scalarPath c t ≠ 0 :=
  Complex.exp_ne_zero _

def normalPath (c : ℂ) (p : ℝ × (ℂ × ℂ)) : ℂ × ℂ := scalarPath c p.1 • p.2

theorem normalPath_continuous (c : ℂ) : Continuous (normalPath c) :=
  ((scalarPath_continuous c).comp continuous_fst).smul continuous_snd

theorem normalPath_start (c : ℂ) (z : ℂ × ℂ) : normalPath c (0,z) = z := by
  simp [normalPath,scalarPath_start]

theorem normalPath_finish {c : ℂ} (hc : c ≠ 0) (z : ℂ × ℂ) :
    normalPath c (1,z) = c • z := by
  simp [normalPath,scalarPath_finish hc]

theorem normalPath_center (c : ℂ) (t : ℝ) : normalPath c (t,0) = 0 := by
  simp [normalPath]

theorem normalPath_ne_zero (c : ℂ) (t : ℝ) {z : ℂ × ℂ} (hz : z ≠ 0) :
    normalPath c (t,z) ≠ 0 := smul_ne_zero (scalarPath_ne_zero c t) hz

#print axioms actualOrderedNormal_coordinate
#print axioms actualOrderedNormal_coefficient
#print axioms actualCommonZero_normal_coefficient
#print axioms scalarPath_continuous
#print axioms scalarPath_finish
#print axioms normalPath_continuous
#print axioms normalPath_start
#print axioms normalPath_finish
#print axioms normalPath_center
#print axioms normalPath_ne_zero
end
end WST.Hodge.FermatNormalTransition

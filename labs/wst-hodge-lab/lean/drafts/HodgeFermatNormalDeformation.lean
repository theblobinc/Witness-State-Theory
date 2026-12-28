import HodgeFermatNormalBox
import Mathlib.Tactic.Linarith

/-! Actual local product-pair deformation. The tangent ball contracts
with the normal coordinate fixed; a punctured normal ball radially
deforms to an interior norm sphere. No Thom generator is asserted. -/
namespace WST.Hodge.FermatNormalDeformation
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts WST.Hodge.FermatHyperplaneSquare
open WST.Hodge.FermatCommonSurface WST.Hodge.FermatNormalBox
open Set Function Topology Metric
noncomputable section

abbrev Time := {t : ℝ // t ∈ Set.Icc (0 : ℝ) 1}

def timeZero : Time := ⟨0,by norm_num⟩
def timeOne : Time := ⟨1,by norm_num⟩

def tangentContract (c : Tangent) (t : Time) (v : Tangent) : Tangent :=
  c + (1 - t.val) • (v - c)

theorem tangentContract_mem (c : Tangent) (e : ℝ) (t : Time) (v : Tangent)
    (hv : v ∈ Metric.ball c e) : tangentContract c t v ∈ Metric.ball c e := by
  have h0 : 0 ≤ 1 - t.val := sub_nonneg.mpr t.property.2
  have h1 : 1 - t.val ≤ 1 := sub_le_self _ t.property.1
  change dist (tangentContract c t v) c < e
  unfold tangentContract
  rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_nonneg h0]
  have h := mul_le_mul_of_nonneg_right h1 (norm_nonneg (v - c))
  rw [one_mul] at h
  exact h.trans_lt (by simpa only [Metric.mem_ball, dist_eq_norm] using hv)

theorem tangentContract_continuous (c : Tangent) :
    Continuous (fun z : Time × Tangent => tangentContract c z.1 z.2) := by
  have ht : Continuous (fun z : Time × Tangent => z.1.val) :=
    continuous_subtype_val.comp continuous_fst
  exact continuous_const.add ((continuous_const.sub ht).smul (continuous_snd.sub continuous_const))

def boxContract (c : Tangent) (e : ℝ) (t : Time) (w : LocalBox c e) : LocalBox c e :=
  ⟨(tangentContract c t w.val.1,w.val.2),
    tangentContract_mem c e t w.val.1 w.property.1,w.property.2⟩

theorem boxContract_continuous (c : Tangent) (e : ℝ) :
    Continuous (fun z : Time × LocalBox c e => boxContract c e z.1 z.2) := by
  have hw : Continuous (fun z : Time × LocalBox c e => z.2.val) :=
    continuous_subtype_val.comp continuous_snd
  exact (((tangentContract_continuous c).comp
      (continuous_fst.prodMk (continuous_fst.comp hw))).prodMk
      (continuous_snd.comp hw)).subtype_mk _

theorem boxContract_zero (c : Tangent) (e : ℝ) (w : LocalBox c e) :
    boxContract c e timeZero w = w := by
  apply Subtype.ext
  apply Prod.ext
  · change c + (1 - (0 : ℝ)) • (w.val.1 - c) = w.val.1
    rw [sub_zero, one_smul]
    abel
  · rfl

theorem boxContract_one (c : Tangent) (e : ℝ) (w : LocalBox c e) :
    (boxContract c e timeOne w).val.1 = c := by
  change c + (1 - (1 : ℝ)) • (w.val.1 - c) = c
  rw [sub_self, zero_smul, add_zero]

theorem boxContract_fixed_fibre (c : Tangent) (e : ℝ) (t : Time) (w : LocalBox c e)
    (hw : w.val.1 = c) : boxContract c e t w = w := by
  apply Subtype.ext
  apply Prod.ext
  · change c + (1 - t.val) • (w.val.1 - c) = w.val.1
    rw [hw, sub_self, smul_zero, add_zero]
  · rfl

theorem boxContract_normal (c : Tangent) (e : ℝ) (t : Time) (w : LocalBox c e) :
    (boxContract c e t w).val.2 = w.val.2 := rfl

abbrev ActualBox {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (c : Tangent) (e : ℝ) :=
  {p : FermatLocal j k a // p ∈ boxDomain hjk ha h0 h1 c e}

def actualContract {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (c : Tangent) (e : ℝ)
    (hs : Metric.ball c e ×ˢ Metric.ball (0 : Normal) e ⊆
      splitOpen hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)))
    (t : Time) (p : ActualBox hjk ha h0 h1 c e) : ActualBox hjk ha h0 h1 c e :=
  (boxHomeomorph hjk ha h0 h1 c e hs).symm
    (boxContract c e t (boxHomeomorph hjk ha h0 h1 c e hs p))

theorem actualContract_continuous {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (c : Tangent) (e : ℝ)
    (hs : Metric.ball c e ×ˢ Metric.ball (0 : Normal) e ⊆
      splitOpen hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide))) :
    Continuous (fun z : Time × ActualBox hjk ha h0 h1 c e =>
      actualContract hjk ha h0 h1 c e hs z.1 z.2) :=
  (boxHomeomorph hjk ha h0 h1 c e hs).symm.continuous.comp
    ((boxContract_continuous c e).comp (continuous_fst.prodMk
      ((boxHomeomorph hjk ha h0 h1 c e hs).continuous.comp continuous_snd)))

theorem actualContract_zero {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (c : Tangent) (e : ℝ)
    (hs : Metric.ball c e ×ˢ Metric.ball (0 : Normal) e ⊆
      splitOpen hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)))
    (p : ActualBox hjk ha h0 h1 c e) :
    actualContract hjk ha h0 h1 c e hs timeZero p = p := by
  unfold actualContract
  rw [boxContract_zero, Homeomorph.symm_apply_apply]

theorem actualContract_one {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (c : Tangent) (e : ℝ)
    (hs : Metric.ball c e ×ˢ Metric.ball (0 : Normal) e ⊆
      splitOpen hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)))
    (p : ActualBox hjk ha h0 h1 c e) :
    (boxHomeomorph hjk ha h0 h1 c e hs
      (actualContract hjk ha h0 h1 c e hs timeOne p)).val.1 = c := by
  rw [actualContract, Homeomorph.apply_symm_apply, boxContract_one]

theorem actualContract_pair {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (c : Tangent) (e : ℝ)
    (hs : Metric.ball c e ×ˢ Metric.ball (0 : Normal) e ⊆
      splitOpen hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)))
    (t : Time) (p : ActualBox hjk ha h0 h1 c e) :
    (actualContract hjk ha h0 h1 c e hs t p).val.val ∈ commonZero ↔ p.val.val ∈ commonZero := by
  rw [box_map_of_pairs hjk ha h0 h1 c e hs, box_map_of_pairs hjk ha h0 h1 c e hs]
  rw [actualContract, Homeomorph.apply_symm_apply, boxContract_normal]

abbrev Puncture (e : ℝ) := {n : Normal // ‖n‖ < e ∧ n ≠ 0}
def radialFactor (r : ℝ) (t : Time) (n : Normal) : ℝ :=
  1 - t.val + t.val * (r / ‖n‖)

theorem radialFactor_pos (e r : ℝ) (hr : 0 < r) (t : Time) (n : Puncture e) :
    0 < radialFactor r t n.val := by
  have hn : 0 < ‖n.val‖ := norm_pos_iff.mpr n.property.2
  have hq : 0 < r / ‖n.val‖ := div_pos hr hn
  unfold radialFactor
  by_cases ht : t.val = 0
  · rw [ht, sub_zero, zero_mul, add_zero]
    norm_num
  · have hp : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm ht)
    exact add_pos_of_nonneg_of_pos (sub_nonneg.mpr t.property.2) (mul_pos hp hq)

theorem radial_norm (e r : ℝ) (hr : 0 < r) (t : Time) (n : Puncture e) :
    ‖radialFactor r t n.val • n.val‖ = (1 - t.val) * ‖n.val‖ + t.val * r := by
  have hn : ‖n.val‖ ≠ 0 := norm_ne_zero_iff.mpr n.property.2
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos (radialFactor_pos e r hr t n)]
  unfold radialFactor
  rw [add_mul, mul_assoc, div_mul_cancel₀ _ hn]

def radialContract (e r : ℝ) (hr : 0 < r) (hre : r < e)
    (t : Time) (n : Puncture e) : Puncture e :=
  ⟨radialFactor r t n.val • n.val, by
    constructor
    · rw [radial_norm e r hr t n]
      have hn := n.property.1
      have h0 := sub_nonneg.mpr t.property.2
      have h1 := t.property.1
      have h := mul_le_mul_of_nonneg_left hn.le h0
      have h' := mul_le_mul_of_nonneg_left hre.le h1
      by_cases ht : t.val = 0
      · simp [ht, hn]
      · have hp : 0 < t.val := lt_of_le_of_ne h1 (Ne.symm ht)
        have ht' := mul_lt_mul_of_pos_left hre hp
        nlinarith
    · exact smul_ne_zero (ne_of_gt (radialFactor_pos e r hr t n)) n.property.2⟩

theorem radialContract_continuous (e r : ℝ) (hr : 0 < r) (hre : r < e) :
    Continuous (fun z : Time × Puncture e => radialContract e r hr hre z.1 z.2) := by
  have ht : Continuous (fun z : Time × Puncture e => z.1.val) :=
    continuous_subtype_val.comp continuous_fst
  have hn : Continuous (fun z : Time × Puncture e => z.2.val) :=
    continuous_subtype_val.comp continuous_snd
  have hq : Continuous (fun z : Time × Puncture e => r / ‖z.2.val‖) :=
    continuous_const.div hn.norm (fun z => norm_ne_zero_iff.mpr z.2.property.2)
  exact (((continuous_const.sub ht).add (ht.mul hq)).smul hn).subtype_mk _

theorem radialContract_zero (e r : ℝ) (hr : 0 < r) (hre : r < e) (n : Puncture e) :
    radialContract e r hr hre timeZero n = n := by
  apply Subtype.ext
  change (1 - (0 : ℝ) + 0 * (r / ‖n.val‖)) • n.val = n.val
  simp

theorem radialContract_one (e r : ℝ) (hr : 0 < r) (hre : r < e) (n : Puncture e) :
    ‖(radialContract e r hr hre timeOne n).val‖ = r := by
  change ‖radialFactor r timeOne n.val • n.val‖ = r
  rw [radial_norm e r hr timeOne n]
  change (1 - (1 : ℝ)) * ‖n.val‖ + 1 * r = r
  ring

theorem radialContract_fixed (e r : ℝ) (hr : 0 < r) (hre : r < e)
    (t : Time) (n : Puncture e) (hn : ‖n.val‖ = r) :
    radialContract e r hr hre t n = n := by
  apply Subtype.ext
  change radialFactor r t n.val • n.val = n.val
  unfold radialFactor
  rw [hn, div_self (ne_of_gt hr), mul_one, sub_add_cancel, one_smul]

#print axioms boxContract_continuous
#print axioms boxContract_zero
#print axioms boxContract_one
#print axioms boxContract_fixed_fibre
#print axioms boxContract_normal
#print axioms actualContract_continuous
#print axioms actualContract_zero
#print axioms actualContract_one
#print axioms actualContract_pair
#print axioms radial_norm
#print axioms radialContract_continuous
#print axioms radialContract_zero
#print axioms radialContract_one
#print axioms radialContract_fixed
end
end WST.Hodge.FermatNormalDeformation

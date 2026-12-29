import HodgeFermatCommonSurface

/-! Actual product normal-coordinate neighborhoods around the simultaneous
hyperplane zero locus. This is a topological map of pairs only. -/
namespace WST.Hodge.FermatNormalBox
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatFourCharts WST.Hodge.FermatHyperplaneSquare WST.Hodge.FermatCommonSurface
open Set Function Topology
noncomputable section

abbrev Tangent := Fin 2 → ℂ
abbrev Normal := ℂ × ℂ
abbrev BoxSpace := Tangent × Normal

def split {i l : Fin 4} (hil : i ≠ l) (z : Fin 4 → ℂ) : BoxSpace :=
  ((fun m => z ((twoIndices hil) m).val), (z i,z l))

def join {i l : Fin 4} (hil : i ≠ l) (w : BoxSpace) : Fin 4 → ℂ :=
  fun m => if h : m ≠ i ∧ m ≠ l then w.1 ((twoIndices hil).symm ⟨m,h⟩)
    else if m = i then w.2.1 else w.2.2

theorem join_split {i l : Fin 4} (hil : i ≠ l) (z : Fin 4 → ℂ) :
    join hil (split hil z) = z := by
  funext m
  by_cases hm : m ≠ i ∧ m ≠ l
  · simp [join, split, hm]
  · by_cases hi : m = i
    · subst m
      simp [join, split]
    · have hl : m = l := by
        by_contra hn
        exact hm ⟨hi,hn⟩
      subst m
      simp [join, split, Ne.symm hil]

theorem split_join {i l : Fin 4} (hil : i ≠ l) (w : BoxSpace) :
    split hil (join hil w) = w := by
  apply Prod.ext
  · funext m
    have h := ((twoIndices hil) m).property
    simp [split, join, h]
  · apply Prod.ext
    · simp [split, join]
    · simp [split, join, Ne.symm hil]

theorem split_continuous {i l : Fin 4} (hil : i ≠ l) :
    Continuous (split hil) := by
  have ht : Continuous (fun z : Fin 4 → ℂ => fun m : Fin 2 =>
      z ((twoIndices hil) m).val) := continuous_pi (fun m => continuous_apply _)
  exact ht.prodMk ((continuous_apply i).prodMk (continuous_apply l))

theorem join_continuous {i l : Fin 4} (hil : i ≠ l) :
    Continuous (join hil) := by
  apply continuous_pi
  intro m
  by_cases hm : m ≠ i ∧ m ≠ l
  · simp only [join, dif_pos hm]
    exact (continuous_apply _).comp continuous_fst
  · simp only [join, dif_neg hm]
    by_cases hi : m = i
    · simp only [if_pos hi]
      exact continuous_fst.comp continuous_snd
    · simp only [if_neg hi]
      exact continuous_snd.comp continuous_snd

def splitHomeomorph {i l : Fin 4} (hil : i ≠ l) : (Fin 4 → ℂ) ≃ₜ BoxSpace where
  toFun := split hil
  invFun := join hil
  left_inv := join_split hil
  right_inv := split_join hil
  continuous_toFun := split_continuous hil
  continuous_invFun := join_continuous hil

theorem split_zero {i l : Fin 4} (hil : i ≠ l) (z : Fin 4 → ℂ) :
    (split hil z).2 = 0 ↔ z i = 0 ∧ z l = 0 := by
  constructor
  · intro h
    exact ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩
  · intro h
    exact Prod.ext h.1 h.2

def splitOpen {j k : Fin 6} (hjk : j ≠ k) (a : ℂ)
    {i l : Fin 4} (hil : i ≠ l) : Set BoxSpace :=
  (join hil) ⁻¹' parameterOpenFour hjk a

theorem splitOpen_isOpen {j k : Fin 6} (hjk : j ≠ k) (a : ℂ)
    {i l : Fin 4} (hil : i ≠ l) : IsOpen (splitOpen hjk a hil) :=
  (parameterOpenFour_isOpen hjk a).preimage (join_continuous hil)

abbrev SplitParam {j k : Fin 6} (hjk : j ≠ k) (a : ℂ)
    {i l : Fin 4} (hil : i ≠ l) := {w : BoxSpace // w ∈ splitOpen hjk a hil}

def splitParamHomeomorph {j k : Fin 6} (hjk : j ≠ k) (a : ℂ)
    {i l : Fin 4} (hil : i ≠ l) : FourParam hjk a ≃ₜ SplitParam hjk a hil where
  toFun z := ⟨split hil z.val, by
    change join hil (split hil z.val) ∈ parameterOpenFour hjk a
    rw [join_split]
    exact z.property⟩
  invFun w := ⟨join hil w.val,w.property⟩
  left_inv z := Subtype.ext (join_split hil z.val)
  right_inv w := Subtype.ext (split_join hil w.val)
  continuous_toFun := ((split_continuous hil).comp continuous_subtype_val).subtype_mk _
  continuous_invFun := ((join_continuous hil).comp continuous_subtype_val).subtype_mk _

theorem normalBox_exists {j k : Fin 6} (hjk : j ≠ k) (a : ℂ)
    {i l : Fin 4} (hil : i ≠ l) (w : SplitParam hjk a hil) (hw : w.val.2 = 0) :
    ∃ e : ℝ, 0 < e ∧
      Metric.ball w.val.1 e ×ˢ Metric.ball (0 : Normal) e ⊆ splitOpen hjk a hil := by
  obtain ⟨e,he,hball⟩ := Metric.isOpen_iff.mp (splitOpen_isOpen hjk a hil) w.val w.property
  refine ⟨e,he,?_⟩
  intro x hx
  apply hball
  rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff, hw]
  exact ⟨hx.1,hx.2⟩

def normalChart {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) :
    FermatLocal j k a ≃ₜ SplitParam hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)) :=
  (fermatOpenFourHomeomorph hjk ha).trans
    (splitParamHomeomorph hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)))

theorem normalChart_zero {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (p : FermatLocal j k a) :
    p.val ∈ commonZero ↔ (normalChart hjk ha h0 h1 p).val.2 = 0 := by
  change p.val ∈ commonZero ↔
    (split (freePosition_ne hjk 0 1 h0 h1 (by decide)) (fermatOpenFourHomeomorph hjk ha p).val).2 = 0
  rw [split_zero]
  exact chart_commonZero_iff hjk ha p h0 h1

abbrev LocalBox (c : Tangent) (e : ℝ) :=
  {w : BoxSpace // w ∈ Metric.ball c e ×ˢ Metric.ball (0 : Normal) e}

def boxDomain {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (c : Tangent) (e : ℝ) :
    Set (FermatLocal j k a) :=
  {p | (normalChart hjk ha h0 h1 p).val ∈ Metric.ball c e ×ˢ Metric.ball (0 : Normal) e}

theorem boxDomain_isOpen {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (c : Tangent) (e : ℝ) :
    IsOpen (boxDomain hjk ha h0 h1 c e) :=
  (Metric.isOpen_ball.prod Metric.isOpen_ball).preimage
    (continuous_subtype_val.comp (normalChart hjk ha h0 h1).continuous)

def boxHomeomorph {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (c : Tangent) (e : ℝ)
    (hs : Metric.ball c e ×ˢ Metric.ball (0 : Normal) e ⊆
      splitOpen hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide))) :
    {p : FermatLocal j k a // p ∈ boxDomain hjk ha h0 h1 c e} ≃ₜ LocalBox c e where
  toFun p := ⟨(normalChart hjk ha h0 h1 p.val).val,p.property⟩
  invFun w := ⟨(normalChart hjk ha h0 h1).symm ⟨w.val,hs w.property⟩, by
    change (normalChart hjk ha h0 h1 ((normalChart hjk ha h0 h1).symm ⟨w.val,hs w.property⟩)).val ∈ Metric.ball c e ×ˢ Metric.ball (0 : Normal) e
    rw [Homeomorph.apply_symm_apply]
    exact w.property⟩
  left_inv p := by
    apply Subtype.ext
    exact (normalChart hjk ha h0 h1).symm_apply_apply p.val
  right_inv w := by
    apply Subtype.ext
    exact congrArg (fun x : SplitParam hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)) => x.val)
      ((normalChart hjk ha h0 h1).apply_symm_apply ⟨w.val,hs w.property⟩)
  continuous_toFun :=
    ((continuous_subtype_val.comp (normalChart hjk ha h0 h1).continuous).comp
      continuous_subtype_val).subtype_mk _
  continuous_invFun := by
    have h : Continuous (fun w : LocalBox c e =>
      (⟨w.val,hs w.property⟩ : SplitParam hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)))) :=
      continuous_subtype_val.subtype_mk _
    exact ((normalChart hjk ha h0 h1).symm.continuous.comp h).subtype_mk _

theorem box_map_of_pairs {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) (c : Tangent) (e : ℝ)
    (hs : Metric.ball c e ×ˢ Metric.ball (0 : Normal) e ⊆
      splitOpen hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)))
    (p : {p : FermatLocal j k a // p ∈ boxDomain hjk ha h0 h1 c e}) :
    p.val.val ∈ commonZero ↔ (boxHomeomorph hjk ha h0 h1 c e hs p).val.2 = 0 :=
  normalChart_zero hjk ha h0 h1 p.val

#print axioms splitHomeomorph
#print axioms split_zero
#print axioms splitParamHomeomorph
#print axioms normalBox_exists
#print axioms normalChart_zero
#print axioms boxDomain_isOpen
#print axioms boxHomeomorph
#print axioms box_map_of_pairs
end
end WST.Hodge.FermatNormalBox

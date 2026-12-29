import HodgeFermatHyperplaneSquare

/-! The actual simultaneous coordinate-hyperplane zero set has local
charts in open subsets of ℂ². No orientation or characteristic class. -/
namespace WST.Hodge.FermatCommonSurface
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatHausdorff WST.Hodge.FermatProjectorAction WST.Hodge.FermatDualLine
open WST.Hodge.FermatFourCharts WST.Hodge.FermatHyperplaneSquare
open Set Function Topology
noncomputable section

abbrev RemIndex (i l : Fin 4) := {m : Fin 4 // m ≠ i ∧ m ≠ l}
abbrev ZeroPair (i l : Fin 4) := {z : Fin 4 → ℂ // z i = 0 ∧ z l = 0}

theorem remIndex_card {i l : Fin 4} (hil : i ≠ l) :
    Fintype.card (RemIndex i l) = 2 := by
  rw [Fintype.card_subtype]
  have he : (Finset.univ.filter (fun m : Fin 4 => m ≠ i ∧ m ≠ l)) =
      (Finset.univ.erase i).erase l := by
    ext m
    simp [and_comm]
  change (Finset.univ.filter (fun m : Fin 4 => m ≠ i ∧ m ≠ l)).card = 2
  have hl : l ∈ (Finset.univ.erase i : Finset (Fin 4)) :=
    Finset.mem_erase.mpr ⟨Ne.symm hil, Finset.mem_univ l⟩
  rw [he, Finset.card_erase_of_mem hl, Finset.card_erase_of_mem (Finset.mem_univ i)]
  simp

def twoIndices {i l : Fin 4} (hil : i ≠ l) : Fin 2 ≃ RemIndex i l :=
  (Fintype.equivFinOfCardEq (remIndex_card hil)).symm

def restrictTwo {i l : Fin 4} (hil : i ≠ l) (z : ZeroPair i l) : Fin 2 → ℂ :=
  fun m => z.val ((twoIndices hil) m).val

def extendTwo {i l : Fin 4} (hil : i ≠ l) (z : Fin 2 → ℂ) : ZeroPair i l :=
  ⟨fun m => if h : m ≠ i ∧ m ≠ l then z ((twoIndices hil).symm ⟨m,h⟩) else 0,
    by simp, by simp⟩

theorem restrictTwo_continuous {i l : Fin 4} (hil : i ≠ l) :
    Continuous (restrictTwo hil) := by
  apply continuous_pi
  intro m
  exact (continuous_apply ((twoIndices hil) m).val).comp continuous_subtype_val

theorem extendTwo_continuous {i l : Fin 4} (hil : i ≠ l) :
    Continuous (extendTwo hil) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro m
  by_cases h : m ≠ i ∧ m ≠ l
  · simp only [extendTwo, dif_pos h]
    exact continuous_apply _
  · simp only [extendTwo, dif_neg h]
    exact continuous_const

theorem extend_restrict_two {i l : Fin 4} (hil : i ≠ l) (z : ZeroPair i l) :
    extendTwo hil (restrictTwo hil z) = z := by
  apply Subtype.ext
  funext m
  by_cases h : m ≠ i ∧ m ≠ l
  · simp [extendTwo, restrictTwo, h]
  · simp only [extendTwo, dif_neg h]
    by_cases hm : m = i
    · subst m
      exact z.property.1.symm
    · have hm' : m = l := by
        by_contra hn
        exact h ⟨hm,hn⟩
      subst m
      exact z.property.2.symm

theorem restrict_extend_two {i l : Fin 4} (hil : i ≠ l) (z : Fin 2 → ℂ) :
    restrictTwo hil (extendTwo hil z) = z := by
  funext m
  have h := ((twoIndices hil) m).property
  simp [restrictTwo, extendTwo, h]

def zeroPairHomeomorph {i l : Fin 4} (hil : i ≠ l) : ZeroPair i l ≃ₜ (Fin 2 → ℂ) where
  toFun := restrictTwo hil
  invFun := extendTwo hil
  left_inv := extend_restrict_two hil
  right_inv := restrict_extend_two hil
  continuous_toFun := restrictTwo_continuous hil
  continuous_invFun := extendTwo_continuous hil

def surfaceParamOpen {j k : Fin 6} (hjk : j ≠ k) (a : ℂ)
    {i l : Fin 4} (hil : i ≠ l) : Set (Fin 2 → ℂ) :=
  {z | (extendTwo hil z).val ∈ parameterOpenFour hjk a}

theorem surfaceParamOpen_isOpen {j k : Fin 6} (hjk : j ≠ k) (a : ℂ)
    {i l : Fin 4} (hil : i ≠ l) : IsOpen (surfaceParamOpen hjk a hil) :=
  (parameterOpenFour_isOpen hjk a).preimage
    (continuous_subtype_val.comp (extendTwo_continuous hil))

abbrev ZeroFourParam {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) (i l : Fin 4) :=
  {z : FourParam hjk a // z.val i = 0 ∧ z.val l = 0}

abbrev TwoParam {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) {i l : Fin 4} (hil : i ≠ l) :=
  {z : Fin 2 → ℂ // z ∈ surfaceParamOpen hjk a hil}

def localTwoHomeomorph {j k : Fin 6} (hjk : j ≠ k) (a : ℂ)
    {i l : Fin 4} (hil : i ≠ l) : ZeroFourParam hjk a i l ≃ₜ TwoParam hjk a hil where
  toFun z := ⟨restrictTwo hil ⟨z.val.val,z.property⟩, by
    change (extendTwo hil (restrictTwo hil ⟨z.val.val,z.property⟩)).val ∈ parameterOpenFour hjk a
    rw [extend_restrict_two]
    exact z.val.property⟩
  invFun z := ⟨⟨(extendTwo hil z.val).val,z.property⟩,(extendTwo hil z.val).property⟩
  left_inv := by
    intro z
    apply Subtype.ext
    apply Subtype.ext
    change (extendTwo hil (restrictTwo hil (⟨z.val.val,z.property⟩ : ZeroPair i l))).val = z.val.val
    exact congrArg (fun w : ZeroPair i l => w.val) (extend_restrict_two hil ⟨z.val.val,z.property⟩)
  right_inv := by
    intro z
    apply Subtype.ext
    exact restrict_extend_two hil z.val
  continuous_toFun := by
    have h : Continuous (fun z : ZeroFourParam hjk a i l => z.val.val) :=
      continuous_subtype_val.comp continuous_subtype_val
    have h' : Continuous (fun z : ZeroFourParam hjk a i l =>
        (⟨z.val.val,z.property⟩ : ZeroPair i l)) := h.subtype_mk _
    exact ((restrictTwo_continuous hil).comp h').subtype_mk _
  continuous_invFun := by
    have h : Continuous (fun z : TwoParam hjk a hil => (extendTwo hil z.val).val) :=
      continuous_subtype_val.comp ((extendTwo_continuous hil).comp continuous_subtype_val)
    exact (h.subtype_mk _).subtype_mk _

abbrev CommonSurface := {p : FermatX // p ∈ commonZero}
abbrev LocalSurface (j k : Fin 6) (a : ℂ) :=
  {p : FermatLocal j k a // p.val ∈ commonZero}

def surfaceChartZero {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) :
    LocalSurface j k a ≃ₜ ZeroFourParam hjk a (freePosition hjk 0 h0) (freePosition hjk 1 h1) where
  toFun p := ⟨fermatOpenFourHomeomorph hjk ha p.val,
    (chart_commonZero_iff hjk ha p.val h0 h1).mp p.property⟩
  invFun z := ⟨(fermatOpenFourHomeomorph hjk ha).symm z.val, by
    apply (chart_commonZero_iff hjk ha _ h0 h1).mpr
    rw [Homeomorph.apply_symm_apply]
    exact z.property⟩
  left_inv p := Subtype.ext ((fermatOpenFourHomeomorph hjk ha).symm_apply_apply p.val)
  right_inv z := Subtype.ext ((fermatOpenFourHomeomorph hjk ha).apply_symm_apply z.val)
  continuous_toFun := ((fermatOpenFourHomeomorph hjk ha).continuous.comp continuous_subtype_val).subtype_mk _
  continuous_invFun := ((fermatOpenFourHomeomorph hjk ha).symm.continuous.comp continuous_subtype_val).subtype_mk _

abbrev SurfaceRestriction (j k : Fin 6) (a : ℂ) :=
  {p : CommonSurface // p.val ∈ fermatLocalOpen j k a}

def surfaceRestrictionHomeomorph (j k : Fin 6) (a : ℂ) :
    SurfaceRestriction j k a ≃ₜ LocalSurface j k a where
  toFun p := ⟨⟨p.val.val,p.property⟩,p.val.property⟩
  invFun p := ⟨⟨p.val.val,p.property⟩,p.val.property⟩
  left_inv := by intro p; apply Subtype.ext; apply Subtype.ext; rfl
  right_inv := by intro p; apply Subtype.ext; apply Subtype.ext; rfl
  continuous_toFun := by
    have h : Continuous (fun p : SurfaceRestriction j k a => p.val.val) :=
      continuous_subtype_val.comp continuous_subtype_val
    exact (h.subtype_mk _).subtype_mk _
  continuous_invFun := by
    have h : Continuous (fun p : LocalSurface j k a => p.val.val) :=
      continuous_subtype_val.comp continuous_subtype_val
    exact (h.subtype_mk _).subtype_mk _

def surfaceFourToTwo {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
    (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k) :
    SurfaceRestriction j k a ≃ₜ TwoParam hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide)) :=
  (surfaceRestrictionHomeomorph j k a).trans
    ((surfaceChartZero hjk ha h0 h1).trans
      (localTwoHomeomorph hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide))))

theorem surfaceRestriction_isOpen (j k : Fin 6) (a : ℂ) :
    IsOpen {p : CommonSurface | p.val ∈ fermatLocalOpen j k a} :=
  (fermatLocalOpen_isOpen j k a).preimage continuous_subtype_val

theorem surface_cover (p : CommonSurface) :
    ∃ (j k : Fin 6) (a : ℂ) (hjk : j ≠ k) (ha : a ≠ 0)
      (h0 : (0 : Fin 6) ≠ j ∧ (0 : Fin 6) ≠ k)
      (h1 : (1 : Fin 6) ≠ j ∧ (1 : Fin 6) ≠ k),
      p.val ∈ fermatLocalOpen j k a ∧
      IsOpen {r : CommonSurface | r.val ∈ fermatLocalOpen j k a} ∧
      IsOpen (surfaceParamOpen hjk a (freePosition_ne hjk 0 1 h0 h1 (by decide))) := by
  obtain ⟨j,k,a,hjk,ha,h0,h1,hp,_,_,_⟩ := commonZero_chart_cover p.val p.property
  exact ⟨j,k,a,hjk,ha,h0,h1,hp,surfaceRestriction_isOpen j k a,surfaceParamOpen_isOpen hjk a _⟩

theorem row_section_continuous (l : Vec) : Continuous (fun p : FermatX => rowAct p l) :=
  rowAct_continuous.comp (continuous_id.prodMk continuous_const)

theorem commonZero_closed : IsClosed commonZero := by
  change IsClosed ({p : FermatX | rowAct p (coordinateRow 0) = 0} ∩
    {p : FermatX | rowAct p (coordinateRow 1) = 0})
  exact (isClosed_eq (row_section_continuous _) continuous_const).inter
    (isClosed_eq (row_section_continuous _) continuous_const)

theorem commonSurface_t2 : T2Space CommonSurface := by
  letI : T2Space FermatX := fermatX_t2
  infer_instance

#print axioms remIndex_card
#print axioms zeroPairHomeomorph
#print axioms surfaceParamOpen_isOpen
#print axioms localTwoHomeomorph
#print axioms surfaceChartZero
#print axioms surfaceFourToTwo
#print axioms surface_cover
#print axioms commonZero_closed
#print axioms commonSurface_t2
end
end WST.Hodge.FermatCommonSurface

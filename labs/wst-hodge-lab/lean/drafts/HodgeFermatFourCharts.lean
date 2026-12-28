import HodgeFermatLocalGraph
import Mathlib.Data.Fintype.EquivFin

/-! Actual complex four-coordinate topological charts of the Fermat
quotient. The charted-space package and smooth/holomorphic transitions
are separate; this proves an open cover by open subsets of ℂ⁴. -/
namespace WST.Hodge.FermatFourCharts
open WST.Hodge.FermatSingularBetti
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatLocalRootCore
open WST.Hodge.FermatLocalGraph
open Set Function Topology
noncomputable section

abbrev FreeIndex (j k : Fin 6) := {i : Fin 6 // i ≠ j ∧ i ≠ k}

theorem freeIndex_card {j k : Fin 6} (hjk : j ≠ k) :
    Fintype.card (FreeIndex j k) = 4 := by
  rw [Fintype.card_subtype]
  have he : (Finset.univ.filter (fun i : Fin 6 => i ≠ j ∧ i ≠ k)) =
      (Finset.univ.erase j).erase k := by
    ext i
    simp [and_comm]
  change (Finset.univ.filter (fun i : Fin 6 => i ≠ j ∧ i ≠ k)).card = 4
  have hk : k ∈ (Finset.univ.erase j : Finset (Fin 6)) :=
    Finset.mem_erase.mpr ⟨Ne.symm hjk, Finset.mem_univ k⟩
  rw [he, Finset.card_erase_of_mem hk, Finset.card_erase_of_mem (Finset.mem_univ j)]
  simp

def fourIndices {j k : Fin 6} (hjk : j ≠ k) : Fin 4 ≃ FreeIndex j k :=
  (Fintype.equivFinOfCardEq (freeIndex_card hjk)).symm

def restrictFour {j k : Fin 6} (hjk : j ≠ k) (v : Param j k) : Fin 4 → ℂ :=
  fun i => v.val ((fourIndices hjk) i).val

def extendFour {j k : Fin 6} (hjk : j ≠ k) (v : Fin 4 → ℂ) : Param j k :=
  ⟨fun i => if h : i ≠ j ∧ i ≠ k then v ((fourIndices hjk).symm ⟨i, h⟩) else 0,
    by simp, by simp⟩

theorem restrictFour_continuous {j k : Fin 6} (hjk : j ≠ k) :
    Continuous (restrictFour hjk) := by
  apply continuous_pi
  intro i
  exact (continuous_apply ((fourIndices hjk) i).val).comp continuous_subtype_val

theorem extendFour_continuous {j k : Fin 6} (hjk : j ≠ k) :
    Continuous (extendFour hjk) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  by_cases h : i ≠ j ∧ i ≠ k
  · simp only [extendFour, dif_pos h]
    exact continuous_apply _
  · simp only [extendFour, dif_neg h]
    exact continuous_const

theorem extend_restrict {j k : Fin 6} (hjk : j ≠ k) (v : Param j k) :
    extendFour hjk (restrictFour hjk v) = v := by
  apply Subtype.ext
  funext i
  by_cases h : i ≠ j ∧ i ≠ k
  · simp [extendFour, restrictFour, h]
  · simp only [extendFour, dif_neg h]
    by_cases hij : i = j
    · subst i
      exact v.property.1.symm
    · have hik : i = k := by
        by_contra hk
        exact h ⟨hij, hk⟩
      subst i
      exact v.property.2.symm

theorem restrict_extend {j k : Fin 6} (hjk : j ≠ k) (v : Fin 4 → ℂ) :
    restrictFour hjk (extendFour hjk v) = v := by
  funext i
  have h := ((fourIndices hjk) i).property
  simp [restrictFour, extendFour, h]

def parameterFourHomeomorph {j k : Fin 6} (hjk : j ≠ k) : Param j k ≃ₜ (Fin 4 → ℂ) where
  toFun := restrictFour hjk
  invFun := extendFour hjk
  left_inv := extend_restrict hjk
  right_inv := restrict_extend hjk
  continuous_toFun := restrictFour_continuous hjk
  continuous_invFun := extendFour_continuous hjk

def parameterOpenFour {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) : Set (Fin 4 → ℂ) :=
  (parameterFourHomeomorph hjk).symm ⁻¹' parameterOpen j k a

theorem parameterOpenFour_isOpen {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) :
    IsOpen (parameterOpenFour hjk a) :=
  (parameterOpen_isOpen j k a).preimage (parameterFourHomeomorph hjk).symm.continuous

abbrev FourParam {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) :=
  {z : Fin 4 → ℂ // z ∈ parameterOpenFour hjk a}

def localParamFour {j k : Fin 6} (hjk : j ≠ k) (a : ℂ) :
    LocalParam j k a ≃ₜ FourParam hjk a where
  toFun v := ⟨parameterFourHomeomorph hjk v.val, by
    change (parameterFourHomeomorph hjk).symm
      (parameterFourHomeomorph hjk v.val) ∈ parameterOpen j k a
    rw [Homeomorph.symm_apply_apply]
    exact v.property⟩
  invFun z := ⟨(parameterFourHomeomorph hjk).symm z.val, z.property⟩
  left_inv v := Subtype.ext ((parameterFourHomeomorph hjk).symm_apply_apply v.val)
  right_inv z := Subtype.ext ((parameterFourHomeomorph hjk).apply_symm_apply z.val)
  continuous_toFun :=
    ((parameterFourHomeomorph hjk).continuous.comp continuous_subtype_val).subtype_mk _
  continuous_invFun :=
    ((parameterFourHomeomorph hjk).symm.continuous.comp continuous_subtype_val).subtype_mk _

def fermatLocalOpen (j k : Fin 6) (a : ℂ) : Set FermatX :=
  ((↑) : Chart j → FermatX) '' ((coordinateHomeomorph j) ⁻¹' graphMatch j k a)

theorem fermatLocalOpen_isOpen (j k : Fin 6) (a : ℂ) : IsOpen (fermatLocalOpen j k a) :=
  (coordinateOpen_isOpen j).isOpenMap_subtype_val _
    ((graphMatch_isOpen j k a).preimage (coordinateHomeomorph j).continuous)

theorem fermatLocalOpen_subset (j k : Fin 6) (a : ℂ) :
    fermatLocalOpen j k a ⊆ coordinateOpen j := by
  rintro p ⟨x, hx, rfl⟩
  exact x.property

abbrev FermatLocal (j k : Fin 6) (a : ℂ) := {p : FermatX // p ∈ fermatLocalOpen j k a}

def liftChart (j k : Fin 6) (a : ℂ) (p : FermatLocal j k a) : Chart j :=
  ⟨p.val, fermatLocalOpen_subset j k a p.property⟩

theorem liftChart_continuous (j k : Fin 6) (a : ℂ) : Continuous (liftChart j k a) :=
  continuous_subtype_val.subtype_mk _

theorem liftChart_mem (j k : Fin 6) (a : ℂ) (p : FermatLocal j k a) :
    coordinateHomeomorph j (liftChart j k a p) ∈ graphMatch j k a := by
  obtain ⟨x, hx, he⟩ := p.property
  have heq : liftChart j k a p = x := Subtype.ext he.symm
  rw [heq]
  exact hx

def fermatOpenToGraph (j k : Fin 6) (a : ℂ) (p : FermatLocal j k a) : LocalGraph j k a :=
  ⟨coordinateHomeomorph j (liftChart j k a p), liftChart_mem j k a p⟩

theorem fermatOpenToGraph_continuous (j k : Fin 6) (a : ℂ) :
    Continuous (fermatOpenToGraph j k a) :=
  ((coordinateHomeomorph j).continuous.comp (liftChart_continuous j k a)).subtype_mk _

def graphToFermatOpen (j k : Fin 6) (a : ℂ) (x : LocalGraph j k a) : FermatLocal j k a :=
  ⟨((coordinateHomeomorph j).symm x.val).val, 
    (coordinateHomeomorph j).symm x.val, by
      change coordinateHomeomorph j ((coordinateHomeomorph j).symm x.val) ∈ graphMatch j k a
      rw [Homeomorph.apply_symm_apply]
      exact x.property, rfl⟩

theorem graphToFermatOpen_continuous (j k : Fin 6) (a : ℂ) :
    Continuous (graphToFermatOpen j k a) := by
  apply Continuous.subtype_mk
  exact continuous_subtype_val.comp
    ((coordinateHomeomorph j).symm.continuous.comp continuous_subtype_val)

def fermatOpenGraphHomeomorph (j k : Fin 6) (a : ℂ) :
    FermatLocal j k a ≃ₜ LocalGraph j k a where
  toFun := fermatOpenToGraph j k a
  invFun := graphToFermatOpen j k a
  left_inv := by
    intro p
    apply Subtype.ext
    change ((coordinateHomeomorph j).symm
      (coordinateHomeomorph j (liftChart j k a p))).val = p.val
    rw [Homeomorph.symm_apply_apply]
    rfl
  right_inv := by
    intro x
    apply Subtype.ext
    change coordinateHomeomorph j (liftChart j k a (graphToFermatOpen j k a x)) = x.val
    have he : liftChart j k a (graphToFermatOpen j k a x) =
        (coordinateHomeomorph j).symm x.val := Subtype.ext rfl
    rw [he, Homeomorph.apply_symm_apply]
  continuous_toFun := fermatOpenToGraph_continuous j k a
  continuous_invFun := graphToFermatOpen_continuous j k a

def fermatOpenFourHomeomorph {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0) :
    FermatLocal j k a ≃ₜ FourParam hjk a :=
  (fermatOpenGraphHomeomorph j k a).trans
    ((graphHomeomorph hjk ha).trans (localParamFour hjk a))

theorem fermat_local_four_cover (p : FermatX) :
    ∃ (j k : Fin 6) (a : ℂ) (hjk : j ≠ k) (ha : a ≠ 0),
      IsOpen (fermatLocalOpen j k a) ∧ p ∈ fermatLocalOpen j k a ∧
      IsOpen (parameterOpenFour hjk a) := by
  obtain ⟨j, hj⟩ := coordinates_cover p
  let x : Slice j := coordinateHomeomorph j ⟨p, hj⟩
  obtain ⟨k, hjk, ha, hx⟩ := local_graph_cover j x
  exact ⟨j, k, x.val.val k, hjk, ha, fermatLocalOpen_isOpen j k _,
    ⟨⟨p, hj⟩, hx, rfl⟩, parameterOpenFour_isOpen hjk _⟩

#print axioms freeIndex_card
#print axioms parameterFourHomeomorph
#print axioms parameterOpenFour_isOpen
#print axioms localParamFour
#print axioms fermatLocalOpen_isOpen
#print axioms fermatOpenFourHomeomorph
#print axioms fermat_local_four_cover
end
end WST.Hodge.FermatFourCharts

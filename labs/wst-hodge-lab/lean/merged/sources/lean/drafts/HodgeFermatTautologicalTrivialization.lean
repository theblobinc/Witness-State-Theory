import HodgeFermatProjectorAction

/-! Actual fixed-space tautological total space and its local topological
trivializations on the Fermat coordinate charts. No characteristic class claim. -/
namespace WST.Hodge.FermatTautologicalTrivialization
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatHausdorff WST.Hodge.FermatProjectorAction
open Set Function Topology
noncomputable section

abbrev FixedTotal := {z : FermatX × Vec // act z.1 z.2 = z.2}
abbrev FixedChart (j : Fin 6) := {z : Chart j × Vec // act z.1.val z.2 = z.2}

def fromFrame (j : Fin 6) (z : Chart j × ℂ) : FixedChart j :=
  ⟨(z.1, z.2 • frame j z.1), act_frame j z.1 z.2⟩

def toFrame (j : Fin 6) (z : FixedChart j) : Chart j × ℂ :=
  (z.val.1, z.val.2 j)

theorem to_from (j : Fin 6) (z : Chart j × ℂ) :
    toFrame j (fromFrame j z) = z := by
  apply Prod.ext
  · rfl
  · change z.2 * frame j z.1 j = z.2
    rw [frame_coordinate, mul_one]

theorem from_to (j : Fin 6) (z : FixedChart j) :
    fromFrame j (toFrame j z) = z := by
  apply Subtype.ext
  apply Prod.ext
  · rfl
  · exact (fixed_normalized j z.val.1 z.val.2 z.property).symm

theorem fromFrame_continuous (j : Fin 6) : Continuous (fromFrame j) := by
  have h : Continuous (fun z : Chart j × ℂ => z.2 • frame j z.1) :=
    continuous_snd.smul ((frame_continuous j).comp continuous_fst)
  exact (continuous_fst.prodMk h).subtype_mk _

theorem toFrame_continuous (j : Fin 6) : Continuous (toFrame j) := by
  have h : Continuous (fun z : FixedChart j => z.val) := continuous_subtype_val
  exact (continuous_fst.comp h).prodMk ((continuous_apply j).comp (continuous_snd.comp h))

def trivialization (j : Fin 6) : (Chart j × ℂ) ≃ₜ FixedChart j where
  toFun := fromFrame j
  invFun := toFrame j
  left_inv := to_from j
  right_inv := from_to j
  continuous_toFun := fromFrame_continuous j
  continuous_invFun := toFrame_continuous j

abbrev TotalChart (j : Fin 6) := {z : FixedTotal // z.val.1 ∈ coordinateOpen j}

def chartToTotal (j : Fin 6) (z : FixedChart j) : TotalChart j :=
  ⟨⟨(z.val.1.val, z.val.2), z.property⟩, z.val.1.property⟩

def totalToChart (j : Fin 6) (z : TotalChart j) : FixedChart j :=
  ⟨(⟨z.val.val.1, z.property⟩, z.val.val.2), z.val.property⟩

theorem chartToTotal_continuous (j : Fin 6) : Continuous (chartToTotal j) := by
  have h : Continuous (fun z : FixedChart j => z.val) := continuous_subtype_val
  have h' : Continuous (fun z : Chart j => z.val) := continuous_subtype_val
  apply Continuous.subtype_mk
  apply Continuous.subtype_mk
  exact (h'.comp (continuous_fst.comp h)).prodMk (continuous_snd.comp h)

theorem totalToChart_continuous (j : Fin 6) : Continuous (totalToChart j) := by
  have h : Continuous (fun z : TotalChart j => z.val) := continuous_subtype_val
  have h' : Continuous (fun z : FixedTotal => z.val) := continuous_subtype_val
  have h'' := h'.comp h
  apply Continuous.subtype_mk
  exact ((continuous_fst.comp h'').subtype_mk _).prodMk (continuous_snd.comp h'')

def chartRestriction (j : Fin 6) : FixedChart j ≃ₜ TotalChart j where
  toFun := chartToTotal j
  invFun := totalToChart j
  left_inv := by intro z; apply Subtype.ext; apply Prod.ext; rfl; rfl
  right_inv := by intro z; apply Subtype.ext; apply Subtype.ext; rfl
  continuous_toFun := chartToTotal_continuous j
  continuous_invFun := totalToChart_continuous j

def totalTrivialization (j : Fin 6) : (Chart j × ℂ) ≃ₜ TotalChart j :=
  (trivialization j).trans (chartRestriction j)

theorem totalChart_cover (z : FixedTotal) : ∃ j : Fin 6, z.val.1 ∈ coordinateOpen j :=
  coordinates_cover z.val.1

theorem totalChart_isOpen (j : Fin 6) :
    IsOpen {z : FixedTotal | z.val.1 ∈ coordinateOpen j} := by
  have h : Continuous (fun z : FixedTotal => z.val) := continuous_subtype_val
  exact (coordinateOpen_isOpen j).preimage (continuous_fst.comp h)

theorem overlap_frame (j k : Fin 6) (p : Chart j) (p' : Chart k)
    (h : p.val = p'.val) :
    frame j p = frame j p k • frame k p' := by
  apply fixed_normalized k p'
  rw [← h]
  simpa only [one_smul] using act_frame j p 1

theorem overlap_coordinate_ne_zero (j k : Fin 6) (p : Chart j) (p' : Chart k)
    (h : p.val = p'.val) :
    frame j p k ≠ 0 := by
  have hh : q (chartNormalize j p).val ∈ coordinateOpen k := by
    rw [frame_project, h]
    exact p'.property
  change (chartNormalize j p).val ∈ q ⁻¹' coordinateOpen k at hh
  rw [preimage_coordinateOpen] at hh
  exact hh

theorem overlap_scalar (j k : Fin 6) (p : Chart j) (p' : Chart k)
    (h : p.val = p'.val) (c : ℂ) :
    c • frame j p = (c * frame j p k) • frame k p' := by
  calc
    c • frame j p = c • (frame j p k • frame k p') :=
      congrArg (fun v : Vec => c • v) (overlap_frame j k p p' h)
    _ = (c * frame j p k) • frame k p' := smul_smul _ _ _


#print axioms to_from
#print axioms from_to
#print axioms fromFrame_continuous
#print axioms toFrame_continuous
#print axioms trivialization
#print axioms chartRestriction
#print axioms totalTrivialization
#print axioms totalChart_cover
#print axioms totalChart_isOpen
#print axioms overlap_frame
#print axioms overlap_coordinate_ne_zero
#print axioms overlap_scalar
end
end WST.Hodge.FermatTautologicalTrivialization

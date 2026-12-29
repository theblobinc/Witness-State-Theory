import OMAReductions.R_wp_hodge_conjecture_R2_H3_R3_H1_R1

/-!
Only the orientation premise of PR 402689. This is an intermediate
reduction, not an unconditional proof of H1. The missing input is an
actual supported cycle not in the image of the supported boundary map.
-/
open OMA.S_wp_hodge_conjecture
open scoped BigOperators
noncomputable section
namespace WST.OMAP1Orientation

def D : Set (HSpace 1) :=
  {x | ∃ z : Fin 2 → ℂ, z ≠ 0 ∧ projPt z = x}

/-- The actual OMA chains supported in a set form a rational submodule. -/
def supported (k : ℕ) (Y : Set (HSpace 1)) :
    Submodule ℚ (Chain k (HSpace 1)) :=
  { carrier := {u | ChainIn Y u}
    zero_mem' := by intro s hs; exact (hs rfl).elim
    add_mem' := by
      intro u v hu hv s hs x
      by_cases e : u s = 0
      · exact hv s (by simpa [Finsupp.add_apply,e] using hs) x
      exact hu s e x
    smul_mem' := by
      intro r u hu s hs x
      exact hu s (fun he => hs (by simp [Finsupp.smul_apply, he])) x }

/-- Only boundaries of chains supported in D are admitted. -/
def fillingImage : Submodule ℚ (Chain 2 (HSpace 1)) :=
  ((boundary 2).domRestrict (supported 3 D)).range

/-- The exact missing topological statement, using the upstream chain model. -/
def FundamentalExistence : Prop :=
  ∃ z : Chain 2 (HSpace 1), ChainIn D z ∧ IsCycle z ∧ z ∉ fillingImage

theorem orientation_of_fundamental (h : FundamentalExistence) :
    OMA.R_wp_hodge_conjecture_R2_H3_R3_H1_R1.H1 := by
  obtain ⟨z, hz, hcycle, hnot⟩ := h
  obtain ⟨a, ha, hker⟩ := Submodule.exists_le_ker_of_notMem hnot
  refine ⟨a, ?_, z, hz, hcycle, ha⟩
  intro b hb
  have hmem : boundary 2 b ∈ fillingImage :=
    ⟨⟨b, hb⟩, rfl⟩
  exact hker hmem

theorem fundamental_of_orientation
    (h : OMA.R_wp_hodge_conjecture_R2_H3_R3_H1_R1.H1) :
    FundamentalExistence := by
  obtain ⟨a, ha, z, hz, hcycle, hne⟩ := h
  refine ⟨z, hz, hcycle, ?_⟩
  rintro ⟨b, hb⟩
  have he : boundary 2 b.val = z := hb
  apply hne
  rw [← he]
  exact ha b.val b.property

theorem orientation_iff_fundamental :
    OMA.R_wp_hodge_conjecture_R2_H3_R3_H1_R1.H1 ↔ FundamentalExistence :=
  ⟨fundamental_of_orientation, orientation_of_fundamental⟩

/-- A simplex minus a reference simplex with identical boundary faces is
a cycle, independently of any homology or orientation theorem. -/
theorem cycle_of_equal_faces (s t : Simplex 2 (HSpace 1))
    (h : ∀ i : Fin 3, simplexFace s i = simplexFace t i) :
    IsCycle (Finsupp.single s (1 : ℚ) - Finsupp.single t 1) := by
  change boundary 1 (Finsupp.single s (1 : ℚ) - Finsupp.single t 1) = 0
  rw [map_sub]
  simp only [boundary, Finsupp.linearCombination_single, one_smul]
  simp_rw [h]
  exact sub_self _

#print axioms orientation_of_fundamental
#print axioms fundamental_of_orientation
#print axioms orientation_iff_fundamental
#print axioms cycle_of_equal_faces

end WST.OMAP1Orientation

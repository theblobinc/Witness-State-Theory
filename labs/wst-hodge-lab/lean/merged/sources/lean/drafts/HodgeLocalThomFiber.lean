import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Tactic

/-!
# Local Thom fibre: actual continuous pair maps and strong deformation

Unqualified draft; no Lean compilation receipt. No relative homology, orientation
generator or global Thom isomorphism is asserted. The normed real-vector-space
construction applies in particular to EuclideanSpace ℝ (Fin 2/4).
-/

noncomputable section

open unitInterval

namespace HodgeLocalThomFiber

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The closed unit disk, its puncture and its boundary sphere as actual subtypes. -/
def Disk := {x : E // ‖x‖ ≤ 1}
def Punctured := {x : E // 0 < ‖x‖ ∧ ‖x‖ ≤ 1}
def Sphere := {x : E // ‖x‖ = 1}

-- Use abbreviations for the subtype presentations so topology is inherited.
abbrev D := {x : E // ‖x‖ ≤ 1}
abbrev P := {x : E // 0 < ‖x‖ ∧ ‖x‖ ≤ 1}
abbrev S := {x : E // ‖x‖ = 1}

def punctureInclusion : C(P E, D E) where
  toFun x := ⟨x.1, x.2.2⟩
  continuous_toFun := continuous_subtype_val.subtype_mk _

def sphereInclusion : C(S E, P E) where
  toFun x := ⟨x.1, by rw [x.2]; exact ⟨zero_lt_one, le_rfl⟩⟩
  continuous_toFun := continuous_subtype_val.subtype_mk _

/-- The inclusion S → D factors through the puncture. -/
def boundaryInclusion : C(S E, D E) :=
  (punctureInclusion E).comp (sphereInclusion E)

def radius (t : I) (x : P E) : ℝ :=
  (1 - (t : ℝ)) * ‖x.1‖ + (t : ℝ)

lemma radius_pos (t : I) (x : P E) : 0 < radius E t x := by
  unfold radius
  by_cases ht : (t : ℝ) = 0
  · simpa [ht] using x.2.1
  · have htp : 0 < (t : ℝ) := lt_of_le_of_ne t.2.1 (Ne.symm ht)
    have hm : 0 ≤ (1 - (t : ℝ)) * ‖x.1‖ :=
      mul_nonneg (sub_nonneg.mpr t.2.2) (norm_nonneg _)
    linarith

lemma radius_le_one (t : I) (x : P E) : radius E t x ≤ 1 := by
  unfold radius
  have h := mul_le_mul_of_nonneg_left x.2.2 (sub_nonneg.mpr t.2.2)
  linarith

def radialValue (t : I) (x : P E) : E :=
  (radius E t x / ‖x.1‖) • x.1

lemma norm_radialValue (t : I) (x : P E) :
    ‖radialValue E t x‖ = radius E t x := by
  unfold radialValue
  rw [norm_smul, Real.norm_of_nonneg
    (div_nonneg (radius_pos E t x).le x.2.1.le),
    div_mul_cancel₀ _ x.2.1.ne']

lemma continuous_radialValue : Continuous (fun z : I × P E => radialValue E z.1 z.2) := by
  have ht : Continuous (fun z : I × P E => (z.1 : ℝ)) :=
    continuous_subtype_val.comp continuous_fst
  have hx : Continuous (fun z : I × P E => (z.2 : E)) :=
    continuous_subtype_val.comp continuous_snd
  have hn : Continuous (fun z : I × P E => ‖(z.2 : E)‖) := hx.norm
  have hr : Continuous (fun z : I × P E => radius E z.1 z.2) :=
    ((continuous_const.sub ht).mul hn).add ht
  exact (hr.div hn (fun z => z.2.2.1.ne')).smul hx

/-- The entire homotopy stays inside the punctured closed disk. -/
def radialMap : C(I × P E, P E) where
  toFun z := ⟨radialValue E z.1 z.2, by
    rw [norm_radialValue]
    exact ⟨radius_pos E z.1 z.2, radius_le_one E z.1 z.2⟩⟩
  continuous_toFun := (continuous_radialValue E).subtype_mk _

lemma radial_zero (x : P E) : radialMap E (0, x) = x := by
  apply Subtype.ext
  change (radius E 0 x / ‖x.1‖) • x.1 = x.1
  simp [radius, x.2.1.ne']

lemma radial_one_norm (x : P E) : ‖(radialMap E (1, x) : E)‖ = 1 := by
  change ‖radialValue E 1 x‖ = 1
  rw [norm_radialValue]
  simp [radius]

lemma radial_fixed (t : I) (x : P E) (hx : ‖x.1‖ = 1) :
    radialMap E (t, x) = x := by
  apply Subtype.ext
  change (radius E t x / ‖x.1‖) • x.1 = x.1
  have hr : radius E t x = 1 := by unfold radius; rw [hx]; ring
  simp [hr, hx]

/-- Actual retraction onto the sphere, not just a numerical norm condition. -/
def retract : C(P E, S E) where
  toFun x := ⟨(radialMap E (1, x) : E), radial_one_norm E x⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_subtype_val.comp
      ((radialMap E).continuous.comp (continuous_const.prodMk continuous_id))

lemma retract_inclusion (x : S E) : retract E (sphereInclusion E x) = x := by
  apply Subtype.ext
  exact congrArg Subtype.val (radial_fixed E 1 (sphereInclusion E x) x.2)

/-- Strong deformation retraction of P onto its actual unit-sphere subset. -/
def deformation : ContinuousMap.HomotopyRel
    (ContinuousMap.id (P E)) ((sphereInclusion E).comp (retract E))
    {x : P E | ‖x.1‖ = 1} where
  toHomotopy := {
    toContinuousMap := radialMap E
    map_zero_left := radial_zero E
    map_one_left := fun x => Subtype.ext (by rfl) }
  prop' := fun t x hx => radial_fixed E t x hx

def diskOrigin : D E := ⟨0, by simp⟩

def contractionValue (t : I) (x : D E) : E := (1 - (t : ℝ)) • x.1

lemma norm_contractionValue (t : I) (x : D E) :
    ‖contractionValue E t x‖ ≤ 1 := by
  rw [contractionValue, norm_smul, Real.norm_of_nonneg (sub_nonneg.mpr t.2.2)]
  have h := mul_le_mul_of_nonneg_left x.2 (sub_nonneg.mpr t.2.2)
  linarith [t.2.1]

/-- Absolute disk contraction, which is deliberately NOT a homotopy of (D,P). -/
def diskContraction : ContinuousMap.Homotopy
    (ContinuousMap.id (D E)) (ContinuousMap.const (D E) (diskOrigin E)) where
  toFun z := ⟨contractionValue E z.1 z.2, norm_contractionValue E z.1 z.2⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact (continuous_const.sub (continuous_subtype_val.comp continuous_fst)).smul
      (continuous_subtype_val.comp continuous_snd)
  map_zero_left x := by
    apply Subtype.ext
    change contractionValue E 0 x = x.1
    simp [contractionValue]
  map_one_left x := by
    apply Subtype.ext
    change contractionValue E 1 x = 0
    simp [contractionValue]

theorem disk_contractible : ContractibleSpace (D E) :=
  (contractible_iff_id_nullhomotopic (D E)).mpr
    ⟨diskOrigin E, ⟨diskContraction E⟩⟩

-- Actual Euclidean fibres for complex codimensions one and two.
abbrev RealFiber (n : ℕ) := EuclideanSpace ℝ (Fin n)

def rankTwoDeformation := deformation (RealFiber 2)
def rankFourDeformation := deformation (RealFiber 4)

theorem rankTwoDiskContractible : ContractibleSpace (D (RealFiber 2)) :=
  disk_contractible _
theorem rankFourDiskContractible : ContractibleSpace (D (RealFiber 4)) :=
  disk_contractible _

#print axioms norm_radialValue
#print axioms continuous_radialValue
#print axioms radial_zero
#print axioms radial_one_norm
#print axioms radial_fixed
#print axioms retract_inclusion
#print axioms deformation
#print axioms diskContraction
#print axioms disk_contractible
#print axioms rankTwoDeformation
#print axioms rankFourDeformation

end HodgeLocalThomFiber

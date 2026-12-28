import HodgeFermatCoordinateChart
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-! Compactness of the actual quotient of the nonzero Fermat cone.
Uses the compact unit-normalized cone and the genuine quotient map. -/
namespace WST.Hodge.FermatCompact
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open Set Function Topology

theorem continuous_fermatForm : Continuous fermatForm := by
  unfold fermatForm
  exact continuous_finset_sum _ (fun i _ => (continuous_apply i).pow 6)

def unitConeSet : Set (Fin 6 → ℂ) :=
  {x | ‖x‖ = 1 ∧ fermatForm x = 0}

theorem unitCone_compact : IsCompact unitConeSet := by
  have he : unitConeSet = Metric.sphere (0 : Fin 6 → ℂ) 1 ∩
      {x | fermatForm x = 0} := by
    ext x
    simp [unitConeSet, Metric.mem_sphere, dist_zero_right]
  rw [he]
  exact (isCompact_sphere _ _).inter_right
    (isClosed_eq continuous_fermatForm continuous_const)

abbrev UnitCone := {x : Fin 6 → ℂ // x ∈ unitConeSet}

def unitToCone (x : UnitCone) : NonzeroFermat := by
  have hne : x.val ≠ 0 := by
    intro h
    have hn := x.property.1
    rw [h, norm_zero] at hn
    exact zero_ne_one hn
  exact ⟨x.val, hne, x.property.2⟩

theorem unitToCone_continuous : Continuous unitToCone := by
  exact continuous_subtype_val.subtype_mk _

def unitProjection : UnitCone → FermatX := q ∘ unitToCone

theorem unitProjection_continuous : Continuous unitProjection :=
  quotient_q.continuous.comp unitToCone_continuous

theorem unitProjection_surjective : Surjective unitProjection := by
  intro p
  obtain ⟨x, rfl⟩ := quotient_q.surjective p
  have hnorm : ‖x.val‖ ≠ 0 := norm_ne_zero_iff.mpr x.property.1
  let c : ℂ := (‖x.val‖ : ℂ)⁻¹
  have hc : c ≠ 0 := by
    dsimp [c]
    exact inv_ne_zero (by exact_mod_cast hnorm)
  let v := c • x.val
  have hvnorm : ‖v‖ = 1 := by
    dsimp [v, c]
    rw [norm_smul, norm_inv, Complex.norm_real, Real.norm_eq_abs,
      abs_of_nonneg (norm_nonneg _), inv_mul_cancel₀ hnorm]
  have hvzero : fermatForm v = 0 := by
    dsimp [v]
    rw [fermatForm_smul, x.property.2, mul_zero]
  refine ⟨⟨v, hvnorm, hvzero⟩, ?_⟩
  change Quotient.mk projectiveSetoid (unitToCone ⟨v, hvnorm, hvzero⟩) =
    Quotient.mk projectiveSetoid x
  symm
  exact Quotient.sound ⟨c, hc, rfl⟩

theorem fermatX_compact : CompactSpace FermatX := by
  letI : CompactSpace UnitCone := isCompact_iff_compactSpace.mp unitCone_compact
  refine ⟨?_⟩
  have h := isCompact_range unitProjection_continuous
  rw [Set.range_eq_univ.mpr unitProjection_surjective] at h
  exact h

#print axioms continuous_fermatForm
#print axioms unitCone_compact
#print axioms unitProjection_surjective
#print axioms fermatX_compact
end WST.Hodge.FermatCompact

import HodgeFermatHausdorff
import Mathlib.Tactic.Ring

/-! Literal matrix application on the actual Fermat point quotient and
the normalized fixed line. This does not assert characteristic classes. -/
namespace WST.Hodge.FermatProjectorAction
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart WST.Hodge.FermatHausdorff
open Set Function Topology
noncomputable section

abbrev Vec := Fin 6 → ℂ

def coefficient (x : NonzeroFermat) (v : Vec) : ℂ :=
  (∑ j : Fin 6, (starRingEnd ℂ) (x.val j) * v j) / (mass x : ℂ)

def act (p : FermatX) (v : Vec) : Vec :=
  fun i => ∑ j : Fin 6, projector p i j * v j

theorem mass_complex (x : NonzeroFermat) :
    (mass x : ℂ) = ∑ j : Fin 6, (starRingEnd ℂ) (x.val j) * x.val j := by
  unfold mass
  push_cast
  apply Finset.sum_congr rfl
  intro j hj
  rw [mul_comm, Complex.mul_conj']

theorem act_rep (x : NonzeroFermat) (v : Vec) :
    act (q x) v = coefficient x v • x.val := by
  funext i
  change (∑ j : Fin 6, projectorRep x i j * v j) = coefficient x v * x.val i
  unfold projectorRep coefficient
  calc
    (∑ j : Fin 6, x.val i * (starRingEnd ℂ) (x.val j) / (mass x : ℂ) * v j) =
      ∑ j : Fin 6, (x.val i / (mass x : ℂ)) * ((starRingEnd ℂ) (x.val j) * v j) := by
        apply Finset.sum_congr rfl
        intro j hj
        ring
    _ = (∑ j : Fin 6, (starRingEnd ℂ) (x.val j) * v j) / (mass x : ℂ) * x.val i := by
        rw [← Finset.mul_sum]
        ring

theorem coefficient_line (x : NonzeroFermat) (c : ℂ) :
    coefficient x (c • x.val) = c := by
  unfold coefficient
  simp only [Pi.smul_apply, smul_eq_mul]
  have h : (∑ j : Fin 6, (starRingEnd ℂ) (x.val j) * (c * x.val j)) =
      c * (mass x : ℂ) := by
    rw [mass_complex, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    ring
  rw [h]
  exact mul_div_cancel_right₀ c (mass_ne x)

theorem act_line (x : NonzeroFermat) (c : ℂ) :
    act (q x) (c • x.val) = c • x.val := by
  rw [act_rep, coefficient_line]

theorem act_idempotent (p : FermatX) (v : Vec) :
    act p (act p v) = act p v := by
  obtain ⟨x, rfl⟩ := quotient_q.surjective p
  rw [act_rep x v, act_line]

theorem fixed_iff_line (x : NonzeroFermat) (v : Vec) :
    act (q x) v = v ↔ ∃ c : ℂ, v = c • x.val := by
  constructor
  · intro h
    exact ⟨coefficient x v, h.symm.trans (act_rep x v)⟩
  · rintro ⟨c, rfl⟩
    exact act_line x c

theorem act_continuous : Continuous (fun z : FermatX × Vec => act z.1 z.2) := by
  apply continuous_pi
  intro i
  unfold act
  exact continuous_finsetSum _ (fun j _ =>
    (((continuous_apply j).comp ((continuous_apply i).comp
      (projector_continuous.comp continuous_fst))).mul
      ((continuous_apply j).comp continuous_snd)))

def frame (j : Fin 6) (p : Chart j) : Vec := (chartNormalize j p).val.val

theorem frame_coordinate (j : Fin 6) (p : Chart j) : frame j p j = 1 :=
  (chartNormalize j p).property

theorem frame_project (j : Fin 6) (p : Chart j) :
    q (chartNormalize j p).val = p.val :=
  congrArg Subtype.val (slice_chart_right j p)

theorem frame_continuous (j : Fin 6) : Continuous (frame j) := by
  have h₁ : Continuous (fun x : Slice j => x.val) := continuous_subtype_val
  have h₂ : Continuous (fun x : NonzeroFermat => x.val) := continuous_subtype_val
  exact h₂.comp (h₁.comp (chartNormalize_continuous j))

theorem act_frame (j : Fin 6) (p : Chart j) (c : ℂ) :
    act p.val (c • frame j p) = c • frame j p := by
  rw [← frame_project j p]
  exact act_line (chartNormalize j p).val c

theorem fixed_normalized (j : Fin 6) (p : Chart j) (v : Vec)
    (h : act p.val v = v) : v = v j • frame j p := by
  rw [← frame_project j p] at h
  obtain ⟨c, hc⟩ := (fixed_iff_line (chartNormalize j p).val v).mp h
  have hc' : v j = c := by
    have he := congrFun hc j
    change v j = c * frame j p j at he
    simpa [frame_coordinate] using he
  rw [hc']
  exact hc

theorem act_normalized (j : Fin 6) (p : Chart j) (v : Vec) :
    act p.val v = (act p.val v j) • frame j p :=
  fixed_normalized j p (act p.val v) (act_idempotent p.val v)

#print axioms mass_complex
#print axioms act_rep
#print axioms coefficient_line
#print axioms act_line
#print axioms act_idempotent
#print axioms fixed_iff_line
#print axioms act_continuous
#print axioms frame_coordinate
#print axioms frame_project
#print axioms frame_continuous
#print axioms act_frame
#print axioms fixed_normalized
#print axioms act_normalized
end
end WST.Hodge.FermatProjectorAction

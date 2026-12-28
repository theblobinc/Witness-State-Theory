import HodgeFermatCoordinateChart
import Mathlib.Tactic.FieldSimp

/-! Hausdorff separation of the actual Fermat point quotient by the
continuous rank-one Hermitian projector. No smooth structure asserted. -/
namespace WST.Hodge.FermatHausdorff
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open Set Function Topology
noncomputable section

def mass (x : NonzeroFermat) : ℝ := ∑ i : Fin 6, ‖x.val i‖ ^ 2

theorem exists_coordinate_ne (x : NonzeroFermat) : ∃ i : Fin 6, x.val i ≠ 0 := by
  by_contra! h
  exact x.property.1 (funext h)

theorem mass_pos (x : NonzeroFermat) : 0 < mass x := by
  obtain ⟨i, hi⟩ := exists_coordinate_ne x
  unfold mass
  exact lt_of_lt_of_le (pow_pos (norm_pos_iff.mpr hi) 2)
    (Finset.single_le_sum (fun j _ => sq_nonneg ‖x.val j‖) (Finset.mem_univ i))

theorem mass_ne (x : NonzeroFermat) : (mass x : ℂ) ≠ 0 := by
  exact_mod_cast ne_of_gt (mass_pos x)

theorem mass_continuous : Continuous mass := by
  have hv : Continuous (fun x : NonzeroFermat => x.val) := continuous_subtype_val
  unfold mass
  exact continuous_finsetSum _ (fun i _ => (((continuous_apply i).comp hv).norm).pow 2)

theorem mass_scale (x y : NonzeroFermat) (c : ℂ) (h : y.val = c • x.val) :
    mass y = ‖c‖ ^ 2 * mass x := by
  unfold mass
  rw [h]
  simp only [Pi.smul_apply, smul_eq_mul, norm_mul, mul_pow, Finset.mul_sum]

def projectorRep (x : NonzeroFermat) (i j : Fin 6) : ℂ :=
  x.val i * (starRingEnd ℂ) (x.val j) / (mass x : ℂ)

theorem projectorRep_continuous : Continuous projectorRep := by
  have hv : Continuous (fun x : NonzeroFermat => x.val) := continuous_subtype_val
  apply continuous_pi
  intro i
  apply continuous_pi
  intro j
  exact (((continuous_apply i).comp hv).mul
    (Complex.continuous_conj.comp ((continuous_apply j).comp hv))).div
    (Complex.continuous_ofReal.comp mass_continuous) mass_ne

theorem projectorRep_invariant (x y : NonzeroFermat)
    (h : projectiveSetoid.r x y) : projectorRep x = projectorRep y := by
  obtain ⟨c, hc, he⟩ := h
  funext i j
  unfold projectorRep
  rw [mass_scale x y c he, he]
  simp only [Pi.smul_apply, smul_eq_mul, map_mul, Complex.ofReal_mul, Complex.ofReal_pow]
  have hc' : (‖c‖ : ℂ)^2 ≠ 0 := pow_ne_zero _ (by exact_mod_cast norm_ne_zero_iff.mpr hc)
  have hm := mass_ne x
  symm
  calc
    (c * x.val i) * ((starRingEnd ℂ) c * (starRingEnd ℂ) (x.val j)) /
        ((‖c‖ : ℂ)^2 * (mass x : ℂ)) =
      ((c * (starRingEnd ℂ) c) * (x.val i * (starRingEnd ℂ) (x.val j))) /
        ((‖c‖ : ℂ)^2 * (mass x : ℂ)) := by congr 1; ac_rfl
    _ = _ := by
      rw [Complex.mul_conj']
      have hn : (‖c‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.mpr hc
      field_simp [hn, hm] <;> ac_rfl

def projector : FermatX → Fin 6 → Fin 6 → ℂ :=
  Quotient.lift projectorRep projectorRep_invariant

theorem projector_continuous : Continuous projector := by
  apply quotient_q.continuous_iff.mpr
  exact projectorRep_continuous

theorem conj_ne_zero (z : ℂ) (hz : z ≠ 0) : (starRingEnd ℂ) z ≠ 0 :=
  map_ne_zero (starRingEnd ℂ) |>.mpr hz

theorem projector_ratio (x : NonzeroFermat) (i j : Fin 6) (hj : x.val j ≠ 0) :
    projectorRep x i j / projectorRep x j j = x.val i / x.val j := by
  unfold projectorRep
  have hm := mass_ne x
  have hc := conj_ne_zero (x.val j) hj
  field_simp

theorem projector_injective : Injective projector := by
  intro p r h
  obtain ⟨x, rfl⟩ := quotient_q.surjective p
  obtain ⟨y, rfl⟩ := quotient_q.surjective r
  change projectorRep x = projectorRep y at h
  obtain ⟨j, hj⟩ := exists_coordinate_ne x
  have hdiag : projectorRep x j j ≠ 0 :=
    div_ne_zero (mul_ne_zero hj (conj_ne_zero _ hj)) (mass_ne x)
  have hyj : y.val j ≠ 0 := by
    intro hz
    apply hdiag
    have he := congrFun (congrFun h j) j
    rw [he]
    simp [projectorRep, hz]
  apply Quotient.sound
  refine ⟨y.val j / x.val j, div_ne_zero hyj hj, ?_⟩
  funext i
  have he : projectorRep x i j / projectorRep x j j =
      projectorRep y i j / projectorRep y j j := by rw [h]
  rw [projector_ratio x i j hj, projector_ratio y i j hyj] at he
  change y.val i = (y.val j / x.val j) * x.val i
  have hc := (div_eq_div_iff hj hyj).mp he
  field_simp
  exact hc.symm.trans (mul_comm _ _)

theorem fermatX_t2 : T2Space FermatX := by
  constructor
  intro p r h
  have hne : projector p ≠ projector r := fun he => h (projector_injective he)
  obtain ⟨u,v,hu,hv,hpu,hrv,hd⟩ := T2Space.t2 hne
  refine ⟨projector ⁻¹' u, projector ⁻¹' v, hu.preimage projector_continuous,
    hv.preimage projector_continuous, hpu, hrv, ?_⟩
  exact Set.disjoint_left.mpr (fun _ hx hy => Set.disjoint_left.mp hd hx hy)

#print axioms mass_pos
#print axioms projectorRep_invariant
#print axioms projector_continuous
#print axioms projector_ratio
#print axioms projector_injective
#print axioms fermatX_t2
end
end WST.Hodge.FermatHausdorff

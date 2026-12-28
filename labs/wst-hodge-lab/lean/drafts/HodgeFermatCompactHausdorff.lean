import HodgeFermatPointOrientationTransport
import Mathlib.Topology.Separation.Hausdorff

/-! Actual quotient-topological Fermat projective fourfold is compact
Hausdorff, using the open scalar-orbit quotient, closed wedge relation
and normalized unit-norm representatives. No smoothness or gluing assumed. -/
namespace WST.Hodge.FermatCompactHausdorff
open Set Metric Topology
open WST.Hodge.FermatSingularBetti
noncomputable section
set_option maxHeartbeats 1000000

abbrev project : NonzeroFermat → FermatX := Quotient.mk projectiveSetoid

def scaled (c : ℂ) (hc : c ≠ 0) (x : NonzeroFermat) : NonzeroFermat :=
  ⟨c • x.val,smul_ne_zero hc x.property.1,by rw [fermatForm_smul,x.property.2,mul_zero]⟩

theorem scaled_continuous (c : ℂ) (hc : c ≠ 0) : Continuous (scaled c hc) := by
  apply Continuous.subtype_mk
  exact (continuous_const : Continuous (fun _ : NonzeroFermat => c)).smul
    (continuous_subtype_val : Continuous (fun x : NonzeroFermat => x.val))

theorem project_open : IsOpenMap project := by
  intro U hU
  have hq : IsQuotientMap project := isQuotientMap_quotient_mk'
  apply hq.isCoinducing.isOpen_preimage.mp
  have he : project ⁻¹' (project '' U) =
      ⋃ c : {c : ℂ // c ≠ 0}, (scaled c.val c.property) ⁻¹' U := by
    ext x
    constructor
    · rintro ⟨y,hy,he⟩
      have hrel : projectiveSetoid.r x y := Quotient.exact he.symm
      obtain ⟨c,hc,hxy⟩ := hrel
      refine mem_iUnion.mpr ⟨⟨c,hc⟩,?_⟩
      have h : scaled c hc x = y := Subtype.ext hxy.symm
      change scaled c hc x ∈ U
      rw [h]
      exact hy
    · intro hx
      obtain ⟨c,hc⟩ := mem_iUnion.mp hx
      refine ⟨scaled c.val c.property x,hc,?_⟩
      exact Quotient.sound (show projectiveSetoid.r (scaled c.val c.property x) x from
        projectiveSetoid.symm ⟨c.val,c.property,rfl⟩)
  rw [he]
  exact isOpen_iUnion (fun c => hU.preimage (scaled_continuous c.val c.property))

theorem project_eq_iff_wedge (x y : NonzeroFermat) : project x = project y ↔
    ∀ i j : Fin 6, y.val i * x.val j = y.val j * x.val i := by
  constructor
  · intro h
    obtain ⟨c,hc,hh⟩ := Quotient.exact h
    intro i j
    simp [hh,Pi.smul_apply,smul_eq_mul,mul_assoc,mul_comm,mul_left_comm]
  · intro h
    obtain ⟨j,hj⟩ : ∃ j : Fin 6, x.val j ≠ 0 := by
      by_contra! h'
      apply x.property.1
      funext j
      exact h' j
    let c := y.val j / x.val j
    have hxy : y.val = c • x.val := by
      funext i
      change y.val i = (y.val j / x.val j) * x.val i
      field_simp
      exact h i j
    have hc : c ≠ 0 := by
      intro hc
      apply y.property.1
      rw [hxy,hc,zero_smul]
    exact Quotient.sound ⟨c,hc,hxy⟩

theorem project_relation_closed : IsClosed {q : NonzeroFermat × NonzeroFermat | project q.1 = project q.2} := by
  have he : {q : NonzeroFermat × NonzeroFermat | project q.1 = project q.2} =
      ⋂ i : Fin 6, ⋂ j : Fin 6, {q : NonzeroFermat × NonzeroFermat |
        q.2.val i * q.1.val j = q.2.val j * q.1.val i} := by
    ext q
    simp only [mem_setOf_eq,mem_iInter,project_eq_iff_wedge]
  rw [he]
  apply isClosed_iInter
  intro i
  apply isClosed_iInter
  intro j
  have h1 (k : Fin 6) : Continuous (fun q : NonzeroFermat × NonzeroFermat => q.1.val k) :=
    (continuous_apply k).comp (continuous_subtype_val.comp continuous_fst)
  have h2 (k : Fin 6) : Continuous (fun q : NonzeroFermat × NonzeroFermat => q.2.val k) :=
    (continuous_apply k).comp (continuous_subtype_val.comp continuous_snd)
  exact isClosed_eq ((h2 i).mul (h1 j)) ((h2 j).mul (h1 i))

theorem fermat_t2 : T2Space FermatX := by
  have hq : IsQuotientMap project := isQuotientMap_quotient_mk'
  exact (t2Space_iff_of_isOpenQuotientMap
    (show IsOpenQuotientMap project from ⟨hq.surjective,hq.continuous,project_open⟩)).2
      project_relation_closed

def unitFermat : Set (Fin 6 → ℂ) := {x | ‖x‖ = 1 ∧ fermatForm x = 0}

theorem fermatForm_continuous : Continuous fermatForm := by
  unfold fermatForm
  fun_prop

theorem unitFermat_compact : IsCompact unitFermat := by
  have he : unitFermat = Metric.sphere (0 : Fin 6 → ℂ) 1 ∩ {x | fermatForm x = 0} := by
    ext x
    simp [unitFermat,Metric.mem_sphere,dist_zero_right]
  rw [he]
  exact (isCompact_sphere _ _).inter_right (isClosed_eq fermatForm_continuous continuous_const)

def unitIntoNonzero (x : unitFermat) : NonzeroFermat :=
  ⟨x.val,fun h => by have hh := x.property.1; rw [h,norm_zero] at hh; norm_num at hh,x.property.2⟩

theorem unitIntoNonzero_continuous : Continuous unitIntoNonzero :=
  continuous_subtype_val.subtype_mk _

theorem unit_project_surjective : Function.Surjective (project ∘ unitIntoNonzero) := by
  intro p
  obtain ⟨x,rfl⟩ := Quotient.exists_rep p
  have hnorm : 0 < ‖x.val‖ := norm_pos_iff.mpr x.property.1
  let c : ℂ := ((‖x.val‖ : ℝ) : ℂ)⁻¹
  have hc : c ≠ 0 := inv_ne_zero (by exact_mod_cast hnorm.ne')
  let y := scaled c hc x
  have hy : y.val ∈ unitFermat := by
    refine ⟨?_,y.property.2⟩
    change ‖c • x.val‖ = 1
    rw [norm_smul]
    change ‖((‖x.val‖ : ℝ) : ℂ)⁻¹‖ * ‖x.val‖ = 1
    rw [norm_inv,Complex.norm_real,Real.norm_of_nonneg hnorm.le,inv_mul_cancel₀ hnorm.ne']
  refine ⟨⟨y.val,hy⟩,?_⟩
  change project (unitIntoNonzero ⟨y.val,hy⟩) = project x
  have hh : unitIntoNonzero ⟨y.val,hy⟩ = y := Subtype.ext rfl
  rw [hh]
  exact Quotient.sound (projectiveSetoid.symm ⟨c,hc,rfl⟩)

theorem fermat_compact : CompactSpace FermatX := by
  letI : CompactSpace unitFermat := isCompact_iff_compactSpace.mp unitFermat_compact
  have hq : IsQuotientMap project := isQuotientMap_quotient_mk'
  have h := isCompact_range (hq.continuous.comp unitIntoNonzero_continuous)
  rw [Set.range_eq_univ.mpr unit_project_surjective] at h
  exact isCompact_univ_iff.mp h

#print axioms project_open
#print axioms project_eq_iff_wedge
#print axioms project_relation_closed
#print axioms fermat_t2
#print axioms unitFermat_compact
#print axioms unit_project_surjective
#print axioms fermat_compact
end
end WST.Hodge.FermatCompactHausdorff

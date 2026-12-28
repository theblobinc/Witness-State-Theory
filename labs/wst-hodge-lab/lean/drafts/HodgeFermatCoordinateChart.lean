import HodgeFermatSingularBetti
import Mathlib.Topology.Constructions
import Mathlib.Topology.Algebra.GroupWithZero

/-! The coordinate charts of the actual qualified projective Fermat point
quotient. No manifold structure or fundamental class is asserted here. -/
namespace WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatSingularBetti
open Set Function Topology
noncomputable section

def q : NonzeroFermat → FermatX := Quotient.mk projectiveSetoid

theorem quotient_q : IsQuotientMap q := by
  change IsQuotientMap (@Quotient.mk' NonzeroFermat projectiveSetoid)
  exact isQuotientMap_quotient_mk'

def coordinateOpen (j : Fin 6) : Set FermatX :=
  {p | ∃ x : NonzeroFermat, x.val j ≠ 0 ∧ q x = p}

theorem preimage_coordinateOpen (j : Fin 6) :
    q ⁻¹' coordinateOpen j = {x : NonzeroFermat | x.val j ≠ 0} := by
  ext x
  constructor
  · rintro ⟨y, hy, he⟩
    change Quotient.mk projectiveSetoid y = Quotient.mk projectiveSetoid x at he
    obtain ⟨c, hc, h⟩ := Quotient.exact he
    change x.val j ≠ 0
    rw [h]
    simpa only [Pi.smul_apply, smul_eq_mul] using mul_ne_zero hc hy
  · intro hx
    exact ⟨x, hx, rfl⟩

theorem coordinateOpen_isOpen (j : Fin 6) : IsOpen (coordinateOpen j) := by
  apply quotient_q.isCoinducing.isOpen_preimage.mp
  rw [preimage_coordinateOpen]
  have hv : Continuous (fun x : NonzeroFermat => x.val) := continuous_subtype_val
  exact isOpen_ne_fun ((continuous_apply j).comp hv) continuous_const

abbrev RepChart (j : Fin 6) := {x : NonzeroFermat // q x ∈ coordinateOpen j}
abbrev Chart (j : Fin 6) := {p : FermatX // p ∈ coordinateOpen j}
abbrev Slice (j : Fin 6) := {x : NonzeroFermat // x.val j = 1}

def qChart (j : Fin 6) : RepChart j → Chart j :=
  (coordinateOpen j).restrictPreimage q

theorem qChart_quotient (j : Fin 6) : IsQuotientMap (qChart j) :=
  quotient_q.restrictPreimage_isOpen (coordinateOpen_isOpen j)

theorem rep_ne (j : Fin 6) (x : RepChart j) : x.val.val j ≠ 0 := by
  have h : x.val ∈ q ⁻¹' coordinateOpen j := x.property
  rw [preimage_coordinateOpen] at h
  exact h

def normalRep (j : Fin 6) (x : RepChart j) : Slice j := by
  let v := (x.val.val j)⁻¹ • x.val.val
  have hcoord : v j = 1 := by
    dsimp [v]
    simp only [inv_mul_cancel₀ (rep_ne j x)]
  have hne : v ≠ 0 := by
    intro h
    rw [h] at hcoord
    simp at hcoord
  have hz : fermatForm v = 0 := by
    dsimp [v]
    rw [fermatForm_smul, x.val.property.2, mul_zero]
  exact ⟨⟨v, hne, hz⟩, hcoord⟩

theorem normalRep_continuous (j : Fin 6) : Continuous (normalRep j) := by
  apply Continuous.subtype_mk
  apply Continuous.subtype_mk
  have hv : Continuous (fun x : RepChart j => x.val.val) :=
    continuous_subtype_val.comp continuous_subtype_val
  exact (((continuous_apply j).comp hv).inv₀ (rep_ne j)).smul hv

theorem normalRep_invariant (j : Fin 6) (x y : RepChart j)
    (h : q x.val = q y.val) : normalRep j x = normalRep j y := by
  change Quotient.mk projectiveSetoid x.val = Quotient.mk projectiveSetoid y.val at h
  obtain ⟨c, hc, he⟩ := Quotient.exact h
  apply Subtype.ext
  apply Subtype.ext
  funext i
  change (x.val.val j)⁻¹ * x.val.val i = (y.val.val j)⁻¹ * y.val.val i
  rw [he]
  simp only [Pi.smul_apply, smul_eq_mul, mul_inv_rev]
  calc
    (x.val.val j)⁻¹ * x.val.val i =
        (x.val.val j)⁻¹ * (c⁻¹ * c) * x.val.val i := by
          rw [inv_mul_cancel₀ hc, mul_one]
    _ = (x.val.val j)⁻¹ * c⁻¹ * (c * x.val.val i) := by ac_rfl

def sliceToChart (j : Fin 6) (x : Slice j) : Chart j :=
  ⟨q x.val, x.val, by rw [x.property]; exact one_ne_zero, rfl⟩

theorem sliceToChart_continuous (j : Fin 6) : Continuous (sliceToChart j) := by
  apply Continuous.subtype_mk
  exact quotient_q.continuous.comp continuous_subtype_val

def chooseRep (j : Fin 6) (p : Chart j) : RepChart j :=
  Classical.choose ((qChart_quotient j).surjective p)

theorem chooseRep_spec (j : Fin 6) (p : Chart j) :
    qChart j (chooseRep j p) = p :=
  Classical.choose_spec ((qChart_quotient j).surjective p)

def chartNormalize (j : Fin 6) (p : Chart j) : Slice j :=
  normalRep j (chooseRep j p)

theorem chartNormalize_comp (j : Fin 6) (x : RepChart j) :
    chartNormalize j (qChart j x) = normalRep j x := by
  apply normalRep_invariant
  exact congrArg Subtype.val (chooseRep_spec j (qChart j x))

theorem chartNormalize_continuous (j : Fin 6) : Continuous (chartNormalize j) := by
  apply (qChart_quotient j).continuous_iff.mpr
  have he : chartNormalize j ∘ qChart j = normalRep j := funext (chartNormalize_comp j)
  rw [he]
  exact normalRep_continuous j

theorem normalize_projection (j : Fin 6) (x : RepChart j) :
    q (normalRep j x).val = q x.val := by
  symm
  change Quotient.mk projectiveSetoid x.val = Quotient.mk projectiveSetoid (normalRep j x).val
  apply Quotient.sound
  exact ⟨(x.val.val j)⁻¹, inv_ne_zero (rep_ne j x), rfl⟩

theorem slice_chart_left (j : Fin 6) (x : Slice j) :
    chartNormalize j (sliceToChart j x) = x := by
  let y : RepChart j := ⟨x.val, (sliceToChart j x).property⟩
  have he : sliceToChart j x = qChart j y := rfl
  rw [he, chartNormalize_comp]
  apply Subtype.ext
  apply Subtype.ext
  change (x.val.val j)⁻¹ • x.val.val = x.val.val
  rw [x.property, inv_one, one_smul]

theorem slice_chart_right (j : Fin 6) (p : Chart j) :
    sliceToChart j (chartNormalize j p) = p := by
  apply Subtype.ext
  change q (normalRep j (chooseRep j p)).val = p.val
  rw [normalize_projection]
  exact congrArg Subtype.val (chooseRep_spec j p)

def coordinateHomeomorph (j : Fin 6) : Chart j ≃ₜ Slice j where
  toFun := chartNormalize j
  invFun := sliceToChart j
  left_inv := slice_chart_right j
  right_inv := slice_chart_left j
  continuous_toFun := chartNormalize_continuous j
  continuous_invFun := sliceToChart_continuous j

theorem coordinates_cover (p : FermatX) : ∃ j : Fin 6, p ∈ coordinateOpen j := by
  obtain ⟨x, rfl⟩ := quotient_q.surjective p
  by_contra! h
  apply x.property.1
  funext j
  by_contra hn
  exact h j ⟨x, hn, rfl⟩

#print axioms preimage_coordinateOpen
#print axioms coordinateOpen_isOpen
#print axioms normalRep_invariant
#print axioms coordinateHomeomorph
#print axioms coordinates_cover
end
end WST.Hodge.FermatCoordinateChart

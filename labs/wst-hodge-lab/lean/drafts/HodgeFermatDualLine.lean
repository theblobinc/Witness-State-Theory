import HodgeFermatTautologicalTrivialization

/-! Literal dual row fixed-space model and constant-row hyperplane sections
on the actual Fermat point quotient. No characteristic class claim. -/
namespace WST.Hodge.FermatDualLine
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open WST.Hodge.FermatHausdorff WST.Hodge.FermatProjectorAction
open WST.Hodge.FermatTautologicalTrivialization
open Set Function Topology
noncomputable section

def pair (l v : Vec) : ℂ := ∑ i : Fin 6, l i * v i
def rowAct (p : FermatX) (l : Vec) : Vec :=
  fun j => ∑ i : Fin 6, l i * projector p i j

def eta (j : Fin 6) (p : Chart j) : Vec := fun k => projector p.val j k

theorem pair_smul (c : ℂ) (l v : Vec) : pair (c • l) v = c * pair l v := by
  unfold pair
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  change (c * l i) * v i = c * (l i * v i)
  ring

theorem column_normalized (j : Fin 6) (p : Chart j) (i k : Fin 6) :
    projector p.val i k = frame j p i * eta j p k := by
  let e : Vec := fun a => if a = k then 1 else 0
  have h : ∀ a, act p.val e a = projector p.val a k := by
    intro a
    simp [act, e]
  have he := congrFun (act_normalized j p e) i
  change act p.val e i = act p.val e j * frame j p i at he
  rw [h i, h j, mul_comm] at he
  exact he

theorem rowAct_normalized (j : Fin 6) (p : Chart j) (l : Vec) :
    rowAct p.val l = pair l (frame j p) • eta j p := by
  funext k
  change (∑ i : Fin 6, l i * projector p.val i k) = pair l (frame j p) * eta j p k
  unfold pair
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i hi
  rw [column_normalized j p i k]
  ring

theorem eta_pair (j : Fin 6) (p : Chart j) : pair (eta j p) (frame j p) = 1 := by
  have h := congrFun (act_frame j p (1 : ℂ)) j
  change act p.val (frame j p) j = 1
  simpa only [one_smul, frame_coordinate] using h

theorem row_fixed_eta (j : Fin 6) (p : Chart j) (c : ℂ) :
    rowAct p.val (c • eta j p) = c • eta j p := by
  rw [rowAct_normalized, pair_smul, eta_pair, mul_one]

theorem row_idempotent (p : FermatX) (l : Vec) : rowAct p (rowAct p l) = rowAct p l := by
  obtain ⟨j, h⟩ := coordinates_cover p
  let p' : Chart j := ⟨p,h⟩
  change rowAct p'.val (rowAct p'.val l) = rowAct p'.val l
  rw [rowAct_normalized j p' l, row_fixed_eta]

theorem row_fixed_normalized (j : Fin 6) (p : Chart j) (l : Vec)
    (h : rowAct p.val l = l) : l = pair l (frame j p) • eta j p :=
  h.symm.trans (rowAct_normalized j p l)

theorem row_zero_iff (j : Fin 6) (p : Chart j) (l : Vec) :
    rowAct p.val l = 0 ↔ pair l (frame j p) = 0 := by
  constructor
  · intro h
    have he := congrArg (fun v : Vec => pair v (frame j p)) h
    rw [rowAct_normalized, pair_smul, eta_pair, mul_one] at he
    simpa [pair] using he
  · intro h
    rw [rowAct_normalized, h, zero_smul]

theorem pair_continuous : Continuous (fun z : Vec × Vec => pair z.1 z.2) := by
  unfold pair
  exact continuous_finsetSum _ (fun i _ =>
    ((continuous_apply i).comp continuous_fst).mul
    ((continuous_apply i).comp continuous_snd))

theorem rowAct_continuous : Continuous (fun z : FermatX × Vec => rowAct z.1 z.2) := by
  apply continuous_pi
  intro j
  unfold rowAct
  exact continuous_finsetSum _ (fun i _ =>
    ((continuous_apply i).comp continuous_snd).mul
    ((continuous_apply j).comp ((continuous_apply i).comp
      (projector_continuous.comp continuous_fst))))

theorem eta_continuous (j : Fin 6) : Continuous (eta j) := by
  have h : Continuous (fun p : Chart j => p.val) := continuous_subtype_val
  exact (continuous_apply j).comp (projector_continuous.comp h)

abbrev DualTotal := {z : FermatX × Vec // rowAct z.1 z.2 = z.2}
abbrev DualChart (j : Fin 6) := {z : Chart j × Vec // rowAct z.1.val z.2 = z.2}
abbrev DualRestriction (j : Fin 6) := {z : DualTotal // z.val.1 ∈ coordinateOpen j}

def hyperplaneSection (l : Vec) (p : FermatX) : DualTotal :=
  ⟨(p, rowAct p l), row_idempotent p l⟩

theorem hyperplaneSection_continuous (l : Vec) : Continuous (hyperplaneSection l) := by
  apply Continuous.subtype_mk
  exact continuous_id.prodMk (rowAct_continuous.comp (continuous_id.prodMk continuous_const))

theorem hyperplaneSection_zero (j : Fin 6) (p : Chart j) (l : Vec) :
    (hyperplaneSection l p.val).val.2 = 0 ↔ pair l (frame j p) = 0 :=
  row_zero_iff j p l

def dualFrom (j : Fin 6) (z : Chart j × ℂ) : DualChart j :=
  ⟨(z.1,z.2 • eta j z.1), row_fixed_eta j z.1 z.2⟩
def dualTo (j : Fin 6) (z : DualChart j) : Chart j × ℂ :=
  (z.val.1, pair z.val.2 (frame j z.val.1))

def dualTrivialization (j : Fin 6) : (Chart j × ℂ) ≃ₜ DualChart j where
  toFun := dualFrom j
  invFun := dualTo j
  left_inv := by
    intro z
    apply Prod.ext
    · rfl
    · change pair (z.2 • eta j z.1) (frame j z.1) = z.2
      rw [pair_smul, eta_pair, mul_one]
  right_inv := by
    intro z
    apply Subtype.ext
    apply Prod.ext
    · rfl
    · exact (row_fixed_normalized j z.val.1 z.val.2 z.property).symm
  continuous_toFun := by
    have h : Continuous (fun z : Chart j × ℂ => z.2 • eta j z.1) :=
      continuous_snd.smul ((eta_continuous j).comp continuous_fst)
    exact (continuous_fst.prodMk h).subtype_mk _
  continuous_invFun := by
    have h : Continuous (fun z : DualChart j => z.val) := continuous_subtype_val
    exact (continuous_fst.comp h).prodMk
      (pair_continuous.comp ((continuous_snd.comp h).prodMk
        ((frame_continuous j).comp (continuous_fst.comp h))))

def dualChartRestriction (j : Fin 6) : DualChart j ≃ₜ DualRestriction j where
  toFun := fun z => ⟨⟨(z.val.1.val,z.val.2),z.property⟩,z.val.1.property⟩
  invFun := fun z => ⟨(⟨z.val.val.1,z.property⟩,z.val.val.2),z.val.property⟩
  left_inv := by intro z; apply Subtype.ext; apply Prod.ext; rfl; rfl
  right_inv := by intro z; apply Subtype.ext; apply Subtype.ext; rfl
  continuous_toFun := by
    have h : Continuous (fun z : DualChart j => z.val) := continuous_subtype_val
    have h' : Continuous (fun z : Chart j => z.val) := continuous_subtype_val
    apply Continuous.subtype_mk
    apply Continuous.subtype_mk
    exact (h'.comp (continuous_fst.comp h)).prodMk (continuous_snd.comp h)
  continuous_invFun := by
    have h : Continuous (fun z : DualRestriction j => z.val) := continuous_subtype_val
    have h' : Continuous (fun z : DualTotal => z.val) := continuous_subtype_val
    have h'' := h'.comp h
    apply Continuous.subtype_mk
    exact ((continuous_fst.comp h'').subtype_mk _).prodMk (continuous_snd.comp h'')

def dualTotalTrivialization (j : Fin 6) : (Chart j × ℂ) ≃ₜ DualRestriction j :=
  (dualTrivialization j).trans (dualChartRestriction j)

theorem dualRestriction_cover (z : DualTotal) : ∃ j : Fin 6, z.val.1 ∈ coordinateOpen j :=
  coordinates_cover z.val.1

theorem dualRestriction_isOpen (j : Fin 6) :
    IsOpen {z : DualTotal | z.val.1 ∈ coordinateOpen j} := by
  have h : Continuous (fun z : DualTotal => z.val) := continuous_subtype_val
  exact (coordinateOpen_isOpen j).preimage (continuous_fst.comp h)

theorem dual_overlap (j k : Fin 6) (p : Chart j) (p' : Chart k)
    (h : p.val = p'.val) :
    eta k p' = frame j p k • eta j p := by
  funext i
  change projector p'.val k i = frame j p k * projector p.val j i
  rw [← h]
  exact column_normalized j p k i

#print axioms pair_smul
#print axioms rowAct_normalized
#print axioms eta_pair
#print axioms row_idempotent
#print axioms row_zero_iff
#print axioms hyperplaneSection_continuous
#print axioms hyperplaneSection_zero
#print axioms dualTrivialization
#print axioms dualChartRestriction
#print axioms dualTotalTrivialization
#print axioms dualRestriction_cover
#print axioms dualRestriction_isOpen
#print axioms dual_overlap
end
end WST.Hodge.FermatDualLine

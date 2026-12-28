import HodgeFermatCoordinateChart
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Actual normalized Fermat slice: local continuous sixth-root branch and
open graph parameter chart. No smoothness or orientation theorem asserted. -/
namespace WST.Hodge.FermatLocalRoot
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCoordinateChart
open Set Function Topology
noncomputable section

theorem exists_other_coordinate (j : Fin 6) (x : Slice j) :
    ∃ k : Fin 6, k ≠ j ∧ x.val.val k ≠ 0 := by
  by_contra! h
  have he : fermatForm x.val.val = 1 := by
    unfold fermatForm
    rw [Finset.sum_eq_single j]
    · simp [x.property]
    · intro i _ hij
      simp [h i hij]
    · intro hn
      exact (hn (Finset.mem_univ j)).elim
  rw [x.val.property.2] at he
  exact zero_ne_one he

def root6 (w : ℂ) : ℂ := Complex.exp (Complex.log w / 6)

theorem root6_one : root6 1 = 1 := by simp [root6]

theorem root6_pow (w : ℂ) (hw : w ≠ 0) : root6 w ^ 6 = w := by
  unfold root6
  calc
    Complex.exp (Complex.log w / 6) ^ 6 =
        Complex.exp ((6 : ℂ) * (Complex.log w / 6)) := by
          simpa using (Complex.exp_nat_mul (Complex.log w / 6) 6).symm
    _ = Complex.exp (Complex.log w) := by congr 1; ring
    _ = w := Complex.exp_log hw

theorem root6_ne (w : ℂ) : root6 w ≠ 0 := Complex.exp_ne_zero _

theorem root6_continuousAt {w : ℂ} (hw : w ∈ Complex.slitPlane) :
    ContinuousAt root6 w :=
  Complex.continuous_exp.continuousAt.comp ((continuousAt_clog hw).div_const 6)

abbrev Param (j k : Fin 6) :=
  {v : Fin 6 → ℂ // v j = 0 ∧ v k = 0}

def drop (j k : Fin 6) (x : Slice j) : Param j k :=
  ⟨fun i => if i = j ∨ i = k then 0 else x.val.val i, by simp, by simp⟩

theorem drop_continuous (j k : Fin 6) : Continuous (drop j k) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  have hv : Continuous (fun x : Slice j => x.val.val) :=
    continuous_subtype_val.comp continuous_subtype_val
  by_cases hi : i = j ∨ i = k
  · simp only [drop, if_pos hi]
    exact continuous_const
  · simp only [drop, if_neg hi]
    exact (continuous_apply i).comp hv

def insertVector (j k : Fin 6) (v : Param j k) (z : ℂ) : Fin 6 → ℂ :=
  fun i => if i = j then 1 else if i = k then z else v.val i

theorem insert_coord_j (j k : Fin 6) (v : Param j k) (z : ℂ) :
    insertVector j k v z j = 1 := by simp [insertVector]

theorem insert_coord_k {j k : Fin 6} (hjk : j ≠ k) (v : Param j k) (z : ℂ) :
    insertVector j k v z k = z := by simp [insertVector, Ne.symm hjk]

theorem fermatForm_insert {j k : Fin 6} (hjk : j ≠ k) (v : Param j k) (z : ℂ) :
    fermatForm (insertVector j k v z) = 1 + z^6 + fermatForm v.val := by
  unfold fermatForm
  calc
    ∑ i, insertVector j k v z i ^ 6 =
      ∑ i, (v.val i ^ 6 + (if i = j then (1 : ℂ) else 0) +
        (if i = k then z ^ 6 else 0)) := by
      apply Finset.sum_congr rfl
      intro i _
      by_cases hi : i = j
      · subst i
        simp [insertVector, hjk, v.property.1]
      · by_cases hi' : i = k
        · subst i
          simp [insertVector, Ne.symm hjk, v.property.2]
        · simp [insertVector, hi, hi']
    _ = _ := by simp [Finset.sum_add_distrib]; ring

theorem insert_drop {j k : Fin 6} (hjk : j ≠ k) (x : Slice j) :
    insertVector j k (drop j k x) (x.val.val k) = x.val.val := by
  funext i
  by_cases hi : i = j
  · subst i
    simp [insertVector, x.property]
  · by_cases hi' : i = k
    · subst i
      simp [insertVector, Ne.symm hjk]
    · simp [insertVector, drop, hi, hi']

def g {j k : Fin 6} (v : Param j k) : ℂ := -1 - fermatForm v.val

theorem g_continuous (j k : Fin 6) : Continuous (@g j k) := by
  unfold g fermatForm
  exact continuous_const.sub
    (continuous_finsetSum _ (fun i _ => ((continuous_apply i).comp continuous_subtype_val).pow 6))

theorem g_drop {j k : Fin 6} (hjk : j ≠ k) (x : Slice j) :
    g (drop j k x) = x.val.val k ^ 6 := by
  have he := fermatForm_insert hjk (drop j k x) (x.val.val k)
  rw [insert_drop hjk, x.val.property.2] at he
  unfold g
  symm
  calc
    x.val.val k ^ 6 = (1 + x.val.val k ^ 6 + fermatForm (drop j k x).val)
        - 1 - fermatForm (drop j k x).val := by ring
    _ = _ := by rw [← he]; ring

def parameterOpen (j k : Fin 6) (a : ℂ) : Set (Param j k) :=
  {v | g v / a^6 ∈ Complex.slitPlane}

theorem parameterOpen_isOpen (j k : Fin 6) (a : ℂ) : IsOpen (parameterOpen j k a) :=
  Complex.isOpen_slitPlane.preimage ((g_continuous j k).div_const _)

def localRoot {j k : Fin 6} (a : ℂ) (v : Param j k) : ℂ :=
  a * root6 (g v / a^6)

theorem localRoot_ne {j k : Fin 6} {a : ℂ} (ha : a ≠ 0) (v : Param j k) :
    localRoot a v ≠ 0 := mul_ne_zero ha (root6_ne _)

theorem localRoot_pow {j k : Fin 6} {a : ℂ} (ha : a ≠ 0)
    {v : Param j k} (hv : v ∈ parameterOpen j k a) :
    localRoot a v ^ 6 = g v := by
  unfold localRoot
  rw [mul_pow, root6_pow _ (Complex.mem_slitPlane_iff_arg.mp hv).2]
  field_simp [ha]

theorem localRoot_continuousAt {j k : Fin 6} {a : ℂ}
    {v : Param j k} (hv : v ∈ parameterOpen j k a) :
    ContinuousAt (localRoot a) v := by
  have hc : ContinuousAt (fun z : Param j k => g z / a^6) v :=
    ((g_continuous j k).div_const (a^6)).continuousAt
  have hr : ContinuousAt root6 (g v / a^6) := root6_continuousAt hv
  change ContinuousAt (fun z : Param j k => a * root6 (g z / a^6)) v
  exact continuousAt_const.mul (hr.comp hc)

abbrev LocalParam (j k : Fin 6) (a : ℂ) := {v : Param j k // v ∈ parameterOpen j k a}

def graphPoint {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (v : LocalParam j k a) : Slice j := by
  let x := insertVector j k v.val (localRoot a v.val)
  have hj : x j = 1 := insert_coord_j j k v.val _
  have hn : x ≠ 0 := by intro h; rw [h] at hj; simp at hj
  have hz : fermatForm x = 0 := by
    dsimp [x]
    rw [fermatForm_insert hjk, localRoot_pow ha v.property]
    unfold g
    ring
  exact ⟨⟨x, hn, hz⟩, hj⟩

theorem graphPoint_continuous {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0) :
    Continuous (graphPoint hjk ha) := by
  have hr : Continuous (fun v : LocalParam j k a => localRoot a v.val) := by
    apply ContinuousOn.comp_continuous (s := parameterOpen j k a)
      (g := localRoot a) (f := Subtype.val)
    · intro x hx
      exact (localRoot_continuousAt hx).continuousWithinAt
    · exact continuous_subtype_val
    · exact fun v => v.property
  have hv : Continuous (fun v : LocalParam j k a => v.val.val) :=
    continuous_subtype_val.comp continuous_subtype_val
  apply Continuous.subtype_mk
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  by_cases hi : i = j
  · simp only [graphPoint, insertVector, if_pos hi]
    exact continuous_const
  · by_cases hi' : i = k
    · simp only [graphPoint, insertVector, if_neg hi, if_pos hi']
      exact hr
    · simp only [graphPoint, insertVector, if_neg hi, if_neg hi']
      exact (continuous_apply i).comp hv

theorem drop_graphPoint {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (v : LocalParam j k a) : drop j k (graphPoint hjk ha v) = v.val := by
  apply Subtype.ext
  funext i
  by_cases hi : i = j
  · subst i
    simp [drop, v.val.property.1]
  · by_cases hi' : i = k
    · subst i
      simp [drop, v.val.property.2]
    · simp [drop, graphPoint, insertVector, hi, hi']

def factor6 (z r : ℂ) : ℂ :=
  z^5 + z^4*r + z^3*r^2 + z^2*r^3 + z*r^4 + r^5

theorem factor6_identity (z r : ℂ) :
    (z-r)*factor6 z r = z^6-r^6 := by unfold factor6; ring

theorem factor6_diag (r : ℂ) : factor6 r r = 6*r^5 := by unfold factor6; ring

theorem factor6_continuous : Continuous (fun p : ℂ × ℂ => factor6 p.1 p.2) := by
  unfold factor6
  fun_prop

def graphOpen (j k : Fin 6) (a : ℂ) : Set (Slice j) :=
  {x | drop j k x ∈ parameterOpen j k a ∧
    factor6 (x.val.val k) (localRoot a (drop j k x)) ≠ 0}

theorem open_nonzeroOn {T : Type*} [TopologicalSpace T] {U : Set T} {f : T → ℂ}
    (hU : IsOpen U) (hf : ∀ x ∈ U, ContinuousAt f x) :
    IsOpen (U ∩ f ⁻¹' {z : ℂ | z ≠ 0}) := by
  rw [isOpen_iff_mem_nhds]
  intro x hx
  have htarget : IsOpen {z : ℂ | z ≠ 0} := isOpen_ne_fun continuous_id continuous_const
  exact Filter.inter_mem (hU.mem_nhds hx.1)
    ((hf x hx.1).preimage_mem_nhds (htarget.mem_nhds hx.2))

theorem graphOpen_isOpen (j k : Fin 6) (a : ℂ) : IsOpen (graphOpen j k a) := by
  let U : Set (Slice j) := drop j k ⁻¹' parameterOpen j k a
  let f : Slice j → ℂ := fun x => factor6 (x.val.val k) (localRoot a (drop j k x))
  change IsOpen (U ∩ f ⁻¹' {z : ℂ | z ≠ 0})
  apply open_nonzeroOn
  · exact (parameterOpen_isOpen j k a).preimage (drop_continuous j k)
  · intro x hx
    have hr0 : ContinuousAt (localRoot a) (drop j k x) := localRoot_continuousAt hx
    have hr : ContinuousAt (fun z : Slice j => localRoot a (drop j k z)) x :=
      hr0.comp (drop_continuous j k).continuousAt
    have hv : Continuous (fun z : Slice j => z.val.val) :=
      continuous_subtype_val.comp continuous_subtype_val
    have hk : ContinuousAt (fun z : Slice j => z.val.val k) x :=
      ((continuous_apply k).comp hv).continuousAt
    have hp : ContinuousAt (fun z : Slice j =>
        (z.val.val k, localRoot a (drop j k z))) x := hk.prodMk hr
    have hc : ContinuousAt (fun p : ℂ × ℂ => factor6 p.1 p.2)
        (x.val.val k, localRoot a (drop j k x)) := factor6_continuous.continuousAt
    exact hc.comp hp

theorem graph_root_eq {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    {x : Slice j} (hx : x ∈ graphOpen j k a) :
    x.val.val k = localRoot a (drop j k x) := by
  have he := g_drop hjk x
  have hr := localRoot_pow ha hx.1
  have hh : (x.val.val k - localRoot a (drop j k x)) *
      factor6 (x.val.val k) (localRoot a (drop j k x)) = 0 := by
    rw [factor6_identity, hr, he, sub_self]
  exact sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_right hx.2)

theorem graphPoint_mem {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (v : LocalParam j k a) : graphPoint hjk ha v ∈ graphOpen j k a := by
  constructor
  · rw [drop_graphPoint hjk ha]
    exact v.property
  · rw [drop_graphPoint hjk ha]
    change factor6 (insertVector j k v.val (localRoot a v.val) k) (localRoot a v.val) ≠ 0
    rw [insert_coord_k hjk, factor6_diag]
    exact mul_ne_zero (by norm_num) (pow_ne_zero _ (localRoot_ne ha _))

abbrev LocalGraph (j k : Fin 6) (a : ℂ) := {x : Slice j // x ∈ graphOpen j k a}

def graphToParam (j k : Fin 6) (a : ℂ) (x : LocalGraph j k a) : LocalParam j k a :=
  ⟨drop j k x.val, x.property.1⟩

def paramToGraph {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (v : LocalParam j k a) : LocalGraph j k a := ⟨graphPoint hjk ha v, graphPoint_mem hjk ha v⟩

theorem graphToParam_continuous (j k : Fin 6) (a : ℂ) : Continuous (graphToParam j k a) :=
  ((drop_continuous j k).comp continuous_subtype_val).subtype_mk _

theorem paramToGraph_continuous {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0) :
    Continuous (paramToGraph hjk ha) := (graphPoint_continuous hjk ha).subtype_mk _

def graphHomeomorph {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0) :
    LocalGraph j k a ≃ₜ LocalParam j k a where
  toFun := graphToParam j k a
  invFun := paramToGraph hjk ha
  left_inv := by
    intro x
    apply Subtype.ext
    apply Subtype.ext
    apply Subtype.ext
    change insertVector j k (drop j k x.val) (localRoot a (drop j k x.val)) = x.val.val.val
    rw [← graph_root_eq hjk ha x.property, insert_drop hjk]
  right_inv := by
    intro v
    apply Subtype.ext
    exact drop_graphPoint hjk ha v
  continuous_toFun := graphToParam_continuous j k a
  continuous_invFun := paramToGraph_continuous hjk ha

theorem local_graph_contains {j k : Fin 6} (hjk : j ≠ k) (x : Slice j)
    (ha : x.val.val k ≠ 0) : x ∈ graphOpen j k (x.val.val k) := by
  have he := g_drop hjk x
  have hr : g (drop j k x) / x.val.val k ^ 6 = 1 := by rw [he, div_self (pow_ne_zero _ ha)]
  constructor
  · change g (drop j k x) / x.val.val k ^ 6 ∈ Complex.slitPlane
    rw [hr]
    exact Complex.one_mem_slitPlane
  · unfold localRoot
    rw [hr, root6_one, mul_one, factor6_diag]
    exact mul_ne_zero (by norm_num) (pow_ne_zero _ ha)

theorem local_graph_cover (j : Fin 6) (x : Slice j) :
    ∃ k : Fin 6, j ≠ k ∧ x.val.val k ≠ 0 ∧ x ∈ graphOpen j k (x.val.val k) := by
  obtain ⟨k, hk, ha⟩ := exists_other_coordinate j x
  exact ⟨k, Ne.symm hk, ha, local_graph_contains (Ne.symm hk) x ha⟩

#print axioms exists_other_coordinate
#print axioms root6_pow
#print axioms root6_continuousAt
#print axioms fermatForm_insert
#print axioms g_drop
#print axioms graphOpen_isOpen
#print axioms graph_root_eq
#print axioms graphHomeomorph
#print axioms local_graph_cover
end
end WST.Hodge.FermatLocalRoot

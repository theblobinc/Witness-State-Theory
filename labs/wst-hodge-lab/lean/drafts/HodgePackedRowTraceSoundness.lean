import HodgePackedAtomSoundness
import HodgePackedRowTrace
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Tactic

/-! Semantic proof for the compact row-local trace, using the single-row
bit semantics of HodgePackedAtomSoundness. In contrast to trusting a pivot
schedule, successful row checks prove the pivot's own normalization.
The supplied rows all undergo the same reversible operations. -/
namespace WST.Hodge.PackedRowTraceSoundness
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
open WST.Hodge.PackedAtomSoundness

abbrev RowFamily (n : Nat) := Fin n → Row n

def FamilyValid {n : Nat} (p : Nat) (a : RowFamily n) : Prop :=
  ∀ i, validRow p (a i)

def FamilySolves {n p : Nat} (a : RowFamily n) (x : Fin n → ZMod p) : Prop :=
  ∀ i, dot (a i) x = 0

theorem step_sound {n p : Nat} (hp : p=2 ∨ p=3) (a b : RowFamily n)
    (s : Pivot n) (ha : FamilyValid p a)
    (h : ∀ i, rowStep p i (a i) s = some (b i)) :
    FamilyValid p b ∧ ∀ x : Fin n → ZMod p, FamilySolves b x ↔ FamilySolves a x := by
  let j := s.1
  let pr := s.2
  let v := coeff (a j) j.val
  have hv : v<p := ha j j
  have hpos : 0<v := by
    by_contra hn
    have hz : v=0 := by omega
    have hs := h j
    simp [rowStep,j,← show v = coeff (a j) j.val from rfl,hz] at hs
  have hnorm : scale v (a j) = pr := by
    have hs := h j
    have hz : v≠0 := by omega
    simp only [rowStep,j,if_pos rfl,← show v = coeff (a j) j.val from rfl] at hs
    simp [hz,show ¬v≥p by omega] at hs
    split at hs
    · simpa [pr] using ‹scale v (a j) == s.2 = true›
    · contradiction
  have hj : b j = pr := by
    have hs := h j
    simpa [rowStep,j,← show v = coeff (a j) j.val from rfl,show v≠0 by omega,
      show ¬v≥p by omega,hnorm,pr] using hs.symm
  have hpr : validRow p pr := by
    rw [← hnorm]
    exact fun i => (scale_semantics hp _ (ha j) v hv i).1
  have hp0 : 0<p := by rcases hp with rfl | rfl <;> decide
  let c (i : Fin n) := (p-coeff (a i) j.val)%p
  have hc (i : Fin n) : c i<p := Nat.mod_lt _ hp0
  have hscaled (i : Fin n) : validRow p (scale (c i) pr) :=
    fun k => (scale_semantics hp pr hpr (c i) (hc i) k).1
  have hother (i : Fin n) (hi : i≠j) : b i = plus p (a i) (scale (c i) pr) := by
    simpa [rowStep,j,hi,c,pr] using (h i).symm
  refine ⟨?_,?_⟩
  · intro i k
    by_cases hi : i=j
    · rw [hi,hj]
      exact hpr k
    · rw [hother i hi]
      exact (plus_semantics hp _ _ (ha i) (hscaled i) k).1
  · intro x
    have dp : dot pr x = (v : ZMod p)*dot (a j) x := by
      rw [← hnorm,dot_scale hp _ (ha j) v hv]
    have hunit := pivot_unit hp hpos hv
    constructor
    · intro hb
      have hpz : dot pr x=0 := by simpa [hj] using hb j
      have haj : dot (a j) x=0 := by
        calc
          dot (a j) x = ((v : ZMod p)*(v : ZMod p))*dot (a j) x := by rw [hunit,one_mul]
          _ = (v : ZMod p)*dot pr x := by rw [dp,mul_assoc]
          _ = 0 := by rw [hpz,mul_zero]
      intro i
      by_cases hi : i=j
      · simpa [hi] using haj
      · have z := hb i
        rw [hother i hi,dot_plus hp _ _ (ha i) (hscaled i),
          dot_scale hp pr hpr _ (hc i),hpz,mul_zero,add_zero] at z
        exact z
    · intro hx
      have hpz : dot pr x=0 := by rw [dp,hx j,mul_zero]
      intro i
      by_cases hi : i=j
      · rwa [hi,hj]
      · rw [hother i hi,dot_plus hp _ _ (ha i) (hscaled i),
          dot_scale hp pr hpr _ (hc i),hpz,mul_zero,add_zero,hx i]

theorem trace_sound {n p : Nat} (hp : p=2 ∨ p=3) (trace : Trace n)
    (a b : RowFamily n) (ha : FamilyValid p a)
    (h : ∀ i, runRow p i trace (a i) = some (b i)) :
    FamilyValid p b ∧ ∀ x : Fin n → ZMod p, FamilySolves b x ↔ FamilySolves a x := by
  induction trace generalizing a b with
  | nil =>
    have he : a=b := by
      funext i
      simpa [runRow] using h i
    subst b
    exact ⟨ha,fun _ => Iff.rfl⟩
  | cons s ss ih =>
    have hex (i : Fin n) : ∃ r, rowStep p i (a i) s = some r ∧
        runRow p i ss r = some (b i) := by
      have hi := h i
      rw [runRow] at hi
      cases he : rowStep p i (a i) s with
      | none => simp [he] at hi
      | some r => exact ⟨r,he,by simpa [he] using hi⟩
    choose m hm ht using hex
    obtain ⟨hv,hs⟩ := step_sound hp a m s ha hm
    obtain ⟨hb,hrest⟩ := ih m b hv ht
    exact ⟨hb,fun x => (hrest x).trans (hs x)⟩

-- A full collection of independently checked rows proves the selected
-- minor has zero kernel. Full geometry and input identity are separate.
theorem rows_zero_kernel {n p : Nat} (hp : p=2 ∨ p=3) (trace : Trace n)
    (a : RowFamily n) (h : ∀ i, rowCheck p trace i (a i) = true)
    (x : Fin n → ZMod p) :
    FamilySolves a x ↔ x=0 := by
  have ha : FamilyValid p a := by
    intro i
    have hi := h i
    simp only [rowCheck,Bool.and_eq_true,beq_iff_eq] at hi
    exact goodRow_valid hp _ hi.1
  have ht : ∀ i, runRow p i trace (a i) = some (unitRow i) := by
    intro i
    have hi := h i
    simp only [rowCheck,Bool.and_eq_true,beq_iff_eq] at hi
    exact hi.2
  obtain ⟨_,hs⟩ := trace_sound hp trace a unitRow ha ht
  have entry (i j : Fin n) : rowValue p (unitRow i) j = if i = j then 1 else 0 := by
    simp [unitRow,rowValue,coeff,i.isLt,j.isLt,Nat.testBit_two_pow,Fin.ext_iff,eq_comm]
  have hu : FamilySolves (p:=p) (unitRow (n:=n)) x ↔ x=0 := by
    unfold FamilySolves dot
    simp_rw [entry]
    constructor
    · intro h
      funext i
      simpa [ite_mul] using h i
    · intro h
      simp [h]
  exact (hs x).symm.trans hu

theorem rows_det_ne_zero {n p : Nat} [Fact p.Prime] (hp : p=2 ∨ p=3)
    (trace : Trace n) (a : RowFamily n)
    (h : ∀ i, rowCheck p trace i (a i) = true) :
    (Matrix.of (fun i j : Fin n => rowValue p (a i) j)).det ≠ 0 := by
  let M : Matrix (Fin n) (Fin n) (ZMod p) := Matrix.of (fun i j => rowValue p (a i) j)
  have hi : Function.Injective M.mulVec := by
    intro x y hxy
    have hz : M.mulVec (x-y)=0 := by rw [Matrix.mulVec_sub,hxy,sub_self]
    have hs : FamilySolves a (x-y) := fun i => congrFun hz i
    exact sub_eq_zero.mp ((rows_zero_kernel hp trace a h (x-y)).mp hs)
  have hu : IsUnit M := Matrix.mulVec_injective_iff_isUnit.mp hi
  exact isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det M).mp hu)

-- Recover the exact row family from the generated ordered list, rather
-- than postulating that a hash-bound matrix is the one checked by Lean.
def familyFromRows {n : Nat} (rows : List (Fin n × Row n)) : RowFamily n :=
  fun i => ((rows[i.val]?).getD (i,(0,0))).2

theorem checked_family {n p : Nat} (trace : Trace n)
    (rows : List (Fin n × Row n))
    (indices : rows.map Prod.fst = List.ofFn (fun i : Fin n => i))
    (checked : rows.all (fun ir => rowCheck p trace ir.1 ir.2) = true) :
    ∀ i, rowCheck p trace i (familyFromRows rows i) = true := by
  intro i
  have hindex : (rows.map Prod.fst)[i.val]? = some i := by
    rw [indices]
    simp [i.isLt]
  rw [List.getElem?_map] at hindex
  cases hr : rows[i.val]? with
  | none => simp [hr] at hindex
  | some ir =>
    have hi : ir.1 = i := by simpa [hr] using hindex
    have hm : ir ∈ rows := List.mem_of_getElem? hr
    have hc := (List.all_eq_true.mp checked) ir hm
    simpa [familyFromRows,hr,hi] using hc

theorem checked_list_det_ne_zero {n p : Nat} [Fact p.Prime]
    (hp : p=2 ∨ p=3) (trace : Trace n) (rows : List (Fin n × Row n))
    (indices : rows.map Prod.fst = List.ofFn (fun i : Fin n => i))
    (checked : rows.all (fun ir => rowCheck p trace ir.1 ir.2) = true) :
    (Matrix.of (fun i j : Fin n => rowValue p (familyFromRows rows i) j)).det ≠ 0 :=
  rows_det_ne_zero hp trace _ (checked_family trace rows indices checked)

#print axioms checked_family
#print axioms checked_list_det_ne_zero
#print axioms step_sound
#print axioms trace_sound
#print axioms rows_zero_kernel
#print axioms rows_det_ne_zero
end WST.Hodge.PackedRowTraceSoundness

import HodgePackedReplay

/-! Soundness of the packed checker, reduced to pointwise bit semantics
and explicit elementary row operations. Draft until source-bound compilation.
This module does not identify the input literals with Betti cycle evaluations. -/
namespace WST.Hodge.PackedSoundness
open WST.Hodge.PackedReplay

def validRow {n : Nat} (p : Nat) (r : Row n) : Prop :=
  ∀ i : Fin n, coeff r i.val < p

def rowValue {n : Nat} (p : Nat) (r : Row n) (i : Fin n) : ZMod p :=
  (coeff r i.val : ZMod p)

def Valid {n : Nat} (p : Nat) (a : Rows n) : Prop :=
  a.size = n ∧ ∀ i : Fin n, validRow p a[i.val]!

def dot {n p : Nat} (r : Row n) (x : Fin n → ZMod p) : ZMod p :=
  ∑ i, rowValue p r i * x i

def Solves {n p : Nat} (a : Rows n) (x : Fin n → ZMod p) : Prop :=
  ∀ i : Fin n, dot a[i.val]! x = 0

theorem goodRow_valid {n p : Nat} (hp : p=2 ∨ p=3) (a : Row n)
    (h : goodRow p a = true) : validRow p a := by
  intro i
  rcases hp with rfl | rfl
  · have h₂ : a.2 = 0 := by simpa [goodRow] using h
    simp [coeff,h₂]
  · have hz : a.1 &&& a.2 = 0 := by simpa [goodRow] using h
    have hb := congrArg (fun b : BitVec n => b.getLsbD i.val) hz
    simp at hb
    unfold coeff
    cases h1 : a.1.getLsbD i.val <;> cases h2 : a.2.getLsbD i.val <;>
      simp_all

-- Exact finite-field addition. All the arithmetic is on a single bit,
-- so neither this theorem nor its proof enumerates matrix entries.
theorem plus_semantics {n p : Nat} (hp : p=2 ∨ p=3) (a b : Row n)
    (ha : validRow p a) (hb : validRow p b) (i : Fin n) :
    coeff (plus p a b) i.val < p ∧
    rowValue p (plus p a b) i = rowValue p a i + rowValue p b i := by
  have h₁ := ha i
  have h₂ := hb i
  rcases hp with rfl | rfl <;>
    simp only [coeff] at h₁ h₂ <;>
    cases aa : a.1.getLsbD i.val <;>
    cases ab : a.2.getLsbD i.val <;>
    cases ba : b.1.getLsbD i.val <;>
    cases bb : b.2.getLsbD i.val <;>
    simp_all [rowValue,coeff,plus,i.isLt] <;> decide

theorem scale_semantics {n p : Nat} (hp : p=2 ∨ p=3)
    (a : Row n) (ha : validRow p a) (c : Nat) (hc : c < p) (i : Fin n) :
    coeff (scale c a) i.val < p ∧
    rowValue p (scale c a) i = (c : ZMod p) * rowValue p a i := by
  have h₁ := ha i
  rcases hp with rfl | rfl <;>
    interval_cases c <;>
    simp only [coeff] at h₁ <;>
    cases aa : a.1.getLsbD i.val <;>
    cases ab : a.2.getLsbD i.val <;>
    simp_all [rowValue,coeff,scale] <;> decide

theorem dot_plus {n p : Nat} (hp : p=2 ∨ p=3) (a b : Row n)
    (ha : validRow p a) (hb : validRow p b) (x : Fin n → ZMod p) :
    dot (plus p a b) x = dot a x + dot b x := by
  unfold dot
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [(plus_semantics hp a b ha hb i).2,add_mul]

theorem dot_scale {n p : Nat} (hp : p=2 ∨ p=3) (a : Row n)
    (ha : validRow p a) (c : Nat) (hc : c < p) (x : Fin n → ZMod p) :
    dot (scale c a) x = (c : ZMod p) * dot a x := by
  unfold dot
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [(scale_semantics hp a ha c hc i).2,mul_assoc]

theorem pivot_unit {p v : Nat} (hp : p=2 ∨ p=3) (hv : 0<v) (hl : v<p) :
    (v : ZMod p)*(v : ZMod p) = 1 := by
  rcases hp with rfl | rfl <;> interval_cases v <;> decide

-- A successful pivot has the same zero-solution set. This proof applies
-- to the actual Array.ofFn constructor, not an abstract rank witness.
theorem pivot_sound {n p j : Nat} (hp : p=2 ∨ p=3) (hj : j<n)
    (a b : Rows n) (ha : Valid p a) (h : pivot p a j = some b) :
    Valid p b ∧ ∀ x : Fin n → ZMod p, Solves b x ↔ Solves a x := by
  let r := a[j]!
  let v := coeff r j
  have hr : validRow p r := ha.2 ⟨j,hj⟩
  have hv : v<p := hr ⟨j,hj⟩
  have hpos : 0<v := by
    by_contra hn
    have hz : v=0 := by omega
    simp [pivot,← show v = coeff a[j]! j from rfl,hz] at h
  let pr := scale v r
  have hpr : validRow p pr := fun i => (scale_semantics hp r hr v hv i).1
  have hp0 : 0<p := by rcases hp with rfl | rfl <;> decide
  have hb : b = Array.ofFn (fun i : Fin n =>
      if i.val=j then pr else
        plus p a[i.val]! (scale ((p-coeff a[i.val]! j)%p) pr)) := by
    have hz : v ≠ 0 := by omega
    simpa [pivot,← show v = coeff a[j]! j from rfl,hz,show ¬ v≥p by omega,pr] using h.symm
  have hsize : b.size=n := by rw [hb]; simp
  have hrow (i : Fin n) : b[i.val]! =
      if i.val=j then pr else
        plus p a[i.val]! (scale ((p-coeff a[i.val]! j)%p) pr) := by
    rw [hb]
    simp [Array.getElem!_pos,i.isLt]
  have hscale (i : Fin n) : (p-coeff a[i.val]! j)%p < p :=
    Nat.mod_lt _ hp0
  have hscale_valid (i : Fin n) :
      validRow p (scale ((p-coeff a[i.val]! j)%p) pr) :=
    fun k => (scale_semantics hp pr hpr _ (hscale i) k).1
  refine ⟨⟨hsize,?_⟩,?_⟩
  · intro i k
    rw [hrow]
    split
    · exact hpr k
    · exact (plus_semantics hp _ _ (ha.2 i) (hscale_valid i) k).1
  · intro x
    have dp : dot pr x = (v : ZMod p)*dot r x :=
      dot_scale hp r hr v hv x
    have hunit := pivot_unit hp hpos hv
    constructor
    · intro hx
      have hpz : dot pr x = 0 := by
        have z := hx ⟨j,hj⟩
        rwa [hrow,if_pos rfl] at z
      have hrz : dot r x = 0 := by
        calc
          dot r x = ((v : ZMod p)*(v : ZMod p))*dot r x := by rw [hunit,one_mul]
          _ = (v : ZMod p)*dot pr x := by rw [dp,mul_assoc]
          _ = 0 := by rw [hpz,mul_zero]
      intro i
      by_cases hi : i.val=j
      · simpa [r,hi] using hrz
      · have z := hx i
        rw [hrow,if_neg hi,dot_plus hp _ _ (ha.2 i) (hscale_valid i),
          dot_scale hp pr hpr _ (hscale i),hpz,mul_zero,add_zero] at z
        exact z
    · intro hx
      have hrz : dot r x = 0 := hx ⟨j,hj⟩
      have hpz : dot pr x = 0 := by rw [dp,hrz,mul_zero]
      intro i
      rw [hrow]
      split
      · exact hpz
      · rw [dot_plus hp _ _ (ha.2 i) (hscale_valid i),
          dot_scale hp pr hpr _ (hscale i), hpz,mul_zero,add_zero,hx i]

theorem runBlock_sound {n p start count : Nat} (hp : p=2 ∨ p=3)
    (bounds : start+count ≤ n) (a b : Rows n) (ha : Valid p a)
    (h : runBlock p start count a = some b) :
    Valid p b ∧ ∀ x : Fin n → ZMod p, Solves b x ↔ Solves a x := by
  induction count generalizing a b start with
  | zero =>
    have hab : a=b := by simpa [runBlock] using h
    subst b
    exact ⟨ha,fun _ => Iff.rfl⟩
  | succ k ih =>
    rw [runBlock] at h
    cases he : pivot p a start with
    | none => simp [he] at h
    | some c =>
      simp only [he,Option.some_bind] at h
      obtain ⟨hc,hs⟩ := pivot_sound hp (by omega) a c ha he
      obtain ⟨hb,ht⟩ := ih (by omega) c b hc h
      exact ⟨hb,fun x => (ht x).trans (hs x)⟩

-- Endpoint: the initial Boolean guard supplies the row bounds, and the
-- literal terminal identity determines every component of the nullvector.
theorem initial_valid {n p : Nat} (hp : p=2 ∨ p=3) (a : Rows n)
    (h : initialOK p a = true) : Valid p a := by
  simp only [initialOK,Bool.and_eq_true,beq_iff_eq] at h
  have hs : a.size=n := h.1.2
  refine ⟨hs,?_⟩
  intro i
  apply goodRow_valid hp
  have hi : i.val<a.size := by omega
  have ha := (Array.all_eq_true.mp h.2) a[i.val] (Array.getElem_mem hi)
  simpa [Array.getElem!_pos,hi] using ha

theorem identity_entry {n p : Nat} (i j : Fin n) :
    rowValue p (identity n)[i.val]! j = if i=j then 1 else 0 := by
  have hi := i.isLt
  have hj := j.isLt
  simp [identity,rowValue,coeff,Array.getElem!_pos,hi,hj,
    Nat.testBit_two_pow,Fin.ext_iff,eq_comm]

theorem identity_solves {n p : Nat} (x : Fin n → ZMod p) :
    Solves (identity n) x ↔ x=0 := by
  unfold Solves dot
  simp_rw [identity_entry]
  constructor
  · intro h
    funext i
    simpa [ite_mul] using h i
  · intro h
    simp [h]

theorem replay_zero_kernel {n p : Nat} (hp : p=2 ∨ p=3) (a : Rows n)
    (h : replay p a = true) (x : Fin n → ZMod p) :
    Solves a x ↔ x=0 := by
  simp only [replay,Bool.and_eq_true,beq_iff_eq] at h
  have hv := initial_valid hp a h.1
  obtain ⟨_,hs⟩ := runBlock_sound hp (by omega : 0+n≤n) a (identity n) hv h.2
  exact (hs x).symm.trans (identity_solves x)

theorem replay_det_ne_zero {n p : Nat} [Fact p.Prime] (hp : p=2 ∨ p=3)
    (a : Rows n) (h : replay p a = true) :
    (Matrix.of (fun i j : Fin n => rowValue p a[i.val]! j)).det ≠ 0 := by
  let A : Matrix (Fin n) (Fin n) (ZMod p) :=
    Matrix.of (fun i j => rowValue p a[i.val]! j)
  have hi : Function.Injective A.mulVec := by
    intro x y hxy
    have hz : A.mulVec (x-y) = 0 := by rw [Matrix.mulVec_sub,hxy,sub_self]
    have hs : Solves a (x-y) := fun i => congrFun hz i
    exact sub_eq_zero.mp ((replay_zero_kernel hp a h (x-y)).mp hs)
  have hu : IsUnit A := Matrix.mulVec_injective_iff_isUnit.mp hi
  exact isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det A).mp hu)

#print axioms initial_valid
#print axioms identity_entry
#print axioms identity_solves
#print axioms replay_zero_kernel
#print axioms replay_det_ne_zero
#print axioms goodRow_valid
#print axioms plus_semantics
#print axioms scale_semantics
#print axioms dot_plus
#print axioms dot_scale
#print axioms pivot_unit
#print axioms pivot_sound
#print axioms runBlock_sound
end WST.Hodge.PackedSoundness

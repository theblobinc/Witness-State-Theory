import HodgePackedTraceStructure
import HodgePackedModularDot

/-! General packed-list replay soundness over natural representatives of
F2/F3. No Mathlib, array interpreter, or finite matrix enumeration. -/
namespace WST.Hodge.PackedTraceModularSound
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
open WST.Hodge.PackedBitLaws WST.Hodge.PackedTraceStructure
open WST.Hodge.PackedModularDot

abbrev Family (n : Nat) := Fin n → Row n
def FamilyValid {n : Nat} (p : Nat) (a : Family n) := ∀ i, Valid p (a i)
def Solves {n : Nat} (p : Nat) (a : Family n) (x : Nat → Nat) :=
  ∀ i, dot (a i) x n % p = 0

theorem step_sound {n p : Nat} (hp : p=2 ∨ p=3) (a b : Family n)
    (s : Pivot n) (ha : FamilyValid p a)
    (h : ∀ i, rowStep p i (a i) s = some (b i)) :
    FamilyValid p b ∧ ∀ x, Solves p b x ↔ Solves p a x := by
  let j := s.1
  let pr := s.2
  let v := coeff (a j) j.val
  have hv : v<p := own_pivot_lt p s (a j) (b j) (h j)
  have hpos : 0<v := Nat.pos_of_ne_zero (own_pivot_nonzero p s (a j) (b j) (h j))
  have hpivot := own_pivot_normalized p s (a j) (b j) (h j)
  have hnorm : scale v (a j) = pr := hpivot.1
  have hj : b j = pr := hpivot.2
  have hpr : Valid p pr := by
    rw [← hnorm]
    exact scale_valid hp _ (ha j) v hv
  let c (i : Fin n) := (p-coeff (a i) j.val)%p
  have hc (i : Fin n) : c i < p := Nat.mod_lt _ (by omega)
  have hscaled (i : Fin n) : Valid p (scale (c i) pr) := scale_valid hp pr hpr (c i) (hc i)
  have hother (i : Fin n) (hi : i≠j) : b i = plus p (a i) (scale (c i) pr) :=
    Option.some.inj ((h i).symm.trans (other_pivot p i s (a i) hi))
  refine ⟨?_,?_⟩
  · intro i
    by_cases hi : i=j
    · rw [hi,hj]
      exact hpr
    · rw [hother i hi]
      exact plus_valid hp _ _ (ha i) (hscaled i)
  · intro x
    have dp : dot pr x n % p = (v*dot (a j) x n)%p := by
      rw [← hnorm]
      exact dot_scale_mod hp _ (ha j) v hv x n (Nat.le_refl n)
    have hchange (i : Fin n) (hi : i≠j) (hz : dot pr x n %p=0) :
        dot (b i) x n %p = dot (a i) x n %p := by
      have zs : dot (scale (c i) pr) x n %p = 0 := by
        rw [dot_scale_mod hp pr hpr (c i) (hc i) x n (Nat.le_refl n)]
        calc
          _ = (c i*0)%p := mul_congr p _ _ _ _ rfl (by simpa using hz)
          _ = 0 := by simp
      rw [hother i hi,dot_plus_mod hp _ _ (ha i) (hscaled i) x n (Nat.le_refl n)]
      calc
        _ = (dot (a i) x n+0)%p := add_congr p _ _ _ _ rfl (by simpa using zs)
        _ = _ := by simp
    constructor
    · intro hb
      have hz : dot pr x n %p=0 := by simpa [hj] using hb j
      have hzero : dot (a j) x n %p=0 := pivot_cancel_zero hp hpos hv (dp.symm.trans hz)
      intro i
      by_cases hi : i=j
      · simpa [hi] using hzero
      · exact (hchange i hi hz).symm.trans (hb i)
    · intro hx
      have hz : dot pr x n %p=0 := by
        rw [dp]
        calc
          _ = (v*0)%p := mul_congr p _ _ _ _ rfl (by simpa using hx j)
          _ = 0 := by simp
      intro i
      by_cases hi : i=j
      · simpa [hi,hj] using hz
      · exact (hchange i hi hz).trans (hx i)

theorem trace_sound {n p : Nat} (hp : p=2 ∨ p=3) (trace : Trace n)
    (a b : Family n) (ha : FamilyValid p a)
    (h : ∀ i, runRow p i trace (a i) = some (b i)) :
    FamilyValid p b ∧ ∀ x, Solves p b x ↔ Solves p a x := by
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
      | some r => exact ⟨r,rfl,by simpa [he] using hi⟩
    let m (i : Fin n) := Classical.choose (hex i)
    have hm (i : Fin n) : rowStep p i (a i) s = some (m i) := (Classical.choose_spec (hex i)).1
    have ht (i : Fin n) : runRow p i ss (m i) = some (b i) := (Classical.choose_spec (hex i)).2
    obtain ⟨hv,hs⟩ := step_sound hp a m s ha hm
    obtain ⟨hb,hrest⟩ := ih m b hv ht
    exact ⟨hb,fun x => (hrest x).trans (hs x)⟩

theorem unit_coeff {n : Nat} (i : Fin n) (k : Nat) (hk : k<n) :
    coeff (unitRow i) k = if i.val=k then 1 else 0 := by
  simp only [unitRow,coeff,BitVec.getLsbD_ofNat,Nat.testBit_two_pow,BitVec.getLsbD_zero]
  by_cases he : i.val=k <;> simp [he,hk]

theorem unit_dot_prefix {n : Nat} (i : Fin n) (x : Nat → Nat) (k : Nat) (hk : k≤n) :
    dot (unitRow i) x k = if i.val<k then x i.val else 0 := by
  induction k with
  | zero => simp [dot]
  | succ k ih =>
    have hi : k<n := by omega
    rw [dot,ih (by omega),unit_coeff i k hi]
    by_cases hlt : i.val<k
    · have hne : i.val≠k := by omega
      have hlt' : i.val<k+1 := by omega
      simp [hlt,hne,hlt']
    · by_cases heq : i.val=k
      · have hlt' : i.val<k+1 := by omega
        simp [hlt,heq,hlt']
      · have hlt' : ¬ i.val<k+1 := by omega
        simp [hlt,heq,hlt']

theorem checked_zero_kernel {n p : Nat} (hp : p=2 ∨ p=3) (trace : Trace n)
    (a : Family n) (h : ∀ i, rowCheck p trace i (a i)=true) :
    ∀ x, Solves p a x ↔ ∀ i : Fin n, x i.val % p=0 := by
  have ha : FamilyValid p a := fun i =>
    goodRow_valid hp _ (rowCheck_data p i trace (a i) (h i)).1
  have ht : ∀ i, runRow p i trace (a i)=some (unitRow i) := fun i =>
    (rowCheck_data p i trace (a i) (h i)).2
  obtain ⟨_,hs⟩ := trace_sound hp trace a unitRow ha ht
  intro x
  have hu : Solves p (unitRow (n:=n)) x ↔ ∀ i : Fin n, x i.val % p=0 := by
    unfold Solves
    simp [unit_dot_prefix,Fin.isLt]
  exact (hs x).symm.trans hu

#print axioms step_sound
#print axioms trace_sound
#print axioms unit_coeff
#print axioms unit_dot_prefix
#print axioms checked_zero_kernel
end WST.Hodge.PackedTraceModularSound

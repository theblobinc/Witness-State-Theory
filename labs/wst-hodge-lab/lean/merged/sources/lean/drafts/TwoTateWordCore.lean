import Mathlib

/-!
# Two-Tate word operators: the finite-dimensional sl2 core of H2

This module constructs the lowering and raising operators on the Boolean-word
part of a two-Tate decomposition.  A word records, in each selected slot,
`false = e` or `true = t`.

The residual Hodge multiplicity is an inert coefficient fibre: all operators
leave it unchanged.  Thus the identities proved here are stable under taking
any finite direct sum of such fibres (in particular, under multiplicities
`u (m-i)` in the OMA decomposition).

What this module does prove:
* the standard coordinate pairing makes `downAt r` adjoint to `upAt r`;
* the total operators are adjoint;
* `[U,D] = U D - D U` is the diagonal weight `#t - #e`;
* `U` raises weight by two, giving the `(-2,0]` support cutoff used in H2.

It does not identify the geometric Hodge decomposition, the algebraic
subspace, or the correspondence pairing. Those are separate inputs needed
to instantiate the full OMA H2 statement.
-/

set_option autoImplicit false

namespace CycleHesse.TwoTateWordOperators

variable {m : ℕ}

/-- The basis labels for the two distinguished Tate directions. -/
abbrev Word (m : ℕ) := Fin m → Bool

/-- Flip a single selected Tate slot. -/
def flipAt (r : Fin m) (w : Word m) : Word m :=
  Function.update w r (!(w r))

theorem flipAt_involutive (r : Fin m) : Function.Involutive (flipAt r) := by
  intro w
  funext j
  by_cases hj : j = r
  · subst j
    simp [flipAt]
  · simp [flipAt, Function.update_of_ne hj]

/-- The permutation which interchanges `e` and `t` in one slot. -/
def flipAtEquiv (r : Fin m) : Word m ≃ Word m where
  toFun := flipAt r
  invFun := flipAt r
  left_inv := flipAt_involutive r
  right_inv := flipAt_involutive r

/-- The standard positive-definite coordinate pairing. -/
def pairing (x y : Word m → ℚ) : ℚ :=
  ∑ w : Word m, x w * y w

/-- In a fixed slot, `downAt` replaces an output `e` by the source `t`.
Thus, on basis vectors, it sends `t` to `e`. -/
def downAt (r : Fin m) : Module.End ℚ (Word m → ℚ) where
  toFun x w := if w r = false then x (Function.update w r true) else 0
  map_add' x y := by
    funext w
    by_cases h : w r = false <;> simp [h]
  map_smul' c x := by
    funext w
    by_cases h : w r = false <;> simp [h]

/-- In a fixed slot, `upAt` replaces an output `t` by the source `e`.
Thus, on basis vectors, it sends `e` to `t`. -/
def upAt (r : Fin m) : Module.End ℚ (Word m → ℚ) where
  toFun x w := if w r = true then x (Function.update w r false) else 0
  map_add' x y := by
    funext w
    by_cases h : w r = true <;> simp [h]
  map_smul' c x := by
    funext w
    by_cases h : w r = true <;> simp [h]

/-- The signed weight contributed by one coordinate. -/
def slotWeight (w : Word m) (r : Fin m) : ℤ :=
  if w r = true then 1 else -1

/-- Total weight `#t - #e` of a Boolean word. -/
def wordWeight (w : Word m) : ℤ :=
  ∑ r : Fin m, slotWeight w r

/-- The diagonal operator contributed by one coordinate. -/
def weightAt (r : Fin m) : Module.End ℚ (Word m → ℚ) where
  toFun x w := (slotWeight w r : ℚ) * x w
  map_add' x y := by
    funext w
    simp [mul_add]
  map_smul' c x := by
    funext w
    simp [mul_comm, mul_assoc]

/-- Total lowering operator, the sum over all selected Tate slots. -/
noncomputable def downMap : Module.End ℚ (Word m → ℚ) :=
  ∑ r : Fin m, downAt r

/-- Total raising operator, the sum over all selected Tate slots. -/
noncomputable def upMap : Module.End ℚ (Word m → ℚ) :=
  ∑ r : Fin m, upAt r

/-- Total diagonal weight operator. -/
noncomputable def weightMap : Module.End ℚ (Word m → ℚ) :=
  ∑ r : Fin m, weightAt r

@[simp] theorem downMap_apply (x : Word m → ℚ) (w : Word m) :
    downMap x w =
      ∑ r : Fin m, if w r = false then x (Function.update w r true) else 0 := by
  simp [downMap, downAt]

@[simp] theorem upMap_apply (x : Word m → ℚ) (w : Word m) :
    upMap x w =
      ∑ r : Fin m, if w r = true then x (Function.update w r false) else 0 := by
  simp [upMap, upAt]

/-- The diagonal weight operator is multiplication by `wordWeight`. -/
theorem weightMap_apply (x : Word m → ℚ) (w : Word m) :
    weightMap x w = (wordWeight w : ℚ) * x w := by
  classical
  rw [weightMap, LinearMap.sum_apply]
  simp only [Finset.sum_apply]
  change (∑ r : Fin m, (slotWeight w r : ℚ) * x w) = (wordWeight w : ℚ) * x w
  rw [← Finset.sum_mul]
  congr 1
  simp [wordWeight, Int.cast_sum]

/-- A fixed-slot lowering operator is adjoint to the corresponding raising
operator for the standard coordinate pairing. -/
theorem downAt_adjoint (r : Fin m) (x y : Word m → ℚ) :
    pairing (downAt r x) y = pairing x (upAt r y) := by
  classical
  unfold pairing downAt upAt
  calc
    (∑ w : Word m, (if w r = false then x (Function.update w r true) else 0) * y w)
        = ∑ w : Word m,
            (if (flipAt r w) r = true then
              x (flipAt r w) * y (Function.update (flipAt r w) r false) else 0) := by
          apply Fintype.sum_congr
          intro w
          cases h : w r
          · have hu : Function.update w r false = w := by
              rw [← h]
              simp
            simp [flipAt, h, hu]
          · simp [flipAt, h]
    _ = ∑ w : Word m, (if w r = true then
            x w * y (Function.update w r false) else 0) :=
          Equiv.sum_comp (flipAtEquiv r) (fun w : Word m => if w r = true then x w * y (Function.update w r false) else 0)
    _ = ∑ w : Word m, x w *
          (if w r = true then y (Function.update w r false) else 0) := by
          apply Fintype.sum_congr
          intro w
          by_cases h : w r = true <;> simp [h]

/-- The total lowering and raising operators are adjoint. -/
theorem downMap_adjoint (x y : Word m → ℚ) :
    pairing (downMap x) y = pairing x (upMap y) := by
  classical
  rw [pairing, pairing]
  simp only [downMap_apply, upMap_apply]
  calc
    (∑ w : Word m, (∑ r : Fin m,
        if w r = false then x (Function.update w r true) else 0) * y w)
        = ∑ r : Fin m, ∑ w : Word m,
            (if w r = false then x (Function.update w r true) else 0) * y w := by
          simp_rw [Finset.sum_mul]
          rw [Finset.sum_comm]
    _ = ∑ r : Fin m, ∑ w : Word m,
            x w * (if w r = true then y (Function.update w r false) else 0) := by
          apply Fintype.sum_congr
          intro r
          simpa [pairing, downAt, upAt] using (downAt_adjoint r x y)
    _ = ∑ w : Word m, x w *
          (∑ r : Fin m, if w r = true then y (Function.update w r false) else 0) := by
          rw [Finset.sum_comm]
          apply Fintype.sum_congr
          intro w
          rw [← Finset.mul_sum]

/-- In distinct slots, raising and lowering commute. -/
theorem upAt_downAt_commute (r s : Fin m) (hrs : r ≠ s) :
    upAt r * downAt s = downAt s * upAt r := by
  apply LinearMap.ext
  intro x
  funext w
  change upAt r (downAt s x) w = downAt s (upAt r x) w
  cases hr : w r <;> cases hs : w s <;>
    simp [upAt, downAt, hr, hs, Function.update_comm hrs,
      Function.update_of_ne hrs, Function.update_of_ne hrs.symm]

/-- In one slot, the commutator is the signed diagonal weight. -/
theorem slot_commutator (r : Fin m) :
    upAt r * downAt r - downAt r * upAt r = weightAt r := by
  apply LinearMap.ext
  intro x
  funext w
  change upAt r (downAt r x) w - downAt r (upAt r x) w =
    (slotWeight w r : ℚ) * x w
  cases h : w r
  · have hu : Function.update w r false = w := by
      rw [← h]
      simp
    simp [upAt, downAt, slotWeight, h, hu]
  · have hu : Function.update w r true = w := by
      rw [← h]
      simp
    simp [upAt, downAt, slotWeight, h, hu]

/-- A ring-level identity: pairwise commuting off-diagonal terms cancel,
so the commutator of two sums is the sum of the diagonal commutators. -/
theorem sum_commutator {R : Type*} [Ring R] {ι : Type*} [Fintype ι]
    (A B : ι → R)
    (hcross : ∀ i j, i ≠ j → B i * A j = A j * B i) :
    (∑ i, B i) * (∑ i, A i) - (∑ i, A i) * (∑ i, B i) =
      ∑ i, (B i * A i - A i * B i) := by
  classical
  have hleft :
      (∑ i, B i) * (∑ i, A i) = ∑ i, ∑ j, B i * A j := by
    rw [Finset.sum_mul]
    simp only [Finset.mul_sum]
  have hright :
      (∑ i, A i) * (∑ i, B i) = ∑ i, ∑ j, A i * B j := by
    rw [Finset.sum_mul]
    simp only [Finset.mul_sum]
  have hswap :
      (∑ i, ∑ j, A i * B j) = ∑ i, ∑ j, A j * B i := by
    exact Finset.sum_comm
  calc
    (∑ i, B i) * (∑ i, A i) - (∑ i, A i) * (∑ i, B i)
        = (∑ i, ∑ j, B i * A j) - (∑ i, ∑ j, A j * B i) := by
          rw [hleft, hright, hswap]
    _ = ∑ i, ∑ j, (B i * A j - A j * B i) := by
          rw [← Finset.sum_sub_distrib]
          apply Fintype.sum_congr
          intro i
          rw [← Finset.sum_sub_distrib]
    _ = ∑ i, (B i * A i - A i * B i) := by
          apply Fintype.sum_congr
          intro i
          apply Finset.sum_eq_single i
          · intro j hj hji
            rw [hcross i j (Ne.symm hji), sub_self]
          · simp

/-- The total operators satisfy `[U,D] = weight`. -/
theorem total_commutator :
    upMap (m := m) * downMap - downMap * upMap = weightMap := by
  classical
  calc
    upMap * downMap - downMap * upMap =
        ∑ r : Fin m, (upAt r * downAt r - downAt r * upAt r) := by
          exact sum_commutator downAt upAt (fun r s hrs => upAt_downAt_commute r s hrs)
    _ = weightMap := by
          simp [weightMap, slot_commutator]

/-- Replacing one `t` by `e` lowers the word weight by exactly two. -/
theorem wordWeight_update_true_false (w : Word m) (r : Fin m)
    (h : w r = true) :
    wordWeight (Function.update w r false) = wordWeight w - 2 := by
  classical
  unfold wordWeight slotWeight
  have hterm (j : Fin m) :
      (if (Function.update w r false) j = true then (1 : ℤ) else -1) =
        (if w j = true then 1 else -1) + if j = r then -2 else 0 := by
    by_cases hj : j = r
    · subst j
      simp [h]
    · simp [hj]
  calc
    (∑ j : Fin m,
        (if (Function.update w r false) j = true then (1 : ℤ) else -1)) =
      ∑ j : Fin m,
        ((if w j = true then 1 else -1) + if j = r then -2 else 0) := by
          apply Fintype.sum_congr
          intro j
          exact hterm j
    _ = wordWeight w - 2 := by
          simp [slotWeight, wordWeight, Finset.sum_add_distrib, sub_eq_add_neg]

/-- Raising moves weight up by two. Therefore a vector supported in weights
`≤ -2` is killed at every output coordinate of positive weight. This is the
cutoff lemma used in the OMA `CentralSlots.middle_cost` argument. -/
theorem raising_cutoff (x : Word m → ℚ)
    (hx : ∀ w, -2 < wordWeight w → x w = 0) :
    ∀ w, 0 < wordWeight w → upMap x w = 0 := by
  classical
  intro w hw
  rw [upMap_apply]
  apply Finset.sum_eq_zero
  intro r hr
  by_cases h : w r = true
  · simp only [h, ↓reduceIte]
    have hz := hx (Function.update w r false) (by
      rw [wordWeight_update_true_false w r h]
      omega)
    exact hz
  · simp [h]

#print axioms downAt_adjoint
#print axioms downMap_adjoint
#print axioms total_commutator
#print axioms raising_cutoff



end CycleHesse.TwoTateWordOperators

import HodgePackedListKernel
import HodgePackedTraceModularSound
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-! Transfer the qualified natural-residue nullspace theorem directly to
Mathlib's finite fields. No duplicate pivot-induction proof and no array
checker. The matrices here are decoded literal packed rows, not asserted
to be the actual geometric evaluation matrix without a comparison. -/
namespace WST.Hodge.PackedZModBridge
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
open WST.Hodge.PackedTraceModularSound WST.Hodge.PackedListAssembly
open scoped BigOperators

def decoded {n p : Nat} (a : Family n) : Matrix (Fin n) (Fin n) (ZMod p) :=
  Matrix.of fun i j => (coeff (a i) j.val : ZMod p)

def representatives {n p : Nat} (x : Fin n → ZMod p) (j : Nat) : Nat :=
  if h : j < n then (x ⟨j,h⟩).val else 0

theorem cast_dot_prefix {n p : Nat} (r : Row n) (x : Nat → Nat) (k : Nat) :
    (PackedModularDot.dot r x k : ZMod p) =
      ∑ j : Fin k, (coeff r j.val : ZMod p) * (x j.val : ZMod p) := by
  induction k with
  | zero => simp [PackedModularDot.dot]
  | succ k ih =>
    simp [PackedModularDot.dot, Nat.cast_add, Nat.cast_mul, Fin.sum_univ_castSucc, ih]

theorem natural_dot_eq_mulVec {n p : Nat} [NeZero p] (a : Family n)
    (x : Fin n → ZMod p) (i : Fin n) :
    (PackedModularDot.dot (a i) (representatives x) n : ZMod p) =
      (decoded a).mulVec x i := by
  rw [cast_dot_prefix]
  change (∑ j : Fin n, (coeff (a i) j.val : ZMod p) *
      (representatives x j.val : ZMod p)) =
    ∑ j : Fin n, (coeff (a i) j.val : ZMod p) * x j
  apply Finset.sum_congr rfl
  intro j _
  simp [representatives, j.isLt, ZMod.natCast_zmod_val]

theorem decoded_zero_kernel {n p : Nat} [NeZero p] (hp : p=2 ∨ p=3)
    (trace : Trace n) (a : Family n)
    (h : ∀ i, rowCheck p trace i (a i) = true)
    (x : Fin n → ZMod p) (hx : (decoded a).mulVec x = 0) : x = 0 := by
  have hnat : Solves p a (representatives x) := by
    intro i
    have hz : (PackedModularDot.dot (a i) (representatives x) n : ZMod p) = 0 := by
      calc
        _ = (decoded a).mulVec x i := natural_dot_eq_mulVec a x i
        _ = 0 := congrFun hx i
    have hv := congrArg ZMod.val hz
    simpa [ZMod.val_natCast] using hv
  have hcoords := (checked_zero_kernel hp trace a h (representatives x)).mp hnat
  funext i
  have hz := hcoords i
  have hval : (x i).val = 0 := by
    simpa [representatives, i.isLt, Nat.mod_eq_of_lt (ZMod.val_lt (x i))] using hz
  have hc : ((x i).val : ZMod p) = 0 := by rw [hval, Nat.cast_zero]
  simpa [ZMod.natCast_zmod_val] using hc

theorem decoded_det_ne_zero {n p : Nat} [Fact p.Prime] (hp : p=2 ∨ p=3)
    (trace : Trace n) (a : Family n)
    (h : ∀ i, rowCheck p trace i (a i) = true) :
    (decoded (p:=p) a).det ≠ 0 := by
  letI : NeZero p := ⟨(Fact.out : Nat.Prime p).ne_zero⟩
  let M : Matrix (Fin n) (Fin n) (ZMod p) := decoded a
  have hi : Function.Injective M.mulVec := by
    intro x y hxy
    have hz : M.mulVec (x-y) = 0 := by rw [Matrix.mulVec_sub, hxy, sub_self]
    exact sub_eq_zero.mp (decoded_zero_kernel hp trace a h (x-y) hz)
  have hu : IsUnit M := Matrix.mulVec_injective_iff_isUnit.mp hi
  exact isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det M).mp hu)

-- Recover the ordered concrete family from checked witnesses. This
-- connects a literal list of all rows with the general soundness theorem.
theorem checked_list_det_ne_zero {n p : Nat} [Fact p.Prime]
    (hp : p=2 ∨ p=3) (trace : Trace n) (rows : List (Fin n × Row n))
    (indices : rows.map Prod.fst = List.ofFn (fun i : Fin n => i))
    (checked : rows.all (fun ir => rowCheck p trace ir.1 ir.2) = true) :
    (decoded (p:=p) (familyFromRows rows)).det ≠ 0 :=
  decoded_det_ne_zero hp trace _ (checked_family trace rows indices checked)

#print axioms cast_dot_prefix
#print axioms natural_dot_eq_mulVec
#print axioms decoded_zero_kernel
#print axioms decoded_det_ne_zero
#print axioms checked_list_det_ne_zero
end WST.Hodge.PackedZModBridge

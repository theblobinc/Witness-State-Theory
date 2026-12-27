import HodgePackedExactRows
import HodgePackedListKernel

/-! Direct natural-residue kernel for the exact signed matrix. The actual
geometric evaluation map and ZMod determinant theorem are separate. -/
namespace WST.Hodge.ExactResidueKernel
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
open WST.Hodge.PackedExactRows WST.Hodge.PackedListAssembly
open WST.Hodge.PackedTraceModularSound WST.Hodge.PackedListKernel
open WST.Hodge.PackedModularDot

def residueDot {n : Nat} (p : Nat) (z : Fin n → Int)
    (x : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k+1 => residueDot p z x k +
      (if h : k < n then (z ⟨k,h⟩ % (p : Int)).toNat * x k else 0)

theorem residueDot_eq {n p : Nat} (z : Fin n → Int) (r : Row n)
    (h : ∀ j : Fin n, z j % (p : Int) = (coeff r j.val : Int))
    (x : Nat → Nat) (k : Nat) (hk : k ≤ n) :
    residueDot p z x k = dot r x k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have hi : k < n := by omega
    have he := h ⟨k,hi⟩
    simp [residueDot, dot, hi, he, ih (by omega : k ≤ n)]

def ExactSolves {n : Nat} (p : Nat) (offset : Int)
    (rows : List (BoundRow n)) (x : Nat → Nat) : Prop :=
  ∀ i : Fin n, residueDot p (exactMatrix offset rows i) x n % p = 0

theorem exact_residue_zero_kernel {n p : Nat} (hp : p = 2 ∨ p = 3)
    (trace : Trace n) (offset : Int) (rows : List (BoundRow n))
    (indices : (packedRows rows).map Prod.fst = List.ofFn (fun i : Fin n => i))
    (checked : rows.all (boundRowCheck p offset) = true)
    (rank : (packedRows rows).all (fun ir => rowCheck p trace ir.1 ir.2) = true) :
    ∀ x, ExactSolves p offset rows x ↔ ∀ i : Fin n, x i.val % p = 0 := by
  intro x
  have hentries := checked_entries offset rows indices checked
  have he (i : Fin n) :
      residueDot p (exactMatrix offset rows i) x n =
        dot (familyFromRows (packedRows rows) i) x n :=
    residueDot_eq _ _ (hentries i) x n (Nat.le_refl n)
  have hz : ExactSolves p offset rows x ↔ Solves p (familyFromRows (packedRows rows)) x := by
    constructor
    · intro h i
      have hi := h i
      rw [he i] at hi
      exact hi
    · intro h i
      rw [he i]
      exact h i
  exact hz.trans (checked_list_zero_kernel hp trace (packedRows rows) indices rank x)

#print axioms residueDot_eq
#print axioms exact_residue_zero_kernel
end WST.Hodge.ExactResidueKernel

import HodgePackedListAssembly
import HodgePackedTraceModularSound

/-! The full ordered list of checked rows directly certifies its
natural-coordinate modular kernel. No Mathlib or hash assumption. -/
namespace WST.Hodge.PackedListKernel
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
open WST.Hodge.PackedListAssembly WST.Hodge.PackedTraceModularSound

theorem checked_list_zero_kernel {n p : Nat} (hp : p=2 ∨ p=3)
    (trace : Trace n) (rows : List (Fin n × Row n))
    (indices : rows.map Prod.fst = List.ofFn (fun i : Fin n => i))
    (checked : rows.all (fun ir => rowCheck p trace ir.1 ir.2) = true) :
    ∀ x, Solves p (familyFromRows rows) x ↔ ∀ i : Fin n, x i.val % p = 0 :=
  checked_zero_kernel hp trace _ (checked_family trace rows indices checked)

#print axioms checked_list_zero_kernel
end WST.Hodge.PackedListKernel

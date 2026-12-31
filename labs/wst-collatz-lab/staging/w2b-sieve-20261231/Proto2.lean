
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range
import Mathlib.Algebra.Ring.Parity
import Batteries.Data.List.Basic

namespace W2BProto2

def collatzStep (n : Nat) : Nat := if Even n then n / 2 else 3 * n + 1

private def residues : List Nat := [231, 383]

set_option maxRecDepth 4096 in
set_option maxHeartbeats 8000000 in
private theorem certificate : residues.Forall (fun r => ∃ t : Fin 22,
    ((Finset.range t.val).filter (fun i => collatzStep^[i] r % 2 = 0)).card ≤ 13 ∧
    3 ^ ((Finset.range t.val).filter (fun i => collatzStep^[i] r % 2 = 1)).card <
    2 ^ ((Finset.range t.val).filter (fun i => collatzStep^[i] r % 2 = 0)).card) := by
  decide +kernel

theorem sieve_step_test : ∀ r : Nat, r ∈ residues →
    ∃ t : Nat, t ≤ 21 ∧
      ((Finset.range t).filter (fun i => collatzStep^[i] r % 2 = 0)).card ≤ 13 ∧
      3 ^ ((Finset.range t).filter (fun i => collatzStep^[i] r % 2 = 1)).card <
      2 ^ ((Finset.range t).filter (fun i => collatzStep^[i] r % 2 = 0)).card := by
  intro r hr
  obtain ⟨t, ht⟩ := (List.forall_iff_forall_mem.mp certificate) r hr
  exact ⟨t.val, by have := t.isLt; omega, ht⟩

#print axioms sieve_step_test

end W2BProto2

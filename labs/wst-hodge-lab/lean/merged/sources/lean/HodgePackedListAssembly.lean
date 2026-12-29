import HodgePackedRowTrace

/-! A list of independently checked rows with exact ordered indices
provides a complete family of row checks. This does not use Mathlib
or a cryptographic hash in place of a literal input equality. -/
namespace WST.Hodge.PackedListAssembly
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace

abbrev RowFamily (n : Nat) := Fin n → Row n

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


#print axioms checked_family
end WST.Hodge.PackedListAssembly

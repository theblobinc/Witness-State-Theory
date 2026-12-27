import HodgePackedInputBinding
import HodgePackedListAssembly

/-! Exact signed row values, represented by a common integer offset and
little-endian bitplanes. The same list carries both exact and modular
rows, so no hash equality is used by this theorem. -/
namespace WST.Hodge.PackedExactRows
open WST.Hodge.PackedAtom WST.Hodge.PackedInputBinding
open WST.Hodge.PackedListAssembly

abbrev BoundRow (n : Nat) := Fin n × (Row n × List Nat)

def unsignedValue (planes : List Nat) (j : Nat) : Nat :=
  match planes with
  | [] => 0
  | b :: bs => (if b.testBit j then 1 else 0) + 2 * unsignedValue bs j

def exactValue (offset : Int) (planes : List Nat) (j : Nat) : Int :=
  offset + (unsignedValue planes j : Int)

def packedRows {n : Nat} (rows : List (BoundRow n)) : List (Fin n × Row n) :=
  rows.map (fun r => (r.1, r.2.1))

theorem packedRows_append {n : Nat} (a b : List (BoundRow n)) :
    packedRows (a ++ b) = packedRows a ++ packedRows b := by simp [packedRows]

def boundRowCheck {n : Nat} (p : Nat) (offset : Int) (r : BoundRow n) : Bool :=
  integerRowCheck p (fun j => exactValue offset r.2.2 j.val) r.2.1

def exactMatrix {n : Nat} (offset : Int) (rows : List (BoundRow n))
    (i j : Fin n) : Int :=
  exactValue offset ((rows[i.val]?).getD (i, ((0,0), []))).2.2 j.val

theorem checked_entries {n p : Nat} (offset : Int) (rows : List (BoundRow n))
    (indices : (packedRows rows).map Prod.fst = List.ofFn (fun i : Fin n => i))
    (checked : rows.all (boundRowCheck p offset) = true) :
    ∀ i j : Fin n, exactMatrix offset rows i j % (p : Int) =
      (coeff (familyFromRows (packedRows rows) i) j.val : Int) := by
  intro i j
  have hindex : ((packedRows rows).map Prod.fst)[i.val]? = some i := by
    rw [indices]
    simp [i.isLt]
  unfold packedRows at hindex
  rw [List.getElem?_map, List.getElem?_map] at hindex
  cases hr : rows[i.val]? with
  | none => simp [hr] at hindex
  | some r =>
    have hm : r ∈ rows := List.mem_of_getElem? hr
    have hc := (List.all_eq_true.mp checked) r hm
    have he := integerRowCheck_sound
      (fun j : Fin n => exactValue offset r.2.2 j.val) r.2.1 hc j
    simpa [exactMatrix, familyFromRows, packedRows, List.getElem?_map, hr] using he

theorem toy_signed : boundRowCheck 3 (-2)
    ((0, ((1,2), [2])) : BoundRow 2) = true := by decide

theorem toy_reject : boundRowCheck 3 (-2)
    ((0, ((2,1), [2])) : BoundRow 2) = false := by decide

#print axioms packedRows_append
#print axioms checked_entries
#print axioms toy_signed
#print axioms toy_reject
end WST.Hodge.PackedExactRows

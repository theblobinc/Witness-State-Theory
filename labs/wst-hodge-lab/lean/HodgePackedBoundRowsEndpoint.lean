import HodgePackedExactRows
import HodgePackedIntegerEndpoint

/-! Connect the literal combined row/input assembly to the integer determinant
remainder hypotheses. There is no geometric comparison in this module. -/
namespace WST.Hodge.PackedBoundRowsEndpoint
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
open WST.Hodge.PackedListAssembly WST.Hodge.PackedExactRows
open WST.Hodge.PackedIntegerEndpoint

def boundMatrix {n : Nat} (offset : Int) (rows : List (BoundRow n)) :
    Matrix (Fin n) (Fin n) ℤ := Matrix.of (exactMatrix offset rows)

theorem exact_list_det_cast_ne_zero {n p : Nat} [Fact p.Prime]
    (hp : p = 2 ∨ p = 3) (trace : Trace n) (offset : Int)
    (rows : List (BoundRow n))
    (indices : (packedRows rows).map Prod.fst = List.ofFn (fun i : Fin n => i))
    (rank : (packedRows rows).all (fun ir => rowCheck p trace ir.1 ir.2) = true)
    (input : rows.all (boundRowCheck p offset) = true) :
    ((boundMatrix offset rows).det : ZMod p) ≠ 0 := by
  apply integer_det_cast_ne_zero hp trace (familyFromRows (packedRows rows))
    (checked_family trace (packedRows rows) indices rank)
  apply integer_input_cast_of_remainders
  exact checked_entries offset rows indices input

theorem int_mod_ne_zero_of_cast {p : Nat} (d : Int) (h : (d : ZMod p) ≠ 0) :
    d % (p : Int) ≠ 0 := by
  intro hm
  apply h
  calc
    (d : ZMod p) = ((d % (p : Int) : Int) : ZMod p) := (ZMod.intCast_mod d p).symm
    _ = 0 := by rw [hm]; simp

theorem exact_list_det_mod_ne_zero {n p : Nat} [Fact p.Prime]
    (hp : p = 2 ∨ p = 3) (trace : Trace n) (offset : Int)
    (rows : List (BoundRow n))
    (indices : (packedRows rows).map Prod.fst = List.ofFn (fun i : Fin n => i))
    (rank : (packedRows rows).all (fun ir => rowCheck p trace ir.1 ir.2) = true)
    (input : rows.all (boundRowCheck p offset) = true) :
    (boundMatrix offset rows).det % (p : Int) ≠ 0 := by
  apply int_mod_ne_zero_of_cast (p := p)
  exact exact_list_det_cast_ne_zero hp trace offset rows indices rank input

theorem exact_list_det_mod_two {n : Nat} (trace : Trace n) (offset : Int)
    (rows : List (BoundRow n))
    (indices : (packedRows rows).map Prod.fst = List.ofFn (fun i : Fin n => i))
    (rank : (packedRows rows).all (fun ir => rowCheck 2 trace ir.1 ir.2) = true)
    (input : rows.all (boundRowCheck 2 offset) = true) :
    (boundMatrix offset rows).det % 2 = 1 := by
  letI : Fact (Nat.Prime 2) := ⟨by decide⟩
  have hz := exact_list_det_mod_ne_zero (p := 2) (Or.inl rfl)
      trace offset rows indices rank input
  omega

theorem exact_list_det_mod_three {n : Nat} (trace : Trace n) (offset : Int)
    (rows : List (BoundRow n))
    (indices : (packedRows rows).map Prod.fst = List.ofFn (fun i : Fin n => i))
    (rank : (packedRows rows).all (fun ir => rowCheck 3 trace ir.1 ir.2) = true)
    (input : rows.all (boundRowCheck 3 offset) = true) :
    (boundMatrix offset rows).det % 3 ≠ 0 := by
  letI : Fact (Nat.Prime 3) := ⟨by decide⟩
  exact exact_list_det_mod_ne_zero (p := 3) (Or.inr rfl)
      trace offset rows indices rank input

#print axioms exact_list_det_cast_ne_zero
#print axioms int_mod_ne_zero_of_cast
#print axioms exact_list_det_mod_ne_zero
#print axioms exact_list_det_mod_two
#print axioms exact_list_det_mod_three
end WST.Hodge.PackedBoundRowsEndpoint

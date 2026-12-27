import HodgePackedAtom

/-! Exact integer input binding for packed row certificates. These are
checks of supplied integer evaluation entries; the geometry must still
identify those entries with actual cycle evaluations. -/
namespace WST.Hodge.PackedInputBinding
open WST.Hodge.PackedAtom

def integerRowCheck {n : Nat} (p : Nat) (z : Fin n → Int) (r : Row n) : Bool :=
  (List.ofFn (fun j : Fin n => j)).all
    (fun j => decide (z j % (p : Int) = (coeff r j.val : Int)))

theorem integerRowCheck_sound {n p : Nat} (z : Fin n → Int) (r : Row n)
    (h : integerRowCheck p z r = true) :
    ∀ j : Fin n, z j % (p : Int) = (coeff r j.val : Int) := by
  intro j
  have hj : j ∈ List.ofFn (fun j : Fin n => j) :=
    List.mem_ofFn.mpr ⟨j, rfl⟩
  exact of_decide_eq_true (List.all_eq_true.mp h j hj)

def integerMatrixCheck {n : Nat} (p : Nat) (z : Fin n → Fin n → Int)
    (a : Fin n → Row n) : Bool :=
  (List.ofFn (fun i : Fin n => i)).all
    (fun i => integerRowCheck p (z i) (a i))

theorem integerMatrixCheck_sound {n p : Nat} (z : Fin n → Fin n → Int)
    (a : Fin n → Row n) (h : integerMatrixCheck p z a = true) :
    ∀ i j : Fin n, z i j % (p : Int) = (coeff (a i) j.val : Int) := by
  intro i j
  have hi : i ∈ List.ofFn (fun i : Fin n => i) :=
    List.mem_ofFn.mpr ⟨i, rfl⟩
  exact integerRowCheck_sound (z i) (a i) (List.all_eq_true.mp h i hi) j

theorem signed_row_two :
    integerRowCheck 2 (fun j : Fin 2 => if j.val = 0 then 1 else -1)
      ((3,0) : Row 2) = true := by decide

theorem signed_row_three :
    integerRowCheck 3 (fun j : Fin 2 => if j.val = 0 then -2 else -1)
      ((1,2) : Row 2) = true := by decide

theorem signed_row_three_reject :
    integerRowCheck 3 (fun j : Fin 2 => if j.val = 0 then -2 else -1)
      ((2,1) : Row 2) = false := by decide

#print axioms integerRowCheck_sound
#print axioms integerMatrixCheck_sound
#print axioms signed_row_two
#print axioms signed_row_three
#print axioms signed_row_three_reject
end WST.Hodge.PackedInputBinding

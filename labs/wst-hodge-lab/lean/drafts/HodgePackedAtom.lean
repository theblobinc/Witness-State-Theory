import Init

/-! Minimal kernel-reducible packed row arithmetic, deliberately independent
of Mathlib and of Array iteration. Same formulas as the original replay. -/
namespace WST.Hodge.PackedAtom
abbrev Row (n : Nat) := BitVec n × BitVec n

def coeff {n : Nat} (a : Row n) (i : Nat) : Nat :=
  (if a.1.getLsbD i then 1 else 0) + (if a.2.getLsbD i then 2 else 0)

def plus {n : Nat} (p : Nat) (a b : Row n) : Row n :=
  if p = 2 then (a.1 ^^^ b.1,0) else
    let a0 := ~~~(a.1 ||| a.2)
    let b0 := ~~~(b.1 ||| b.2)
    ((a0 &&& b.1) ||| (a.1 &&& b0) ||| (a.2 &&& b.2),
     (a0 &&& b.2) ||| (a.2 &&& b0) ||| (a.1 &&& b.1))

def scale {n : Nat} (c : Nat) (a : Row n) : Row n :=
  if c = 0 then (0,0) else if c = 1 then a else (a.2,a.1)

def goodRow {n : Nat} (p : Nat) (a : Row n) : Bool :=
  if p = 2 then a.2 == 0 else (a.1 &&& a.2) == 0

theorem toy_add2 : plus 2 ((3,0) : Row 2) (1,0) = (2,0) := by decide
theorem toy_add3 : plus 3 ((1,2) : Row 2) (0,3) = (2,0) := by decide
theorem toy_scale3 : scale 2 ((1,2) : Row 2) = (2,1) := by decide
#print axioms toy_add2
#print axioms toy_add3
#print axioms toy_scale3
end WST.Hodge.PackedAtom

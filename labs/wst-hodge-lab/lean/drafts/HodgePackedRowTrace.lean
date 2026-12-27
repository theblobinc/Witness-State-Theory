import HodgePackedAtom

/-! Row-local certificate replay. A pivot schedule is supplied once.
Each original row verifies its own pivot when reached, including exact
normalization. All other rows use the same supplied normalized pivot.
No hash is accepted instead of concrete equality. General soundness
requires the row-step/kernel argument in the companion draft. -/
namespace WST.Hodge.PackedRowTrace
open WST.Hodge.PackedAtom

abbrev Pivot (n : Nat) := Fin n × Row n
abbrev Trace (n : Nat) := List (Pivot n)

def rowStep {n : Nat} (p : Nat) (i : Fin n) (r : Row n)
    (s : Pivot n) : Option (Row n) :=
  let j := s.1.val
  let pr := s.2
  let v := coeff r j
  if i = s.1 then
    if v == 0 || decide (v ≥ p) then none else
    if scale v r == pr then some pr else none
  else some (plus p r (scale ((p-v)%p) pr))

def runRow {n : Nat} (p : Nat) (i : Fin n) : Trace n → Row n → Option (Row n)
  | [], r => some r
  | s::ss, r => (rowStep p i r s).bind (runRow p i ss)

def unitRow {n : Nat} (i : Fin n) : Row n :=
  (BitVec.ofNat n (2^i.val),0)

def rowCheck {n : Nat} (p : Nat) (trace : Trace n)
    (i : Fin n) (r : Row n) : Bool :=
  goodRow p r && runRow p i trace r == some (unitRow i)

-- Explicit small full certificates. The supplied pivot row is not trusted:
-- changing it must make at least its own row checker fail.
def toy2Trace : Trace 2 := [(0,(3,0)),(1,(2,0))]
def toy3Trace : Trace 2 := [(0,(1,2)),(1,(2,0))]
def toy3Bad : Trace 2 := [(0,(0,1)),(1,(2,0))]

theorem toy2_row0 : rowCheck 2 toy2Trace 0 (3,0) = true := by decide
theorem toy2_row1 : rowCheck 2 toy2Trace 1 (1,0) = true := by decide
theorem toy3_row0 : rowCheck 3 toy3Trace 0 (1,2) = true := by decide
theorem toy3_row1 : rowCheck 3 toy3Trace 1 (0,3) = true := by decide
theorem toy3_reject_tampered_pivot : rowCheck 3 toy3Bad 0 (1,2) = false := by decide

#print axioms toy2_row0
#print axioms toy2_row1
#print axioms toy3_row0
#print axioms toy3_row1
#print axioms toy3_reject_tampered_pivot
end WST.Hodge.PackedRowTrace

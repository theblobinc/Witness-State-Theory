import Mathlib

/-! Executable, packed, deterministic full-minor replay. This checks
literal row data, not a hash or asserted rank. HodgePackedTernary supplies
the bitplane lemma; connection to the typed row-operation interpreter
and full generated kernel runs still require qualification. -/
namespace WST.Hodge.PackedReplay
abbrev Row (n : Nat) := BitVec n × BitVec n
abbrev Rows (n : Nat) := Array (Row n)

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

def pivot {n : Nat} (p : Nat) (a : Rows n) (j : Nat) : Option (Rows n) :=
  let row := a[j]!
  let v := coeff row j
  if v == 0 || decide (v ≥ p) then none else
    let pr := scale v row
    some (Array.ofFn (fun i : Fin n =>
      if i.val = j then pr else
        let r := a[i.val]!
        let c := coeff r j
        plus p r (scale ((p-c)%p) pr)))

def runBlock {n : Nat} (p start : Nat) : Nat → Rows n → Option (Rows n)
  | 0, a => some a
  | count+1, a => (pivot p a start).bind (runBlock p (start+1) count)

theorem runBlock_append {n : Nat} (p start k l : Nat) (a : Rows n) :
    runBlock p start (k+l) a =
      (runBlock p start k a).bind (runBlock p (start+k) l) := by
  induction k generalizing start a with
  | zero => simp [runBlock]
  | succ k ih =>
    rw [Nat.succ_add]
    simp only [runBlock]
    cases h : pivot p a start with
    | none => simp [h]
    | some b =>
      simp only [h, Option.some_bind]
      rw [ih]
      have hs : start + 1 + k = start + (k+1) := by omega
      rw [hs]

def initialOK {n : Nat} (p : Nat) (a : Rows n) : Bool :=
  (p == 2 || p == 3) && a.size == n && a.all (goodRow p)

def identity (n : Nat) : Rows n :=
  Array.ofFn (fun i : Fin n => (BitVec.ofNat n (2^i.val),0))

def replay {n : Nat} (p : Nat) (a : Rows n) : Bool :=
  initialOK p a && runBlock p 0 n a == some (identity n)

def toy2 : Rows 2 := #[(3,0),(1,0)]
def toy3 : Rows 2 := #[(1,2),(2,1)]
-- Different input rows over F3: choose (2,1) and (-1,-1).
def toy3ok : Rows 2 := #[(2,1),(0,3)]

theorem toy2_replay : replay 2 toy2 = true := by decide
theorem toy3_replay : replay 3 toy3ok = true := by decide

#print axioms runBlock_append
#print axioms toy2_replay
#print axioms toy3_replay
end WST.Hodge.PackedReplay

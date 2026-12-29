import Mathlib

/-! Pointwise verification of the actual two-bitplane ternary arithmetic.
The illegal state 11 is rejected by Valid. The equations use exactly the
Boolean formulas implemented by rank_certificate_interpreter.py. -/
namespace WST.Hodge.PackedTernary

abbrev Digit := Bool × Bool

def valid (a : Digit) : Bool := !(a.1 && a.2)
def zeroDigit (a : Digit) : Bool := !(a.1 || a.2)
def value (a : Digit) : ZMod 3 :=
  (if a.1 then 1 else 0) + (if a.2 then 2 else 0)

def addDigit (a b : Digit) : Digit :=
  ((zeroDigit a && b.1) || (a.1 && zeroDigit b) || (a.2 && b.2),
   (zeroDigit a && b.2) || (a.2 && zeroDigit b) || (a.1 && b.1))

def negDigit (a : Digit) : Digit := (a.2,a.1)

theorem valid_add (a b : Digit) (ha : valid a = true)
    (hb : valid b = true) : valid (addDigit a b) = true := by
  rcases a with ⟨a1,a2⟩
  rcases b with ⟨b1,b2⟩
  revert ha hb
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> decide

theorem value_add (a b : Digit) (ha : valid a = true)
    (hb : valid b = true) : value (addDigit a b) = value a + value b := by
  rcases a with ⟨a1,a2⟩
  rcases b with ⟨b1,b2⟩
  revert ha hb
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> decide

theorem valid_neg (a : Digit) (ha : valid a = true) :
    valid (negDigit a) = true := by
  rcases a with ⟨a,b⟩
  revert ha
  cases a <;> cases b <;> decide

theorem value_neg (a : Digit) (ha : valid a = true) :
    value (negDigit a) = -value a := by
  rcases a with ⟨a,b⟩
  revert ha
  cases a <;> cases b <;> decide

abbrev Packed (n : Nat) := BitVec n × BitVec n

def digit {n : Nat} (a : Packed n) (i : Nat) : Digit :=
  (a.1.getLsbD i,a.2.getLsbD i)

def zeroPlane {n : Nat} (a : Packed n) : BitVec n := ~~~(a.1 ||| a.2)

def add {n : Nat} (a b : Packed n) : Packed n :=
  ((zeroPlane a &&& b.1) ||| (a.1 &&& zeroPlane b) ||| (a.2 &&& b.2),
   (zeroPlane a &&& b.2) ||| (a.2 &&& zeroPlane b) ||| (a.1 &&& b.1))

def neg {n : Nat} (a : Packed n) : Packed n := (a.2,a.1)

theorem digit_add {n : Nat} (a b : Packed n) (i : Fin n) :
    digit (add a b) i.val = addDigit (digit a i.val) (digit b i.val) := by
  have hi := i.isLt
  apply Prod.ext <;> simp [digit,add,zeroPlane,addDigit,zeroDigit,hi]

def Valid {n : Nat} (a : Packed n) : Prop :=
  ∀ i : Fin n, valid (digit a i.val) = true

def decode {n : Nat} (a : Packed n) (i : Fin n) : ZMod 3 :=
  value (digit a i.val)

theorem packed_add_valid {n : Nat} (a b : Packed n) (ha : Valid a)
    (hb : Valid b) : Valid (add a b) := by
  intro i
  rw [digit_add]
  exact valid_add _ _ (ha i) (hb i)

theorem packed_add_value {n : Nat} (a b : Packed n) (ha : Valid a)
    (hb : Valid b) (i : Fin n) : decode (add a b) i = decode a i + decode b i := by
  unfold decode
  rw [digit_add]
  exact value_add _ _ (ha i) (hb i)

theorem packed_neg_value {n : Nat} (a : Packed n) (ha : Valid a) (i : Fin n) :
    decode (neg a) i = -decode a i := value_neg _ (ha i)

#print axioms valid_add
#print axioms value_add
#print axioms valid_neg
#print axioms value_neg
#print axioms digit_add
#print axioms packed_add_valid
#print axioms packed_add_value
#print axioms packed_neg_value
end WST.Hodge.PackedTernary

import Init

/-! Finite coefficients for changing the oriented Pham word from
positive to inverse coordinate actions. No singular homology theorem
is assumed or claimed by this module. -/
namespace WST.Hodge.PhamOrientationWords
set_option maxRecDepth 20000
set_option maxHeartbeats 0

def wordSign (w : Nat) : Int :=
  if ((List.range 5).filter (fun i => w.testBit i)).length % 2 = 0 then 1 else -1

def bit (w i : Nat) : Nat := if w.testBit i then 1 else 0

def inverseBit (w i : Nat) : Nat := if w.testBit i then 5 else 0

-- Complementing a word switches its sign since there are five coordinates.
theorem complement_sign : ∀ w : Fin 32,
    wordSign (31-w.val) = -wordSign w.val := by decide

-- Applying the common diagonal translate to an inverse word with
-- complemented mask gives the original positive word.
theorem inverse_translate : ∀ w : Fin 32, ∀ i : Fin 5,
    (1 + inverseBit (31-w.val) i.val) % 6 = bit w.val i.val := by decide

-- The local topology sign for eta*zeta^t: + at eta, - at eta^-1.
def localSign (t : Nat) : Int :=
  if t % 6 = 0 then 1 else if t % 6 = 5 then -1 else 0

theorem root_inverse_sign : ∀ t : Fin 6,
    localSign (5-t.val) = -localSign t.val := by decide

theorem local_norm_zero : ∀ t : Fin 6,
    ((List.range 6).map (fun j => localSign (t.val+j))).sum = 0 := by decide

#print axioms complement_sign
#print axioms inverse_translate
#print axioms root_inverse_sign
#print axioms local_norm_zero
end WST.Hodge.PhamOrientationWords

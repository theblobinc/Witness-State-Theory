import Init

/-! Kernel replay of the 32 signed words of the elementary Pham chain.
Face projection deletes the corresponding phase bit. Norm coefficients
sum over the six shifts of that coordinate. This is arithmetic only:
the actual singular chain and geometric comparison are separate. -/
namespace WST.Hodge.PhamSignedWords

set_option maxRecDepth 20000
set_option maxHeartbeats 0

def signWord (w : Nat) : Int :=
  if ((List.range 5).filter (fun i => w.testBit i)).length % 2 = 0 then 1 else -1

def eraseBit (i w : Nat) : Nat :=
  w % (2^i) + (w / (2^(i+1))) * 2^i

def faceCoeff (i j : Nat) : Int :=
  ((List.range 32).map (fun w => if eraseBit i w = j then signWord w else 0)).sum

def normCoeff (i j k : Nat) : Int :=
  ((List.range 32).map (fun w =>
    if eraseBit i w = j then
      ((List.range 6).map (fun s =>
        if ((if w.testBit i then 1 else 0) + s) % 6 = k
        then signWord w else 0)).sum
    else 0)).sum

theorem face_checks : ∀ i : Fin 5, ∀ j : Fin 16, faceCoeff i.val j.val = 0 := by
  decide

theorem norm_checks : ∀ i : Fin 5, ∀ j : Fin 16, ∀ k : Fin 6,
    normCoeff i.val j.val k.val = 0 := by decide

#print axioms face_checks
#print axioms norm_checks
end WST.Hodge.PhamSignedWords

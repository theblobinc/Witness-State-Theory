/- A dependency-light semantic kernel, not a compiled proof in this distribution.
   The raw ASCII parser is the Python reference. This file models its typed
   decimal carrier and signed magnitude after lexical tokenization. -/
import Std

namespace WSTWire

inductive Status where
  | absent | unknown | invalid
  deriving DecidableEq, Repr

inductive Layer where
  | decoded | encoded
  deriving DecidableEq, Repr

inductive Raw where
  | z (layer : Layer) (negative : Bool) (magnitude : Nat)
  | q (layer : Layer) (negative : Bool) (numerator denominator : Nat)
  | status (value : Status)
  deriving DecidableEq, Repr

-- This is the semantic decimal/decoded magnitude admission rule; the wire
-- bijective offset and lexical canonicality are separate from this predicate.
def signedMagnitudeOK (negative : Bool) (magnitude : Nat) : Bool :=
  !(negative && magnitude == 0)

def admissible : Raw → Bool
  | .z _ negative n => signedMagnitudeOK negative n
  | .q _ negative n d => signedMagnitudeOK negative n && (d != 0) && (Nat.gcd n d == 1)
  | .status _ => true

theorem rejects_negative_zero : admissible (.q .decoded true 0 1) = false := by decide

theorem admits_canonical_zero : admissible (.q .decoded false 0 1) = true := by decide

theorem rejects_reducible_zero : admissible (.q .decoded false 0 2) = false := by decide

theorem status_not_rational (s : Status) (l : Layer) (b : Bool) (n d : Nat) :
    Raw.status s ≠ Raw.q l b n d := by
  intro h
  cases h

-- A small, typed abstract transport identity with no mathematical library.
structure Codec (X C : Type) where
  encode : X → C
  decode : C → X
  inverse : ∀ x, decode (encode x) = x

def liftMap {X Y C D : Type} (e : Codec X C) (f : Codec Y D) (g : X → Y) : C → D :=
  fun c => f.encode (g (e.decode c))

theorem decode_lift {X Y C D : Type} (e : Codec X C) (f : Codec Y D)
    (g : X → Y) (c : C) : f.decode (liftMap e f g c) = g (e.decode c) := by
  exact f.inverse _

end WSTWire
#print axioms WSTWire.rejects_negative_zero
#print axioms WSTWire.admits_canonical_zero
#print axioms WSTWire.rejects_reducible_zero
#print axioms WSTWire.status_not_rational
#print axioms WSTWire.decode_lift

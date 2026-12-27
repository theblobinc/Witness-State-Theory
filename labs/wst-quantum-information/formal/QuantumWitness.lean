import Std
namespace WSQIT
structure Codec (S C : Type) where
  encode : S → C
  decode : C → S
  left_inv : ∀ x, decode (encode x) = x
  right_inv : ∀ c, encode (decode c) = c
def transport {S C : Type} (k : Codec S C) (f : S → S) (c : C) : C :=
  k.encode (f (k.decode c))
theorem transport_sound {S C : Type} (k : Codec S C) (f : S → S) (c : C) :
    k.decode (transport k f c) = f (k.decode c) := by
  exact k.left_inv _
theorem transport_comp {S C : Type} (k : Codec S C) (f g : S → S) (c : C) :
    transport k f (transport k g c) = transport k (fun x => f (g x)) c := by
  simp only [transport, k.left_inv]
theorem equal_state_equal_observable {S Y : Type} (O : S → Y) {a b : S} (h : a = b) :
    O a = O b := congrArg O h
inductive BellPhase where | plus | minus deriving DecidableEq
def localRecord (_ : BellPhase) : Bool := false
def jointXX : BellPhase → Int | .plus => 1 | .minus => -1
theorem local_collision : localRecord .plus = localRecord .minus := rfl
theorem joint_distinction : jointXX .plus ≠ jointXX .minus := by decide
theorem local_not_injective : ¬ (∀ a b : BellPhase, localRecord a = localRecord b → a = b) := by
  intro h
  have e : BellPhase.plus = BellPhase.minus := h BellPhase.plus BellPhase.minus local_collision
  cases e
end WSQIT

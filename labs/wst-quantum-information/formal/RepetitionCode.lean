import Std
namespace WSQIT.Repetition
abbrev Bits := Bool × Bool × Bool
def xor (a b : Bits) : Bits :=
  (Bool.xor a.1 b.1, Bool.xor a.2.1 b.2.1, Bool.xor a.2.2 b.2.2)
def syndrome (a : Bits) : Bool × Bool :=
  (Bool.xor a.1 a.2.1, Bool.xor a.2.1 a.2.2)
inductive Error where | none | first | second | third deriving DecidableEq
def pattern : Error → Bits
  | .none => (false,false,false)
  | .first => (true,false,false)
  | .second => (false,true,false)
  | .third => (false,false,true)
def decode : Bool × Bool → Error
  | (false,false) => .none
  | (true,false) => .first
  | (true,true) => .second
  | (false,true) => .third
theorem syndrome_inverse (e : Error) : decode (syndrome (pattern e)) = e := by
  cases e <;> decide
def encode (b : Bool) : Bits := (b,b,b)
theorem recovery (b : Bool) (e : Error) :
    xor (xor (encode b) (pattern e))
      (pattern (decode (syndrome (xor (encode b) (pattern e))))) = encode b := by
  cases b <;> cases e <;> decide
theorem double_error_ambiguity :
    syndrome (true,true,false) = syndrome (pattern .third) := by decide
end WSQIT.Repetition

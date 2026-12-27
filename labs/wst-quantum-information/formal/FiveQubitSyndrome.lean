import Std
namespace WSQIT.FiveQubit
-- Syndrome bits computed by anticommutation with XZZXI, IXZZX, XIXZZ, ZXIXZ.
-- Explicit finite table in site-major X,Y,Z order; the executable suite
-- independently verifies the actual Pauli matrices and this code's recovery.
inductive Err where
  | none | x0 | y0 | z0 | x1 | y1 | z1 | x2 | y2 | z2
  | x3 | y3 | z3 | x4 | y4 | z4
  deriving DecidableEq
def bits (e : Err) : Nat :=
  match e with
  | .none => 0
  | .x0 => 1 | .y0 => 11 | .z0 => 10
  | .x1 => 8 | .y1 => 13 | .z1 => 5
  | .x2 => 12 | .y2 => 14 | .z2 => 2
  | .x3 => 6 | .y3 => 15 | .z3 => 9
  | .x4 => 3 | .y4 => 7 | .z4 => 4
theorem syndrome_injective (a b : Err) : bits a = bits b → a = b := by
  cases a <;> cases b <;> decide
theorem syndrome_range (a : Err) : bits a < 16 := by
  cases a <;> decide
end WSQIT.FiveQubit

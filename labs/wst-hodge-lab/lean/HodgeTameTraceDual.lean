import HodgeTameLocalDFT

/-! Exact F4 trace-dual coordinate bridge for the published binary
multiplication matrices. The bit order is (1,omega): bit 0 is the
constant coefficient, bit 1 the omega coefficient. -/
namespace HodgeTameTraceDual
open HodgeTameLocalDFT

def frob (x : Fin 4) : Fin 4 := mul4 x x
def trace (x : Fin 4) : Fin 4 := add4 x (frob x)
def basis (j : Fin 2) : Fin 4 := f4 (2^j.val)
def dual (i : Fin 2) : Fin 4 := if i.val = 0 then f4 3 else f4 1
def bit (i : Fin 2) (x : Fin 4) : Fin 4 := f4 (x.val / (2^i.val) % 2)

theorem trace_ground : ∀ x : Fin 4, trace x = f4 0 ∨ trace x = f4 1 := by decide
theorem trace_fixed : ∀ x : Fin 4, frob (trace x) = trace x := by decide
theorem fixed_ground : ∀ x : Fin 4, frob x = x → x = f4 0 ∨ x = f4 1 := by decide
theorem trace_add : ∀ x y : Fin 4, trace (add4 x y) = add4 (trace x) (trace y) := by decide
theorem frob_mul : ∀ x y : Fin 4, frob (mul4 x y) = mul4 (frob x) (frob y) := by decide
theorem trace_expand : ∀ d x : Fin 4,
    trace (mul4 d x) = add4 (mul4 d x) (mul4 (frob d) (frob x)) := by decide
theorem trace_ground_mul : ∀ d x : Fin 4, frob x = x →
    trace (mul4 d x) = mul4 (trace d) x := by decide

theorem dual_basis : ∀ i j : Fin 2,
    trace (mul4 (dual i) (basis j)) = if i = j then f4 1 else f4 0 := by decide
theorem trace_coordinate : ∀ i : Fin 2, ∀ x : Fin 4,
    trace (mul4 (dual i) x) = bit i x := by decide

-- Precisely the published block A(x)_{ij}, not a transpose of A(x).
theorem multiplication_entry : ∀ i j : Fin 2, ∀ x : Fin 4,
    trace (mul4 (basis j) (mul4 (dual i) x)) = bit i (mul4 x (basis j)) := by decide

-- Pair of ground-valued orbit combinations; in a nontrivial orbit its
-- coefficient functions are trace(d_i * characterCoefficient).
theorem dual_zero : ∀ x : Fin 4, trace (mul4 (dual 0) x) =
    add4 (mul4 (f4 3) x) (mul4 (f4 2) (frob x)) := by decide
theorem dual_one : ∀ x : Fin 4, trace (mul4 (dual 1) x) =
    add4 x (frob x) := by decide

-- The ground-field multiplication matrix columns determine x, and two
-- independent F2 coefficients determine a coefficient in the F4 basis.
theorem bit_reconstruct : ∀ x : Fin 4,
    add4 (bit 0 x) (mul4 (basis 1) (bit 1 x)) = x := by decide
theorem coefficient_injective : ∀ a b c d : Fin 2,
    add4 (f4 a.val) (mul4 (basis 1) (f4 b.val)) =
    add4 (f4 c.val) (mul4 (basis 1) (f4 d.val)) → a = c ∧ b = d := by decide

-- One-axis separation identity for a trace-dual combination. At a
-- nontrivial a, the two isolated frequencies are a and 2a; the a=0
-- orbit is dealt with independently (normalization 3=1 in F4).
theorem trace_character : ∀ (a b : Fin 3) (i : Fin 2), a ≠ 0 →
    forward4 (fun t => trace (mul4 (dual i) (root4 (a.val*t.val)))) b =
      if b = a then dual i else if b = f3 (2*a.val) then frob (dual i) else f4 0 := by decide

#print axioms trace_ground
#print axioms trace_fixed
#print axioms fixed_ground
#print axioms trace_add
#print axioms frob_mul
#print axioms trace_expand
#print axioms trace_ground_mul
#print axioms dual_basis
#print axioms trace_coordinate
#print axioms multiplication_entry
#print axioms dual_zero
#print axioms dual_one
#print axioms bit_reconstruct
#print axioms coefficient_injective
#print axioms trace_character
end HodgeTameTraceDual

/-
Step 454: Lie invariant witnesses, F2 layer (adopted directive B.8
successor). Core Lean 4.35.0 only; no Mathlib, no custom axioms.
Model: vectors over F2 as Bool triples (E, F, H components); the bracket
is the mod-2 sl2 table, which equals the Heisenberg table over F2:
[x,y]_H = x_E*y_F XOR x_F*y_E, all other components 0. Theorems are by
finite case analysis (decide) over the 8 vectors: H is central, every
bracket lies in the H-line (derived algebra inside span H), and E is
not central (its bracket with F is H). The engine verifies the same
facts by exact F_p linear algebra (results/step454_lie_invariants.json).
-/

namespace DuoProj454

abbrev V := Bool × Bool × Bool

def br (x y : V) : V :=
  (false, false, (x.1 && y.2.1) != (x.2.1 && y.1))

def Hvec : V := (false, false, true)
def Evec : V := (true, false, false)
def Fvec : V := (false, true, false)

theorem H_central_left : forall x : V, br Hvec x = (false, false, false) := by
  intro x
  obtain ⟨a, b, c⟩ := x
  cases a <;> cases b <;> cases c <;> rfl
theorem H_central_right : forall x : V, br x Hvec = (false, false, false) := by
  intro x
  obtain ⟨a, b, c⟩ := x
  cases a <;> cases b <;> cases c <;> rfl
theorem bracket_in_H_line : forall x y : V,
    (br x y).1 = false ∧ (br x y).2.1 = false := by
  intro x y
  obtain ⟨a, b, c⟩ := x
  obtain ⟨d, e, f⟩ := y
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    exact ⟨rfl, rfl⟩
theorem E_not_central : br Evec Fvec = Hvec := rfl
theorem bracket_self_zero : forall x : V, br x x = (false, false, false) := by
  intro x
  obtain ⟨a, b, c⟩ := x
  cases a <;> cases b <;> cases c <;> rfl

end DuoProj454

#print axioms DuoProj454.H_central_left
#print axioms DuoProj454.H_central_right
#print axioms DuoProj454.bracket_in_H_line
#print axioms DuoProj454.E_not_central
#print axioms DuoProj454.bracket_self_zero

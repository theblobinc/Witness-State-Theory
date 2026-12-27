import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

/-! Modular nonvanishing bridge. The concrete large elimination is checked
externally by the Python witness; the kernel candidate does not claim to
derive the numerical determinant of that matrix. -/
namespace WST.Hodge.ModularRank

variable {R S : Type*} [CommRing R] [CommRing S]
variable {n : Type*} [Fintype n] [DecidableEq n]

theorem nonzero_det_of_map_nonzero (f : R →+* S) (A : Matrix n n R)
    (h : f (A.det) ≠ 0) : A.det ≠ 0 := by
  intro hzero
  apply h
  rw [hzero, map_zero]

-- A reduction homomorphism may have a kernel; injectivity is not required.
theorem nonzero_det_of_matrix_reduction (f : R →+* S) (A : Matrix n n R)
    (h : (f.mapMatrix A).det ≠ 0) : A.det ≠ 0 := by
  apply nonzero_det_of_map_nonzero f A
  rw [RingHom.map_det]
  exact h

theorem mu_relation : (8 : ZMod 109)^4 - 8^2 + 1 = 0 := by decide
theorem cube_relation : (57 : ZMod 109)^3 = 2 := by decide
theorem zeta_relation : (64 : ZMod 109)^6 = 1 ∧
    (64 : ZMod 109)^3 ≠ 1 ∧ (64 : ZMod 109)^2 ≠ 1 := by decide
theorem certificate_residues_nonzero :
    (74 : ZMod 109) ≠ 0 ∧ (62 : ZMod 109) ≠ 0 ∧
    (101 : ZMod 109) ≠ 0 ∧ (61 : ZMod 109) ≠ 0 := by decide

#print axioms nonzero_det_of_map_nonzero
#print axioms nonzero_det_of_matrix_reduction
#print axioms mu_relation
#print axioms cube_relation
#print axioms zeta_relation
#print axioms certificate_residues_nonzero
end WST.Hodge.ModularRank

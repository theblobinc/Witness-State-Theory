import HodgePackedInputBinding
import HodgePackedZModBridge
import HodgeDeterminantAnnihilator
import Mathlib.Tactic.NormNum

/-! Exact integer-to-finite-field bridge. The evaluation map and actual
cycle-class formula still need geometric construction. -/
namespace WST.Hodge.PackedIntegerEndpoint
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
open WST.Hodge.PackedTraceModularSound WST.Hodge.PackedZModBridge
open WST.Hodge.DeterminantAnnihilator WST.Hodge.PackedInputBinding

-- An entrywise exact remainder proof (including sharded literal input
-- certificates) is sufficient. No need to recheck an entire matrix at once.
theorem integer_input_cast_of_remainders {n p : Nat}
    (M : Matrix (Fin n) (Fin n) ℤ) (a : Family n)
    (remainders : ∀ i j : Fin n, M i j % (p : Int) =
      (coeff (a i) j.val : Int)) :
    ∀ i j, (M i j : ZMod p) = decoded a i j := by
  intro i j
  have hr := remainders i j
  change (M i j : ZMod p) = (coeff (a i) j.val : ZMod p)
  calc
    _ = ((M i j % (p : ℤ) : ℤ) : ZMod p) := (ZMod.intCast_mod (M i j) p).symm
    _ = ((coeff (a i) j.val : ℤ) : ZMod p) :=
      congrArg (fun z : ℤ => (z : ZMod p)) hr
    _ = _ := by simp

-- A literal exact-integer matrix check is one way of obtaining the
-- remainder premise; it does not identify the matrix geometrically.
theorem checked_integer_input_cast {n p : Nat}
    (M : Matrix (Fin n) (Fin n) ℤ) (a : Family n)
    (checked : integerMatrixCheck p (fun i j => M i j) a = true) :
    ∀ i j, (M i j : ZMod p) = decoded a i j :=
  integer_input_cast_of_remainders M a
    (integerMatrixCheck_sound (fun i j => M i j) a checked)

theorem integer_det_cast_ne_zero {n p : Nat} [Fact p.Prime]
    (hp : p=2 ∨ p=3) (trace : Trace n) (a : Family n)
    (h : ∀ i, rowCheck p trace i (a i) = true)
    (M : Matrix (Fin n) (Fin n) ℤ)
    (input : ∀ i j, (M i j : ZMod p) = decoded a i j) :
    (M.det : ZMod p) ≠ 0 := by
  have eq : M.map (fun x : ℤ => (x : ZMod p)) = decoded a := by
    ext i j
    exact input i j
  rw [Int.cast_det, eq]
  exact decoded_det_ne_zero hp trace a h

theorem residue_two (d : ℤ) (h : (d : ZMod 2) ≠ 0) :
    ∃ t : ℤ, d = 1-2*t := by
  have hn : d % 2 ≠ 0 := by
    intro hz
    apply h
    calc
      (d : ZMod 2) = ((d % 2 : ℤ) : ZMod 2) := (ZMod.intCast_mod d 2).symm
      _ = 0 := by rw [hz]; simp
  exact ⟨-(d/2), by omega⟩

theorem residue_three (d : ℤ) (h : (d : ZMod 3) ≠ 0) :
    ∃ t : ℤ, d = 1-3*t ∨ d = 2-3*t := by
  have hn : d % 3 ≠ 0 := by
    intro hz
    apply h
    calc
      (d : ZMod 3) = ((d % 3 : ℤ) : ZMod 3) := (ZMod.intCast_mod d 3).symm
      _ = 0 := by rw [hz]; simp
  refine ⟨-(d/3), ?_⟩
  omega

-- No assertion about a literal value of either determinant. Nonzero
-- reduction provides the exact residue witness required for closure.
theorem close_from_casts {A : Type*} [AddCommGroup A] (L : AddSubgroup A)
    (D2 D3 : ℤ) (h2 : Annihilates L D2) (h3 : Annihilates L D3)
    (nz2 : (D2 : ZMod 2) ≠ 0) (nz3 : (D3 : ZMod 3) ≠ 0)
    (kill : Annihilates L 20155392) : L = ⊤ := by
  obtain ⟨t2,c2⟩ := residue_two D2 nz2
  obtain ⟨t3,c3⟩ := residue_three D3 nz3
  exact sextic_close_nonzero_residue L D2 D3 t2 t3 h2 h3 c2 c3 kill

-- End-to-end conditional arithmetic endpoint. The two evaluation maps
-- may select different coordinate sets. Both must be injective on the
-- actual integral Hodge lattice. Input rows are cycles, hence transpose.
theorem close_from_checked_minors {A : Type*} [AddCommGroup A] {n : Nat}
    (L : AddSubgroup A) (M2 M3 : Matrix (Fin n) (Fin n) ℤ)
    (B2 B3 : (Fin n → ℤ) →+ A) (e2 e3 : A →+ (Fin n → ℤ))
    (he2 : Function.Injective e2) (he3 : Function.Injective e3)
    (hB2 : ∀ c, B2 c ∈ L) (hB3 : ∀ c, B3 c ∈ L)
    (eval2 : ∀ c, e2 (B2 c) = M2.transpose.mulVec c)
    (eval3 : ∀ c, e3 (B3 c) = M3.transpose.mulVec c)
    (a2 a3 : Family n) (trace2 trace3 : Trace n)
    (check2 : ∀ i, rowCheck 2 trace2 i (a2 i) = true)
    (check3 : ∀ i, rowCheck 3 trace3 i (a3 i) = true)
    (input2 : ∀ i j, (M2 i j : ZMod 2) = decoded a2 i j)
    (input3 : ∀ i j, (M3 i j : ZMod 3) = decoded a3 i j)
    (kill : Annihilates L 20155392) : L = ⊤ := by
  letI : Fact (Nat.Prime 2) := ⟨by decide⟩
  letI : Fact (Nat.Prime 3) := ⟨by decide⟩
  have det2 := det_annihilates_cycle_rows L M2 B2 e2 he2 hB2 eval2
  have det3 := det_annihilates_cycle_rows L M3 B3 e3 he3 hB3 eval3
  have nz2 := integer_det_cast_ne_zero (p:=2) (Or.inl rfl) trace2 a2 check2 M2 input2
  have nz3 := integer_det_cast_ne_zero (p:=3) (Or.inr rfl) trace3 a3 check3 M3 input3
  exact close_from_casts L M2.det M3.det det2 det3 nz2 nz3 kill

#print axioms integer_input_cast_of_remainders
#print axioms checked_integer_input_cast
#print axioms close_from_checked_minors
#print axioms integer_det_cast_ne_zero
#print axioms residue_two
#print axioms residue_three
#print axioms close_from_casts
end WST.Hodge.PackedIntegerEndpoint

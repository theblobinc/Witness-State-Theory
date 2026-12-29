import Mathlib

/-!
# Hodge geometric bridge: algebraic entry point and explicit OMA interface

This file deliberately separates three layers:

1. An exact non-Fermat algebraic control: a mixed cubic fourfold contains a
   projective plane, witnessed by explicit homogeneous ideal membership and
   nonvanishing of its three restricted normal quadratic terms.
2. The reverse Segre-product implication: an already-existing support of
   dimension <= j with a nonzero pairing gives a support of dimension <= j+1
   in the product with P¹ and preserves the pairing after normalizing the
   P¹ evaluation to 1.
3. The still-open forward geometric bridge: a candidate surface has to be
   mapped properly and algebraically into X × P¹, meet the support bound, have
   its actual cycle class identified, and give the prescribed nonzero
   Alexander–Whitney/product pairing. These are stored as explicit fields;
   this file does not manufacture those fields from a Kalmár surface.

No `sorry`, `native_decide`, or user axiom is used. This is a scaffold plus a
concrete algebraic control, not a proof of the Hodge conjecture or of the
forward OMA leaf.
-/

set_option autoImplicit false

namespace HodgeGeometricBridge

/-! ## 1. A concrete non-Fermat plane inside a mixed cubic fourfold -/

abbrev Poly6 := MvPolynomial (Fin 6) ℚ

def X6 (i : Fin 6) : Poly6 := MvPolynomial.X i

def normalQ0 : Poly6 := X6 0 ^ 2 + X6 3 ^ 2
def normalQ1 : Poly6 := X6 1 ^ 2 + X6 4 ^ 2 + X6 0 * X6 5
def normalQ2 : Poly6 := X6 2 ^ 2 + X6 5 ^ 2

/-- The non-Fermat cubic, written in a form exposing the plane ideal. -/
def mixedCubic : Poly6 :=
  X6 3 * normalQ0 + X6 4 * normalQ1 + X6 5 * normalQ2

/-- The candidate plane is defined by x₃=x₄=x₅=0. -/
def mixedPlaneIdeal : Ideal Poly6 :=
  Ideal.span ({X6 3, X6 4, X6 5} : Set Poly6)

theorem mixedCubic_expanded :
    mixedCubic =
      X6 0 ^ 2 * X6 3 + X6 1 ^ 2 * X6 4 + X6 2 ^ 2 * X6 5 +
      X6 3 ^ 3 + X6 4 ^ 3 + X6 5 ^ 3 + X6 0 * X6 4 * X6 5 := by
  simp [mixedCubic, normalQ0, normalQ1, normalQ2]
  ring

/-- Scheme-theoretic containment: the cubic equation belongs to the plane ideal. -/
theorem mixedCubic_mem_planeIdeal : mixedCubic ∈ mixedPlaneIdeal := by
  have hx3 : X6 3 ∈ mixedPlaneIdeal := by
    apply Ideal.subset_span
    simp [mixedPlaneIdeal, X6]
  have hx4 : X6 4 ∈ mixedPlaneIdeal := by
    apply Ideal.subset_span
    simp [mixedPlaneIdeal, X6]
  have hx5 : X6 5 ∈ mixedPlaneIdeal := by
    apply Ideal.subset_span
    simp [mixedPlaneIdeal, X6]
  have h3 : X6 3 * normalQ0 ∈ mixedPlaneIdeal := by
    simpa [mul_comm] using mixedPlaneIdeal.mul_mem_left normalQ0 hx3
  have h4 : X6 4 * normalQ1 ∈ mixedPlaneIdeal := by
    simpa [mul_comm] using mixedPlaneIdeal.mul_mem_left normalQ1 hx4
  have h5 : X6 5 * normalQ2 ∈ mixedPlaneIdeal := by
    simpa [mul_comm] using mixedPlaneIdeal.mul_mem_left normalQ2 hx5
  change X6 3 * normalQ0 + X6 4 * normalQ1 + X6 5 * normalQ2 ∈ mixedPlaneIdeal
  exact mixedPlaneIdeal.add_mem (mixedPlaneIdeal.add_mem h3 h4) h5

/-- In an integral domain, a nonzero projective coordinate triple has a
    nonzero restricted normal-gradient component. On the plane the normal
    terms are (x₀²,x₁²,x₂²). -/
theorem normal_squares_nonzero_of_nonzero_triple
    {K : Type*} [CommRing K] [NoZeroDivisors K]
    (a b c : K) (h : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) :
    a ^ 2 ≠ 0 ∨ b ^ 2 ≠ 0 ∨ c ^ 2 ≠ 0 := by
  have square_ne (x : K) (hx : x ≠ 0) : x ^ 2 ≠ 0 := by
    intro hsq
    have hmul : x * x = 0 := by simpa [pow_two] using hsq
    rcases mul_eq_zero.mp hmul with hzero | hzero
    · exact hx hzero
    · exact hx hzero
  rcases h with ha | hb | hc
  · exact Or.inl (square_ne a ha)
  · exact Or.inr (Or.inl (square_ne b hb))
  · exact Or.inr (Or.inr (square_ne c hc))

/-! ## 2. The reverse product construction Z × P¹

This direction is useful as a regression/control: it assumes that the lower
support Z ⊂ X is already available. It does not solve the forward leaf, which
must construct the required family from the original Hodge class.
-/

/-- A lower-support cycle and its already-certified nonzero target pairing. -/
structure LoweredCycleWitness (j : ℕ) where
  supportDimension : ℕ
  supportDimension_le : supportDimension ≤ j
  targetPairing : ℚ
  targetPairing_ne_zero : targetPairing ≠ 0

/-- The product with P¹, with the dimension and normalized product evaluation
    made explicit. `supportDimension` records dim(Z)+1. -/
structure SegreProductWitness (j : ℕ) (w : LoweredCycleWitness j) where
  supportDimension : ℕ
  supportDimension_le : supportDimension ≤ j + 1
  projectiveLineEvaluation : ℚ
  projectiveLineEvaluation_eq_one : projectiveLineEvaluation = 1
  awEvaluation : ℚ
  awEvaluation_eq_product :
    awEvaluation = projectiveLineEvaluation * w.targetPairing
  awEvaluation_ne_zero : awEvaluation ≠ 0

def liftLoweredCycleToSegre (j : ℕ) (w : LoweredCycleWitness j) :
    SegreProductWitness j w where
  supportDimension := w.supportDimension + 1
  supportDimension_le := by omega
  projectiveLineEvaluation := 1
  projectiveLineEvaluation_eq_one := rfl
  awEvaluation := w.targetPairing
  awEvaluation_eq_product := by simp
  awEvaluation_ne_zero := w.targetPairing_ne_zero

theorem reverse_product_preserves_pairing (j : ℕ) (w : LoweredCycleWitness j) :
    (liftLoweredCycleToSegre j w).awEvaluation ≠ 0 :=
  (liftLoweredCycleToSegre j w).awEvaluation_ne_zero

theorem reverse_product_meets_support_bound (j : ℕ) (w : LoweredCycleWitness j) :
    (liftLoweredCycleToSegre j w).supportDimension ≤ j + 1 :=
  (liftLoweredCycleToSegre j w).supportDimension_le

/-! ## 3. The forward bridge is a typed obligation, not an assumed theorem -/

/-- Data which must be supplied to turn a source candidate (for example a
    Kalmár K3) into the actual OMA family witness. Each proposition is
    intentionally a field so that no candidate can pass merely because its
    equation or tangent fields look promising. -/
structure ForwardOMAGeometricBridge (j : ℕ) where
  sourceProjective : Prop
  sourceProjective_certified : sourceProjective
  sourceSmooth : Prop
  sourceSmooth_certified : sourceSmooth
  properAlgebraicMapToTarget : Prop
  map_certified : properAlgebraicMapToTarget
  targetSupportDimension : ℕ
  targetSupportDimension_le : targetSupportDimension ≤ j + 1
  actualCycleClassRealized : Prop
  cycle_class_certified : actualCycleClassRealized
  awPairing : ℚ
  awPairing_ne_zero : awPairing ≠ 0

theorem forward_bridge_has_required_support_and_pairing
    (j : ℕ) (B : ForwardOMAGeometricBridge j) :
    B.targetSupportDimension ≤ j + 1 ∧ B.awPairing ≠ 0 :=
  ⟨B.targetSupportDimension_le, B.awPairing_ne_zero⟩

/-! ## 4. Uniform positive exclusion barriers

This is the exact shape required for a global exclusion: the same positive
lower bound must hold over every admissible candidate, including all
projective charts and boundary/infinity cases.
-/

structure UniformGapCertificate (S : Type*) where
  admissible : S → Prop
  defect : S → ℝ
  gap : ℝ
  gap_pos : 0 < gap
  lower_bound : ∀ s, admissible s → gap ≤ defect s

theorem uniform_gap_excludes_zero {S : Type*} (C : UniformGapCertificate S)
    (s : S) (hs : C.admissible s) : C.defect s ≠ 0 := by
  intro hz
  have hlow := C.lower_bound s hs
  rw [hz] at hlow
  linarith

/-! ## 5. Kalmár first-jet asymmetry is an exact coefficient obstruction -/

theorem kalmar_first_jet_breaks_swap (p q : ℕ)
    (hp : 1 < p) (hq : 1 < q) (hpq : p ≠ q) :
    (p - 1, q - 1) ≠ (q - 1, p - 1) := by
  intro h
  have hfirst := congrArg Prod.fst h
  omega

end HodgeGeometricBridge

#print axioms HodgeGeometricBridge.mixedCubic_expanded
#print axioms HodgeGeometricBridge.mixedCubic_mem_planeIdeal
#print axioms HodgeGeometricBridge.normal_squares_nonzero_of_nonzero_triple
#print axioms HodgeGeometricBridge.reverse_product_preserves_pairing
#print axioms HodgeGeometricBridge.reverse_product_meets_support_bound
#print axioms HodgeGeometricBridge.forward_bridge_has_required_support_and_pairing
#print axioms HodgeGeometricBridge.uniform_gap_excludes_zero
#print axioms HodgeGeometricBridge.kalmar_first_jet_breaks_swap

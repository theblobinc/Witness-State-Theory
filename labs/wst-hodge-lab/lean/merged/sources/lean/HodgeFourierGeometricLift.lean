import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Pi

/-!
Integral reconstruction from cyclotomic Fourier coefficients. A retraction
of the integral scalar embedding need only be additive; no ring
homomorphism from the cyclotomic ring to Z is asserted. The geometric
orbit cycles and period comparison remain explicit inputs.
-/
namespace WST.Hodge.FourierGeometricLift
open scoped BigOperators

variable {S : Type*} [CommRing S]

theorem retract_mul_int (rho : S →+ ℤ) (x : S) (n : ℤ) :
    rho (x * (n : S)) = rho x * n := by
  rw [mul_comm x, ← zsmul_eq_mul, map_zsmul, zsmul_eq_mul, mul_comm]
  simp

variable {T G C A : Type*} [Fintype T] [AddCommGroup C] [AddCommGroup A]

noncomputable def representative (rho : S →+ ℤ) (z : T → C) (q : T → S) : C :=
  ∑ t, rho (q t) • z t

theorem representative_profile
    (rho : S →+ ℤ) (z : T → C) (q : T → S)
    (cl : C →+ A) (ev : A →+ (G → ℤ)) (g : G) :
    ev (cl (representative rho z q)) g =
      ∑ t, rho (q t) * ev (cl (z t)) g := by
  unfold representative
  simp [map_sum, map_zsmul, zsmul_eq_mul]

/-- A coefficient identity in the integral extension ring yields an
integer signed cycle, with no division and no rational Galois averaging. -/
theorem integral_profile_lift
    (rho : S →+ ℤ) (rho_int : ∀ n : ℤ, rho (n : S) = n)
    (z : T → C) (q : T → S) (cl : C →+ A) (ev : A →+ (G → ℤ))
    (a : A) (m : ℤ)
    (identity : ∀ g : G,
      (∑ t, q t * (ev (cl (z t)) g : S)) = ((m * ev a g : ℤ) : S)) :
    ev (cl (representative rho z q)) = m • ev a := by
  funext g
  rw [representative_profile]
  have h := congrArg rho (identity g)
  rw [map_sum] at h
  simp only [retract_mul_int, rho_int] at h
  simpa [Pi.smul_apply, zsmul_eq_mul] using h

/-- A primitive profile determines an integral class up to an integral
multiple of the actual hyperplane cycle, when the geometric kernel
identification is supplied. The correction is an integer cycle. -/
theorem corrected_cycle
    (rho : S →+ ℤ) (rho_int : ∀ n : ℤ, rho (n : S) = n)
    (z : T → C) (q : T → S) (cl : C →+ A) (ev : A →+ (G → ℤ))
    (a : A) (m : ℤ) (hyper : C)
    (identity : ∀ g : G,
      (∑ t, q t * (ev (cl (z t)) g : S)) = ((m * ev a g : ℤ) : S))
    (kernel : ∀ x : A, ev x = 0 → ∃ k : ℤ, x = k • cl hyper) :
    ∃ cyc : C, cl cyc = m • a := by
  have hp := integral_profile_lift rho rho_int z q cl ev a m identity
  have hk : ev (m • a - cl (representative rho z q)) = 0 := by
    rw [map_sub, map_zsmul, hp, sub_self]
  obtain ⟨k, hk'⟩ := kernel _ hk
  refine ⟨representative rho z q + k • hyper, ?_⟩
  rw [map_add, map_zsmul, ← hk']
  abel

/-- In an integral lattice embedded in a rational vector space, rational
collinearity with a hyperplane class becomes integral collinearity if
there is an integral evaluation on that hyperplane equal to one. -/
theorem primitive_kernel_integral
    {V : Type*} [AddCommGroup V] [Module ℚ V]
    (inc : A →+ V) (hinj : Function.Injective inc)
    (p : A →+ ℤ) (pQ : V →ₗ[ℚ] ℚ)
    (compat : ∀ x : A, pQ (inc x) = (p x : ℚ))
    (h x : A) (hplane : p h = 1)
    (q : ℚ) (line : inc x = q • inc h) :
    x = p x • h := by
  have hq : (p x : ℚ) = q := by
    have hh := congrArg pQ line
    rw [map_smul, compat, compat, hplane, Int.cast_one, smul_eq_mul, mul_one] at hh
    exact hh
  apply hinj
  rw [map_zsmul, line, ← hq, Int.cast_smul_eq_zsmul]

#print axioms retract_mul_int
#print axioms representative_profile
#print axioms integral_profile_lift
#print axioms corrected_cycle
#print axioms primitive_kernel_integral
end WST.Hodge.FourierGeometricLift

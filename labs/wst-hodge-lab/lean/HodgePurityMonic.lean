import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.RingTheory.Regular.IsSMulRegular

/-!
# Hodge purity, scheme layer 1: monic polynomials are regular

Source: lab tree `docs/CYCLE_PURITY.md` §1 (classical argument, verified
at the text level Dec 27, 2026). The first step of that argument is:

> For any commutative ring `A` and monic polynomial `p`, `p` is a
> nonzerodivisor in `A[T]` even when `A` has zero divisors (compare the
> top coefficient).

This module formalizes that step in the form the regular-sequence API
(`RingTheory.Sequence.IsRegular`) consumes: `IsSMulRegular`. Mathlib
already carries the nonzerodivisor fact itself
(`Polynomial.Monic.mem_nonZeroDivisors`,
Mathlib/Algebra/Polynomial/RingDivision.lean); what is proved here is
the conversion into `IsSMulRegular` form, plus the coefficientwise
lifting of regularity along `C : B → Polynomial B` used by the
triangular assembly in `HodgePuritySequence`.

Status: no `sorry`; see `docs/LEAN-PURITY-FORMALIZATION-20261231.md`.
-/

open Polynomial

namespace WST.Hodge.Purity

variable {A : Type*} [CommRing A]

/-- Conversion: an element of a commutative ring whose multiplication
map is injective is `IsSMulRegular` on the ring as a module over
itself. -/
theorem isSMulRegular_of_mul_injective {R : Type*} [CommRing R] {a : R}
    (h : Function.Injective (a * ·)) : IsSMulRegular R a := by
  intro x y hxy
  apply h
  simpa [smul_eq_mul] using hxy

/-- A monic polynomial is a nonzerodivisor in `A[T]` over **any**
commutative base ring `A` (CYCLE_PURITY.md §1, first step), in
`IsSMulRegular` form: multiplication by `p` on `A[T]` is injective.
The nonzerodivisor content is Mathlib's
`Polynomial.Monic.mem_nonZeroDivisors`, whose statement already gives
both multiplication orders directly. -/
theorem Monic.isSMulRegular_self {p : Polynomial A} (hp : p.Monic) :
    IsSMulRegular (Polynomial A) p := by
  apply isSMulRegular_of_mul_injective
  intro x y hxy
  have hmem := (mem_nonZeroDivisors_iff.mp hp.mem_nonZeroDivisors).1
  by_contra hne
  have hxy' : p * x = p * y := hxy
  have h0 : p * (x - y) = 0 := by rw [mul_sub, hxy', sub_self]
  exact sub_ne_zero.mpr hne (hmem _ h0)

/-- Regularity lifts along `C`: if `a` is regular on a commutative
ring `B`, then the constant polynomial `C a` is regular on
`Polynomial B`. Coefficientwise: `(C a * q).coeff n = a * q.coeff n`.
This is the coefficient half of steps 2 and 3 of the triangular
presentation, where earlier equations sit inside later coefficient
rings. -/
theorem isSMulRegular_C_of_isSMulRegular {B : Type*} [CommRing B] {a : B}
    (ha : IsSMulRegular B a) : IsSMulRegular (Polynomial B) (C a) := by
  apply isSMulRegular_of_mul_injective
  intro x y hxy
  ext n
  have h := congrArg (fun q : Polynomial B => q.coeff n) hxy
  simp only [coeff_C_mul] at h
  have h2 : a • x.coeff n = a • y.coeff n := by rwa [smul_eq_mul, smul_eq_mul]
  exact ha h2

/-- Iterated form used by the seed presentations: regularity of `p₁`
in `A[T]` lifts to regularity of the doubly constant polynomial
`C (C p₁)` in `A[T][T][T]`. -/
theorem isSMulRegular_C_C_of_isSMulRegular {B : Type*} [CommRing B]
    {p : Polynomial B} (hp : IsSMulRegular (Polynomial B) p) :
    IsSMulRegular (Polynomial (Polynomial (Polynomial B))) (C (C p)) :=
  isSMulRegular_C_of_isSMulRegular (isSMulRegular_C_of_isSMulRegular hp)

end WST.Hodge.Purity

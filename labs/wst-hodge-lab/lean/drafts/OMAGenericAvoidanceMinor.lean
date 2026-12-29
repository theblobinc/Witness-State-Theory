import Mathlib
open scoped BigOperators
namespace WST.Hodge.OMA
open Matrix

/-- A nonzero polynomial determinant gives an open family of injective
coefficient matrices. The pure-power coordinates detect the zero point.
Construction of the matrix from a homogeneous ideal is separate. -/
theorem generic_minor_avoids {K : Type*} [Field K]
    {T I J : Type*} [Fintype I] [DecidableEq I]
    (M : Matrix I I (MvPolynomial T K)) (L₀ : T → K)
    (h₀ : (M.map (MvPolynomial.eval L₀)).det ≠ 0)
    (v : (J → K) → I → K) (D : ℕ)
    (pure : ∀ j : J, ∃ i : I, ∀ z, v z i = z j ^ D) :
    M.det ≠ 0 ∧ ∀ L : T → K, MvPolynomial.eval L M.det ≠ 0 →
    ∀ z : J → K, (M.map (MvPolynomial.eval L)).mulVec (v z) = 0 → z = 0 := by
  constructor
  · intro h
    apply h₀
    change ((MvPolynomial.eval L₀).mapMatrix M).det = 0
    rw [← RingHom.map_det, h, map_zero]
  · intro L hL z hz
    have hd : (M.map (MvPolynomial.eval L)).det ≠ 0 := by
      change ((MvPolynomial.eval L).mapMatrix M).det ≠ 0
      rw [← RingHom.map_det]
      exact hL
    have hu : IsUnit (M.map (MvPolynomial.eval L)) :=
      (Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hd)
    have hv : v z = 0 := (Matrix.mulVec_injective_iff_isUnit.mpr hu) (by simpa using hz)
    funext j
    obtain ⟨i, hi⟩ := pure j
    have h : z j ^ D = 0 := by rw [← hi z, hv]; rfl
    by_contra hn
    exact (pow_ne_zero D hn) h

#print axioms generic_minor_avoids
end WST.Hodge.OMA

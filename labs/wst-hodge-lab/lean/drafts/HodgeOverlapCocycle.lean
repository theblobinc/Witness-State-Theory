import HodgeOverlapCoordinateRing

/-! Uniqueness in the Laurent overlap ring gives actual ring equivalences
and the cocycle on transition maps. These can be sent contravariantly
through Spec. Full Scheme.GlueData and relative projective bundle remain
separate from this local cocycle. -/
namespace WST.Hodge.OverlapCoordinateRing
variable (R : Type*) [CommRing R]
variable {S : Type*} [CommRing S]

theorem hom_ext_overlap (f g : Q R →+* S)
    (hc : ∀ r, f (coeff R r) = g (coeff R r))
    (hx : f (x R) = g (x R)) (hy : f (y R) = g (y R)) : f=g := by
  have hp : f.comp (Ideal.Quotient.mk (overlapIdeal R)) =
      g.comp (Ideal.Quotient.mk (overlapIdeal R)) := by
    apply MvPolynomial.hom_ext
    · intro r
      exact hc r
    · intro i
      fin_cases i
      · exact hx
      · exact hy
  ext z
  obtain ⟨w,rfl⟩ := Ideal.Quotient.mk_surjective z
  exact DFunLike.congr_fun hp w

@[simp] theorem lift_coeff (f : R →+* S) (a b : S) (h : a*b=1) (r : R) :
    liftOverlap R f a b h (coeff R r) = f r := by
  simp [liftOverlap,coeff,onPolynomial]

@[simp] theorem lift_x (f : R →+* S) (a b : S) (h : a*b=1) :
    liftOverlap R f a b h (x R) = a := by
  simp [liftOverlap,x,onPolynomial]

@[simp] theorem lift_y (f : R →+* S) (a b : S) (h : a*b=1) :
    liftOverlap R f a b h (y R) = b := by
  simp [liftOverlap,y,onPolynomial]

theorem rescale_one : rescale R 1 = RingHom.id (Q R) := by
  apply hom_ext_overlap R
  · intro r; simp [rescale]
  · simp [rescale]
  · simp [rescale]

theorem rescale_comp (u v : Rˣ) :
    (rescale R u).comp (rescale R v) = rescale R (u*v) := by
  apply hom_ext_overlap R
  · intro r; simp [rescale]
  · simp [rescale, map_mul]; ring
  · simp [rescale, map_mul]; ring

theorem invert_squared :
    (chartInvert R).comp (chartInvert R) = RingHom.id (Q R) := by
  apply hom_ext_overlap R
  · intro r; simp [chartInvert]
  · simp [chartInvert]
  · simp [chartInvert]

theorem invert_rescale (u : Rˣ) :
    (chartInvert R).comp (rescale R u) =
      (rescale R u⁻¹).comp (chartInvert R) := by
  apply hom_ext_overlap R
  · intro r; simp [chartInvert,rescale]
  · simp [chartInvert,rescale]
  · simp [chartInvert,rescale]

noncomputable def rescaleEquiv (u : Rˣ) : Q R ≃+* Q R where
  toFun := rescale R u
  invFun := rescale R u⁻¹
  left_inv z := by
    have h := rescale_comp R u⁻¹ u
    rw [inv_mul_cancel,rescale_one] at h
    exact DFunLike.congr_fun h z
  right_inv z := by
    have h := rescale_comp R u u⁻¹
    rw [mul_inv_cancel,rescale_one] at h
    exact DFunLike.congr_fun h z
  map_mul' := (rescale R u).map_mul
  map_add' := (rescale R u).map_add

theorem transition_cocycle (u v w : Rˣ) :
    (rescale R (u*v⁻¹)).comp (rescale R (v*w⁻¹)) =
      rescale R (u*w⁻¹) := by
  rw [rescale_comp]
  congr 1
  group

#print axioms hom_ext_overlap
#print axioms lift_coeff
#print axioms lift_x
#print axioms lift_y
#print axioms rescale_one
#print axioms rescale_comp
#print axioms invert_squared
#print axioms invert_rescale
#print axioms rescaleEquiv
#print axioms transition_cocycle
end WST.Hodge.OverlapCoordinateRing

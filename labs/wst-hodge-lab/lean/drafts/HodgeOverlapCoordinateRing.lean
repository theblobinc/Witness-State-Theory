import Mathlib

/-! Coordinate ring of the overlap of the two P¹ affine charts.
R[x,y]/(xy-1) is the standard affine overlap. The rescaling and chart
inversion maps below are actual quotient ring homomorphisms.
This is not yet relative Proj or gluing of the full projective scheme. -/
namespace WST.Hodge.OverlapCoordinateRing
variable (R : Type*) [CommRing R]

abbrev P := MvPolynomial (Fin 2) R

noncomputable def relation : P R :=
  MvPolynomial.X 0 * MvPolynomial.X 1 - 1

noncomputable def overlapIdeal : Ideal (P R) :=
  Ideal.span ({relation R} : Set (P R))

abbrev Q := P R ⧸ overlapIdeal R

noncomputable def coeff : R →+* Q R :=
  (Ideal.Quotient.mk (overlapIdeal R)).comp MvPolynomial.C

noncomputable def x : Q R := Ideal.Quotient.mk (overlapIdeal R) (MvPolynomial.X 0)
noncomputable def y : Q R := Ideal.Quotient.mk (overlapIdeal R) (MvPolynomial.X 1)

theorem xy_one : x R * y R = 1 := by
  have h : Ideal.Quotient.mk (overlapIdeal R) (relation R) = 0 :=
    Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span (by simp))
  change Ideal.Quotient.mk (overlapIdeal R)
    (MvPolynomial.X 0 * MvPolynomial.X 1 - 1) = 0 at h
  rw [map_sub,map_mul,map_one,sub_eq_zero] at h
  exact h

variable {S : Type*} [CommRing S]

noncomputable def onPolynomial (f : R →+* S) (a b : S) : P R →+* S :=
  MvPolynomial.eval₂Hom f (fun i => if i=0 then a else b)

theorem relation_killed (f : R →+* S) (a b : S) (h : a*b=1) :
    onPolynomial R f a b (relation R) = 0 := by
  simp [onPolynomial,relation,MvPolynomial.eval₂Hom_X',h]

theorem overlap_le_ker (f : R →+* S) (a b : S) (h : a*b=1) :
    overlapIdeal R ≤ RingHom.ker (onPolynomial R f a b) := by
  unfold overlapIdeal
  rw [Ideal.span_le]
  intro z hz
  have he : z = relation R := Set.mem_singleton_iff.mp hz
  subst z
  exact relation_killed R f a b h

noncomputable def liftOverlap (f : R →+* S) (a b : S) (h : a*b=1) :
    Q R →+* S :=
  Ideal.Quotient.lift (overlapIdeal R) (onPolynomial R f a b)
    (fun _ hz => overlap_le_ker R f a b h hz)

theorem rescale_relation (u : Rˣ) :
    (coeff R (u:R) * x R) * (coeff R (↑(u⁻¹) : R) * y R) = 1 := by
  calc
    _ = (coeff R (u:R)*coeff R (↑(u⁻¹):R))*(x R*y R) := by ring
    _ = 1 := by rw [← map_mul,xy_one]; simp

noncomputable def rescale (u : Rˣ) : Q R →+* Q R :=
  liftOverlap R (coeff R) (coeff R (u:R)*x R)
    (coeff R (↑(u⁻¹):R)*y R) (rescale_relation R u)

noncomputable def chartInvert : Q R →+* Q R :=
  liftOverlap R (coeff R) (y R) (x R) (by rw [mul_comm,xy_one])

-- These maps can be composed to build a gluing certificate;
-- scheme-level open immersions, inverse/cocycle proofs for the whole
-- ring maps and the relative base geometry remain to be instantiated.
#print axioms xy_one
#print axioms relation_killed
#print axioms overlap_le_ker
#print axioms liftOverlap
#print axioms rescale_relation
#print axioms rescale
#print axioms chartInvert
end WST.Hodge.OverlapCoordinateRing

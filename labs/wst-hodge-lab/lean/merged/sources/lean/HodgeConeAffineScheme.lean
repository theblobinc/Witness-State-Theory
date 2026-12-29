import HodgeConeCoordinateRing
import Mathlib.AlgebraicGeometry.Scheme

/-! The affine scheme morphism induced by the explicit
coordinate-ring map of the Fermat join. This is an affine Spec statement,
not a projective bundle resolution or a Chow/cohomology comparison. -/
namespace WST.Hodge.ConeAffineScheme
open CategoryTheory AlgebraicGeometry
open WST.Hodge.ConeCoordinateRing

universe u
variable {K R : Type u} [CommRing K] [CommRing R]

noncomputable def affineJoin
    (f : K →+* R) (a b c d u v s t : R) :
    Scheme.Spec.obj (Opposite.op (CommRingCat.of (R ⧸ joinIdeal a b c d u v))) ⟶
      Scheme.Spec.obj (Opposite.op (CommRingCat.of (MvPolynomial (Fin 6) K ⧸ fermatIdeal K))) :=
  Scheme.Spec.map (CommRingCat.ofHom (joinCoordinateMap f a b c d u v s t)).op

#print axioms affineJoin
end WST.Hodge.ConeAffineScheme

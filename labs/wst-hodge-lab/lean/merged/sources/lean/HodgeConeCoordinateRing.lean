import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Tactic.Ring

/-! A concrete affine-coordinate-ring morphism for the disjoint-support
Fermat join, rather than merely a pointwise equation.  No projective
scheme, blowup/resolution, or Chow/Betti correspondence is asserted. -/
namespace WST.Hodge.ConeCoordinateRing

variable {K R : Type*} [CommRing K] [CommRing R]

def surface (a b c d : R) : R := a^6+b^6+c^6+d^6
def vertex (u v : R) : R := u^6+v^6

noncomputable def fermatPoly (K : Type*) [CommRing K] : MvPolynomial (Fin 6) K :=
  MvPolynomial.X 0 ^ 6 + MvPolynomial.X 1 ^ 6 +
  MvPolynomial.X 2 ^ 6 + MvPolynomial.X 3 ^ 6 +
  MvPolynomial.X 4 ^ 6 + MvPolynomial.X 5 ^ 6

def joinIdeal (a b c d u v : R) : Ideal R :=
  Ideal.span ({surface a b c d, vertex u v} : Set R)

def coords (a b c d u v s t : R) (i : Fin 6) : R :=
  if i=0 then s*a else if i=1 then s*b else if i=2 then s*c
  else if i=3 then s*d else if i=4 then t*u else t*v

noncomputable def evalJoin (f : K →+* R) (a b c d u v s t : R) :
    MvPolynomial (Fin 6) K →+* R :=
  MvPolynomial.eval₂Hom f (coords a b c d u v s t)

theorem eval_fermat (f : K →+* R) (a b c d u v s t : R) :
    evalJoin f a b c d u v s t (fermatPoly K) =
      s^6 * surface a b c d + t^6 * vertex u v := by
  simp only [evalJoin, fermatPoly, map_add, map_pow, MvPolynomial.eval₂Hom_X']
  simp [coords, surface, vertex]
  ring

noncomputable def evalJoinQuotient (f : K →+* R) (a b c d u v s t : R) :
    MvPolynomial (Fin 6) K →+* R ⧸ joinIdeal a b c d u v :=
  (Ideal.Quotient.mk (joinIdeal a b c d u v)).comp (evalJoin f a b c d u v s t)

theorem quotient_fermat_zero (f : K →+* R) (a b c d u v s t : R) :
    evalJoinQuotient f a b c d u v s t (fermatPoly K) = 0 := by
  rw [evalJoinQuotient, RingHom.comp_apply, eval_fermat]
  apply Ideal.Quotient.eq_zero_iff_mem.mpr
  have hs : surface a b c d ∈ joinIdeal a b c d u v :=
    Ideal.subset_span (by simp)
  have hv : vertex u v ∈ joinIdeal a b c d u v :=
    Ideal.subset_span (by simp)
  exact (joinIdeal a b c d u v).add_mem
    ((joinIdeal a b c d u v).mul_mem_left (s^6) hs)
    ((joinIdeal a b c d u v).mul_mem_left (t^6) hv)

noncomputable def fermatIdeal (K : Type*) [CommRing K] : Ideal (MvPolynomial (Fin 6) K) :=
  Ideal.span ({fermatPoly K} : Set (MvPolynomial (Fin 6) K))

theorem fermatIdeal_le_ker (f : K →+* R) (a b c d u v s t : R) :
    fermatIdeal K ≤ RingHom.ker (evalJoinQuotient f a b c d u v s t) := by
  unfold fermatIdeal
  rw [Ideal.span_le]
  intro x hx
  have e : x = fermatPoly K := Set.mem_singleton_iff.mp hx
  subst x
  exact quotient_fermat_zero f a b c d u v s t

noncomputable def joinCoordinateMap (f : K →+* R) (a b c d u v s t : R) :
    (MvPolynomial (Fin 6) K ⧸ fermatIdeal K) →+* (R ⧸ joinIdeal a b c d u v) :=
  Ideal.Quotient.lift (fermatIdeal K) (evalJoinQuotient f a b c d u v s t)
    (fun _ hx => fermatIdeal_le_ker f a b c d u v s t hx)

#print axioms eval_fermat
#print axioms quotient_fermat_zero
#print axioms fermatIdeal_le_ker
#print axioms joinCoordinateMap
end WST.Hodge.ConeCoordinateRing

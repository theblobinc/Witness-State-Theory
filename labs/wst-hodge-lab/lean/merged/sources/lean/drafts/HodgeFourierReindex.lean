import Mathlib

/-! Symbolic Fourier projection and inversion on a finite additive group.
No numeric translation comparisons are premises. Concrete sextic character
orthogonality and geometric Hodge support must still be instantiated. -/
namespace WST.Hodge.FourierReindex
variable {G R : Type*} [AddCommGroup G] [Fintype G] [CommRing R]

def coefficient (χ f : G → R) : R := ∑ t, χ (-t) * f t

def projection (χ f : G → R) (g : G) : R :=
  ∑ t, χ (-t) * f (g+t)

theorem projection_eq (χ f : G → R)
    (character : ∀ a b, χ (a+b) = χ a * χ b) (g : G) :
    projection χ f g = χ g * coefficient χ f := by
  classical
  unfold projection coefficient
  rw [Finset.mul_sum]
  calc
    (∑ t : G, χ (-t) * f (g+t)) =
        ∑ t : G, χ g * (χ (-(g+t)) * f (g+t)) := by
      apply Finset.sum_congr rfl
      intro t _
      have h : g + -(g+t) = -t := by abel
      rw [← mul_assoc, ← character, h]
    _ = ∑ t : G, χ g * (χ (-t) * f t) := by
      let e : G ≃ G := Equiv.addLeft g
      exact Equiv.sum_comp e (fun t => χ g * (χ (-t) * f t))

variable {J : Type*} [Fintype J]

-- Sum interchange and the dual orthogonality relation give inversion
-- over the integral coefficient ring, with no division by |G|.
theorem inversion (χ : J → G → R) (f : G → R) (N : R)
    (orthogonal : ∀ g t : G, (∑ j : J, χ j g * χ j (-t)) =
      if g=t then N else 0) (g : G) :
    (∑ j : J, χ j g * coefficient (χ j) f) = N * f g := by
  classical
  unfold coefficient
  simp only [Finset.mul_sum, ← mul_assoc]
  rw [Finset.sum_comm]
  simp only [← Finset.sum_mul, orthogonal]
  simp [ite_mul]

-- Frequency-wise membership propagated through inversion. This is the
-- principal-ideal rather than entire-norm variant: c * q = M is all
-- that is needed, so no gcd API or division in the coefficient ring.
theorem ideal_projection (L : Submodule R (G → R))
    (χ f : G → R) (q M : R)
    (character : ∀ a b, χ (a+b) = χ a * χ b)
    (orbit : ∀ t : G, (fun g => f (g+t)) ∈ L)
    (quotient : q * coefficient χ f = M) :
    M • χ ∈ L := by
  classical
  have h : (∑ t : G, χ (-t) • (fun g => f (g+t))) ∈ L :=
    L.sum_mem (fun t _ => L.smul_mem _ (orbit t))
  have hq := L.smul_mem q h
  convert hq using 1
  funext g
  simp only [Pi.smul_apply, smul_eq_mul, Pi.sum_apply]
  change M * χ g = q * projection χ f g
  rw [projection_eq χ f character, ← quotient]
  ring

#print axioms projection_eq
#print axioms inversion
#print axioms ideal_projection
end WST.Hodge.FourierReindex

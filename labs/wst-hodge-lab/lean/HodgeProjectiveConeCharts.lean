import Mathlib.Tactic.Ring
import Mathlib.RingTheory.Ideal.Basic

/-! Polynomial certificates for the vertex blow-up charts of the Fermat
sextic. These identities hold over arbitrary commutative rings.
The global Proj/gluing and blow-up scheme identification is not asserted
by this file. -/
namespace WST.Hodge.ProjectiveConeCharts

variable {R : Type*} [CommRing R]

def surface (a b c d : R) : R := a^6 + b^6 + c^6 + d^6

def vertexUnit (r z : R) : R :=
  6*r^5 + 15*r^4*z + 20*r^3*z^2 + 15*r^2*z^3 + 6*r*z^4 + z^5

theorem vertex_expansion (r z : R) (hr : r^6 = -1) :
    1 + (r+z)^6 = z * vertexUnit r z := by
  calc
    1 + (r+z)^6 = 1 + r^6 + z * vertexUnit r z := by
      unfold vertexUnit
      ring
    _ = _ := by rw [hr]; ring

theorem homogeneous_surface (a b c d w : R) :
    surface (w*a) (w*b) (w*c) (w*d) = w^6 * surface a b c d := by
  unfold surface
  ring

theorem local_fermat_chart (a b c d r z w u : R) (hr : r^6 = -1)
    (hz : z = w^6*u) :
    surface (w*a) (w*b) (w*c) (w*d) + 1 + (r+z)^6 =
      w^6 * (surface a b c d + u * vertexUnit r (w^6*u)) := by
  rw [homogeneous_surface, hz]
  have h := vertex_expansion r (w^6*u) hr
  calc
    _ = w^6*surface a b c d + (1+(r+w^6*u)^6) := by ring
    _ = _ := by rw [h]; ring

-- In the local ring at the vertex the unit has an inverse. The transverse
-- hyperplane equation belongs to the sixth power of the vertex ideal,
-- expressed here by an actual chart equation, without dividing by w.
theorem transverse_coordinate (a b c d r z w inv : R)
    (hunit : vertexUnit r z * inv = 1)
    (h : w^6 * surface a b c d + z * vertexUnit r z = 0) :
    z = w^6 * (-surface a b c d * inv) := by
  calc
    z = z * (vertexUnit r z * inv) := by rw [hunit, mul_one]
    _ = (w^6 * surface a b c d + z * vertexUnit r z)*inv -
          w^6 * surface a b c d * inv := by ring
    _ = _ := by rw [h]; ring

theorem chart_strict_transform (a b c d r w inv : R)
    (hunit : vertexUnit r 0 * inv = 1) :
    (surface a b c d = 0) ↔
      (-surface a b c d * inv = 0) := by
  constructor
  · intro h; rw [h]; ring
  · intro h
    calc
      surface a b c d = -( -surface a b c d * inv) * vertexUnit r 0 := by
        calc
          _ = surface a b c d * (vertexUnit r 0 * inv) := by rw [hunit, mul_one]
          _ = _ := by ring
      _ = 0 := by rw [h]; ring

-- Normalization change on base chart overlaps; lambda and inv are the
-- mutually inverse transition functions, and w is the fibre coordinate.
theorem overlap_coordinate (w a lam inv : R) (h : lam * inv = 1) :
    (w*lam)*(inv*a) = w*a := by
  calc
    _ = w*a*(lam*inv) := by ring
    _ = _ := by rw [h, mul_one]

theorem overlap_cocycle (w a lam mu : R) :
    ((w*lam)*mu, (a*lam)*mu) = (w*(lam*mu), a*(lam*mu)) := by
  simp only [mul_assoc]

#print axioms vertex_expansion
#print axioms homogeneous_surface
#print axioms local_fermat_chart
#print axioms transverse_coordinate
#print axioms chart_strict_transform
#print axioms overlap_coordinate
#print axioms overlap_cocycle
end WST.Hodge.ProjectiveConeCharts

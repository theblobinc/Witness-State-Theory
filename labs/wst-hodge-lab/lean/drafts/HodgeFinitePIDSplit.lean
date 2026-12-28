import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.Algebra.Module.Projective

/-! A finite-chain route to the split-differential hypothesis in the integral
evaluation proof. This draft does not establish a finite triangulation of
the Fermat manifold or its comparison with the singular chain complex. -/
namespace WST.Hodge.FinitePIDSplit

variable {R A B C I J : Type*}
variable [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
variable [AddCommGroup A] [Module R A]
variable [AddCommGroup B] [Module R B]
variable [AddCommGroup C] [Module R C]

/-- Construct an inner inverse of d from exactness at B and finite
bases of B and C, without requiring finite generation of A. -/
theorem split_of_finite_exact [Finite I] [Finite J]
    (bB : Module.Basis I R B) (bC : Module.Basis J R C)
    (d : A →ₗ[R] B) (e : B →ₗ[R] C)
    (hex : LinearMap.range d = LinearMap.ker e) :
    ∃ s : B →ₗ[R] A, ∀ a : A, d (s (d a)) = d a := by
  classical
  letI : Module.Projective R (LinearMap.range d) :=
    Module.Projective.of_basis (Submodule.basisOfPid bB (LinearMap.range d)).2
  letI : Module.Projective R (LinearMap.range e) :=
    Module.Projective.of_basis (Submodule.basisOfPid bC (LinearMap.range e)).2
  let dr : A →ₗ[R] LinearMap.range d :=
    LinearMap.codRestrict (LinearMap.range d) d (fun a => ⟨a, rfl⟩)
  let er : B →ₗ[R] LinearMap.range e :=
    LinearMap.codRestrict (LinearMap.range e) e (fun b => ⟨b, rfl⟩)
  have hd : Function.Surjective dr := by
    intro x
    obtain ⟨a, ha⟩ := x.property
    exact ⟨a, Subtype.ext ha⟩
  have he : Function.Surjective er := by
    intro x
    obtain ⟨b, hb⟩ := x.property
    exact ⟨b, Subtype.ext hb⟩
  obtain ⟨u, hu⟩ := Module.projective_lifting_property dr LinearMap.id hd
  obtain ⟨v, hv⟩ := Module.projective_lifting_property er LinearMap.id he
  have hu' (x : LinearMap.range d) : d (u x) = x.val := by
    exact congrArg Subtype.val (LinearMap.congr_fun hu x)
  have hv' (x : LinearMap.range e) : e (v x) = x.val := by
    exact congrArg Subtype.val (LinearMap.congr_fun hv x)
  let p : B →ₗ[R] B := LinearMap.id - v.comp er
  have hp (b : B) : p b ∈ LinearMap.range d := by
    rw [hex]
    apply LinearMap.mem_ker.mpr
    change e (b - v (er b)) = 0
    rw [map_sub, hv']
    change e b - e b = 0
    exact sub_self _
  let q : B →ₗ[R] LinearMap.range d :=
    LinearMap.codRestrict (LinearMap.range d) p hp
  refine ⟨u.comp q, ?_⟩
  intro a
  change d (u (q (d a))) = d a
  rw [hu']
  change d a - v (er (d a)) = d a
  have hzero : er (d a) = 0 := by
    apply Subtype.ext
    change e (d a) = 0
    apply LinearMap.mem_ker.mp
    rw [← hex]
    exact ⟨a, rfl⟩
  rw [hzero, map_zero, sub_zero]

/-- The elementwise inner inverse also provides the map equality used by
the split-differential UCT construction. -/
theorem split_map_of_finite_exact [Finite I] [Finite J]
    (bB : Module.Basis I R B) (bC : Module.Basis J R C)
    (d : A →ₗ[R] B) (e : B →ₗ[R] C)
    (hex : LinearMap.range d = LinearMap.ker e) :
    ∃ s : B →ₗ[R] A, d.comp (s.comp d) = d := by
  obtain ⟨s, hs⟩ := split_of_finite_exact bB bC d e hex
  exact ⟨s, LinearMap.ext hs⟩

#print axioms split_of_finite_exact
#print axioms split_map_of_finite_exact
end WST.Hodge.FinitePIDSplit

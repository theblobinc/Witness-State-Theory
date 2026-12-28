import Mathlib.Algebra.Module.Projective

namespace WST.Hodge

variable {R M P N : Type*} [Ring R]
  [AddCommGroup M] [Module R M] [AddCommGroup P] [Module R P]
  [AddCommGroup N] [Module R N]

/-- A kernel of a split linear surjection from a projective module is projective. -/
theorem projective_ker_of_section [Module.Projective R M]
    (f : M →ₗ[R] P) (s : P →ₗ[R] M)
    (hs : f.comp s = LinearMap.id) : Module.Projective R f.ker := by
  let r : M →ₗ[R] f.ker :=
    (LinearMap.id - s.comp f).codRestrict f.ker (fun x => by
      change f (x - s (f x)) = 0
      have h := LinearMap.congr_fun hs (f x)
      change f (s (f x)) = f x at h
      rw [map_sub, h, sub_self])
  apply Module.Projective.of_split f.ker.subtype r
  ext x
  change x.val - s (f x.val) = x.val
  have hx : f x.val = 0 := x.property
  rw [hx, map_zero, sub_zero]

/-- A surjection onto a projective module splits, with projective kernel. -/
theorem projective_ker_of_surjective [Module.Projective R M] [Module.Projective R P]
    (f : M →ₗ[R] P) (hf : Function.Surjective f) : Module.Projective R f.ker := by
  obtain ⟨s, hs⟩ := f.exists_rightInverse_of_surjective (LinearMap.range_eq_top.2 hf)
  exact projective_ker_of_section f s hs

/-- Exact next differential can be viewed as a surjective map to actual cycles. -/
def exactToKer (f : M →ₗ[R] P) (d : N →ₗ[R] M)
    (he : LinearMap.range d = LinearMap.ker f) : N →ₗ[R] f.ker :=
  d.codRestrict f.ker (fun x => by rw [← he]; exact ⟨x, rfl⟩)

theorem exactToKer_surjective (f : M →ₗ[R] P) (d : N →ₗ[R] M)
    (he : LinearMap.range d = LinearMap.ker f) :
    Function.Surjective (exactToKer f d he) := by
  intro x
  have hx : x.val ∈ LinearMap.range d := by rw [he]; exact x.property
  obtain ⟨y, hy⟩ := hx
  exact ⟨y, Subtype.ext hy⟩

/-- At a projective cycle step, exactness gives a linear section of the next
boundary map to the actual kernel; no homological exactness is asserted here. -/
theorem exact_next_section [Module.Projective R M] [Module.Projective R P]
    (f : M →ₗ[R] P) (hf : Function.Surjective f)
    (d : N →ₗ[R] M) (he : LinearMap.range d = LinearMap.ker f) :
    ∃ s : f.ker →ₗ[R] N, (exactToKer f d he).comp s = LinearMap.id := by
  let : Module.Projective R f.ker := projective_ker_of_surjective f hf
  exact (exactToKer f d he).exists_rightInverse_of_surjective
    (LinearMap.range_eq_top.2 (exactToKer_surjective f d he))

/-- Restricting the codomain to exact cycles does not change the kernel. -/
theorem exactToKer_ker (f : M →ₗ[R] P) (d : N →ₗ[R] M)
    (he : LinearMap.range d = LinearMap.ker f) :
    LinearMap.ker (exactToKer f d he) = LinearMap.ker d := by
  ext x
  constructor
  · intro hx
    exact LinearMap.mem_ker.mpr (congrArg Subtype.val (LinearMap.mem_ker.mp hx))
  · intro hx
    exact LinearMap.mem_ker.mpr (Subtype.ext (LinearMap.mem_ker.mp hx))

section Degrees

variable (C : ℕ → Type*) [∀ n, AddCommGroup (C n)] [∀ n, Module R (C n)]
  [∀ n, Module.Projective R (C n)]
  (d : ∀ n, C (n+1) →ₗ[R] C n)
  (h0 : Function.Surjective (d 0))
  (he : ∀ n, LinearMap.range (d (n+1)) = LinearMap.ker (d n))

include h0 he

/-- A bounded-below acyclic complex of projective modules has projective actual
cycles in every positive degree. Exactness and the bottom surjection are
explicit assumptions, not a geometric assertion. -/
theorem projective_cycles (n : ℕ) : Module.Projective R (d n).ker := by
  induction n with
  | zero => exact projective_ker_of_surjective (d 0) h0
  | succ n ih =>
    let : Module.Projective R (d n).ker := ih
    have hp := projective_ker_of_surjective (exactToKer (d n) (d (n+1)) (he n))
      (exactToKer_surjective (d n) (d (n+1)) (he n))
    rw [exactToKer_ker] at hp
    exact hp

/-- Every degree has a section onto its actual cycle module. -/
theorem cycle_sections (n : ℕ) :
    ∃ s : (d n).ker →ₗ[R] C (n+2),
      (exactToKer (d n) (d (n+1)) (he n)).comp s = LinearMap.id := by
  let : Module.Projective R (d n).ker := projective_cycles C d h0 he n
  exact (exactToKer (d n) (d (n+1)) (he n)).exists_rightInverse_of_surjective
    (LinearMap.range_eq_top.2 (exactToKer_surjective (d n) (d (n+1)) (he n)))

/-- Chosen degreewise compatible sections, with all identities in the actual
kernels; the bottom differential also admits its own section. -/
noncomputable def chosenCycleSection (n : ℕ) :
    (d n).ker →ₗ[R] C (n+2) :=
  Classical.choose (cycle_sections C d h0 he n)

theorem chosenCycleSection_identity (n : ℕ) :
    (exactToKer (d n) (d (n+1)) (he n)).comp
      (chosenCycleSection C d h0 he n) = LinearMap.id :=
  Classical.choose_spec (cycle_sections C d h0 he n)

omit he in
theorem bottom_section : ∃ s : C 0 →ₗ[R] C 1, (d 0).comp s = LinearMap.id :=
  (d 0).exists_rightInverse_of_surjective (LinearMap.range_eq_top.2 h0)

end Degrees

end WST.Hodge

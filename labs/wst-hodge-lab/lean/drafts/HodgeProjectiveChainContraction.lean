import Mathlib.Algebra.Module.Projective
import Mathlib.Tactic.Abel

/-! Bounded-below projective chain contraction and the local exactness
argument for a mapping cone. No topology comparison is assumed to follow
from the algebra: actual chain maps, projectivity, and homology comparison
must be supplied. Draft pending source-bound compilation. -/
namespace WST.Hodge.ProjectiveChainContraction

section Lift

variable {R A B C : Type*} [CommRing R]
variable [AddCommGroup A] [Module R A]
variable [AddCommGroup B] [Module R B]
variable [AddCommGroup C] [Module R C]

/-- Lift the defect of an inner inverse. Only the middle chain module
needs to be projective; no projectivity of its cycles is required. -/
theorem next_of_exact [Module.Projective R B]
    (d : B →ₗ[R] A) (e : C →ₗ[R] B) (h : A →ₗ[R] B)
    (hex : LinearMap.range e = LinearMap.ker d)
    (hin : ∀ b, d (h (d b)) = d b) :
    ∃ k : B →ₗ[R] C,
      (∀ b, e (k b) = b - h (d b)) ∧
      (∀ c, e (k (e c)) = e c) := by
  let er : C →ₗ[R] LinearMap.range e :=
    LinearMap.codRestrict (LinearMap.range e) e (fun c => ⟨c, rfl⟩)
  have he : Function.Surjective er := by
    intro x
    obtain ⟨c, hc⟩ := x.property
    exact ⟨c, Subtype.ext hc⟩
  let p : B →ₗ[R] B := LinearMap.id - h.comp d
  have hp (b : B) : p b ∈ LinearMap.range e := by
    rw [hex]
    apply LinearMap.mem_ker.mpr
    change d (b - h (d b)) = 0
    rw [map_sub, hin, sub_self]
  let pr : B →ₗ[R] LinearMap.range e :=
    LinearMap.codRestrict (LinearMap.range e) p hp
  obtain ⟨k, hk⟩ := Module.projective_lifting_property er pr he
  have hk' (b : B) : e (k b) = b - h (d b) := by
    exact congrArg Subtype.val (LinearMap.congr_fun hk b)
  refine ⟨k, hk', ?_⟩
  intro c
  have hz : d (e c) = 0 := by
    apply LinearMap.mem_ker.mp
    rw [← hex]
    exact ⟨c, rfl⟩
  rw [hk', hz, map_zero, sub_zero]

end Lift

section Recursive

variable {R : Type*} [CommRing R]
variable {K : ℕ → Type*}
variable [∀ n, AddCommGroup (K n)] [∀ n, Module R (K n)]
variable [∀ n, Module.Projective R (K n)]

/-- d n is the differential from degree n+1 to n. -/
variable (d : ∀ n : ℕ, K (n+1) →ₗ[R] K n)

structure Step (n : ℕ) where
  h : K n →ₗ[R] K (n+1)
  inner : ∀ x, d n (h (d n x)) = d n x

noncomputable def bottom (hs : Function.Surjective (d 0)) :
    Step d 0 :=
  let ex := Module.projective_lifting_property (d 0) LinearMap.id hs
  ⟨Classical.choose ex, fun x =>
    LinearMap.congr_fun (Classical.choose_spec ex) (d 0 x)⟩

theorem bottom_eq (hs : Function.Surjective (d 0)) (x : K 0) :
    d 0 ((bottom d hs).h x) = x := by
  unfold bottom
  exact LinearMap.congr_fun
    (Classical.choose_spec
      (Module.projective_lifting_property (d 0) LinearMap.id hs)) x

noncomputable def advance (n : ℕ) (b : Step d n)
    (hex : LinearMap.range (d (n+1)) = LinearMap.ker (d n)) :
    Step d (n+1) :=
  let ex := next_of_exact (d n) (d (n+1)) b.h hex b.inner
  ⟨Classical.choose ex, (Classical.choose_spec ex).2⟩

theorem advance_eq (n : ℕ) (b : Step d n)
    (hex : LinearMap.range (d (n+1)) = LinearMap.ker (d n))
    (x : K (n+1)) :
    d (n+1) ((advance d n b hex).h x) = x - b.h (d n x) := by
  unfold advance
  exact (Classical.choose_spec
    (next_of_exact (d n) (d (n+1)) b.h hex b.inner)).1 x

noncomputable def build
    (hs : Function.Surjective (d 0))
    (hex : ∀ n, LinearMap.range (d (n+1)) = LinearMap.ker (d n)) :
    ∀ n : ℕ, Step d n :=
  Nat.rec (bottom d hs) (fun n b => advance d n b (hex n))

/-- Every exact nonnegative complex of projective modules contracts. -/
theorem exists_contraction
    (hs : Function.Surjective (d 0))
    (hex : ∀ n, LinearMap.range (d (n+1)) = LinearMap.ker (d n)) :
    ∃ h : ∀ n : ℕ, K n →ₗ[R] K (n+1),
      (∀ x, d 0 (h 0 x) = x) ∧
      (∀ n (x : K (n+1)),
        d (n+1) (h (n+1) x) + h n (d n x) = x) := by
  refine ⟨fun n => (build d hs hex n).h, bottom_eq d hs, ?_⟩
  intro n x
  change d (n+1) ((advance d n (build d hs hex n) (hex n)).h x) +
    (build d hs hex n).h (d n x) = x
  rw [advance_eq]
  abel

end Recursive

section Cone

variable {R A0 A1 A2 B0 B1 B2 : Type*} [CommRing R]
variable [AddCommGroup A0] [Module R A0]
variable [AddCommGroup A1] [Module R A1]
variable [AddCommGroup A2] [Module R A2]
variable [AddCommGroup B0] [Module R B0]
variable [AddCommGroup B1] [Module R B1]
variable [AddCommGroup B2] [Module R B2]

/-- Local cone exactness in positive degree. Here A1,B1 are in degree n,
A0,B0 are in degree n-1, A2 in degree n-2 and B2 in degree n+1.
The hypotheses are elementwise injectivity and surjectivity on homology. -/
theorem cone_middle_exact
    (aDown : A1 →ₗ[R] A0) (aPrev : A0 →ₗ[R] A2)
    (bDown : B1 →ₗ[R] B0) (bUp : B2 →ₗ[R] B1)
    (f : A1 →ₗ[R] B1) (fPrev : A0 →ₗ[R] B0)
    (comm : ∀ x, bDown (f x) = fPrev (aDown x))
    (hinj : ∀ a : A0, aPrev a = 0 →
       (∃ b : B1, bDown b = fPrev a) → ∃ x : A1, aDown x = a)
    (hsurj : ∀ b : B1, bDown b = 0 →
       ∃ y : A1, ∃ z : B2, aDown y = 0 ∧ f y + bUp z = b)
    (b : B1) (a : A0)
    (hc : bDown b + fPrev a = 0) (ha : aPrev a = 0) :
    ∃ z : B2, ∃ y : A1, bUp z + f y = b ∧ -aDown y = a := by
  have hbound : bDown (-b) = fPrev a := by
    rw [map_neg]
    calc
      -bDown b = -bDown b + (bDown b + fPrev a) := by rw [hc, add_zero]
      _ = fPrev a := by abel
  obtain ⟨x, hx⟩ := hinj a ha ⟨-b, hbound⟩
  have hz : bDown (b + f x) = 0 := by
    rw [map_add, comm, hx, hc]
  obtain ⟨y, z, hy, heq⟩ := hsurj (b + f x) hz
  refine ⟨z, y - x, ?_, ?_⟩
  · rw [map_sub]
    calc
      bUp z + (f y - f x) = (f y + bUp z) - f x := by abel
      _ = b := by rw [heq]; abel
  · rw [map_sub, hy, hx, zero_sub, neg_neg]

end Cone

#print axioms next_of_exact
#print axioms exists_contraction
#print axioms cone_middle_exact
end WST.Hodge.ProjectiveChainContraction

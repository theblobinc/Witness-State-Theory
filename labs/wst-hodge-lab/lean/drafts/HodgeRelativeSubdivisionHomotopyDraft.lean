import HodgeSingularSubdivisionNaturality

/-! UNQUALIFIED follow-up draft extracted from the failed larger
naturality module. The independently compiled ambient naturality
and actual denominator stability are in HodgeSingularSubdivisionNaturality.
This relative quotient specialization has not been compiled as a
standalone module. In the corrected larger source, relativeT_comm
and relativeT_comm_zero still failed the pointwise map_add/map_sub
rewrite under implicit transparency at the absC-vs-Ch carrier alias;
do not count partial audits or infer the final Homotopy. No excision. -/

namespace WST.Hodge.RelativeSubdivisionHomotopyDraft
open CategoryTheory CategoryTheory.Limits AlgebraicTopology
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.SingularSubdivisionMap WST.Hodge.SingularSubdivisionHomotopy
open WST.Hodge.RelativeSingularCohomology WST.Hodge.SingularSubdivisionNaturality
noncomputable section

-- Use the same canonical quotient module action as the qualified relative pair.
local instance relModule (X : TopCat.{0}) (A : Set X) (n : ℕ) :
    Module ℤ (relChains X A n) :=
  Submodule.Quotient.module (imageSub X A n)

/-- Subdivision descending to the actual relative chain module. -/
def relativeSAt (X : TopCat.{0}) (A : Set X) (n : ℕ) :
    relChains X A n →ₗ[ℤ] relChains X A n :=
  (imageSub X A n).mapQ (imageSub X A n) (subdivisionAt X n).hom
    (image_subdivision_preserved X A n)

/-- The actual degree-raising relative homotopy component. -/
def relativeTAt (X : TopCat.{0}) (A : Set X) (n : ℕ) :
    relChains X A n →ₗ[ℤ] relChains X A (n+1) :=
  (imageSub X A n).mapQ (imageSub X A (n+1)) (homotopyAt X n).hom
    (image_homotopy_preserved X A n)

lemma relativeS_mkQ (X : TopCat.{0}) (A : Set X) (n : ℕ) (x : Ch X n) :
    relativeSAt X A n ((imageSub X A n).mkQ x) =
      (imageSub X A n).mkQ (subdivisionAt X n x) := rfl

lemma relativeT_mkQ (X : TopCat.{0}) (A : Set X) (n : ℕ) (x : Ch X n) :
    relativeTAt X A n ((imageSub X A n).mkQ x) =
      (imageSub X A (n+1)).mkQ (homotopyAt X n x) := rfl

theorem relativeS_comm (X : TopCat.{0}) (A : Set X) (n : ℕ)
    (z : relChains X A (n+1)) :
    relD X A (n+1) n (relativeSAt X A (n+1) z) =
      relativeSAt X A n (relD X A (n+1) n z) := by
  obtain ⟨x,rfl⟩ := (imageSub X A (n+1)).mkQ_surjective z
  change (imageSub X A n).mkQ ((chains X).d (n+1) n (subdivisionAt X (n+1) x)) =
    (imageSub X A n).mkQ (subdivisionAt X n ((chains X).d (n+1) n x))
  exact congrArg ((imageSub X A n).mkQ)
    (congrArg (fun f : Ch X (n+1) ⟶ Ch X n => f x) (subdivisionAt_comm X n))

theorem relativeT_comm (X : TopCat.{0}) (A : Set X) (n : ℕ)
    (z : relChains X A (n+1)) :
    relD X A (n+2) (n+1) (relativeTAt X A (n+1) z) +
        relativeTAt X A n (relD X A (n+1) n z) =
      relativeSAt X A (n+1) z - z := by
  obtain ⟨x,rfl⟩ := (imageSub X A (n+1)).mkQ_surjective z
  change (imageSub X A (n+1)).mkQ ((chains X).d (n+2) (n+1) (homotopyAt X (n+1) x)) +
    (imageSub X A (n+1)).mkQ (homotopyAt X n ((chains X).d (n+1) n x)) =
    (imageSub X A (n+1)).mkQ (subdivisionAt X (n+1) x) - (imageSub X A (n+1)).mkQ x
  rw [← map_add, ← map_sub]
  exact congrArg ((imageSub X A (n+1)).mkQ)
    (congrArg (fun f : Ch X (n+1) ⟶ Ch X (n+1) => f x) (homotopyAt_comm X n))

theorem relativeT_comm_zero (X : TopCat.{0}) (A : Set X) (z : relChains X A 0) :
    relD X A 1 0 (relativeTAt X A 0 z) = relativeSAt X A 0 z - z := by
  obtain ⟨x,rfl⟩ := (imageSub X A 0).mkQ_surjective z
  change (imageSub X A 0).mkQ ((chains X).d 1 0 (homotopyAt X 0 x)) =
    (imageSub X A 0).mkQ (subdivisionAt X 0 x) - (imageSub X A 0).mkQ x
  rw [← map_sub]
  exact congrArg ((imageSub X A 0).mkQ)
    (congrArg (fun f : Ch X 0 ⟶ Ch X 0 => f x) (homotopyAt_comm_zero X))

/-- Genuine relative chain endomorphism descended from subdivision. -/
def relativeSubdivision (X : TopCat.{0}) (A : Set X) :
    relativeComplex X A ⟶ relativeComplex X A :=
  ChainComplex.ofHom (fun n => ModuleCat.ofHom (relativeSAt X A n)) (fun n => by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    exact relativeS_comm X A n z)

def relativeT (X : TopCat.{0}) (A : Set X) (i j : ℕ) :
    (relativeComplex X A).X i ⟶ (relativeComplex X A).X j :=
  if h : j = i+1 then by subst j; exact ModuleCat.ofHom (relativeTAt X A i)
  else 0

lemma relativeT_adjacent (X : TopCat.{0}) (A : Set X) (n : ℕ) :
    relativeT X A n (n+1) = ModuleCat.ofHom (relativeTAt X A n) := by
  simp [relativeT] <;> rfl

/-- Genuine Mathlib relative subdivision homotopy to the identity
on the existing qualified actual relative quotient complex. -/
def relativeSubdivisionHomotopy (X : TopCat.{0}) (A : Set X) :
    Homotopy (relativeSubdivision X A) (𝟙 (relativeComplex X A)) where
  hom := relativeT X A
  zero i j h := by
    have hh : j ≠ i+1 := by
      intro hj
      apply h
      simp [ComplexShape.down_Rel, hj]
    simp [relativeT, hh]
  comm i := by
    cases i with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex, Homotopy.prevD_chainComplex,
        relativeT_adjacent]
      apply ModuleCat.hom_ext
      apply LinearMap.ext
      intro z
      change relChains X A 0 at z
      have h := relativeT_comm_zero X A z
      change relativeSAt X A 0 z = 0 + relD X A 1 0 (relativeTAt X A 0 z) + z
      rw [h]
      abel
    | succ n =>
      rw [Homotopy.dNext_succ_chainComplex, Homotopy.prevD_chainComplex,
        relativeT_adjacent, relativeT_adjacent]
      apply ModuleCat.hom_ext
      apply LinearMap.ext
      intro z
      change relChains X A (n+1) at z
      have h := relativeT_comm X A n z
      change relativeSAt X A (n+1) z =
        relativeTAt X A n (relD X A (n+1) n z) +
          relD X A (n+2) (n+1) (relativeTAt X A (n+1) z) + z
      calc
        _ = (relativeSAt X A (n+1) z - z) + z := by abel
        _ = _ := by rw [← h]; abel


#print axioms relativeS_mkQ
#print axioms relativeT_mkQ
#print axioms relativeS_comm
#print axioms relativeT_comm
#print axioms relativeT_comm_zero
#print axioms relativeSubdivision
#print axioms relativeSubdivisionHomotopy

end
end WST.Hodge.RelativeSubdivisionHomotopyDraft

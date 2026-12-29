import HodgeFermatSingularBetti
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Fintype.Prod

/-! Unqualified draft: actual singular-chain realization of compatible
finite ordered face data. This constructs a cycle candidate from a finite
signed incidence pairing; it neither assumes nor proves finite
triangulation existence, orientation-local degree comparison,
simplicial-to-singular quasi-isomorphism, or fundamental class uniqueness.

The adjacent-degree construction can be applied in every degree of
a supplied finite triangulation. No peer-owned simplex, integral
cohomology, relative homology or geometry drafts are imported.

Pinned Mathlib API: 56a005855ea17e0b0958f73ec801ae140b0a1679,
SimplicialSet/Homology/Basic.lean, SingularHomology/Basic.lean,
Algebra/BigOperators/Group/Finset/Sigma.lean, Data/Fintype/Prod.lean.
-/

namespace WST.Hodge.FiniteTriangulatedOrientation
open CategoryTheory AlgebraicTopology
open scoped BigOperators Simplicial

abbrev singularSet (T : TopCat) := TopCat.toSSet.obj T
abbrev SingularSimplex (T : TopCat) (n : ℕ) :=
  (singularSet T).obj (Opposite.op (SimplexCategory.mk n))
abbrev Coeff := ModuleCat.of ℤ ℤ

noncomputable abbrev actualChains (T : TopCat) :=
  (singularSet T).chainComplex Coeff

noncomputable abbrev C (T : TopCat) (n : ℕ) := (actualChains T).X n

-- A vertical slice of a supplied ordered triangulation. The
-- representatives are bona fide singular simplices, hence continuous
-- simplex maps via TopCat.toSSetObjEquiv. Face agreement is at the
-- actual simplex level, not equality of a residue label or a hash.
structure FaceRealization (T : TopCat) (n : ℕ) (A F : Type) where
  top : A → SingularSimplex T (n+1)
  lower : F → SingularSimplex T n
  face : A → Fin (n+2) → F
  compatible : ∀ a j, (singularSet T).δ j (top a) = lower (face a j)

abbrev Occurrence (A : Type) (n : ℕ) := A × Fin (n+2)

def faceWeight {A : Type} {n : ℕ} (c : A → ℤ)
    (o : Occurrence A n) : ℤ :=
  c o.1 * (-1 : ℤ) ^ o.2.val

def occurrenceFace {T : TopCat} {n : ℕ} {A F : Type}
    (r : FaceRealization T n A F) (o : Occurrence A n) : F :=
  r.face o.1 o.2

-- Regroup signed occurrences by actual lower-face index. This is
-- integer arithmetic; no topology, orientation or rank is inferred.
theorem sum_by_incidence {I J M : Type*} [Fintype I] [Fintype J]
    [DecidableEq J] [AddCommGroup M]
    (inc : I → J) (w : I → ℤ) (v : J → M) :
    (∑ i, w i • v (inc i)) =
      ∑ j, (∑ i, if inc i = j then w i else 0) • v j := by
  classical
  calc
    (∑ i, w i • v (inc i)) =
        ∑ i, ∑ j, (if inc i = j then w i else 0) • v j := by
      apply Finset.sum_congr rfl
      intro i _
      symm
      rw [Finset.sum_eq_single (inc i)]
      · simp
      · intro j _ hj
        simp [Ne.symm hj]
      · simp
    _ = ∑ j, ∑ i, (if inc i = j then w i else 0) • v j := Finset.sum_comm
    _ = ∑ j, (∑ i, if inc i = j then w i else 0) • v j := by
      simp only [Finset.sum_smul]

-- Pairing occurrences by a permutation preserving their face and
-- reversing their signed weight makes EACH face coefficient zero.
-- There is no division by two; the argument uses torsion-freeness of Z.
theorem paired_incidence_zero {I J : Type*} [Fintype I]
    [DecidableEq J] (inc : I → J) (w : I → ℤ) (mate : Equiv.Perm I)
    (sameFace : ∀ i, inc (mate i) = inc i)
    (oppositeWeight : ∀ i, w (mate i) = -w i) (j : J) :
    (∑ i, if inc i = j then w i else 0) = 0 := by
  have h :
      (∑ i, if inc i = j then w i else 0) =
      -(∑ i, if inc i = j then w i else 0) := by
    calc
      (∑ i, if inc i = j then w i else 0) =
          ∑ i, if inc (mate i) = j then w (mate i) else 0 :=
        (Equiv.sum_comp mate (fun i => if inc i = j then w i else 0)).symm
      _ = ∑ i, -(if inc i = j then w i else 0) := by
        apply Finset.sum_congr rfl
        intro i _
        rw [sameFace, oppositeWeight]
        by_cases hi : inc i = j <;> simp [hi]
      _ = -(∑ i, if inc i = j then w i else 0) := by
        simp only [Finset.sum_neg_distrib]
  omega

def boundaryCoeffs {T : TopCat} {n : ℕ} {A F : Type}
    [Fintype A] [DecidableEq F] (r : FaceRealization T n A F)
    (c : A → ℤ) (f : F) : ℤ :=
  ∑ o : Occurrence A n,
    if occurrenceFace r o = f then faceWeight c o else 0

-- A finite coefficient vector realizes as an actual integral singular
-- chain. We use a morphism Coeff→C_n, whose value at 1 is the chain;
-- the inclusion ιChainComplex is the actual Mathlib coproduct summand.
noncomputable def realizeChain (T : TopCat) {n : ℕ} {I : Type}
    [Fintype I] (rep : I → SingularSimplex T n) (c : I → ℤ) :
    Coeff ⟶ C T n :=
  ∑ i, c i • (singularSet T).ιChainComplex (R := Coeff) (rep i)

noncomputable def topChain {T : TopCat} {n : ℕ} {A F : Type}
    [Fintype A] (r : FaceRealization T n A F) (c : A → ℤ) :
    Coeff ⟶ C T (n+1) :=
  realizeChain T r.top c

noncomputable def lowerChain {T : TopCat} {n : ℕ} {A F : Type}
    [Fintype F] (r : FaceRealization T n A F) (c : F → ℤ) :
    Coeff ⟶ C T n :=
  realizeChain T r.lower c

-- The adjacent-degree chain-map square, for arbitrary integer
-- coefficients, into the actual singular-chain differential.
theorem topChain_boundary {T : TopCat} {n : ℕ} {A F : Type}
    [Fintype A] [Fintype F] [DecidableEq F]
    (r : FaceRealization T n A F) (c : A → ℤ) :
    topChain r c ≫ (actualChains T).d (n+1) n =
      lowerChain r (boundaryCoeffs r c) := by
  unfold topChain lowerChain realizeChain boundaryCoeffs
  calc
    (∑ i, c i • (singularSet T).ιChainComplex (R := Coeff) (r.top i)) ≫
          (actualChains T).d (n+1) n =
        ∑ i, ∑ j : Fin (n+2),
          (c i * (-1 : ℤ) ^ j.val) •
            (singularSet T).ιChainComplex (R := Coeff) (r.lower (r.face i j)) := by
      simp only [Preadditive.sum_comp, Preadditive.zsmul_comp,
        SSet.ιChainComplex_d, smul_sum, smul_smul, r.compatible]
    _ = ∑ o : Occurrence A n, faceWeight c o •
          (singularSet T).ιChainComplex (R := Coeff) (r.lower (occurrenceFace r o)) := by
      simpa [faceWeight, occurrenceFace] using
        (Finset.sum_product' (Finset.univ : Finset A)
          (Finset.univ : Finset (Fin (n+2))) (fun i j =>
            (c i * (-1 : ℤ) ^ j.val) •
              (singularSet T).ιChainComplex (R := Coeff) (r.lower (r.face i j)))).symm
    _ = ∑ f, (∑ o : Occurrence A n,
          if occurrenceFace r o = f then faceWeight c o else 0) •
          (singularSet T).ιChainComplex (R := Coeff) (r.lower f) :=
      sum_by_incidence (occurrenceFace r) (faceWeight c)
        (fun f => (singularSet T).ιChainComplex (R := Coeff) (r.lower f))

-- The finite local combinatorial orientation certificate. On a
-- triangulated closed oriented manifold the two top occurrences
-- at an interior codimension-one face have opposite induced signs.
-- We retain that condition as explicit data and do not assume that
-- arbitrary compatible face realizations are geometric triangulations.
structure PairedOrientation {T : TopCat} {n : ℕ} {A F : Type}
    (r : FaceRealization T n A F) where
  sign : A → ℤ
  sign_unit : ∀ a, sign a = 1 ∨ sign a = -1
  mate : Equiv.Perm (Occurrence A n)
  involutive : Function.Involutive mate
  sameFace : ∀ o, occurrenceFace r (mate o) = occurrenceFace r o
  opposite : ∀ o, faceWeight sign (mate o) = -faceWeight sign o

theorem oriented_boundary_zero {T : TopCat} {n : ℕ} {A F : Type}
    [Fintype A] [Fintype F] [DecidableEq F]
    (r : FaceRealization T n A F) (o : PairedOrientation r) :
    topChain r o.sign ≫ (actualChains T).d (n+1) n = 0 := by
  rw [topChain_boundary]
  unfold lowerChain realizeChain boundaryCoeffs
  apply Finset.sum_eq_zero
  intro f _
  rw [paired_incidence_zero (occurrenceFace r) (faceWeight o.sign)
      o.mate o.sameFace o.opposite f, zero_smul]

noncomputable def orientationCycleCandidate {T : TopCat} {n : ℕ} {A F : Type}
    [Fintype A] (r : FaceRealization T n A F) (o : PairedOrientation r) :
    C T (n+1) := topChain r o.sign 1

theorem orientationCycleCandidate_boundary {T : TopCat} {n : ℕ} {A F : Type}
    [Fintype A] [Fintype F] [DecidableEq F]
    (r : FaceRealization T n A F) (o : PairedOrientation r) :
    (actualChains T).d (n+1) n (orientationCycleCandidate r o) = 0 := by
  have h := congrArg (fun f : Coeff ⟶ C T n => f 1) (oriented_boundary_zero r o)
  simpa [orientationCycleCandidate] using h

#print axioms sum_by_incidence
#print axioms paired_incidence_zero
#print axioms topChain_boundary
#print axioms oriented_boundary_zero
#print axioms orientationCycleCandidate_boundary
end WST.Hodge.FiniteTriangulatedOrientation

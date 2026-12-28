import HodgeAffineSingularBoundary
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Positivity.Basic

/-! Actual recursive barycentric subdivision pieces in any finite
dimension, realized as integral singular chains. The degree-zero
cone rule, augmented cancellation, and degree-one chain identity
are proved explicitly. This is not yet the all-degree chain map,
subdivision homotopy, mesh reduction, or excision theorem. -/

namespace WST.Hodge.AffineSubdivision
open CategoryTheory AlgebraicTopology Convexity
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
noncomputable section

/-- Equal positive weights on the vertices of the actual standard simplex. -/
def uniformWeights (n : ℕ) : Δ n where
  weights := Finsupp.equivFunOnFinite.symm (fun _ => (↑(n+1) : ℝ)⁻¹)
  nonneg i := by simp <;> positivity
  total := by
    rw [Finsupp.sum_fintype _ _ (by simp)]
    have h : (↑(n+1) : ℝ) ≠ 0 := by positivity
    simpa [nsmul_eq_mul] using mul_inv_cancel₀ h

lemma uniformWeights_coord (n : ℕ) (i : Fin (n+1)) :
    (uniformWeights n).weights i = (↑(n+1) : ℝ)⁻¹ := by
  simp [uniformWeights]

/-- Actual barycenter of an arbitrary ordered vertex tuple. -/
def center {m n : ℕ} (v : Fin (n+1) → Δ m) : Δ m :=
  affineMap v (uniformWeights n)

lemma center_coord {m n : ℕ} (v : Fin (n+1) → Δ m) (i : Fin (m+1)) :
    (center v).weights i = ∑ j, (↑(n+1) : ℝ)⁻¹ * (v j).weights i := by
  change (iConvexComb (uniformWeights n) v).weights i = _
  rw [affine_coord]
  simp only [uniformWeights_coord]

/-- The face-choice index of recursive barycentric subdivision.
At each step one picks the omitted vertex of the current face. -/
def PieceIndex : ℕ → Type
  | 0 => Unit
  | n+1 => Fin (n+2) × PieceIndex n

instance pieceIndexFintype : (n : ℕ) → Fintype (PieceIndex n)
  | 0 => inferInstanceAs (Fintype Unit)
  | n+1 =>
    letI := pieceIndexFintype n
    inferInstanceAs (Fintype (Fin (n+2) × PieceIndex n))

def pieceWeight : (n : ℕ) → PieceIndex n → ℤ
  | 0, _ => 1
  | n+1, p => (-1 : ℤ)^p.1.val * pieceWeight n p.2

/-- S_n(v) is the cone with apex center(v) on each recursively
subdivided oriented face. Choice indices and coefficients are kept
separate; repeated or degenerate vertices are permitted. -/
def piece (m : ℕ) : (n : ℕ) → (Fin (n+1) → Δ m) →
    PieceIndex n → (Fin (n+1) → Δ m)
  | 0, v, _ => v
  | n+1, v, p => coneVertices (center v)
      (piece m n (deleteVertex v p.1) p.2)

/-- Realization in the actual integral singular chain object, represented
as a morphism Z -> chains. No discrete replacement of the target. -/
def subdividedChain {m : ℕ} {X : TopCat} (σ : C(Δ m, X))
    (n : ℕ) (v : Fin (n+1) → Δ m) : Coeff ⟶ Ch X n :=
  ∑ p : PieceIndex n, pieceWeight n p • gen (realizeSingular σ (piece m n v p))

theorem subdivision_zero {m : ℕ} {X : TopCat} (σ : C(Δ m, X))
    (v : Fin 1 → Δ m) :
    subdividedChain σ 0 v = gen (realizeSingular σ v) := by
  change (∑ _ : Unit, (1 : ℤ) • gen (realizeSingular σ v)) = _
  simp

/-- Exact recursive finite-chain expression, in the actual singular complex. -/
theorem subdivision_succ {m n : ℕ} {X : TopCat} (σ : C(Δ m, X))
    (v : Fin (n+2) → Δ m) :
    subdividedChain σ (n+1) v =
      ∑ j : Fin (n+2), ∑ p : PieceIndex n,
        ((-1 : ℤ)^j.val * pieceWeight n p) •
          gen (realizeSingular σ (coneVertices (center v)
            (piece m n (deleteVertex v j) p))) := by
  unfold subdividedChain
  change (∑ p : Fin (n+2) × PieceIndex n,
    ((-1 : ℤ)^p.1.val * pieceWeight n p.2) •
      gen (realizeSingular σ (coneVertices (center v)
        (piece m n (deleteVertex v p.1) p.2)))) = _
  rw [Fintype.sum_prod_type]

def point {m : ℕ} (b : Δ m) : Fin 1 → Δ m := fun _ => b

lemma cone_delete_one {m : ℕ} (b : Δ m) (v : Fin 1 → Δ m) :
    deleteVertex (coneVertices b v) 1 = point b := by
  funext i
  have hi : i = 0 := by
    apply Fin.ext
    omega
  subst i
  rfl

/-- Endpoint correction in degree zero: ∂[b,v]=[v]−[b]. -/
theorem cone_boundary_zero {m : ℕ} {X : TopCat}
    (σ : C(Δ m, X)) (b : Δ m) (v : Fin 1 → Δ m) :
    gen (realizeSingular σ (coneVertices b v)) ≫ (chains X).d 1 0 =
      gen (realizeSingular σ v) - gen (realizeSingular σ (point b)) := by
  unfold gen
  rw [SSet.ιChainComplex_d, Fin.sum_univ_two]
  rw [actual_cone_face_zero, actual_affine_face, cone_delete_one]
  simp [sub_eq_add_neg]

/-- Exact augmentation coefficient of an arbitrary finite coned
zero-chain. It is the only obstruction to ∂cone(c)=c in degree zero. -/
theorem finite_zero_cone_boundary {m : ℕ} {X : TopCat} {A : Type*}
    [Fintype A] (σ : C(Δ m, X)) (b : Δ m)
    (v : A → Fin 1 → Δ m) (c : A → ℤ) :
    (∑ a, c a • gen (realizeSingular σ (coneVertices b (v a)))) ≫
      (chains X).d 1 0 =
    (∑ a, c a • gen (realizeSingular σ (v a))) -
      (∑ a, c a) • gen (realizeSingular σ (point b)) := by
  rw [Preadditive.sum_comp]
  simp_rw [Preadditive.zsmul_comp, cone_boundary_zero, zsmul_sub,
    Finset.sum_sub_distrib, Finset.sum_smul]

theorem augmented_zero_cone_boundary {m : ℕ} {X : TopCat} {A : Type*}
    [Fintype A] (σ : C(Δ m, X)) (b : Δ m)
    (v : A → Fin 1 → Δ m) (c : A → ℤ) (h : ∑ a, c a = 0) :
    (∑ a, c a • gen (realizeSingular σ (coneVertices b (v a)))) ≫
      (chains X).d 1 0 = ∑ a, c a • gen (realizeSingular σ (v a)) := by
  rw [finite_zero_cone_boundary, h, zero_zsmul, sub_zero]

/-- The recursive chain in dimension one consists of its two
center-to-endpoint edges with the correct alternating signs. -/
theorem subdivision_one {m : ℕ} {X : TopCat} (σ : C(Δ m, X))
    (v : Fin 2 → Δ m) :
    subdividedChain σ 1 v =
      gen (realizeSingular σ (coneVertices (center v) (deleteVertex v 0))) -
      gen (realizeSingular σ (coneVertices (center v) (deleteVertex v 1))) := by
  rw [subdivision_succ]
  change (∑ j : Fin 2, ∑ _ : Unit, ((-1 : ℤ)^j.val * 1) •
    gen (realizeSingular σ (coneVertices (center v) (deleteVertex v j)))) = _
  simp [Fin.sum_univ_two, sub_eq_add_neg]

/-- The first genuine subdivision chain-map step in the actual
integral singular complex: ∂S₁(v)=S₀∂(v). -/
theorem subdivision_boundary_one {m : ℕ} {X : TopCat} (σ : C(Δ m, X))
    (v : Fin 2 → Δ m) :
    subdividedChain σ 1 v ≫ (chains X).d 1 0 =
      ∑ j : Fin 2, (-1 : ℤ)^j.val • subdividedChain σ 0 (deleteVertex v j) := by
  rw [subdivision_one, Preadditive.sub_comp, cone_boundary_zero, cone_boundary_zero]
  simp [Fin.sum_univ_two, subdivision_zero, sub_eq_add_neg]
  <;> abel

#print axioms uniformWeights_coord
#print axioms center_coord
#print axioms pieceIndexFintype
#print axioms pieceWeight
#print axioms piece
#print axioms subdivision_zero
#print axioms subdivision_succ
#print axioms cone_delete_one
#print axioms cone_boundary_zero
#print axioms finite_zero_cone_boundary
#print axioms augmented_zero_cone_boundary
#print axioms subdivision_one
#print axioms subdivision_boundary_one

end
end WST.Hodge.AffineSubdivision

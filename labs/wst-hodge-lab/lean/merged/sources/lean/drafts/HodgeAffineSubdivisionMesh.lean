import HodgeAffineSubdivision
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-! Actual standard-simplex coordinate diameter contraction for the
qualified recursive barycentric subdivision pieces. The metric
is measured coordinatewise, hence bounds the finite-coordinate sup
distance of the whole affine image. No compactness/Lebesgue number,
actual finite-chain expansion, smallness, excision or geometry claimed. -/

namespace WST.Hodge.AffineSubdivisionMesh
open Convexity
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSubdivision
noncomputable section

/-- Uniform bound on absolute coordinate distances of all input vertices. -/
def diamBound {m n : ℕ} (v : Fin (n+1) → Δ m) (D : ℝ) : Prop :=
  ∀ i j : Fin (n+1), ∀ k : Fin (m+1), |(v i).weights k - (v j).weights k| ≤ D

def meshFactor (n : ℕ) : ℝ := (n : ℝ) / ((n : ℝ) + 1)

lemma meshFactor_nonneg (n : ℕ) : 0 ≤ meshFactor n := by
  unfold meshFactor
  positivity

lemma meshFactor_lt_one (n : ℕ) : meshFactor n < 1 := by
  unfold meshFactor
  apply (div_lt_one (by positivity)).2
  linarith

lemma meshFactor_mono_succ (n : ℕ) : meshFactor n ≤ meshFactor (n+1) := by
  unfold meshFactor
  rw [Nat.cast_succ]
  apply (div_le_div_iff₀ (by positivity) (by positivity)).2
  nlinarith

/-- Exact coordinate difference of an affine combination and a point. -/
lemma affine_diff_sum {m n : ℕ} (v : Fin (n+1) → Δ m) (w : Δ n)
    (a : Δ m) (k : Fin (m+1)) :
    (affineMap v w).weights k - a.weights k =
      ∑ i, w.weights i * ((v i).weights k - a.weights k) := by
  change (iConvexComb w v).weights k - a.weights k = _
  rw [affine_coord]
  simp_rw [mul_sub]
  rw [Finset.sum_sub_distrib, ← Finset.sum_mul, w.total_of_fintype, one_mul]

/-- Convex combination is coordinatewise nonexpansive relative to a
fixed point whenever each of its vertices obeys the same bound. -/
theorem affine_from_point {m n : ℕ} (v : Fin (n+1) → Δ m) (w : Δ n)
    (a : Δ m) (D : ℝ)
    (h : ∀ i : Fin (n+1), ∀ k : Fin (m+1), |(v i).weights k - a.weights k| ≤ D)
    (k : Fin (m+1)) :
    |(affineMap v w).weights k - a.weights k| ≤ D := by
  rw [affine_diff_sum]
  calc
    |∑ i, w.weights i * ((v i).weights k - a.weights k)| ≤
        ∑ i, |w.weights i * ((v i).weights k - a.weights k)| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, w.weights i * D := by
      apply Finset.sum_le_sum
      intro i _
      rw [abs_mul, abs_of_nonneg (w.weights_nonneg i)]
      exact mul_le_mul_of_nonneg_left (h i k) (w.weights_nonneg i)
    _ = D := by rw [← Finset.sum_mul, w.total_of_fintype, one_mul]

theorem affine_diameter {m n : ℕ} (v : Fin (n+1) → Δ m) (D : ℝ)
    (h : diamBound v D) (w w' : Δ n) (k : Fin (m+1)) :
    |(affineMap v w).weights k - (affineMap v w').weights k| ≤ D := by
  apply affine_from_point v w (affineMap v w') D _ k
  intro i j
  rw [abs_sub_comm]
  exact affine_from_point v w' (v i) D (fun r k => h r i k) j

lemma center_from_point {m n : ℕ} (v : Fin (n+1) → Δ m) (a : Δ m) (D : ℝ)
    (h : ∀ i : Fin (n+1), ∀ k : Fin (m+1), |(v i).weights k - a.weights k| ≤ D)
    (k : Fin (m+1)) :
    |(center v).weights k - a.weights k| ≤ D :=
  affine_from_point v (uniformWeights n) a D h k

/-- Exact sharper center bound: the summand at i is zero, and the
remaining Finset contains n terms, not n+1. -/
theorem center_vertex_bound {m n : ℕ} (v : Fin (n+1) → Δ m) (D : ℝ)
    (h : diamBound v D) (i : Fin (n+1)) (k : Fin (m+1)) :
    |(center v).weights k - (v i).weights k| ≤ meshFactor n * D := by
  change |(affineMap v (uniformWeights n)).weights k - (v i).weights k| ≤ _
  rw [affine_diff_sum]
  simp only [uniformWeights_coord]
  have hsum :
      (∑ j : Fin (n+1), (↑(n+1) : ℝ)⁻¹ * ((v j).weights k - (v i).weights k)) =
      ∑ j ∈ (Finset.univ : Finset (Fin (n+1))).erase i,
        (↑(n+1) : ℝ)⁻¹ * ((v j).weights k - (v i).weights k) := by
    rw [← Finset.sum_erase_add _ _ (Finset.mem_univ i)]
    simp
  rw [hsum]
  calc
    |∑ j ∈ (Finset.univ : Finset (Fin (n+1))).erase i,
        (↑(n+1) : ℝ)⁻¹ * ((v j).weights k - (v i).weights k)| ≤
      ∑ j ∈ (Finset.univ : Finset (Fin (n+1))).erase i,
        |(↑(n+1) : ℝ)⁻¹ * ((v j).weights k - (v i).weights k)| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j ∈ (Finset.univ : Finset (Fin (n+1))).erase i,
        (↑(n+1) : ℝ)⁻¹ * D := by
      apply Finset.sum_le_sum
      intro j _
      rw [abs_mul, abs_of_nonneg (by positivity : 0 ≤ (↑(n+1) : ℝ)⁻¹)]
      exact mul_le_mul_of_nonneg_left (h j i k) (by positivity)
    _ = meshFactor n * D := by
      simp [Finset.card_erase_of_mem (Finset.mem_univ i), nsmul_eq_mul,
        meshFactor, div_eq_mul_inv, mul_assoc]

/-- All vertices of a recursive piece obey any input-vertex bound
relative to an arbitrary fixed point. This is the convex-hull
consequence needed for apex/base distances, without a hull witness. -/
theorem piece_from_point {m : ℕ} :
    ∀ (n : ℕ) (v : Fin (n+1) → Δ m) (a : Δ m) (D : ℝ),
      (∀ i : Fin (n+1), ∀ k : Fin (m+1), |(v i).weights k - a.weights k| ≤ D) →
      ∀ (p : PieceIndex n) (i : Fin (n+1)) (k : Fin (m+1)),
        |(piece m n v p i).weights k - a.weights k| ≤ D := by
  intro n
  induction n with
  | zero =>
    intro v a D h p i k
    exact h i k
  | succ n ih =>
    intro v a D h p i k
    refine Fin.cases ?_ (fun j => ?_) i
    · change |(center v).weights k - a.weights k| ≤ D
      exact center_from_point v a D h k
    · change |(piece m n (deleteVertex v p.1) p.2 j).weights k - a.weights k| ≤ D
      exact ih (deleteVertex v p.1) a D (fun r k => h (p.1.succAbove r) k) p.2 j k

/-- Every recursive simplex piece contracts the vertex coordinate
diameter by n/(n+1), with the dimension-zero result exactly zero. -/
theorem piece_mesh {m : ℕ} :
    ∀ (n : ℕ) (v : Fin (n+1) → Δ m) (D : ℝ), 0 ≤ D →
      diamBound v D → ∀ p : PieceIndex n, diamBound (piece m n v p) (meshFactor n * D) := by
  intro n
  induction n with
  | zero =>
    intro v D hD h p i j k
    have e : i = j := by apply Fin.ext; omega
    rw [e]
    simp [meshFactor]
  | succ n ih =>
    intro v D hD h p i j k
    have hbase : ∀ r : Fin (n+1), ∀ k : Fin (m+1),
        |(piece m n (deleteVertex v p.1) p.2 r).weights k - (center v).weights k| ≤
          meshFactor (n+1) * D :=
      piece_from_point n (deleteVertex v p.1) (center v) (meshFactor (n+1)*D)
        (fun r k => by
          rw [abs_sub_comm]
          exact center_vertex_bound v D h (p.1.succAbove r) k) p.2
    have hf : diamBound (deleteVertex v p.1) D := fun r s k =>
      h (p.1.succAbove r) (p.1.succAbove s) k
    refine Fin.cases ?_ (fun r => ?_) i
    · refine Fin.cases ?_ (fun s => ?_) j
      · change |(center v).weights k - (center v).weights k| ≤ _
        simp only [sub_self, abs_zero]
        exact mul_nonneg (meshFactor_nonneg _) hD
      · change |(center v).weights k - (piece m n (deleteVertex v p.1) p.2 s).weights k| ≤ _
        rw [abs_sub_comm]
        exact hbase s k
    · refine Fin.cases ?_ (fun s => ?_) j
      · change |(piece m n (deleteVertex v p.1) p.2 r).weights k - (center v).weights k| ≤ _
        exact hbase r k
      · change |(piece m n (deleteVertex v p.1) p.2 r).weights k -
            (piece m n (deleteVertex v p.1) p.2 s).weights k| ≤ _
        exact (ih (deleteVertex v p.1) D hD hf p.2 r s k).trans
          (mul_le_mul_of_nonneg_right (meshFactor_mono_succ n) hD)

/-- Bound every coordinate distance in the whole affine image of
one piece, not just its vertices. -/
theorem piece_affine_mesh {m n : ℕ} (v : Fin (n+1) → Δ m) (D : ℝ)
    (hD : 0 ≤ D) (h : diamBound v D) (p : PieceIndex n)
    (w w' : Δ n) (k : Fin (m+1)) :
    |(affineMap (piece m n v p) w).weights k -
        (affineMap (piece m n v p) w').weights k| ≤ meshFactor n * D :=
  affine_diameter (piece m n v p) _ (piece_mesh n v D hD h p) w w' k

/-- Any actual standard-simplex coordinate lies in [0,1], so
every tuple of standard-simplex points has initial diameter ≤1. -/
theorem initial_diamBound {m n : ℕ} (v : Fin (n+1) → Δ m) : diamBound v 1 := by
  intro i j k
  have hi₀ := (v i).weights_nonneg k
  have hj₀ := (v j).weights_nonneg k
  have hi₁ := (v i).weights_apply_le_one k
  have hj₁ := (v j).weights_apply_le_one k
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- Select one recursive piece at each successive refinement. -/
def refinedTuple {m n : ℕ} (v : Fin (n+1) → Δ m) (p : ℕ → PieceIndex n) :
    ℕ → (Fin (n+1) → Δ m)
  | 0 => v
  | N+1 => piece m n (refinedTuple v p N) (p N)

/-- Geometric decay along every literal sequence of repeated
affine piece refinements. This is a tuple-level statement, not yet
a formal expansion of powers of the actual global chain map. -/
theorem refinedTuple_mesh {m n : ℕ} (v : Fin (n+1) → Δ m) (D : ℝ)
    (hD : 0 ≤ D) (h : diamBound v D) (p : ℕ → PieceIndex n) :
    ∀ N : ℕ, diamBound (refinedTuple v p N) ((meshFactor n)^N * D) := by
  intro N
  induction N with
  | zero => simpa [refinedTuple] using h
  | succ N ih =>
    have hD' : 0 ≤ (meshFactor n)^N * D :=
      mul_nonneg (pow_nonneg (meshFactor_nonneg n) N) hD
    have h' := piece_mesh n (refinedTuple v p N) _ hD' ih (p N)
    simpa [refinedTuple, pow_succ, mul_assoc, mul_left_comm, mul_comm] using h'

#print axioms meshFactor_nonneg
#print axioms meshFactor_lt_one
#print axioms meshFactor_mono_succ
#print axioms affine_diff_sum
#print axioms affine_from_point
#print axioms affine_diameter
#print axioms center_from_point
#print axioms center_vertex_bound
#print axioms piece_from_point
#print axioms piece_mesh
#print axioms piece_affine_mesh
#print axioms initial_diamBound
#print axioms refinedTuple_mesh

end
end WST.Hodge.AffineSubdivisionMesh

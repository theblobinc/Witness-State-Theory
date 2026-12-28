import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

/-! Interface between ground-linear translate sums and extension-valued
projections. Character covariance and the two orthogonality sums are
explicit premises, not assertions of the geometric action. -/
namespace WST.Hodge.TameWeightedProjection
open scoped BigOperators

theorem weighted_evaluation
    {R K V G : Type*} [CommRing R] [CommRing K] [Algebra R K]
    [AddCommGroup V] [Module R V] [Fintype G]
    (P : V →ₗ[R] K) (T : G → V → V) (v : V)
    (c : G → R) (chi : G → K)
    (cov : ∀ u, P (T u v) = chi u * P v) :
    P (∑ u, c u • T u v) =
      (∑ u, algebraMap R K (c u) * chi u) * P v := by
  classical
  rw [map_sum, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro u _
  rw [map_smul, cov, Algebra.smul_def, mul_assoc]

theorem trace_weight_sum
    {R K G : Type*} [CommRing R] [CommRing K] [Algebra R K]
    [Fintype G] (c : G → R) (psi chi : G → K) (d : K)
    (coeff : ∀ u, algebraMap R K (c u) = d * psi u + d^2 * (psi u)^2) :
    (∑ u, algebraMap R K (c u) * chi u) =
      d * (∑ u, psi u * chi u) + d^2 * (∑ u, (psi u)^2 * chi u) := by
  classical
  simp only [coeff, add_mul, mul_assoc, Finset.sum_add_distrib, Finset.mul_sum]

theorem trace_project_diagonal
    {R K V G : Type*} [CommRing R] [CommRing K] [Algebra R K]
    [AddCommGroup V] [Module R V] [Fintype G]
    (P : V →ₗ[R] K) (T : G → V → V) (v : V)
    (c : G → R) (psi chi : G → K) (d : K)
    (cov : ∀ u, P (T u v) = chi u * P v)
    (coeff : ∀ u, algebraMap R K (c u) = d * psi u + d^2 * (psi u)^2)
    (same : (∑ u, psi u * chi u) = 1)
    (other : (∑ u, (psi u)^2 * chi u) = 0) :
    P (∑ u, c u • T u v) = d * P v := by
  rw [weighted_evaluation P T v c chi cov, trace_weight_sum c psi chi d coeff, same, other]
  simp

theorem trace_project_offblock
    {R K V G : Type*} [CommRing R] [CommRing K] [Algebra R K]
    [AddCommGroup V] [Module R V] [Fintype G]
    (P : V →ₗ[R] K) (T : G → V → V) (v : V)
    (c : G → R) (psi chi : G → K) (d : K)
    (cov : ∀ u, P (T u v) = chi u * P v)
    (coeff : ∀ u, algebraMap R K (c u) = d * psi u + d^2 * (psi u)^2)
    (first : (∑ u, psi u * chi u) = 0)
    (second : (∑ u, (psi u)^2 * chi u) = 0) :
    P (∑ u, c u • T u v) = 0 := by
  rw [weighted_evaluation P T v c chi cov, trace_weight_sum c psi chi d coeff, first, second]
  simp

theorem normalized_project
    {R K V G : Type*} [CommRing R] [CommRing K] [Algebra R K]
    [AddCommGroup V] [Module R V] [Fintype G]
    (P : V →ₗ[R] K) (T : G → V → V) (v : V)
    (c : G → R) (chi : G → K) (epsilon : K)
    (cov : ∀ u, P (T u v) = chi u * P v)
    (orth : (∑ u, algebraMap R K (c u) * chi u) = epsilon) :
    P (∑ u, c u • T u v) = epsilon * P v := by
  rw [weighted_evaluation P T v c chi cov, orth]

#print axioms weighted_evaluation
#print axioms trace_weight_sum
#print axioms trace_project_diagonal
#print axioms trace_project_offblock
#print axioms normalized_project
end WST.Hodge.TameWeightedProjection

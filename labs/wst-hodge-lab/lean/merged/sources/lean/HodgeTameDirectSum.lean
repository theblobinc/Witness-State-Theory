import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Data.ZMod.Basic

/-! Direct-sum rank lower bound by block-separating evaluations.
The source vectors belong to the chosen translate submodule. No actual
cycle-to-Betti identification is asserted here. -/
namespace WST.Hodge.TameDirectSum
open scoped BigOperators

theorem separated_coefficients
    {K B : Type*} [Field K] [Fintype B]
    {V : Type*} [AddCommGroup V] [Module K V]
    (n : B → Nat) (v : ∀ b, Fin (n b) → V)
    (probe : ∀ b, V →ₗ[K] (Fin (n b) → K))
    (cross : ∀ b c, b ≠ c → ∀ i, probe b (v c i) = 0)
    (localKernel : ∀ b (x : Fin (n b) → K),
      (∑ i, x i • probe b (v b i)) = 0 → ∀ i, x i = 0)
    (coef : ∀ b, Fin (n b) → K)
    (rel : (∑ b, ∑ i, coef b i • v b i) = 0) :
    ∀ b i, coef b i = 0 := by
  classical
  intro b
  apply localKernel b
  have h := congrArg (probe b) rel
  simp only [map_sum, map_smul, map_zero] at h
  have ht : (∑ c, ∑ i, coef c i • probe b (v c i)) =
      ∑ i, coef b i • probe b (v b i) := by
    apply Finset.sum_eq_single b
    · intro c hc hcb
      have hbc : b ≠ c := Ne.symm hcb
      simp [cross b c hbc]
    · simp
  rw [ht] at h
  exact h

theorem separated_linearIndependent
    {K B : Type*} [Field K] [Fintype B]
    {V : Type*} [AddCommGroup V] [Module K V]
    (n : B → Nat) (v : ∀ b, Fin (n b) → V)
    (probe : ∀ b, V →ₗ[K] (Fin (n b) → K))
    (cross : ∀ b c, b ≠ c → ∀ i, probe b (v c i) = 0)
    (localKernel : ∀ b (x : Fin (n b) → K),
      (∑ i, x i • probe b (v b i)) = 0 → ∀ i, x i = 0) :
    LinearIndependent K (fun a : Sigma (fun b => Fin (n b)) => v a.1 a.2) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro g hg
  have rel : (∑ b, ∑ i, g ⟨b,i⟩ • v b i) = 0 := by
    rw [← Fintype.sum_sigma']
    exact hg
  rintro ⟨b,i⟩
  exact separated_coefficients n v probe cross localKernel (fun b i => g ⟨b,i⟩) rel b i

-- Each selected block is exactly a rows-as-cycles matrix. The local
-- condition uses its transpose, so no symmetry assumption is made.
theorem block_kernel_of_det
    {K : Type*} [Field K] {n : Nat}
    (M : Matrix (Fin n) (Fin n) K) (hdet : M.det ≠ 0)
    (x : Fin n → K)
    (h : (∑ i, x i • M i) = 0) : ∀ i, x i = 0 := by
  classical
  have hu : IsUnit M := M.isUnit_iff_isUnit_det.mpr (isUnit_iff_ne_zero.mpr hdet)
  have hi : LinearIndependent K M.row := Matrix.linearIndependent_row_iff_isUnit.mpr hu
  exact (Fintype.linearIndependent_iff.mp hi) x h

theorem separated_of_determinants
    {K B : Type*} [Field K] [Fintype B]
    {V : Type*} [AddCommGroup V] [Module K V]
    (n : B → Nat) (v : ∀ b, Fin (n b) → V)
    (probe : ∀ b, V →ₗ[K] (Fin (n b) → K))
    (M : ∀ b, Matrix (Fin (n b)) (Fin (n b)) K)
    (cross : ∀ b c, b ≠ c → ∀ i, probe b (v c i) = 0)
    (diag : ∀ b i, probe b (v b i) = M b i)
    (det : ∀ b, (M b).det ≠ 0) :
    LinearIndependent K (fun a : Sigma (fun b => Fin (n b)) => v a.1 a.2) := by
  apply separated_linearIndependent n v probe cross
  intro b x h
  apply block_kernel_of_det (M b) (det b) x
  simpa only [diag] using h

-- Conditional geometric interface: if all vectors are in the actual
-- translate span S, the weighted block count is a lower bound on rank.
theorem span_finrank_lower
    {K B : Type*} [Field K] [Fintype B]
    {V : Type*} [AddCommGroup V] [Module K V]
    (S : Submodule K V) [Module.Finite K S] (n : B → Nat)
    (v : ∀ b, Fin (n b) → S)
    (probe : ∀ b, S →ₗ[K] (Fin (n b) → K))
    (M : ∀ b, Matrix (Fin (n b)) (Fin (n b)) K)
    (cross : ∀ b c, b ≠ c → ∀ i, probe b (v c i) = 0)
    (diag : ∀ b i, probe b (v b i) = M b i)
    (det : ∀ b, (M b).det ≠ 0) :
    (∑ b, n b) ≤ Module.finrank K S := by
  classical
  have h := separated_of_determinants n v probe M cross diag det
  have hcard := h.fintype_card_le_finrank
  simpa only [Fintype.card_sigma, Fintype.card_fin] using hcard

-- Linear combinations of actual translate profiles remain in their
-- ground-field span. This is the sole membership step used by the
-- trace coefficients, when the finite character identities are supplied.
theorem translated_combination_mem
    {K I : Type*} [Field K] [Fintype I]
    {V : Type*} [AddCommGroup V] [Module K V]
    (S : Submodule K V) (v : I → V) (c : I → K)
    (h : ∀ i, v i ∈ S) : (∑ i, c i • v i) ∈ S := by
  exact S.sum_mem (fun i _ => S.smul_mem (c i) (h i))

-- Ambient extension: the primitive probes vanish on the hyperplane
-- square, whereas its reference-plane evaluation is 1. Correcting each
-- primitive vector by this ambient class preserves every primitive probe.
theorem ambient_correction
    {K V W : Type*} [Field K] [AddCommGroup V] [Module K V]
    [AddCommGroup W] [Module K W]
    (probe : V →ₗ[K] W) (ref : V →ₗ[K] K) (h v : V)
    (href : ref h = 1) (hprobe : probe h = 0) :
    ref (v - ref v • h) = 0 ∧ probe (v - ref v • h) = probe v := by
  constructor <;> simp [href, hprobe]

theorem ambient_independent
    {K V I : Type*} [Field K] [AddCommGroup V] [Module K V]
    [Fintype I] (v : I → V) (h : V) (ref : V →ₗ[K] K)
    (hv : LinearIndependent K v) (hzero : ∀ i, ref (v i) = 0)
    (hone : ref h = 1) :
    LinearIndependent K (Sum.elim (fun _ : PUnit => h) v) := by
  classical
  rw [Fintype.linearIndependent_iff] at hv ⊢
  intro g hg
  rw [Fintype.sum_sum_type] at hg
  simp only [Sum.elim_inl, Sum.elim_inr, Fintype.sum_unique] at hg
  have hh := congrArg ref hg
  have hc : g (Sum.inl PUnit.unit) = 0 := by
    simpa [map_sum, hzero, hone] using hh
  rw [hc, zero_smul, zero_add] at hg
  intro i
  cases i with
  | inl i => cases i; exact hc
  | inr i => exact hv (fun j => g (Sum.inr j)) hg i

#print axioms separated_coefficients
#print axioms separated_linearIndependent
#print axioms block_kernel_of_det
#print axioms separated_of_determinants
#print axioms span_finrank_lower
#print axioms translated_combination_mem
#print axioms ambient_correction
#print axioms ambient_independent
end WST.Hodge.TameDirectSum

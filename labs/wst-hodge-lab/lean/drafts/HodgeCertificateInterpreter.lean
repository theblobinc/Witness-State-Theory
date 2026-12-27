import Mathlib

/-! A scalar, typed row-operation interpreter. Its soundness theorem is
over a commutative ring (so it applies both to integer presentations and
to F₂/F₃). It does not use an oracle or native_decide. Large packed
certificates still require an accepted concrete kernel replay, and a
proof of equivalence between the packed and scalar implementations. -/
namespace WST.Hodge.CertificateInterpreter

noncomputable section

variable {R I J : Type*} [CommRing R] [Fintype J]

abbrev Rows (R I J : Type*) := I → J → R

def dot (a x : J → R) : R := ∑ j, a j * x j

def Solves (A : Rows R I J) (x : J → R) : Prop :=
  ∀ i, dot (A i) x = 0

theorem dot_combination (a b x : J → R) (c : R) :
    dot (fun j => a j + c*b j) x = dot a x + c*dot b x := by
  simp [dot, add_mul, Finset.sum_add_distrib, mul_assoc, Finset.mul_sum]

theorem dot_scale (a x : J → R) (c : R) :
    dot (fun j => c*a j) x = c*dot a x := by
  simp [dot, mul_assoc, Finset.mul_sum]

-- Simultaneously clear a whole pivot column: every other row receives
-- a multiple of the same unchanged pivot row. This is one certified
-- operation, rather than a separate proof for every target row.
def clear (A : Rows R I J) (i : I) (c : I → R) : Rows R I J :=
  fun k j => A k j + c k * A i j

theorem clear_preserves (A : Rows R I J) (i : I) (c : I → R)
    (h : c i = 0) (x : J → R) :
    Solves (clear A i c) x ↔ Solves A x := by
  constructor
  · intro hz
    have hi : dot (A i) x = 0 := by
      simpa [clear,h] using hz i
    intro k
    have hk := hz k
    change dot (fun j => A k j + c k * A i j) x = 0 at hk
    rw [dot_combination,hi,mul_zero,add_zero] at hk
    exact hk
  · intro hz k
    change dot (fun j => A k j + c k * A i j) x = 0
    rw [dot_combination,hz k,hz i,mul_zero,add_zero]

def scale (A : Rows R I J) (u : I → Rˣ) : Rows R I J :=
  fun i j => (u i : R)*A i j

theorem scale_preserves (A : Rows R I J) (u : I → Rˣ) (x : J → R) :
    Solves (scale A u) x ↔ Solves A x := by
  constructor
  · intro h i
    have hi := h i
    change dot (fun j => (u i : R)*A i j) x = 0 at hi
    rw [dot_scale] at hi
    have z := congrArg (fun a : R => (↑((u i)⁻¹) : R)*a) hi
    simpa [← mul_assoc] using z
  · intro h i
    change dot (fun j => (u i : R)*A i j) x = 0
    rw [dot_scale,h i,mul_zero]

def permute (A : Rows R I J) (e : I ≃ I) : Rows R I J :=
  fun i => A (e i)

theorem permute_preserves (A : Rows R I J) (e : I ≃ I) (x : J → R) :
    Solves (permute A e) x ↔ Solves A x := by
  constructor
  · intro h i
    have hi := h (e.symm i)
    simpa [permute] using hi
  · intro h i
    exact h (e i)

inductive Op (R I : Type*) [CommRing R] where
  | clear (i : I) (c : I → R) (unchanged : c i = 0)
  | scale (u : I → Rˣ)
  | permute (e : I ≃ I)

def applyOp (o : Op R I) (A : Rows R I J) : Rows R I J :=
  match o with
  | .clear i c _ => clear A i c
  | .scale u => scale A u
  | .permute e => permute A e

theorem op_preserves (o : Op R I) (A : Rows R I J) (x : J → R) :
    Solves (applyOp o A) x ↔ Solves A x := by
  cases o with
  | clear i c h => exact clear_preserves A i c h x
  | scale u => exact scale_preserves A u x
  | permute e => exact permute_preserves A e x

def run (A : Rows R I J) : List (Op R I) → Rows R I J
  | [] => A
  | o::os => run (applyOp o A) os

theorem run_preserves (ops : List (Op R I)) (A : Rows R I J) (x : J → R) :
    Solves (run A ops) x ↔ Solves A x := by
  induction ops generalizing A with
  | nil => rfl
  | cons o os ih =>
    exact (ih (applyOp o A)).trans (op_preserves o A x)


-- Stronger integer statement: the *generated submodule itself* is
-- unchanged, not merely its rational annihilator. Over ℤ this is
-- exactly equality of relation lattices and therefore of quotients.
def rowSpan (A : Rows R I J) : Submodule R (J → R) :=
  Submodule.span R (Set.range A)

theorem clear_span (A : Rows R I J) (i : I) (c : I → R)
    (h : c i = 0) : rowSpan (clear A i c) = rowSpan A := by
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro _ ⟨k,rfl⟩
    exact (rowSpan A).add_mem (Submodule.subset_span ⟨k,rfl⟩)
      ((rowSpan A).smul_mem (c k) (Submodule.subset_span ⟨i,rfl⟩))
  · apply Submodule.span_le.mpr
    rintro _ ⟨k,rfl⟩
    have hi : A i ∈ rowSpan (clear A i c) := by
      have he : clear A i c i = A i := by
        funext j
        simp [clear,h]
      rw [← he]
      exact Submodule.subset_span ⟨i,rfl⟩
    have hk : clear A i c k ∈ rowSpan (clear A i c) :=
      Submodule.subset_span ⟨k,rfl⟩
    have hs := (rowSpan (clear A i c)).sub_mem hk
      ((rowSpan (clear A i c)).smul_mem (c k) hi)
    have he : clear A i c k - c k • A i = A k := by
      funext j
      simp [clear]
    rwa [he] at hs

theorem scale_span (A : Rows R I J) (u : I → Rˣ) :
    rowSpan (scale A u) = rowSpan A := by
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro _ ⟨k,rfl⟩
    exact (rowSpan A).smul_mem (u k : R) (Submodule.subset_span ⟨k,rfl⟩)
  · apply Submodule.span_le.mpr
    rintro _ ⟨k,rfl⟩
    have hk : scale A u k ∈ rowSpan (scale A u) := Submodule.subset_span ⟨k,rfl⟩
    have hs := (rowSpan (scale A u)).smul_mem (↑((u k)⁻¹) : R) hk
    have he : (↑((u k)⁻¹) : R) • scale A u k = A k := by
      funext j
      simp [scale, ← mul_assoc]
    rwa [he] at hs

theorem permute_span (A : Rows R I J) (e : I ≃ I) :
    rowSpan (permute A e) = rowSpan A := by
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro _ ⟨k,rfl⟩
    exact Submodule.subset_span ⟨e k,rfl⟩
  · apply Submodule.span_le.mpr
    rintro _ ⟨k,rfl⟩
    exact Submodule.subset_span ⟨e.symm k, by simp [permute]⟩

theorem op_span (o : Op R I) (A : Rows R I J) :
    rowSpan (applyOp o A) = rowSpan A := by
  cases o with
  | clear i c h => exact clear_span A i c h
  | scale u => exact scale_span A u
  | permute e => exact permute_span A e

theorem run_span (ops : List (Op R I)) (A : Rows R I J) :
    rowSpan (run A ops) = rowSpan A := by
  induction ops generalizing A with
  | nil => rfl
  | cons o os ih =>
    exact (ih (applyOp o A)).trans (op_span o A)

variable [DecidableEq J]

def identity : Rows R J J := fun i j => if i=j then 1 else 0

theorem identity_solves (x : J → R) : Solves identity x ↔ x = 0 := by
  constructor
  · intro h
    funext i
    have hi := h i
    simpa [identity,dot,ite_mul] using hi
  · intro h i
    simp [h,dot]

-- A checked terminal identity certifies that the input square linear
-- system has zero kernel. Over a finite-dimensional field this is
-- equivalent to full rank; the theorem itself requires no rank oracle.
theorem accepted_zero_kernel (A : Rows R J J) (ops : List (Op R J))
    (terminal : run A ops = identity) (x : J → R) :
    Solves A x ↔ x=0 := by
  rw [← run_preserves ops A x,terminal,identity_solves]


-- The matrix endpoint over a field: a checked identity trace yields a
-- nonzero determinant, not just an asserted numerical rank.
theorem accepted_det_ne_zero {K : Type*} [Field K]
    (A : Matrix J J K) (ops : List (Op K J))
    (terminal : run A ops = identity) : A.det ≠ 0 := by
  have hi : Function.Injective A.mulVec := by
    intro x y hxy
    have hz : A.mulVec (x-y) = 0 := by
      rw [Matrix.mulVec_sub,hxy,sub_self]
    have hs : Solves A (x-y) := by
      intro i
      exact congrFun hz i
    exact sub_eq_zero.mp ((accepted_zero_kernel A ops terminal (x-y)).mp hs)
  have hu : IsUnit A := Matrix.mulVec_injective_iff_isUnit.mp hi
  exact isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det A).mp hu)

#print axioms accepted_det_ne_zero
#print axioms clear_span
#print axioms scale_span
#print axioms permute_span
#print axioms op_span
#print axioms run_span
#print axioms dot_combination
#print axioms dot_scale
#print axioms clear_preserves
#print axioms scale_preserves
#print axioms permute_preserves
#print axioms op_preserves
#print axioms run_preserves
#print axioms identity_solves
#print axioms accepted_zero_kernel
end
end WST.Hodge.CertificateInterpreter

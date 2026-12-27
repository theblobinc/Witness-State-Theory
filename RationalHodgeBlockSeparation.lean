import Mathlib

/-!
# RationalHodgeBlockSeparation

A small, standalone formal core extracted from the construction in
`theblobinc/Witness-State-Theory/labs/wst-hodge-lab`:

* `HodgeProjectors.lean`: rational idempotent/orthogonal projectors and the
  paired Gram block `[[2q, tq], [tq, 2q]]`;
* `cycle_certificates.py`: rational Galois-orbit projectors and one- or
  two-dimensional orbit blocks;
* `HodgeRankData.lean`: a ledger of 876 blocks with total coordinate rank 1751.

This file proves the linear-algebraic separation step independently of the
geometric interpretation.  It does NOT construct Chow groups, Betti or de Rham
cohomology, a period map, or the geometric cycle-class comparison.  Those
remain separate obligations.

No `sorry`, `admit`, `native_decide`, or custom axioms are used below.
-/

namespace RationalHodgeBlockSeparation

/-! ## 1. A general two-dimensional Gram block -/

/-- Apply the matrix `[[a,b],[c,d]]` to a two-coordinate column. -/
def twoByTwoObservation (a b c d : ℚ) (v : Fin 2 → ℚ) : Fin 2 → ℚ :=
  fun i => if i = 0 then a * v 0 + b * v 1 else c * v 0 + d * v 1

/-- A two-dimensional block with nonzero determinant has trivial kernel.

This is the exact algebraic fact needed for each two-dimensional rational
orbit block in the repository. -/
theorem twoByTwo_kernel
    (a b c d : ℚ)
    (hdet : a * d - b * c ≠ 0)
    (v : Fin 2 → ℚ)
    (hobs : twoByTwoObservation a b c d v = 0) :
    v = 0 := by
  have h0 : a * v 0 + b * v 1 = 0 := by
    have h := congrFun hobs (0 : Fin 2)
    simpa [twoByTwoObservation] using h
  have h1 : c * v 0 + d * v 1 = 0 := by
    have h := congrFun hobs (1 : Fin 2)
    simpa [twoByTwoObservation] using h
  have hv0 : (a * d - b * c) * v 0 = 0 := by
    calc
      (a * d - b * c) * v 0 =
          d * (a * v 0 + b * v 1) - b * (c * v 0 + d * v 1) := by ring
      _ = 0 := by rw [h0, h1]; ring
  have hv1 : (a * d - b * c) * v 1 = 0 := by
    calc
      (a * d - b * c) * v 1 =
          a * (c * v 0 + d * v 1) - c * (a * v 0 + b * v 1) := by ring
      _ = 0 := by rw [h0, h1]; ring
  have hcoord0 : v 0 = 0 :=
    (mul_eq_zero.mp hv0).resolve_left hdet
  have hcoord1 : v 1 = 0 :=
    (mul_eq_zero.mp hv1).resolve_left hdet
  funext i
  fin_cases i <;> simp [hcoord0, hcoord1]

/-- The determinant of the repository's symmetric paired-orbit Gram block.

The hypotheses `t*t = 1` correspond to the trace signs `t = ±1` appearing
in the two-dimensional blocks. -/
theorem paired_orbit_determinant
    (q t : ℚ) (ht : t * t = 1) :
    (2 * q) * (2 * q) - (t * q) * (t * q) = 3 * q ^ 2 := by
  calc
    (2 * q) * (2 * q) - (t * q) * (t * q) = (4 - t * t) * q ^ 2 := by ring
    _ = 3 * q ^ 2 := by rw [ht]; ring

/-- The paired-orbit block from `HodgeProjectors.lean` has trivial kernel
whenever its complementary-coordinate pairing `q` is nonzero. -/
theorem paired_orbit_kernel
    (q t : ℚ) (hq : q ≠ 0) (ht : t * t = 1)
    (v : Fin 2 → ℚ)
    (hobs : twoByTwoObservation (2 * q) (t * q) (t * q) (2 * q) v = 0) :
    v = 0 := by
  apply twoByTwo_kernel (2 * q) (t * q) (t * q) (2 * q) ?_ v hobs
  rw [paired_orbit_determinant q t ht]
  exact mul_ne_zero (by norm_num : (3 : ℚ) ≠ 0) (pow_ne_zero 2 hq)

/-- The one-dimensional analogue: a nonzero singleton block has trivial
kernel. -/
theorem singleton_kernel
    (q x : ℚ) (hq : q ≠ 0) (hx : q * x = 0) :
    x = 0 :=
  (mul_eq_zero.mp hx).resolve_left hq

/-- The repository stores Gram blocks as integer matrices with a positive
common denominator.  Clearing that denominator does not change whether the
block is nondegenerate.  This lemma is the adapter from that stored format to
`twoByTwo_kernel`. -/
theorem integer_normalized_pair_kernel
    (a b c d : ℤ) (den : ℕ)
    (hden : den ≠ 0)
    (hdet : a * d - b * c ≠ 0)
    (v : Fin 2 → ℚ)
    (hobs : twoByTwoObservation
      ((a : ℚ) / (den : ℚ)) ((b : ℚ) / (den : ℚ))
      ((c : ℚ) / (den : ℚ)) ((d : ℚ) / (den : ℚ)) v = 0) :
    v = 0 := by
  have hdenQ : (den : ℚ) ≠ 0 := by exact_mod_cast hden
  have hdetQ : (a : ℚ) * (d : ℚ) - (b : ℚ) * (c : ℚ) ≠ 0 := by
    exact_mod_cast hdet
  have hdetNorm :
      ((a : ℚ) / (den : ℚ)) * ((d : ℚ) / (den : ℚ)) -
        ((b : ℚ) / (den : ℚ)) * ((c : ℚ) / (den : ℚ)) ≠ 0 := by
    have hformula :
        ((a : ℚ) / (den : ℚ)) * ((d : ℚ) / (den : ℚ)) -
          ((b : ℚ) / (den : ℚ)) * ((c : ℚ) / (den : ℚ)) =
        ((a : ℚ) * (d : ℚ) - (b : ℚ) * (c : ℚ)) / (den : ℚ) ^ 2 := by
      field_simp [hdenQ]
      ring
    rw [hformula]
    exact div_ne_zero hdetQ (pow_ne_zero 2 hdenQ)
  exact twoByTwo_kernel _ _ _ _ hdetNorm v hobs

/-- The one-dimensional integer-over-denominator format used for the
singleton orbit block in the repository. -/
theorem integer_normalized_singleton_kernel
    (a : ℤ) (den : ℕ) (hden : den ≠ 0) (ha : a ≠ 0)
    (x : ℚ)
    (hx : ((a : ℚ) / (den : ℚ)) * x = 0) :
    x = 0 := by
  have haQ : (a : ℚ) ≠ 0 := by exact_mod_cast ha
  have hdenQ : (den : ℚ) ≠ 0 := by exact_mod_cast hden
  have hscale : (a : ℚ) / (den : ℚ) ≠ 0 := div_ne_zero haQ hdenQ
  exact (mul_eq_zero.mp hx).resolve_left hscale

/-! ## 2. A direct sum of singleton and paired orbit blocks -/

/-- The block-diagonal Gram operator.

`singleScale` indexes the one-dimensional blocks.  The four coefficient
families `a,b,c,d` index arbitrary two-dimensional blocks.  The coordinate
space is the direct product of all singleton coordinates and all paired
coordinates. -/
def blockGramApply
    {Single Pair : Type*}
    (singleScale : Single → ℚ)
    (a b c d : Pair → ℚ)
    (x : (Single → ℚ) × (Pair → Fin 2 → ℚ)) :
    (Single → ℚ) × (Pair → Fin 2 → ℚ) :=
  (fun i => singleScale i * x.1 i,
   fun j => twoByTwoObservation (a j) (b j) (c j) (d j) (x.2 j))

/-- Kernel separation for an arbitrary direct sum of nonzero singleton blocks
and nondegenerate two-dimensional blocks.

There is no bound on the number of blocks.  Finiteness is needed only when a
particular application wants to turn the result into a numerical rank count. -/
theorem blockGram_kernel
    {Single Pair : Type*}
    (singleScale : Single → ℚ)
    (a b c d : Pair → ℚ)
    (hSingle : ∀ i, singleScale i ≠ 0)
    (hPair : ∀ j, a j * d j - b j * c j ≠ 0)
    (x : (Single → ℚ) × (Pair → Fin 2 → ℚ))
    (hzero : blockGramApply singleScale a b c d x = 0) :
    x = 0 := by
  apply Prod.ext
  · funext i
    have hi : singleScale i * x.1 i = 0 := by
      have h := congrArg (fun z => z.1 i) hzero
      simpa [blockGramApply] using h
    exact (mul_eq_zero.mp hi).resolve_left (hSingle i)
  · funext j
    have hj : twoByTwoObservation (a j) (b j) (c j) (d j) (x.2 j) = 0 := by
      have h := congrArg (fun z => z.2 j) hzero
      simpa [blockGramApply] using h
    exact twoByTwo_kernel (a j) (b j) (c j) (d j) (hPair j) (x.2 j) hj

/-- Subtraction is preserved by each block-diagonal Gram operator. -/
theorem twoByTwoObservation_sub
    (a b c d : ℚ) (v w : Fin 2 → ℚ) :
    twoByTwoObservation a b c d (v - w) =
      twoByTwoObservation a b c d v - twoByTwoObservation a b c d w := by
  funext i
  fin_cases i <;> simp [twoByTwoObservation] <;> ring

theorem blockGramApply_sub
    {Single Pair : Type*}
    (singleScale : Single → ℚ)
    (a b c d : Pair → ℚ)
    (x y : (Single → ℚ) × (Pair → Fin 2 → ℚ)) :
    blockGramApply singleScale a b c d (x - y) =
      blockGramApply singleScale a b c d x -
        blockGramApply singleScale a b c d y := by
  apply Prod.ext
  · funext i
    change singleScale i * (x.1 i - y.1 i) =
      singleScale i * x.1 i - singleScale i * y.1 i
    ring
  · funext j
    change twoByTwoObservation (a j) (b j) (c j) (d j) (x.2 j - y.2 j) =
      twoByTwoObservation (a j) (b j) (c j) (d j) (x.2 j) -
        twoByTwoObservation (a j) (b j) (c j) (d j) (y.2 j)
    exact twoByTwoObservation_sub (a j) (b j) (c j) (d j) (x.2 j) (y.2 j)

/-- Consequently the full block-diagonal Gram operator is injective. -/
theorem blockGramApply_injective
    {Single Pair : Type*}
    (singleScale : Single → ℚ)
    (a b c d : Pair → ℚ)
    (hSingle : ∀ i, singleScale i ≠ 0)
    (hPair : ∀ j, a j * d j - b j * c j ≠ 0) :
    Function.Injective (blockGramApply singleScale a b c d) := by
  intro x y hxy
  have hdiff :
      blockGramApply singleScale a b c d x -
        blockGramApply singleScale a b c d y = 0 :=
    sub_eq_zero.mpr hxy
  have hzero : blockGramApply singleScale a b c d (x - y) = 0 := by
    rw [blockGramApply_sub]
    exact hdiff
  exact sub_eq_zero.mp
    (blockGram_kernel singleScale a b c d hSingle hPair (x - y) hzero)

/-! ## 3. Rational projectors: the sector decomposition interface -/

/-- A finite family of rational linear projectors.

The fields state the properties needed of rational orbit projectors:

* idempotence;
* pairwise orthogonality;
* completeness (their sum reconstructs every vector).

This is an interface: a concrete group action and its rational trace
idempotents must still be constructed and shown to satisfy these fields. -/
structure RationalProjectorFamily
    (V : Type*) [AddCommGroup V] [Module ℚ V]
    (ι : Type*) [Fintype ι] [DecidableEq ι] where
  project : ι → V →ₗ[ℚ] V
  idempotent : ∀ i v, project i (project i v) = project i v
  orthogonal : ∀ i j, i ≠ j → ∀ v, project i (project j v) = 0
  complete : ∀ v, (∑ i, project i v) = v

/-- Completeness of the rational projectors gives the direct-sum
reconstruction of every vector. -/
theorem projector_reconstruction
    {V : Type*} [AddCommGroup V] [Module ℚ V]
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (P : RationalProjectorFamily V ι) (v : V) :
    (∑ i, P.project i v) = v :=
  P.complete v

/-! ## 4. Exact numerical bookkeeping from the repository -/

/-- The repository's reported 876 blocks consist of 875 paired blocks and
one singleton block. -/
theorem repository_block_count : 875 + 1 = 876 := by norm_num

/-- The corresponding coordinate rank is 875 two-dimensional blocks plus
one one-dimensional block. -/
theorem repository_rank_count : 875 * 2 + 1 = 1751 := by norm_num

/-- The reported rank is the sum of the dimensions of those 876 blocks. -/
theorem repository_rank_from_block_count : 875 * 2 + 1 = 1751 :=
  repository_rank_count

#print axioms twoByTwo_kernel
#print axioms paired_orbit_determinant
#print axioms paired_orbit_kernel
#print axioms singleton_kernel
#print axioms integer_normalized_pair_kernel
#print axioms integer_normalized_singleton_kernel
#print axioms blockGram_kernel
#print axioms blockGramApply_injective
#print axioms projector_reconstruction
#print axioms repository_block_count
#print axioms repository_rank_count

end RationalHodgeBlockSeparation

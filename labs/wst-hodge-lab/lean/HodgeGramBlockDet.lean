import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Data.ZMod.Basic

-- Finite arithmetic only, not formal algebraic geometry.
-- Geometric spanning, finite layer III: the translate-basis Gram
-- determinant (obligation S4 of
-- docs/SPANNING-DESCENT-FORMAL-OBLIGATION-20261231.md, observation
-- OBS-SPAN-G3). The Gram matrix G = R Pi R^T over F_109 of the
-- translate basis (sha256 of G:
-- 944e0720b71c1d32310b5b5fc5a7a7e3912a73b48b412c0b62acccabff5dc313;
-- sha256 of the row matrix R:
-- 1ad85e1cb0c47e123df6f8ccb35a84b5aff2f8d65166ba698085456040db96fe)
-- has determinant 62 mod 109. The block data below is transcribed from
-- witnesses/translate-basis-gram-blocks-certificate.json (sha256
-- 96802c09aba1903687bb1f78d52016f3ebb1205d9b835604ff3d7896e3709564,
-- schema wst-hodge-unprojected-translate-basis-gram-blocks/v1) by a
-- generator script that re-verified the certificate's arithmetic
-- before emitting this file; no value was hand-transcribed.
--
-- What this module proves. (1) The general block-determinant product
-- identity, taken from Mathlib (Matrix.BlockTriangular.det) and
-- restated under the lab's blockDet_product name: the determinant of
-- a block-triangular matrix is the product, over the blocks of the
-- blocking, of the determinants of its diagonal blocks
-- (Matrix.toSquareBlock). This is the form that carries blocks of
-- varying sizes, which is the certificate's situation: the 125
-- construction groups have sizes from 4 to 125. (2) Its corollaries:
-- a block-triangular matrix whose diagonal blocks all have
-- determinant 1 has determinant 1, and the Schur-form corollary that
-- a matrix factoring as a unit block-triangular factor times a
-- block-triangular middle factor times a unit block-triangular
-- factor has determinant equal to the product of the middle factor's
-- diagonal block determinants. This is the exact shape of the
-- certificate's blockwise Schur elimination of G over the 125
-- construction groups: the elimination writes G in block LDU form
-- whose middle factor is block-diagonal with the 125 recorded Schur
-- pivot blocks on the diagonal and whose outer factors are unit
-- block-triangular (the upper factor is the transpose of a lower
-- one, and the determinant is transpose-invariant), so the
-- determinant of G is the product of the 125 pivot-block
-- determinants. (3) The block-diagonal determinant product identity
-- in the equal-block-size form carried by this Mathlib
-- (Matrix.det_blockDiagonal). (4) The certificate arithmetic itself,
-- in the same decidable shape as the S3 check in
-- HodgeSpanningClosure: the 125 block sizes sum to the rank 1751,
-- every Schur block determinant is nonzero mod 109, their product is
-- 62 mod 109, the Galois-block product on the pairing side is
-- 59 * 7^875 = 103 mod 109, and the assembly 74^2 * 103 = 62 mod 109
-- holds, where 74 is the coordinate determinant already checked in
-- HodgeSpanningClosure.blockDet_product. (5) A worked matrix-level
-- instantiation of the block-diagonal identity over ZMod 109 whose
-- block determinants are the certificate's first three Schur block
-- determinants (13, 16, 16).
--
-- What this module does not prove: the Schur elimination itself, and
-- the per-block determinants it produced, remain certificate data
-- (VERIFIED-C), exactly as the per-group eliminations do for S3. What
-- becomes kernel-backed here is the determinant identity that turns
-- the recorded block data into the determinant, and the arithmetic
-- assembly of the recorded values. The geometric spanning statements
-- (SPAN-Q) and (SPAN-Z) remain open, as recorded in the obligation
-- document.

namespace Matrix

/-- The block-triangular determinant product identity (Mathlib:
    `Matrix.BlockTriangular.det`): the determinant of a
    block-triangular matrix is the product of the determinants of its
    diagonal blocks. -/
theorem blockDet_product {α : Type*} [DecidableEq α] [LinearOrder α]
    {m : Type*} [DecidableEq m] [Fintype m] {R : Type*} [CommRing R]
    {b : m → α} {M : Matrix m m R} (hM : M.BlockTriangular b) :
    M.det = ∏ a ∈ Finset.image b Finset.univ, (M.toSquareBlock b a).det :=
  hM.det

/-- A block-triangular matrix all of whose diagonal blocks have
    determinant 1 has determinant 1. These are the outer factors of a
    block LDU (Schur) factorization. -/
theorem blockDet_unit_blockTriangular {α : Type*} [DecidableEq α]
    [LinearOrder α] {m : Type*} [DecidableEq m] [Fintype m]
    {R : Type*} [CommRing R] {b : m → α} {M : Matrix m m R}
    (hM : M.BlockTriangular b)
    (h1 : ∀ a, (M.toSquareBlock b a).det = 1) : M.det = 1 := by
  rw [blockDet_product hM]
  simp [h1]

/-- Schur form, block-triangular version: if a matrix factors as a
    unit block-triangular factor times a block-triangular middle
    factor times a unit block-triangular factor, all for the same
    blocking, then its determinant is the product of the middle
    factor's diagonal block determinants. Applied to a block LDU
    factorization whose middle factor is block-diagonal, the middle
    factor's diagonal blocks are the Schur pivot blocks. -/
theorem blockDet_product_schurForm {α : Type*} [DecidableEq α]
    [LinearOrder α] {m : Type*} [DecidableEq m] [Fintype m]
    {R : Type*} [CommRing R] {b : m → α}
    {L D U G : Matrix m m R} (hG : G = L * D * U)
    (hL : L.BlockTriangular b)
    (hLD : ∀ a, (L.toSquareBlock b a).det = 1)
    (hU : U.BlockTriangular b)
    (hUD : ∀ a, (U.toSquareBlock b a).det = 1)
    (hD : D.BlockTriangular b) :
    G.det = ∏ a ∈ Finset.image b Finset.univ,
      (D.toSquareBlock b a).det := by
  rw [hG, Matrix.det_mul, Matrix.det_mul,
    blockDet_unit_blockTriangular hL hLD,
    blockDet_unit_blockTriangular hU hUD, blockDet_product hD,
    one_mul, mul_one]

/-- The block-diagonal determinant product identity in the
    equal-block-size form carried by this Mathlib
    (`Matrix.det_blockDiagonal`): the determinant of a block-diagonal
    matrix is the product of the determinants of its blocks. -/
theorem blockDet_product_blockDiagonal {o : Type*} [Fintype o]
    [DecidableEq o] {n : Type*} [DecidableEq n] [Fintype n]
    {R : Type*} [CommRing R] (M : o → Matrix n n R) :
    (Matrix.blockDiagonal M).det = ∏ k, (M k).det :=
  Matrix.det_blockDiagonal M

/-- Worked instantiation over ZMod 109: a block-diagonal matrix whose
    three blocks have determinants 13, 16 and 16 — the first three
    Schur block determinants recorded in the Gram-blocks certificate —
    has determinant 13 * 16 * 16 = 58 in ZMod 109. -/
theorem blockDet_product_example :
    (Matrix.blockDiagonal ![Matrix.diagonal ![13, 1],
      Matrix.diagonal ![16, 1], Matrix.diagonal ![1, 16]] :
      Matrix (Fin 2 × Fin 3) (Fin 2 × Fin 3) (ZMod 109)).det
      = 58 := by
  rw [blockDet_product_blockDiagonal]
  decide

end Matrix

namespace WST.Hodge

/-- The 125 construction-group block sizes of the Gram matrix, in
    certificate order, transcribed from
    translate-basis-gram-blocks-certificate.json
    (gram_schur_blocks[i].size). -/
def gramBlockSizes : List Nat :=
  [125, 100, 80, 100, 80, 64, 80, 64, 52, 64, 48, 48, 36, 36, 24, 20, 16, 16,
   20, 16, 12, 12, 12, 12, 8, 8, 8, 20, 16, 12, 12, 8, 4, 8, 8, 8,
   4, 4, 4, 8, 4, 10, 8, 8, 10, 8, 6, 6, 6, 6, 4, 4, 4, 10,
   8, 6, 8, 6, 6, 6, 6, 6, 4, 4, 4, 6, 4, 4, 4, 4, 4, 20,
   16, 12, 12, 8, 4, 10, 8, 6, 8, 6, 6, 12, 8, 4, 6, 4, 4, 4,
   2, 8, 8, 8, 4, 4, 4, 8, 4, 4, 4, 4, 2, 2, 2, 4, 2, 2,
   2, 2, 2, 8, 4, 4, 2, 2, 8, 4, 4, 2, 2, 4, 2, 2, 2]

/-- The 125 successive Schur-complement pivot-block determinants of
    the Gram matrix mod 109, in certificate order, transcribed from
    translate-basis-gram-blocks-certificate.json
    (gram_schur_blocks[i].schur_det_mod_p). -/
def gramSchurDets : List Nat :=
  [13, 16, 16, 16, 49, 9, 97, 81, 71, 84, 16, 1, 81, 97, 46, 26, 22, 22,
   26, 97, 21, 104, 104, 26, 81, 81, 81, 26, 97, 21, 26, 9, 1, 38, 38, 38,
   1, 1, 1, 38, 1, 22, 81, 81, 22, 66, 38, 25, 25, 25, 21, 21, 21, 22,
   66, 38, 66, 38, 38, 25, 25, 25, 21, 21, 21, 25, 21, 21, 21, 21, 21, 26,
   97, 21, 26, 9, 1, 22, 66, 38, 66, 38, 38, 26, 9, 1, 25, 21, 21, 1,
   27, 38, 38, 38, 1, 1, 1, 38, 1, 1, 1, 1, 27, 27, 27, 1, 27, 27,
   27, 27, 27, 38, 1, 1, 27, 27, 27, 16, 16, 108, 108, 16, 108, 108, 108]

set_option maxRecDepth 10000 in
/-- There are exactly 125 Gram blocks. -/
theorem gramSchurDets_length : gramSchurDets.length = 125 := by decide

set_option maxRecDepth 10000 in
/-- There are exactly 125 block sizes. -/
theorem gramBlockSizes_length : gramBlockSizes.length = 125 := by decide

set_option maxRecDepth 10000 in
/-- The block sizes sum to the rank of the Gram matrix: the blocking
    is a partition of the 1,751 translate-basis vectors. -/
theorem gramBlockSizes_sum : gramBlockSizes.sum = 1751 := by decide

/-- Every Schur pivot block is nonsingular mod 109, so the blockwise
    elimination never meets a zero pivot. -/
theorem gramSchurDets_all_nonzero : ∀ d ∈ gramSchurDets, d ≠ 0 := by
  decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
/-- The blockwise Schur determinant assembly: the product of the 125
    recorded Schur block determinants is 62 mod 109, the Gram
    determinant. This is the S4 check, in the same blockDet_product
    shape as the S3 coordinate check in HodgeSpanningClosure. -/
theorem gramBlockDet_product : gramSchurDets.prod % 109 = 62 := by
  decide

set_option maxRecDepth 10000 in
set_option exponentiation.threshold 2000 in
/-- The pairing side in Galois-block form: the character pairing
    matrix decomposes over its 876 Galois orbits into one singleton
    block of determinant 59 and 875 pair blocks of determinant 7 each,
    and 59 * 7^875 = 103 mod 109. -/
theorem galoisBlockDet_product : (59 * 7 ^ 875) % 109 = 103 := by
  decide

/-- The assembly identity of the certificate: with the coordinate
    determinant 74 (HodgeSpanningClosure.blockDet_product) and the
    Galois-block product 103, the Gram determinant is
    74^2 * 103 = 62 mod 109, agreeing with the direct Schur product
    checked in gramBlockDet_product. -/
theorem gramAssembly : (74 ^ 2 * 103) % 109 = 62 := by decide

#print axioms Matrix.blockDet_product
#print axioms Matrix.blockDet_product_blockDiagonal
#print axioms Matrix.blockDet_unit_blockTriangular
#print axioms Matrix.blockDet_product_schurForm
#print axioms Matrix.blockDet_product_example
#print axioms gramSchurDets_length
#print axioms gramBlockSizes_length
#print axioms gramBlockSizes_sum
#print axioms gramSchurDets_all_nonzero
#print axioms gramBlockDet_product
#print axioms galoisBlockDet_product
#print axioms gramAssembly

end WST.Hodge

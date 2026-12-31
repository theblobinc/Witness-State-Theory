import Mathlib.GroupTheory.Sylow
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Ring
namespace WST.Hodge
-- Finite arithmetic only, not formal algebraic geometry.
-- Geometric spanning, finite layer II: the translate-basis certificate
-- assembly (labs/wst-hodge-lab/witnesses/translate-basis-certificate.json,
-- sha256 073a45668b67d0abe27030fddea473aaa78102f7728c11b3c6a03a5bbfa81793)
-- and the finite-abelian-group closure step of the integral spanning
-- argument (claim ledger Parts 29-33 and the closure step of the
-- integral spanning proof candidate).
--
-- What this module proves: (A) the exact mod-109 specialization checks
-- of docs/TRANSLATE_BASIS.md section 2; (B) the block-triangular
-- determinant assembly identity over the certificate's recorded
-- per-group determinants (the per-group determinants themselves, and
-- the elimination that produced them, remain certificate data, not
-- Lean theorems); (C) the discriminant / saturation-index arithmetic
-- of ledger Parts 29-30; (D) the abstract closure lemma: a finite
-- abelian group on which multiplication by p is surjective for every
-- prime p dividing its order is trivial. (D) is the exact group-theoretic
-- step that turns "disc(A/L) has prime support in {2,3}" plus
-- "A = L + pA for p = 2, 3" into A = L. It proves no geometry: the
-- identification of A/L with a quotient of cycle lattices, and the
-- two inputs named above, are the geometric/computational content
-- recorded in the obligation document.

/-! ## A. The mod-109 specialization (TRANSLATE_BASIS.md section 2) -/

/-- Phi_12 at m = 8: 8^4 - 8^2 + 1 = 4033 = 37 * 109. -/
theorem spec_mu : (8 ^ 4 - 8 ^ 2 + 1) % 109 = 0 := by decide

/-- The cube root of 2 at r = 57: 57^3 = 2 mod 109. -/
theorem spec_r : 57 ^ 3 % 109 = 2 := by decide

/-- zeta = 64 = 8^2 has multiplicative order exactly 6 mod 109:
    64^6 = 1, and no smaller positive exponent among the divisors
    1, 2, 3 of 6 gives 1. -/
theorem spec_zeta_order :
    64 ^ 6 % 109 = 1 ∧ 64 ^ 3 % 109 ≠ 1 ∧ 64 ^ 2 % 109 ≠ 1
      ∧ 64 % 109 ≠ 1 := by decide

/-! ## B. Block-triangular assembly over the certificate's group dets -/

/-- The 125 per-group determinants mod 109, in certificate order,
    transcribed from translate-basis-certificate.json (groups[i].det_mod_p).
    Transcription is data; the two theorems below are the checkable
    content: every block is nonsingular mod 109, and the product of the
    block determinants is the certificate's coordinate determinant. -/
def blockDets : List Nat :=
  [16, 22, 83, 22, 9, 105, 16, 97, 37, 2, 16, 4, 78, 15, 19, 71, 45, 64,
   38, 97, 80, 18, 18, 100, 71, 38, 38, 71, 97, 80, 9, 49, 78, 102, 102,
   7, 31, 31, 31, 102, 31, 71, 71, 71, 71, 26, 4, 26, 26, 26, 105, 105,
   105, 38, 83, 4, 83, 4, 4, 83, 83, 26, 105, 4, 4, 83, 105, 105, 105,
   105, 4, 71, 97, 29, 100, 60, 78, 38, 83, 4, 83, 105, 4, 100, 49, 78,
   26, 105, 105, 78, 12, 7, 7, 102, 78, 78, 78, 102, 78, 78, 78, 78, 97,
   97, 97, 78, 97, 97, 97, 97, 97, 7, 31, 31, 12, 12, 3, 15, 94, 24, 85,
   94, 24, 24, 85]

set_option maxRecDepth 10000 in
/-- There are exactly 125 elimination groups. -/
theorem blockDets_length : blockDets.length = 125 := by decide

/-- Every diagonal block is nonsingular mod 109. -/
theorem blockDets_all_nonzero : ∀ d ∈ blockDets, d ≠ 0 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
/-- The block-triangular determinant assembly: the product of the 125
    block determinants is 74 mod 109, the certificate's
    coordinate_det_mod_p. Hence the specialized coordinate determinant
    is nonzero, so the characteristic-zero determinant is nonzero. -/
theorem blockDet_product : blockDets.prod % 109 = 74 := by decide

/-- The certificate's family ranks sum to the census total:
    1,001 linear + 720 Aoki-Shioda + 30 type-3 = 1,751. -/
theorem familyRankSum : 1001 + 720 + 30 = 1751 := by decide

/-! ## C. Discriminant and saturation arithmetic (ledger Parts 29-30) -/

/-- The primitive degree-zero sublattice discriminant is exactly 6
    times the full-lattice discriminant: the ratio is (h^2)^2 = 6,
    i.e. 2^1741 * 3^2494 = 6 * (2^1740 * 3^2493). -/
theorem discRatio :
    2 ^ 1741 * 3 ^ 2494 = 6 * (2 ^ 1740 * 3 ^ 2493) := by
  have h2 : (2 : ℕ) ^ 1741 = 2 ^ 1740 * 2 := by rw [← pow_succ]
  have h3 : (3 : ℕ) ^ 2494 = 3 ^ 2493 * 3 := by rw [← pow_succ]
  calc (2 : ℕ) ^ 1741 * 3 ^ 2494
      = (2 ^ 1740 * 2) * (3 ^ 2493 * 3) := by rw [h2, h3]
    _ = 6 * (2 ^ 1740 * 3 ^ 2493) := by ring

/-- Saturation scaling: disc(L) = [Sat(L):L]^2 * disc(Sat(L)) with
    [Sat(L):L] = 2^21 * 3^606 and disc(Sat(L)) = 2^1698 * 3^1281
    reproduces disc(L) = 2^1740 * 3^2493 exactly. -/
theorem saturationDisc :
    (2 ^ 21 * 3 ^ 606) ^ 2 * (2 ^ 1698 * 3 ^ 1281)
      = 2 ^ 1740 * 3 ^ 2493 := by
  have e1 : (2 : ℕ) ^ 42 * 2 ^ 1698 = 2 ^ 1740 := by rw [← pow_add]
  have e2 : (3 : ℕ) ^ 1212 * 3 ^ 1281 = 3 ^ 2493 := by rw [← pow_add]
  calc (2 ^ 21 * 3 ^ 606) ^ 2 * (2 ^ 1698 * 3 ^ 1281)
      = ((2 : ℕ) ^ 42 * 2 ^ 1698) * (3 ^ 1212 * 3 ^ 1281) := by ring
    _ = 2 ^ 1740 * 3 ^ 2493 := by rw [e1, e2]

/-- The enlarged lattice's Smith multiplicities at 3 sum to the full
    rank: 1,707 of valuation 0 and 45 of valuation 1, total 1,752,
    giving [Sat(L_new):L_new] = 3^45 (ledger Part 33). -/
theorem smithEnlarged : 1707 + 45 = 1752 := by decide

/-! ## D. The finite closure lemma -/

/-- Closure step of the integral spanning argument, abstract form.
    Let G be a finite abelian group (written multiplicatively; the lab's
    quotient A/L is the same statement in additive notation). If the
    power map x |-> x^p is surjective for every prime p dividing |G|,
    then G is trivial. In the spanning application: any prime dividing
    |A/L| divides disc(L0), whose prime support is {2, 3} (Part 29),
    and A = L + pA says exactly that the power map is surjective on
    A/L for p = 2 and p = 3; the lemma then gives A/L = 0. -/
theorem finite_quotient_trivial {G : Type*} [CommGroup G] [Fintype G]
    (h : ∀ p : ℕ, p.Prime → p ∣ Fintype.card G →
      Function.Surjective fun x : G => x ^ p) :
    Subsingleton G := by
  by_contra hcon
  have hcard : Fintype.card G ≠ 1 := by
    intro hc
    apply hcon
    obtain ⟨a, ha⟩ := Fintype.card_eq_one_iff.mp hc
    exact ⟨fun b c => by rw [ha b, ha c]⟩
  obtain ⟨p, hp, hdvd⟩ := Nat.exists_prime_and_dvd hcard
  haveI : Fact p.Prime := ⟨hp⟩
  obtain ⟨z, hz⟩ := exists_prime_orderOf_dvd_card p hdvd
  have hbij : Function.Bijective (fun x : G => x ^ p) :=
    Finite.surjective_iff_bijective.mp (h p hp hdvd)
  have hz1 : z ≠ 1 := by
    intro hzz
    rw [hzz, orderOf_one] at hz
    exact hp.ne_one hz.symm
  have hzp : z ^ p = 1 := by
    rw [← hz]
    exact pow_orderOf_eq_one z
  have hzeq : z = 1 := by
    apply hbij.injective
    show z ^ p = (1 : G) ^ p
    rw [hzp, one_pow]
  exact hz1 hzeq

#print axioms spec_mu
#print axioms spec_r
#print axioms spec_zeta_order
#print axioms blockDets_length
#print axioms blockDets_all_nonzero
#print axioms blockDet_product
#print axioms familyRankSum
#print axioms discRatio
#print axioms saturationDisc
#print axioms smithEnlarged
#print axioms finite_quotient_trivial
end WST.Hodge

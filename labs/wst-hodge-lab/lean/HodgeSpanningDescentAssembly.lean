import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import HodgeSpanning
import HodgeDescent
import HodgeSpanningClosure

namespace WST.Hodge

/-!
# S10 — Conditional assembly for geometric spanning and rational descent

Finite arithmetic and abstract algebra only; no formal algebraic
geometry is claimed. This module is the S10 step of
`docs/SPANNING-DESCENT-FORMAL-OBLIGATION-20261231.md` (lane E): ONE
conditional assembly taking the two genuinely geometric inputs as an
explicit hypothesis structure —

* **S8**, the residue-period comparison (classical: Pham via
  Looijenga; Degtyarev–Shimada; Villaflor Loyola; the spanning proof
  candidate's Part 44 citations, and JHEP 06 (2024) 046 for the
  comparison form), and
* **S9**, the algebraicity / cone-integrality input (classical proof
  candidate: ledger Parts 35/36/44; CYCLE_PURITY and the cone
  integrality review),

— and wiring the complete kernel-proved finite layer beneath them
directly into the proof path:

* `HodgeDescent` (`orbitCounts`, `lexSmallerCount`, `fixedCount`,
  `galoisOrbitCount`) + `HodgeSpanning` (`spanningRankTotal`,
  `traceDigit_pm_one`, `blockDet2_ne_zero`, `blockDet1_ne_zero`)
  discharge `residue_finrank : Module.finrank ℚ Res = 1751` (and
  `period_finrank` via the `ℚ`-linear period isomorphism);
* `HodgeSpanningClosure` (`blockDet_product`, `blockDets_all_nonzero`)
  discharges mod-`109` coordinate-determinant nonvanishing and
  `residue_independent : LinearIndependent ℚ residueFamily`;
* `HodgeSpanningClosure` (`saturationDisc`, `discRatio`,
  `finite_quotient_trivial`) discharges `quot_prime_support` from
  discriminant divisibility and closes `(SPAN-Z)`.

The hypothesis structure is data, not a `sorry`: no endpoint proof
below uses `sorry`, and the geometric obligations (SPAN-Q), (SPAN-Z)
and (DESC) as geometric theorems remain **OPEN** until S8 and S9 are
discharged by geometric arguments.
-/

/-- The Galois-orbit coordinate slots of the Fermat sextic census:
    `(orbitCounts 6 18).2.1` (= 875) paired 2-dimensional projector
    blocks plus `(orbitCounts 6 18).1` (= 1) fixed 1-dimensional
    projector block. -/
abbrev GaloisOrbitSlot : Type :=
  (Fin (orbitCounts 6 18).2.1 × Fin 2) ⊕ Fin (orbitCounts 6 18).1

/-- Explicit constructive equivalence between the Galois-orbit projector
    slots and `Fin 1751`, built from `HodgeDescent.lexSmallerCount`,
    `HodgeDescent.fixedCount`, and `HodgeSpanning.spanningRankTotal`. -/
def galoisOrbitSlotEquiv : GaloisOrbitSlot ≃ Fin 1751 :=
  ((Equiv.prodCongr (finCongr lexSmallerCount) (Equiv.refl (Fin 2))).trans finProdFinEquiv).sumCongr
    (finCongr fixedCount) |>.trans (finSumFinEquiv.trans (finCongr spanningRankTotal))

/-- The Galois-orbit projector slot count is 1,751, wired directly from
    `HodgeDescent.lexSmallerCount`, `HodgeDescent.fixedCount`, and
    `HodgeSpanning.spanningRankTotal`. -/
theorem galoisOrbitSlot_card : Fintype.card GaloisOrbitSlot = 1751 := by
  rw [Fintype.card_congr galoisOrbitSlotEquiv, Fintype.card_fin]

/-- Finite projector-block nonsingularity (`S2`), wired from
    `HodgeSpanning`: every `1×1` block (`det = q`) and every `2×2`
    census-digit block (`det = 3 q²` on first non-3 digits `{1,2,4,5}`)
    is nonsingular whenever `q ≠ 0`. -/
theorem spanningProjectorBlocks_nonsingular (q : ℤ) (hq : q ≠ 0) :
    q ≠ 0 ∧
      ∀ d ∈ ([1, 2, 4, 5] : List ℕ),
        (2 * q) * (2 * q) - (traceDigit d * q) * (traceDigit d * q) ≠ 0 :=
  ⟨blockDet1_ne_zero q hq,
    fun d hd => blockDet2_ne_zero q (traceDigit d) hq (traceDigit_pm_one d hd)⟩

/-- Helper casting `n % 109 = m` to `ZMod 109` without unfolding `n`. -/
private theorem zmod109_eq_of_mod {n m : ℕ} (h : n % 109 = m) :
    (n : ZMod 109) = (m : ZMod 109) := by
  rw [← ZMod.natCast_mod n, h]

/-- Mod-109 coordinate block-determinant specialization (`S3`), wired
    directly from `HodgeSpanningClosure.blockDet_product`: the product
    of the 125 certificate group determinants equals `74` in `ZMod 109`. -/
theorem blockDet_mod109_eq : ((blockDets.prod : ℕ) : ZMod 109) = (74 : ZMod 109) :=
  (zmod109_eq_of_mod blockDet_product).trans rfl

/-- Mod-109 coordinate block-determinant nonvanishing (`S3`), derived
    from `HodgeSpanningClosure.blockDet_product`. -/
theorem blockDet_mod109_ne_zero : ((blockDets.prod : ℕ) : ZMod 109) ≠ 0 := by
  rw [blockDet_mod109_eq]
  decide

/-- Any integer square matrix whose mod-109 determinant agrees with the
    125-block certificate product `blockDets.prod` has nonzero integer
    determinant in characteristic zero. -/
theorem int_det_ne_zero_of_mod109 {n : Type*} [Fintype n] [DecidableEq n]
    (M : Matrix n n ℤ)
    (hmod : ((M.det : ℤ) : ZMod 109) = ((blockDets.prod : ℕ) : ZMod 109)) :
    M.det ≠ 0 := by
  intro hzero
  rw [hzero, Int.cast_zero] at hmod
  exact blockDet_mod109_ne_zero hmod.symm

/-- Nonzero integer determinant plus a nonzero rational scaling factor
    implies `ℚ`-linear independence of the represented family. -/
theorem linearIndependent_of_int_coords {n : Type*} [Fintype n] [DecidableEq n]
    {V : Type*} [AddCommGroup V] [Module ℚ V]
    (e : V ≃ₗ[ℚ] (n → ℚ)) (s : ℚ) (hs : s ≠ 0)
    (M : Matrix n n ℤ) (hdet : M.det ≠ 0)
    (v : n → V) (hv : ∀ i j, e (v i) j = s * (M i j : ℚ)) :
    LinearIndependent ℚ v := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  let MQ : Matrix n n ℚ := M.map (Int.castRingHom ℚ)
  have hdetQ : MQ.det ≠ 0 := by
    have hm : MQ.det = (M.det : ℚ) := by
      simpa [MQ] using (RingHom.map_det (Int.castRingHom ℚ) M).symm
    rw [hm]
    exact Int.cast_ne_zero.mpr hdet
  have hvec : Matrix.vecMul g MQ = 0 := by
    funext j
    have heval : e (∑ i, g i • v i) j = 0 := by
      rw [hg, map_zero, Pi.zero_apply]
    simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, hv] at heval
    have hpull : s * (∑ i, g i * (M i j : ℚ)) = 0 := by
      calc s * (∑ i, g i * (M i j : ℚ))
          = ∑ i, g i * (s * (M i j : ℚ)) := by
              rw [Finset.mul_sum]
              refine Finset.sum_congr rfl fun i _ => ?_
              ring
        _ = 0 := heval
    rcases mul_eq_zero.mp hpull with hsz | hsum
    · exact False.elim (hs hsz)
    · simpa [Matrix.vecMul, dotProduct, MQ] using hsum
  have hadj := congrArg (fun w => Matrix.vecMul w MQ.adjugate) hvec
  rw [Matrix.vecMul_vecMul, Matrix.mul_adjugate, Matrix.vecMul_smul, Matrix.vecMul_one] at hadj
  simp only [Matrix.zero_vecMul] at hadj
  intro i
  have hi : MQ.det * g i = 0 := by
    simpa [Pi.smul_apply, smul_eq_mul] using congrFun hadj i
  exact (mul_eq_zero.mp hi).resolve_left hdetQ

/-- Prime-support restriction (`S5`), wired directly from
    `HodgeSpanningClosure.saturationDisc` and `HodgeSpanningClosure.discRatio`:
    any prime dividing a positive factor of the primitive sublattice
    discriminant `6 · ([Sat(L):L]² · disc(Sat(L))) = 2^1741 · 3^2494`
    is `2` or `3`. -/
theorem prime_two_or_three_of_dvd_disc (n : ℕ)
    (hdvd : n ∣ 6 * ((2 ^ 21 * 3 ^ 606) ^ 2 * (2 ^ 1698 * 3 ^ 1281))) :
    ∀ p : ℕ, p.Prime → p ∣ n → p = 2 ∨ p = 3 := by
  rw [saturationDisc, ← discRatio] at hdvd
  intro p hp hpn
  have hpd : p ∣ 2 ^ 1741 * 3 ^ 2494 := dvd_trans hpn hdvd
  rcases hp.prime.dvd_mul.mp hpd with h2 | h3
  · left
    exact (Nat.dvd_prime Nat.prime_two).mp (hp.dvd_of_dvd_pow h2) |>.resolve_left hp.ne_one
  · right
    exact (Nat.dvd_prime Nat.prime_three).mp (hp.dvd_of_dvd_pow h3) |>.resolve_left hp.ne_one

/-- The S8/S9 hypothesis structure for the conditional assembly, with
    all finite algebraic layer facts (`residue_finrank`, `period_finrank`,
    mod-109 determinant nonvanishing, `residue_independent`, and
    `quot_prime_support`) discharged by theorems from `HodgeSpanning`,
    `HodgeDescent`, and `HodgeSpanningClosure` rather than assumed as
    raw struct fields. -/
structure SpanningDescentInput
    (Res Betti : Type*) [AddCommGroup Res] [Module ℚ Res]
    [AddCommGroup Betti] [Module ℚ Betti]
    (Quot : Type*) [CommGroup Quot] [Fintype Quot] where
  /-- The predicate singling out algebraic cycle classes in the Betti
      space. Naming it is part of the S9 input: the tree has no
      intrinsic cycle-class predicate yet. -/
  IsCycleClass : Betti → Prop
  /-- The lab's 1,751 explicit cycle classes, in Betti coordinates:
      1,001 linear + 720 Aoki–Shioda + 30 type-3, and their translates,
      indexed by the census (S1). -/
  cycleFamily : Fin 1751 → Betti
  /-- **S9 (algebraicity):** every member of the family is an algebraic
      cycle class. Classical proof candidate (ledger Parts 35/36/44);
      a hypothesis here, not a theorem. -/
  cycle_algebraic : ∀ i, IsCycleClass (cycleFamily i)
  /-- The same 1,751 classes in residue coordinates, the source side
      of the S8 comparison. -/
  residueFamily : Fin 1751 → Res
  /-- S8 + S1/D1: Galois-orbit coordinate presentation of the residue
      model space over the `(orbitCounts 6 18).2.1` paired 2D blocks
      and `(orbitCounts 6 18).1` fixed 1D block. Its dimension `1,751`
      is derived via `HodgeSpanning.spanningRankTotal`. -/
  residueEquiv : Res ≃ₗ[ℚ] (GaloisOrbitSlot → ℚ)
  /-- Nonzero rational residue scaling factor (e.g. `-1 / 6^7`) placing
      the residue evaluations into `ℤ` coordinates. -/
  residueScale : ℚ
  /-- Nonvanishing of the rational residue scaling factor. -/
  residueScale_ne_zero : residueScale ≠ 0
  /-- Scaled integer coordinate matrix of `residueFamily` in the
      Galois-orbit basis. -/
  residueCoordMatrix : Matrix (Fin 1751) (Fin 1751) ℤ
  /-- S8 coordinate binding of `residueFamily` to `residueCoordMatrix`. -/
  residueFamily_coords :
    ∀ i s, residueEquiv (residueFamily i) s =
      residueScale * (residueCoordMatrix i (galoisOrbitSlotEquiv s) : ℚ)
  /-- S3 specialization binding: reducing `residueCoordMatrix.det`
      modulo `109` agrees with the product `HodgeSpanningClosure.blockDets.prod`
      of the 125 certificate group determinants. Nonvanishing and
      `ℚ`-linear independence are proved from `blockDet_product` below. -/
  residueCoordMatrix_det_mod109 :
    ((residueCoordMatrix.det : ℤ) : ZMod 109) = ((blockDets.prod : ℕ) : ZMod 109)
  /-- **S8 (residue-period comparison):** the comparison map from
      residue coordinates to Betti classes. Classical (Pham via
      Looijenga; JHEP 06 (2024) 046); a hypothesis here. -/
  periodMap : Res → Betti
  /-- S8: the comparison is additive. -/
  periodMap_add : ∀ x y, periodMap (x + y) = periodMap x + periodMap y
  /-- S8: the comparison is ℚ-linear. -/
  periodMap_smul : ∀ (c : ℚ) (x : Res), periodMap (c • x) = c • periodMap x
  /-- S8: the comparison is an isomorphism — its inverse. -/
  periodInv : Betti → Res
  /-- S8: the inverse is a left inverse. -/
  period_left_inv : ∀ x, periodInv (periodMap x) = x
  /-- S8: the inverse is a right inverse. -/
  period_right_inv : ∀ y, periodMap (periodInv y) = y
  /-- S8: the comparison sends each residue class to the
      corresponding cycle class. This is the evaluation identification
      on which every spanning certificate is conditional. -/
  periodMap_family : ∀ i, periodMap (residueFamily i) = cycleFamily i
  /-- Galois conjugation on Betti classes: the descent side's action. -/
  conj : Betti → Betti
  /-- Conjugation is additive. -/
  conj_add : ∀ x y, conj (x + y) = conj x + conj y
  /-- Conjugation is ℚ-linear. -/
  conj_smul : ∀ (c : ℚ) (x : Betti), conj (c • x) = c • conj x
  /-- Conjugation is an involution. -/
  conj_involutive : ∀ x, conj (conj x) = x
  /-- Census negation on the character indices: the Galois action on
      characters (the finite side is `HodgeDescent.negDigit`). -/
  negIndex : Fin 1751 → Fin 1751
  /-- Negation is an involution on indices. -/
  negIndex_involutive : Function.Involutive negIndex
  /-- **Galois-equivariance of the cycle-class construction:**
      conjugation permutes the family by census negation. -/
  conj_family : ∀ i, conj (cycleFamily i) = cycleFamily (negIndex i)
  /-- **(SPAN-Z) discriminant divisibility (S9 + S5):** the order of the
      quotient `A/L_new` divides the primitive sublattice discriminant
      `6 · ([Sat(L):L]² · disc(Sat(L)))`. Prime-support `{2, 3}` is
      derived below via `HodgeSpanningClosure.saturationDisc` and
      `HodgeSpanningClosure.discRatio`. -/
  quot_card_dvd_disc :
    Fintype.card Quot ∣ 6 * ((2 ^ 21 * 3 ^ 606) ^ 2 * (2 ^ 1698 * 3 ^ 1281))
  /-- **(SPAN-Z) cone input at 2:** A = L + 2A, i.e. multiplication by
      2 is surjective on the quotient. -/
  quot_pow_two_surjective : Function.Surjective fun x : Quot => x ^ 2
  /-- **(SPAN-Z) cone input at 3:** A = L + 3A, i.e. multiplication by
      3 is surjective on the quotient. -/
  quot_pow_three_surjective : Function.Surjective fun x : Quot => x ^ 3

namespace SpanningDescentInput

section DerivedFiniteLayer

variable {Res Betti : Type*} [AddCommGroup Res] [Module ℚ Res]
  [AddCommGroup Betti] [Module ℚ Betti]
  {Quot : Type*} [CommGroup Quot] [Fintype Quot]

/-- `Res` as a `ℚ`-linearly equivalent space to `Fin 1751 → ℚ`. -/
def residueFinEquiv (H : SpanningDescentInput Res Betti Quot) :
    Res ≃ₗ[ℚ] (Fin 1751 → ℚ) :=
  H.residueEquiv.trans (LinearEquiv.funCongrLeft ℚ ℚ galoisOrbitSlotEquiv.symm)

/-- Discharged `residue_finrank`: `Module.finrank ℚ Res = 1751`, derived
    from `H.residueEquiv`, `HodgeDescent.lexSmallerCount`,
    `HodgeDescent.fixedCount`, and `HodgeSpanning.spanningRankTotal`. -/
theorem residue_finrank (H : SpanningDescentInput Res Betti Quot) :
    Module.finrank ℚ Res = 1751 := by
  rw [LinearEquiv.finrank_eq H.residueEquiv, Module.finrank_pi, galoisOrbitSlot_card]

/-- The S8 period isomorphism packaged as a `ℚ`-linear equivalence. -/
def periodLinearEquiv (H : SpanningDescentInput Res Betti Quot) :
    Res ≃ₗ[ℚ] Betti where
  toFun := H.periodMap
  map_add' := H.periodMap_add
  map_smul' := H.periodMap_smul
  invFun := H.periodInv
  left_inv := H.period_left_inv
  right_inv := H.period_right_inv

/-- Discharged `period_finrank`: dimension preservation follows
    automatically from the `ℚ`-linear equivalence `periodLinearEquiv`. -/
theorem period_finrank (H : SpanningDescentInput Res Betti Quot) :
    Module.finrank ℚ Betti = Module.finrank ℚ Res :=
  LinearEquiv.finrank_eq H.periodLinearEquiv.symm

/-- Discharged `betti_finrank`: `Module.finrank ℚ Betti = 1751`. -/
theorem betti_finrank (H : SpanningDescentInput Res Betti Quot) :
    Module.finrank ℚ Betti = 1751 := by
  rw [H.period_finrank, H.residue_finrank]

/-- Discharged mod-109 determinant nonvanishing of `residueCoordMatrix`,
    wired from `HodgeSpanningClosure.blockDet_product`. -/
theorem det_mod109_ne_zero (H : SpanningDescentInput Res Betti Quot) :
    ((H.residueCoordMatrix.det : ℤ) : ZMod 109) ≠ 0 := by
  rw [H.residueCoordMatrix_det_mod109]
  exact blockDet_mod109_ne_zero

/-- Discharged characteristic-zero determinant nonvanishing of
    `residueCoordMatrix`. -/
theorem det_ne_zero (H : SpanningDescentInput Res Betti Quot) :
    H.residueCoordMatrix.det ≠ 0 :=
  int_det_ne_zero_of_mod109 H.residueCoordMatrix H.residueCoordMatrix_det_mod109

/-- Discharged `residue_independent`: `LinearIndependent ℚ H.residueFamily`,
    derived from `HodgeSpanningClosure.blockDet_product` via `det_ne_zero`. -/
theorem residue_independent (H : SpanningDescentInput Res Betti Quot) :
    LinearIndependent ℚ H.residueFamily := by
  refine linearIndependent_of_int_coords H.residueFinEquiv
    H.residueScale H.residueScale_ne_zero
    H.residueCoordMatrix H.det_ne_zero H.residueFamily ?_
  intro i j
  simpa [residueFinEquiv] using H.residueFamily_coords i (galoisOrbitSlotEquiv.symm j)

/-- Discharged `quot_prime_support`: every prime dividing `|Quot|` is
    `2` or `3`, derived from `H.quot_card_dvd_disc` via
    `HodgeSpanningClosure.saturationDisc` and `HodgeSpanningClosure.discRatio`. -/
theorem quot_prime_support (H : SpanningDescentInput Res Betti Quot) :
    ∀ p : ℕ, p.Prime → p ∣ Fintype.card Quot → p = 2 ∨ p = 3 :=
  prime_two_or_three_of_dvd_disc (Fintype.card Quot) H.quot_card_dvd_disc

end DerivedFiniteLayer

end SpanningDescentInput

/-- The Galois orbit average of a cycle class with its conjugate
    partner: the class whose rationality is (DESC)'s content. -/
def s10OrbitAverage {Betti : Type*} [AddCommGroup Betti] [Module ℚ Betti]
    (cycle : Fin 1751 → Betti) (neg : Fin 1751 → Fin 1751) (i : Fin 1751) :
    Betti :=
  (2 : ℚ)⁻¹ • (cycle i + cycle (neg i))

/-- The finite census and block-determinant certificates the assembly
    rests on, collected in one place: 876 rational projector blocks
    (`HodgeDescent.galoisOrbitCount`), spanning rank total
    `875 · 2 + 1 = 1,751` (`HodgeSpanning.spanningRankTotal`), family
    rank sum `1,001 + 720 + 30 = 1,751` (`HodgeSpanningClosure.familyRankSum`),
    and mod-109 coordinate determinant `74 ≠ 0`
    (`HodgeSpanningClosure.blockDet_product`). -/
theorem spanningDescent_census_counts :
    (orbitCounts 6 18).2.1 + (orbitCounts 6 18).1 = 876 ∧
      875 * 2 + 1 = 1751 ∧
      1001 + 720 + 30 = 1751 ∧
      blockDets.prod % 109 = 74 :=
  ⟨galoisOrbitCount, spanningRankTotal, familyRankSum, blockDet_product⟩

/-- **(SPAN-Q), conditional form.** From the hypothesis structure,
    the 1,751 cycle classes span the whole rational (2,2) space, and
    each of them is an algebraic cycle class. Both `H.residue_independent`
    (from `HodgeSpanningClosure.blockDet_product`) and `H.residue_finrank`
    (from `HodgeSpanning.spanningRankTotal` + `HodgeDescent`) are now
    kernel-proved theorems rather than assumed fields. -/
theorem spanningDescent_spanQ
    {Res Betti : Type*} [AddCommGroup Res] [Module ℚ Res]
    [AddCommGroup Betti] [Module ℚ Betti]
    {Quot : Type*} [CommGroup Quot] [Fintype Quot]
    (H : SpanningDescentInput Res Betti Quot) :
    Submodule.span ℚ (Set.range H.cycleFamily) = ⊤ ∧
      ∀ i, H.IsCycleClass (H.cycleFamily i) := by
  have : FiniteDimensional ℚ Res :=
    Module.Finite.equiv H.residueFinEquiv.symm
  have : FiniteDimensional ℚ Betti :=
    Module.Finite.equiv H.periodLinearEquiv
  refine ⟨?_, H.cycle_algebraic⟩
  let periodLin : Res →ₗ[ℚ] Betti := H.periodLinearEquiv.toLinearMap
  have hli : LinearIndependent ℚ (periodLin ∘ H.residueFamily) :=
    H.residue_independent.map' periodLin H.periodLinearEquiv.ker
  have hfam : periodLin ∘ H.residueFamily = H.cycleFamily := by
    funext i
    exact H.periodMap_family i
  rw [hfam] at hli
  have hcard : Fintype.card (Fin 1751) = Module.finrank ℚ Betti := by
    rw [Fintype.card_fin, H.betti_finrank]
  exact hli.span_eq_top_of_card_eq_finrank hcard

/-- **(SPAN-Z), conditional form.** From the hypothesis structure,
    the integral quotient A/L_new is trivial, using the derived
    prime-support theorem `H.quot_prime_support` (`HodgeSpanningClosure.saturationDisc`
    and `discRatio`) together with `HodgeSpanningClosure.finite_quotient_trivial`. -/
theorem spanningDescent_spanZ
    {Res Betti : Type*} [AddCommGroup Res] [Module ℚ Res]
    [AddCommGroup Betti] [Module ℚ Betti]
    {Quot : Type*} [CommGroup Quot] [Fintype Quot]
    (H : SpanningDescentInput Res Betti Quot) :
    Subsingleton Quot := by
  apply finite_quotient_trivial
  intro p hp hdvd
  rcases H.quot_prime_support p hp hdvd with rfl | rfl
  · exact H.quot_pow_two_surjective
  · exact H.quot_pow_three_surjective

/-- **(DESC), conditional statement form.** From the hypothesis
    structure, every Galois orbit average of a cycle class is fixed
    by conjugation — the average is a rational class. -/
theorem spanningDescent_descent
    {Res Betti : Type*} [AddCommGroup Res] [Module ℚ Res]
    [AddCommGroup Betti] [Module ℚ Betti]
    {Quot : Type*} [CommGroup Quot] [Fintype Quot]
    (H : SpanningDescentInput Res Betti Quot) :
    ∀ i, H.conj (s10OrbitAverage H.cycleFamily H.negIndex i)
      = s10OrbitAverage H.cycleFamily H.negIndex i := by
  intro i
  simp only [s10OrbitAverage]
  rw [H.conj_smul, H.conj_add, H.conj_family, H.conj_family,
    H.negIndex_involutive i,
    add_comm (H.cycleFamily (H.negIndex i)) (H.cycleFamily i)]

/-- **S10 assembly.** The single conditional theorem composing the
    wired finite layer (`HodgeSpanning`, `HodgeDescent`,
    `HodgeSpanningClosure`) with the S8/S9 hypothesis structure:
    (SPAN-Q), (SPAN-Z), and the (DESC) statement form, from one
    `SpanningDescentInput`. -/
theorem spanningDescent_assembly
    {Res Betti : Type*} [AddCommGroup Res] [Module ℚ Res]
    [AddCommGroup Betti] [Module ℚ Betti]
    {Quot : Type*} [CommGroup Quot] [Fintype Quot]
    (H : SpanningDescentInput Res Betti Quot) :
    (Submodule.span ℚ (Set.range H.cycleFamily) = ⊤ ∧
      ∀ i, H.IsCycleClass (H.cycleFamily i)) ∧
    Subsingleton Quot ∧
    (∀ i, H.conj (s10OrbitAverage H.cycleFamily H.negIndex i)
      = s10OrbitAverage H.cycleFamily H.negIndex i) :=
  ⟨spanningDescent_spanQ H, spanningDescent_spanZ H,
    spanningDescent_descent H⟩

#print axioms galoisOrbitSlot_card
#print axioms spanningProjectorBlocks_nonsingular
#print axioms blockDet_mod109_eq
#print axioms blockDet_mod109_ne_zero
#print axioms int_det_ne_zero_of_mod109
#print axioms linearIndependent_of_int_coords
#print axioms prime_two_or_three_of_dvd_disc
#print axioms SpanningDescentInput.residue_finrank
#print axioms SpanningDescentInput.period_finrank
#print axioms SpanningDescentInput.betti_finrank
#print axioms SpanningDescentInput.det_mod109_ne_zero
#print axioms SpanningDescentInput.det_ne_zero
#print axioms SpanningDescentInput.residue_independent
#print axioms SpanningDescentInput.quot_prime_support
#print axioms spanningDescent_census_counts
#print axioms spanningDescent_spanQ
#print axioms spanningDescent_spanZ
#print axioms spanningDescent_descent
#print axioms spanningDescent_assembly

end WST.Hodge

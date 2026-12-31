import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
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

— and composing the complete kernel-proved finite layer beneath them
(`HodgeSpanning`: block determinants and the rank total;
`HodgeDescent`: the Galois orbit counts; `HodgeSpanningClosure`: the
translate-basis assembly, the discriminant arithmetic, and the closure
lemma `finite_quotient_trivial`) into the three endpoint statements:

* **(SPAN-Q)** the 1,751 cycle classes span the rational (2,2) space;
* **(SPAN-Z)** the integral quotient A/L_new is trivial, given the
  prime-support data ({2, 3}) and the two power-surjectivity inputs
  A = L + pA for p = 2, 3;
* **(DESC), statement form**: every Galois orbit average of a cycle
  class is Galois-invariant, i.e. rational, in the census model.

The hypothesis structure is data, not a `sorry`: no endpoint proof
below uses `sorry`, and the geometric obligations (SPAN-Q), (SPAN-Z)
and (DESC) as geometric theorems remain **OPEN** until S8 and S9 are
discharged by geometric arguments. What this module kernel-checks is
exactly the conditional implication: finite layer + S8 + S9 ⟹ the
three endpoints.
-/

/-- The S8/S9 hypothesis structure for the conditional assembly.

The parameters are the abstract homes of the geometric objects, which
the tree's Lean stack does not yet carry intrinsically: `Res` is the
residue-coordinate model space, `Betti` is the rational (2,2) Betti
space of the Fermat sextic fourfold, and `Quot` is the integral
quotient A/L_new of (SPAN-Z), written multiplicatively so the closure
lemma `finite_quotient_trivial` applies verbatim. Every field is one
named geometric input; the finite content those inputs rest on is
listed field by field. -/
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
  /-- Statement form of the finite layer S2+S3 on the residue side:
      the residue family is linearly independent over ℚ. The
      determinant data behind this statement are kernel-proved —
      `HodgeSpanning.blockDet2_ne_zero` / `blockDet1_ne_zero` (block
      nonsingularity) and `HodgeSpanningClosure.blockDet_product` /
      `blockDets_all_nonzero` (the translate assembly) — while the
      identification of that determinant data with this family is
      part of the S8 comparison input. -/
  residue_independent : LinearIndependent ℚ residueFamily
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
  /-- S8 + S1: the residue model's dimension is the census total
      1,751 (`HodgeFinite` countSum; `HodgeSpanning.spanningRankTotal`). -/
  residue_finrank : Module.finrank ℚ Res = 1751
  /-- S8: the comparison preserves the dimension. -/
  period_finrank : Module.finrank ℚ Betti = Module.finrank ℚ Res
  /-- Galois conjugation on Betti classes: the descent side's action.
      Naming this map and its two properties (equivariance,
      `conj_family`, and rationality on invariant classes, the
      conclusion of `spanningDescent_descent`) is the cheapest formal
      step named in OBS-DESC-G1. -/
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
      conjugation permutes the family by census negation. One of the
      two map properties named in OBS-DESC-G1. -/
  conj_family : ∀ i, conj (cycleFamily i) = cycleFamily (negIndex i)
  /-- **(SPAN-Z) prime support:** every prime dividing |A/L_new| is 2
      or 3. Finite side: S5/S6 — the discriminant's prime support is
      {2, 3} (`HodgeSpanningClosure.saturationDisc`) and the enlarged
      index is 3^45 (`HodgeSpanningClosure.smithEnlarged`). The
      identification of `Quot` with the geometric quotient A/L_new is
      S9-side data. -/
  quot_prime_support : ∀ p : ℕ, p.Prime → p ∣ Fintype.card Quot → p = 2 ∨ p = 3
  /-- **(SPAN-Z) cone input at 2:** A = L + 2A, i.e. multiplication by
      2 is surjective on the quotient. This is the cone-direction
      content of S9 (ledger Parts 35/44) at the prime 2. -/
  quot_pow_two_surjective : Function.Surjective fun x : Quot => x ^ 2
  /-- **(SPAN-Z) cone input at 3:** A = L + 3A, i.e. multiplication by
      3 is surjective on the quotient. The prime 3 is where the
      saturation index 3^45 of Part 33 sits. -/
  quot_pow_three_surjective : Function.Surjective fun x : Quot => x ^ 3

/-- The Galois orbit average of a cycle class with its conjugate
    partner: the class whose rationality is (DESC)'s content. -/
def s10OrbitAverage {Betti : Type*} [AddCommGroup Betti] [Module ℚ Betti]
    (cycle : Fin 1751 → Betti) (neg : Fin 1751 → Fin 1751) (i : Fin 1751) :
    Betti :=
  (2 : ℚ)⁻¹ • (cycle i + cycle (neg i))

/-- The finite census arithmetic the assembly rests on, collected in
    one place: 876 rational projector blocks (875 negation pairs + 1
    fixed character, `HodgeDescent.galoisOrbitCount`) and the spanning
    rank total 875 · 2 + 1 = 1,751 (`HodgeSpanning.spanningRankTotal`). -/
theorem spanningDescent_census_counts :
    (orbitCounts 6 18).2.1 + (orbitCounts 6 18).1 = 876 ∧
      875 * 2 + 1 = 1751 :=
  ⟨galoisOrbitCount, spanningRankTotal⟩

/-- **(SPAN-Q), conditional form.** From the hypothesis structure,
    the 1,751 cycle classes span the whole rational (2,2) space, and
    each of them is an algebraic cycle class. The proof transports the
    residue family's linear independence (finite layer S2+S3, in the
    statement form of `residue_independent`) along the S8 comparison,
    then closes with the finite dimension count: an independent family
    of 1,751 vectors in a 1,751-dimensional space spans it. -/
theorem spanningDescent_spanQ
    {Res Betti : Type*} [AddCommGroup Res] [Module ℚ Res]
    [AddCommGroup Betti] [Module ℚ Betti]
    {Quot : Type*} [CommGroup Quot] [Fintype Quot]
    (H : SpanningDescentInput Res Betti Quot) :
    Submodule.span ℚ (Set.range H.cycleFamily) = ⊤ ∧
      ∀ i, H.IsCycleClass (H.cycleFamily i) := by
  refine ⟨?_, H.cycle_algebraic⟩
  let periodLin : Res →ₗ[ℚ] Betti :=
    { toFun := H.periodMap, map_add' := H.periodMap_add,
      map_smul' := H.periodMap_smul }
  have hinj : Function.Injective H.periodMap := by
    intro x y hxy
    have h := congrArg H.periodInv hxy
    rwa [H.period_left_inv, H.period_left_inv] at h
  have hli : LinearIndependent ℚ (periodLin ∘ H.residueFamily) :=
    H.residue_independent.map' periodLin (LinearMap.ker_eq_bot.mpr hinj)
  have hfam : periodLin ∘ H.residueFamily = H.cycleFamily := by
    funext i
    exact H.periodMap_family i
  rw [hfam] at hli
  have hcard : Fintype.card (Fin 1751) = Module.finrank ℚ Betti := by
    rw [Fintype.card_fin, H.period_finrank, H.residue_finrank]
  exact hli.span_eq_top_of_card_eq_finrank hcard

/-- **(SPAN-Z), conditional form.** From the hypothesis structure,
    the integral quotient A/L_new is trivial. The proof is the
    kernel-proved closure lemma `finite_quotient_trivial` (S7) fed
    with exactly the two cone inputs (surjectivity at 2 and at 3) and
    the prime-support field: any prime dividing the quotient's order
    is 2 or 3, and at both primes the power map is surjective. -/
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
    by conjugation — the average is a rational class. This is the
    rationality-on-invariant-classes property named in OBS-DESC-G1,
    proved here from Galois-equivariance (`conj_family`) and the
    involution alone; the census side of the statement (876 orbits:
    875 pairs + 1 fixed) is `spanningDescent_census_counts`. -/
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
    finite layer with the S8/S9 hypothesis structure: (SPAN-Q),
    (SPAN-Z), and the (DESC) statement form, from one
    `SpanningDescentInput`. The geometric obligations themselves stay
    OPEN until a term of `SpanningDescentInput` for the actual Fermat
    sextic is supplied with its fields proved rather than assumed. -/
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

#print axioms spanningDescent_census_counts
#print axioms spanningDescent_spanQ
#print axioms spanningDescent_spanZ
#print axioms spanningDescent_descent
#print axioms spanningDescent_assembly

end WST.Hodge

import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Data.Finsupp.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-!
DRAFT — NOT QUALIFIED (contains explicit classical `S1`–`S4` placeholders
at the bottom; all algebraic descent, integral closure, and `CB1-finite`
named-family cycle-carrier theorems in §§1–3b are proved with zero `sorryAx`).
Compiled as a statement-and-carrier module (see the accompanying spec,
`docs/CHOW-TO-BETTI-OBLIGATION-20261231.md`).

This file states the Fermat-sextic Chow-to-Betti correspondence as a
lemma chain:
* §1: the algebraic descent core (`CB3a`/`CB3b`);
* §2: the integral closure core (`CB7`);
* §3a: the abstract `SexticGeometricInput` interface;
* §3b: the concrete **`CB1-finite` named-family cycle carrier**
  `NamedCycleCarrier := Fin 2293 →₀ ℤ` (per `docs/CHOW-TO-BETTI-OBLIGATION-20261231.md`
  §2 `CB1` lines 86–90 and §5 item 1), indexing the lab's `2,293` named
  cycle rows (`1,751` translate-basis seed rows = `1,001` linear + `720`
  Aoki–Shioda + `30` type-3, `1` ambient hyperplane row `h²` at index `1751`,
  `496` enlarged/contact-conic seed rows, and `45` explicit signed cone
  orbit rows), lifting row-level class and certificate evaluation maps to
  `Fin 2293 →₀ ℤ`, proving generator-to-carrier extension of `CB4` and
  `CB5`, and proving `named_chow_surjection` on `(Fin 2293 →₀ ℤ) ⧸ R`;
* §4: the four explicitly marked classical geometric placeholders `S1`–`S4`.

Four-level discipline (REVIEW-20261230-COORDINATION §2.3): a Jacobian
ring element is not a complex Hodge class; a complex Hodge class is not
a rational Betti Hodge class; a rational Betti Hodge class is not an
algebraic cycle class. This skeleton's endpoint is a level-(iv)
statement (algebraic cycle classes) and every hypothesis feeding it is
labelled with the level at which it lives.
-/

namespace WST.Hodge.ChowBettiSexticSkeleton

open scoped BigOperators

variable {C A : Type*} [AddCommGroup C] [AddCommGroup A]

/-! ## §1. The algebraic descent core (PROVED)

If a group homomorphism out of the cycle group vanishes on the
rational-equivalence relations, it descends to the quotient — the
formal Chow group at this abstract level. Adapted from the peer draft
HodgeCycleClassBridge.lean (sha256 37e49668…). -/

/-- The class map kills the relations. -/
def trivialOnRelations (R : AddSubgroup C) (cl : C →+ A) : Prop :=
  R ≤ cl.ker

/-- CB3a (algebraic half): relation-invariance of the class map. -/
theorem relation_invariance (R : AddSubgroup C) (cl : C →+ A)
    (h : trivialOnRelations R cl) (x y : C) (hr : x - y ∈ R) :
    cl x = cl y := by
  have hz : cl (x - y) = 0 := h hr
  rw [map_sub, sub_eq_zero] at hz
  exact hz

/-- CB3b: the descended class map on the quotient (the abstract Chow
group) → Betti target. -/
def descend (R : AddSubgroup C) (cl : C →+ A)
    (h : trivialOnRelations R cl) : C ⧸ R →+ A :=
  QuotientAddGroup.lift R cl h

/-- CB3b': the descended map computes as the original on representatives. -/
theorem descend_mk (R : AddSubgroup C) (cl : C →+ A)
    (h : trivialOnRelations R cl) (x : C) :
    descend R cl h (QuotientAddGroup.mk x) = cl x := rfl

/-! ## §2. The integral closure core (PROVED)

The spanning argument's arithmetic endpoint: a bounded annihilator
with prime support {2, 3} plus lifting modulo 2 and modulo 3 forces
surjectivity of the class map. Adapted from the peer drafts
HodgeCycleClassBridge.lean and HodgeIntegralSpanningBridge.lean
(sha256 31db5e5b…). The hypotheses are exactly the geometric inputs
CB5/CB6 of the spec; nothing geometric is proved here. -/

/-- Prime-power lifting of representatives. -/
theorem prime_power_representatives (cl : C →+ A) (p n : ℕ)
    (lift : ∀ a : A, ∃ c : C, ∃ b : A, a = cl c + p • b) :
    ∀ a : A, ∃ c : C, ∃ b : A, a = cl c + (p ^ n) • b := by
  induction n with
  | zero =>
    intro a
    exact ⟨0, a, by simp only [pow_zero, map_zero, one_nsmul, zero_add]⟩
  | succ n ih =>
    intro a
    obtain ⟨c, b, hb⟩ := lift a
    obtain ⟨d, z, hz⟩ := ih b
    refine ⟨c + p • d, z, ?_⟩
    rw [map_add, map_nsmul, hb, hz, nsmul_add, ← mul_nsmul, pow_succ',
      Nat.mul_comm (p ^ n) p, add_assoc]

/-- CB7 (algebraic half): annihilator + lifts ⇒ every Betti class has
a cycle representative. -/
theorem integral_representatives (cl : C →+ A) (a b : ℕ)
    (kill : ∀ x : A, ∃ c : C, cl c = (2 ^ a * 3 ^ b : ℕ) • x)
    (lift2 : ∀ x : A, ∃ c : C, ∃ y : A, x = cl c + (2 : ℕ) • y)
    (lift3 : ∀ x : A, ∃ c : C, ∃ y : A, x = cl c + (3 : ℕ) • y) :
    Function.Surjective cl := by
  intro x
  obtain ⟨c, y, hy⟩ := prime_power_representatives cl 2 a lift2 x
  obtain ⟨d, z, hz⟩ := prime_power_representatives cl 3 b lift3 y
  obtain ⟨e, he⟩ := kill z
  refine ⟨c + (2 ^ a) • d + e, ?_⟩
  rw [map_add, map_add, map_nsmul, he, mul_nsmul, hy, hz, nsmul_add,
    ← mul_nsmul, ← mul_nsmul, Nat.mul_comm (3 ^ b) (2 ^ a), add_assoc]

/-- The conditional endpoint: the descended Chow-to-Betti map is
surjective once the annihilator and lifting hypotheses are supplied.
This is a level-(iv) statement ABOUT the abstract quotient; its
geometric content is exactly the hypotheses. -/
theorem final_chow_surjection (R : AddSubgroup C) (cl : C →+ A)
    (h : trivialOnRelations R cl) (a b : ℕ)
    (kill : ∀ x : A, ∃ c : C, cl c = (2 ^ a * 3 ^ b : ℕ) • x)
    (lift2 : ∀ x : A, ∃ c : C, ∃ y : A, x = cl c + (2 : ℕ) • y)
    (lift3 : ∀ x : A, ∃ c : C, ∃ y : A, x = cl c + (3 : ℕ) • y) :
    Function.Surjective (descend R cl h) := by
  intro x
  obtain ⟨c, hc⟩ := integral_representatives cl a b kill lift2 lift3 x
  exact ⟨QuotientAddGroup.mk c, by rw [descend_mk, hc]⟩

/-! ## §3a. Abstract geometric input structure -/

/-- The sextic's geometric data, as the input the endpoint needs.
Providing a term of this structure for the actual Fermat sextic —
with the fields proved rather than asserted — is what discharges the
Chow-to-Betti obligation. `IsHodge22` is the (still unformalized)
Hodge-type predicate on the Betti target; `eval` is the lab's
residue/character evaluation of cycles and `period` the Betti-side
period coordinate map of the published comparison. -/
structure SexticGeometricInput (C A ι : Type*) [AddCommGroup C]
    [AddCommGroup A] where
  /-- The cycle-class map itself (CB2's output). -/
  cl : C →+ A
  /-- The rational-equivalence relations. -/
  relations : AddSubgroup C
  /-- CB3's geometric half: principal-divisor relations die under cl. -/
  relations_die : trivialOnRelations relations cl
  /-- The Hodge-type predicate on Betti classes (level (ii)/(iii)). -/
  IsHodge22 : A → Prop
  /-- CB4: cycle classes are of Hodge type (2,2). -/
  hodge_type : ∀ c : C, IsHodge22 (cl c)
  /-- The lab's residue/character evaluation of a cycle. -/
  eval : C →+ (ι → ℤ)
  /-- The Betti-side period coordinates of the comparison theorem. -/
  period : A →+ (ι → ℤ)
  /-- CB5: the two evaluations agree on cycles. -/
  evaluation_agrees : ∀ c : C, period (cl c) = eval c

/-! ## §3b. `CB1-finite` Concrete Named-Family Cycle Carrier (`Fin 2293 →₀ ℤ`) (PROVED)

Implements the recommended `CB1-finite` construction of
`docs/CHOW-TO-BETTI-OBLIGATION-20261231.md` (§2 `CB1`, lines 86–90, and
§5 item 1): instantiates the abstract cycle group `C` as the concrete
free abelian group `Fin 2293 →₀ ℤ` over the lab's `2,293` named source
rows (`HodgeTameSourceDescriptorRegistry`: `1,751` translate-basis rows
`0..1750` = `1,001` linear + `720` Aoki–Shioda + `30` type-3; `1`
ambient hyperplane class `h²` at row `1751`; `496` enlarged/contact-conic
rows `1752..2247`; and `45` signed explicit cone orbit rows `2248..2292`). -/

/-- Index type of the `2,293` named cycle rows on the Fermat sextic. -/
abbrev NamedCycleIndex : Type := Fin 2293

/-- Concrete `CB1-finite` cycle carrier: formal `ℤ`-linear combinations
    of the `2,293` named cycle generators (`Fin 2293 →₀ ℤ`). -/
abbrev NamedCycleCarrier : Type := Fin 2293 →₀ ℤ

/-- Concrete formal Chow quotient on the `CB1-finite` carrier. -/
abbrev NamedChowGroup (R : AddSubgroup NamedCycleCarrier) : Type :=
  NamedCycleCarrier ⧸ R

/-- Row-partition census of `NamedCycleIndex`, matching
    `HodgeTameSourceDescriptorRegistry.row_total` and
    `HodgeSpanningClosure.familyRankSum`. -/
theorem namedRow_census :
    1001 + 720 + 30 = 1751 ∧ 1751 + 1 + 496 + 45 = 2293 := by
  decide

/-- Index of a translate-basis seed row (`0..1750`) in `Fin 2293`. -/
def translateRowIdx (i : Fin 1751) : NamedCycleIndex :=
  ⟨i.val, by omega⟩

/-- Index of the ambient hyperplane intersection row `h²` (`1751`). -/
def ambientRowIdx : NamedCycleIndex :=
  ⟨1751, by decide⟩

/-- Index of an enlarged / contact-conic seed row (`1752..2247`). -/
def enlargedRowIdx (i : Fin 496) : NamedCycleIndex :=
  ⟨1752 + i.val, by omega⟩

/-- Index of an explicit signed cone orbit row (`2248..2292`). -/
def coneRowIdx (i : Fin 45) : NamedCycleIndex :=
  ⟨2248 + i.val, by omega⟩

/-- Complete 6-pair disjointness of the four named row strata inside `Fin 2293`. -/
theorem namedRow_strata_disjoint :
    (∀ i : Fin 1751, translateRowIdx i ≠ ambientRowIdx) ∧
    (∀ i : Fin 496, enlargedRowIdx i ≠ ambientRowIdx) ∧
    (∀ i : Fin 45, coneRowIdx i ≠ ambientRowIdx) ∧
    (∀ (i : Fin 1751) (j : Fin 496), translateRowIdx i ≠ enlargedRowIdx j) ∧
    (∀ (i : Fin 1751) (j : Fin 45), translateRowIdx i ≠ coneRowIdx j) ∧
    (∀ (i : Fin 496) (j : Fin 45), enlargedRowIdx i ≠ coneRowIdx j) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i h; have := congrArg Fin.val h; simp [translateRowIdx, ambientRowIdx] at this; omega
  · intro i h; have := congrArg Fin.val h; simp [enlargedRowIdx, ambientRowIdx] at this; omega
  · intro i h; have := congrArg Fin.val h; simp [coneRowIdx, ambientRowIdx] at this; omega
  · intro i j h; have := congrArg Fin.val h; simp [translateRowIdx, enlargedRowIdx] at this; omega
  · intro i j h; have := congrArg Fin.val h; simp [translateRowIdx, coneRowIdx] at this; omega
  · intro i j h; have := congrArg Fin.val h; simp [enlargedRowIdx, coneRowIdx] at this; omega

/-- Exhaustiveness of the four named row strata: every index in `Fin 2293`
    is uniquely classified as a translate-basis row (`0..1750`), the ambient
    hyperplane row (`1751`), an enlarged/contact-conic row (`1752..2247`), or
    an explicit cone orbit row (`2248..2292`). -/
theorem namedRow_strata_cover (k : NamedCycleIndex) :
    (∃ i : Fin 1751, k = translateRowIdx i) ∨
    k = ambientRowIdx ∨
    (∃ i : Fin 496, k = enlargedRowIdx i) ∨
    (∃ i : Fin 45, k = coneRowIdx i) := by
  by_cases h1 : k.val < 1751
  · left
    exact ⟨⟨k.val, h1⟩, Fin.ext rfl⟩
  · by_cases h2 : k.val = 1751
    · right; left
      exact Fin.ext h2
    · by_cases h3 : k.val < 2248
      · right; right; left
        refine ⟨⟨k.val - 1752, by omega⟩, Fin.ext ?_⟩
        change k.val = 1752 + (k.val - 1752)
        omega
      · right; right; right
        refine ⟨⟨k.val - 2248, by omega⟩, Fin.ext ?_⟩
        change k.val = 2248 + (k.val - 2248)
        omega

noncomputable section NamedCarrierBridge

/-- Basis generator `[Z_i] ∈ Fin 2293 →₀ ℤ` of the `i`-th named cycle row. -/
def namedGen (i : NamedCycleIndex) : NamedCycleCarrier :=
  Finsupp.single i (1 : ℤ)

/-- Named translate-basis cycle generator (`1,001` linear + `720` Aoki–Shioda + `30` type-3). -/
def translateGen (i : Fin 1751) : NamedCycleCarrier :=
  namedGen (translateRowIdx i)

/-- Named ambient hyperplane intersection generator `h²` (row `1751`). -/
def ambientGen : NamedCycleCarrier :=
  namedGen ambientRowIdx

/-- Named enlarged / contact-conic cycle generator (`496` rows). -/
def enlargedGen (i : Fin 496) : NamedCycleCarrier :=
  namedGen (enlargedRowIdx i)

/-- Named explicit signed cone orbit generator (`45` rows). -/
def coneGen (i : Fin 45) : NamedCycleCarrier :=
  namedGen (coneRowIdx i)

/-- Every named basis generator is nonzero in `Fin 2293 →₀ ℤ`. -/
theorem namedGen_ne_zero (i : NamedCycleIndex) : namedGen i ≠ 0 := by
  intro h
  have hi : (namedGen i) i = 0 := by rw [h, Finsupp.zero_apply]
  simp [namedGen] at hi

/-- Distinct row indices define distinct basis generators in `Fin 2293 →₀ ℤ`. -/
theorem namedGen_injective : Function.Injective namedGen := by
  intro i j hij
  by_contra hne
  have heval : (namedGen i) i = (namedGen j) i := congrArg (fun c => c i) hij
  simp only [namedGen, Finsupp.single_apply, ↓reduceIte] at heval
  split_ifs at heval with hji
  · exact hne hji.symm
  · exact one_ne_zero heval

/-- Universal free-abelian hom-lifter out of `NamedCycleCarrier`: any
    per-row assignment `rowMap : Fin 2293 → M` extends canonically by
    `ℤ`-linearity to `NamedCycleCarrier →+ M` via `Finsupp.sum`. -/
def liftNamedRows {M : Type*} [AddCommGroup M] (rowMap : NamedCycleIndex → M) :
    NamedCycleCarrier →+ M where
  toFun c := c.sum fun i n => n • rowMap i
  map_zero' := Finsupp.sum_zero_index
  map_add' _ _ :=
    Finsupp.sum_add_index' (fun _ => zero_zsmul _) (fun _ a b => add_zsmul _ a b)

/-- `liftNamedRows` evaluates to `n • rowMap i` on `Finsupp.single i n`. -/
theorem liftNamedRows_single {M : Type*} [AddCommGroup M]
    (rowMap : NamedCycleIndex → M) (i : NamedCycleIndex) (n : ℤ) :
    liftNamedRows rowMap (Finsupp.single i n) = n • rowMap i := by
  change (Finsupp.single i n).sum (fun j m => m • rowMap j) = n • rowMap i
  exact Finsupp.sum_single_index (zero_zsmul (rowMap i))

/-- `liftNamedRows` recovers `rowMap i` on the `i`-th basis generator. -/
theorem liftNamedRows_gen {M : Type*} [AddCommGroup M]
    (rowMap : NamedCycleIndex → M) (i : NamedCycleIndex) :
    liftNamedRows rowMap (namedGen i) = rowMap i := by
  unfold namedGen
  rw [liftNamedRows_single, one_zsmul]

/-- Naturality of `liftNamedRows` under post-composition with an additive
    homomorphism `φ : M →+ N`. -/
theorem liftNamedRows_comp {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    (φ : M →+ N) (rowMap : NamedCycleIndex → M) (c : NamedCycleCarrier) :
    φ (liftNamedRows rowMap c) = liftNamedRows (φ ∘ rowMap) c := by
  change φ (∑ i ∈ c.support, c i • rowMap i) = ∑ i ∈ c.support, c i • φ (rowMap i)
  rw [map_sum]
  exact Finset.sum_congr rfl fun i _ => map_zsmul φ (c i) (rowMap i)

/-- Uniqueness of free-abelian extension on `NamedCycleCarrier`: any
    homomorphism `ψ : NamedCycleCarrier →+ M` agreeing with `rowMap` on
    all `2,293` named generators equals `liftNamedRows rowMap`. -/
theorem liftNamedRows_unique {M : Type*} [AddCommGroup M]
    (ψ : NamedCycleCarrier →+ M) (rowMap : NamedCycleIndex → M)
    (hgen : ∀ i : NamedCycleIndex, ψ (namedGen i) = rowMap i) :
    ψ = liftNamedRows rowMap := by
  apply Finsupp.addHom_ext'
  intro i
  ext
  have hi : ψ (Finsupp.single i 1) = liftNamedRows rowMap (Finsupp.single i 1) := by
    change ψ (namedGen i) = liftNamedRows rowMap (namedGen i)
    rw [hgen i, liftNamedRows_gen]
  simpa using hi

/-- `CB5` row-to-carrier extension: once `period (rowClass i) = rowEval i`
    holds on the `2,293` named cycle rows, it holds automatically on every
    formal cycle `c ∈ Fin 2293 →₀ ℤ`. -/
theorem named_eval_agrees {ι : Type*}
    (rowClass : NamedCycleIndex → A)
    (rowEval : NamedCycleIndex → (ι → ℤ))
    (period : A →+ (ι → ℤ))
    (hrows : ∀ i : NamedCycleIndex, period (rowClass i) = rowEval i) :
    ∀ c : NamedCycleCarrier,
      period (liftNamedRows rowClass c) = liftNamedRows rowEval c := by
  intro c
  rw [liftNamedRows_comp]
  have hfun : period ∘ rowClass = rowEval := funext hrows
  rw [hfun]

/-- `CB4` row-to-carrier extension: if `Hodge22 : AddSubgroup A` is the
    subgroup of `(2,2)` integral classes and each of the `2,293` named
    cycle rows lands in `Hodge22`, then every formal cycle in
    `Fin 2293 →₀ ℤ` lands in `Hodge22`. -/
theorem named_hodge_mem (Hodge22 : AddSubgroup A)
    (rowClass : NamedCycleIndex → A)
    (hrows : ∀ i : NamedCycleIndex, rowClass i ∈ Hodge22) :
    ∀ c : NamedCycleCarrier, liftNamedRows rowClass c ∈ Hodge22 := by
  intro c
  change (∑ i ∈ c.support, c i • rowClass i) ∈ Hodge22
  exact Hodge22.sum_mem fun i _ => Hodge22.zsmul_mem (hrows i) (c i)

/-- Concrete `CB1-finite` geometric input structure binding per-row Betti
    classes `rowClass : Fin 2293 → A` and per-row certificate evaluations
    `rowEval : Fin 2293 → (ι → ℤ)` directly to `NamedCycleCarrier`. -/
structure NamedSexticInput (A ι : Type*) [AddCommGroup A] where
  /-- Betti class assigned to each of the `2,293` named cycle generators. -/
  rowClass : NamedCycleIndex → A
  /-- Rational-equivalence subgroup inside `Fin 2293 →₀ ℤ`. -/
  relations : AddSubgroup NamedCycleCarrier
  /-- `CB3` geometric half on `Fin 2293 →₀ ℤ`. -/
  relations_die : trivialOnRelations relations (liftNamedRows rowClass)
  /-- Subgroup of integral `(2,2)` Hodge classes inside `A`. -/
  hodgeSubgroup : AddSubgroup A
  /-- `CB4` on the `2,293` named generators. -/
  row_hodge_type : ∀ i : NamedCycleIndex, rowClass i ∈ hodgeSubgroup
  /-- Certificate evaluation rows (`2,293` rows in `ι → ℤ`, e.g.
      `Option (Fin 7776) → ℤ` via `HodgeTypedSourceQueryBinding`). -/
  rowEval : NamedCycleIndex → (ι → ℤ)
  /-- Betti-side period coordinate homomorphism. -/
  period : A →+ (ι → ℤ)
  /-- `CB5` on the `2,293` named generators. -/
  row_eval_agrees : ∀ i : NamedCycleIndex, period (rowClass i) = rowEval i

/-- Canonical instantiation of the abstract `SexticGeometricInput` on
    `NamedCycleCarrier = (Fin 2293 →₀ ℤ)` from `NamedSexticInput`, with
    zero `sorryAx`. -/
def toSexticInput {ι : Type*} (G : NamedSexticInput A ι) :
    SexticGeometricInput NamedCycleCarrier A ι where
  cl := liftNamedRows G.rowClass
  relations := G.relations
  relations_die := G.relations_die
  IsHodge22 := fun x => x ∈ G.hodgeSubgroup
  hodge_type := named_hodge_mem G.hodgeSubgroup G.rowClass G.row_hodge_type
  eval := liftNamedRows G.rowEval
  period := G.period
  evaluation_agrees :=
    named_eval_agrees G.rowClass G.rowEval G.period G.row_eval_agrees

/-- Concrete `CB1-finite` Chow-to-Betti surjection theorem on
    `NamedChowGroup G.relations = (Fin 2293 →₀ ℤ) ⧸ G.relations`. -/
theorem named_chow_surjection {ι : Type*}
    (G : NamedSexticInput A ι) (a b : ℕ)
    (kill : ∀ x : A, ∃ c : NamedCycleCarrier,
      liftNamedRows G.rowClass c = (2 ^ a * 3 ^ b : ℕ) • x)
    (lift2 : ∀ x : A, ∃ c : NamedCycleCarrier, ∃ y : A,
      x = liftNamedRows G.rowClass c + (2 : ℕ) • y)
    (lift3 : ∀ x : A, ∃ c : NamedCycleCarrier, ∃ y : A,
      x = liftNamedRows G.rowClass c + (3 : ℕ) • y) :
    Function.Surjective
      (descend G.relations (liftNamedRows G.rowClass) G.relations_die) :=
  final_chow_surjection G.relations (liftNamedRows G.rowClass)
    G.relations_die a b kill lift2 lift3

end NamedCarrierBridge

/-! ## §4. The geometric instantiation gaps (OPEN — explicit sorries)

The sextic's unconditional geometric obligations remain enumerated as
explicit `S1`–`S4` placeholders per `docs/CHOW-TO-BETTI-OBLIGATION-20261231.md` §4. -/

/-- S1 (CB2, OPEN): a resolution-based integral class map for the
Fermat sextic exists. Classical (Hironaka resolution; the tree's route
doc docs/CHOW_BETTI_RESOLUTION_ROUTE.md); no formal construction
exists in the tree or in Mathlib at this generality. -/
theorem sextic_class_map_exists :
    ∃ (cl : C →+ A) (R : AddSubgroup C), trivialOnRelations R cl := by
  sorry

/-- S2 (CB4, OPEN): cycle classes are of Hodge type (2,2). As a formal
statement this requires a formal Hodge decomposition of the sextic's
Betti cohomology, which the tree does not carry. Classical Hodge
theory (the route doc's §1 argument via Poincaré duality and type
reasons). -/
theorem sextic_cycle_classes_are_hodge_type (IsHodge22 : A → Prop)
    (cl : C →+ A) : ∀ c : C, IsHodge22 (cl c) := by
  sorry

/-- S3 (CB5, OPEN): the identification of the lab's finite certificate
data (character profiles, projector blocks, the translate-basis
evaluation) with the geometric class map, via the Betti-side period
coordinates. Classically this is the published residue-class
comparison (JHEP 06 (2024) 046, after Shioda; Pham via Looijenga,
arXiv:1005.1733). Formally open. -/
theorem sextic_evaluation_identification {ι : Type*} (cl : C →+ A)
    (eval : C →+ (ι → ℤ)) (period : A →+ (ι → ℤ)) :
    ∀ c : C, period (cl c) = eval c := by
  sorry

/-- S4 (CB6 instantiation, OPEN): the annihilator and lifting
hypotheses of `integral_representatives`, instantiated for the
sextic's actual class map. The finite certificates behind them are
verified in the tree (translate-basis certificate, rank 1,751,
determinants 74/62 mod 109; integral closure, claim-ledger Parts
44/50–53); the instantiation — that those certificates describe THIS
cl and the sextic's saturated integral Hodge lattice — is the open
step. -/
theorem sextic_spanning_hypotheses (cl : C →+ A) :
    ∃ a b : ℕ,
      (∀ x : A, ∃ c : C, cl c = (2 ^ a * 3 ^ b : ℕ) • x) ∧
      (∀ x : A, ∃ c : C, ∃ y : A, x = cl c + (2 : ℕ) • y) ∧
      (∀ x : A, ∃ c : C, ∃ y : A, x = cl c + (3 : ℕ) • y) := by
  sorry

#print axioms relation_invariance
#print axioms descend_mk
#print axioms prime_power_representatives
#print axioms integral_representatives
#print axioms final_chow_surjection
#print axioms namedRow_census
#print axioms namedRow_strata_disjoint
#print axioms namedRow_strata_cover
#print axioms namedGen_ne_zero
#print axioms namedGen_injective
#print axioms liftNamedRows_single
#print axioms liftNamedRows_gen
#print axioms liftNamedRows_comp
#print axioms liftNamedRows_unique
#print axioms named_eval_agrees
#print axioms named_hodge_mem
#print axioms toSexticInput
#print axioms named_chow_surjection

end WST.Hodge.ChowBettiSexticSkeleton

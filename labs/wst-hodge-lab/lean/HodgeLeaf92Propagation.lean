/-
  HodgeLeaf92Propagation.lean

  The finite combinatorial core of the homological propagation mechanism
  for leaf 92 of the wp-hodge-conjecture reduction tree: leaf 92 is
  hypothesis H1 of the reduction
  `wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1` (finite-system exactness at
  arbitrary accuracy). The companion document
  `docs/R3-LEAF92-HOMOLOGICAL-PROPAGATION-20261230.md` adjudicates the
  propagation proposal in full; this module formalizes exactly the part
  of it that is finite linear algebra, and nothing more.

  The shell's own definitions (upstream statements file
  `wp-hodge-conjecture.lean`, Apache-2.0, not imported here) already have
  this shape: a chain is a finitely supported rational function on
  simplices, the boundary operator is the finitely supported linear
  combination of signed face rows, and the period of a chain is the
  finitely supported pairing of the chain against the per-simplex
  periods. This module works with an abstract face map
  `face : T → Fin m → F` in place of the shell's geometric simplices, in
  the same language as the qualified Farkas module
  `HodgeFarkasAlternative.lean`, whose `faceRow` construction and
  composition lemmas it reuses by import.

  What is proved here:

  * A mesh cycle -- a finitely supported rational function `γ` on top
    tuples whose signed face-incidence combination vanishes identically
    (the shell's `IsCycle` condition, transported to the abstract face
    map) -- pairs to zero against every coboundary reading
    (`cycle_pairing_eq_zero`). This is the finite Stokes identity: it is
    pure double counting, and it is the same computation as the Farkas
    module's `farkas_not_both`.
  * The rational reading map preserves a cycle's period exactly: if the
    readings are the images under a rational-linear map `L` with
    `L 1 = 1` of real per-simplex periods, and the cycle's real pairing
    against those periods is a rational number `q`, then the cycle's
    rational pairing against the readings is `q`
    (`pairing_readings`).
  * Assembled: a mesh cycle whose real period pairing is a nonzero
    rational `q` is an inconsistency certificate for the system whose
    readings are the `L`-images of the periods
    (`inconsistency_of_cycle_pairing`), and the same certificate shape
    works at every scale of a family of systems simultaneously
    (`inconsistency_at_every_scale`). No accuracy parameter appears in
    any of these statements: the finite mechanism is scale-free, which is
    the exact content of "propagation" at the finite level.

  What is NOT in this module: simplices, subdivision, retractions,
  homotopies, and Stokes' theorem for the shell's `simplexPeriod`. The
  geometric inputs that a scale must supply before this finite mechanism
  applies -- a cycle whose real period pairing is the fixed nonzero
  rational `q`, and readings that are cycle-compatible in the sense that
  their real lifts pair against the cycle to that same `q` -- are
  hypotheses of the theorems above, not conclusions. Producing them is
  the remaining geometric obligation recorded in the companion document.
  No `sorry`, no `admit`, no custom axioms.
-/

import HodgeFarkasAlternative
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Algebra.Rat

namespace WST.Hodge.Leaf92Propagation

open Finset
open WST.Hodge.Farkas

noncomputable section

section FinitePropagation

variable {T F : Type*} [DecidableEq T] [DecidableEq F] {m : ℕ}

/-- A mesh cycle: a finitely supported rational function on top tuples
whose signed face-incidence combination vanishes identically. With
`γ : T →₀ ℚ` read as a rational chain and `faceRow face v` as the signed
boundary row of the top tuple `v`, this is the shell's cycle condition
`boundary γ = 0` transported to the abstract face map. -/
def IsMeshCycle (face : T → Fin m → F) (γ : T →₀ ℚ) : Prop :=
  Finsupp.linearCombination ℚ (faceRow face) γ = 0

/-- Pointwise form of the cycle condition: at every face tuple `w`, the
signed incidence sum over the support of `γ` vanishes. This is the
"vanishing ordered-face boundary" formulation of the cycle condition. -/
lemma isMeshCycle_iff (face : T → Fin m → F) (γ : T →₀ ℚ) :
    IsMeshCycle face γ ↔
      ∀ w : F, ∑ v ∈ γ.support, γ v * (faceRow face v) w = 0 :=
  linearCombination_faceRow_eq_zero_iff face γ

/-- Coboundary readings: the reading at each top tuple is the signed
face-incidence sum of a rational function `A` on face tuples. This is
the finite system `b = δA` of the leaf, with the sign written as the
rational power `(-1 : ℚ) ^ (h : ℕ)` exactly as the shell writes it. -/
def IsCoboundaryReadings (face : T → Fin m → F) (A : F → ℚ) (b : T → ℚ) :
    Prop :=
  ∀ v, b v = ∑ h : Fin m, (-1 : ℚ) ^ (h : ℕ) * A (face v h)

/-- The finite Stokes identity: a mesh cycle pairs to zero against every
coboundary reading. The pairing is the finitely supported linear
combination `Finsupp.linearCombination ℚ b γ`, that is, the sum
`∑ v, γ v * b v` over the support of `γ`. -/
theorem cycle_pairing_eq_zero (face : T → Fin m → F) (γ : T →₀ ℚ)
    (A : F → ℚ) (b : T → ℚ) (hγ : IsMeshCycle face γ)
    (hb : IsCoboundaryReadings face A b) :
    Finsupp.linearCombination ℚ b γ = 0 := by
  have key : Finsupp.linearCombination ℚ b γ
      = Finsupp.linearCombination ℚ A
          (Finsupp.linearCombination ℚ (faceRow face) γ) := by
    rw [linearCombination_comp_apply, Finsupp.linearCombination_apply,
      Finsupp.linearCombination_apply]
    apply Finsupp.sum_congr
    intro v _
    rw [smul_eq_mul, smul_eq_mul, linearCombination_faceRow]
    exact congrArg (fun t => γ v * t) (hb v)
  have hγ' : Finsupp.linearCombination ℚ (faceRow face) γ = 0 := hγ
  rw [key, hγ', map_zero]

/-- The rational reading map preserves a cycle's period exactly. The
real pairing `γ.sum (fun v c => c • p v)` is the sum
`∑ v, (γ v : ℝ) * p v` over the support of `γ`, the real shadow of the
shell's period pairing; if it equals the rational number `q` (cast to
`ℝ`), and the readings are the images of the periods under a
rational-linear map `L` with `L 1 = 1`, then the cycle's rational
pairing against the readings is exactly `q`. No approximation is
involved: rational linearity and finiteness of the support are the whole
argument. -/
theorem pairing_readings (γ : T →₀ ℚ) (p : T → ℝ) (L : ℝ →ₗ[ℚ] ℚ)
    (hL : L 1 = 1) (b : T → ℚ) (hb : ∀ v, b v = L (p v)) (q : ℚ)
    (hp : γ.sum (fun v c => c • p v) = (q : ℝ)) :
    Finsupp.linearCombination ℚ b γ = q := by
  have step1 : Finsupp.linearCombination ℚ b γ
      = γ.sum (fun v c => L (c • p v)) := by
    rw [Finsupp.linearCombination_apply]
    apply Finsupp.sum_congr
    intro v _
    rw [hb v, ← map_smul]
  have step2 : γ.sum (fun v c => L (c • p v))
      = L (γ.sum (fun v c => c • p v)) := by
    have e1 : γ.sum (fun v c => L (c • p v))
        = ∑ v ∈ γ.support, L (γ v • p v) := rfl
    have e2 : γ.sum (fun v c => c • p v)
        = ∑ v ∈ γ.support, γ v • p v := rfl
    rw [e1, e2, map_sum]
  have hq : L (q : ℝ) = q := by
    have e : (q : ℝ) = q • (1 : ℝ) := by
      simp
    rw [e, map_smul, hL, smul_eq_mul, mul_one]
  rw [step1, step2, hp, hq]

/-- The assembled inconsistency certificate: a mesh cycle whose real
period pairing is a nonzero rational number `q` certifies that the
system with readings `fun v => L (p v)` has no rational solution. This
is the finite statement that the propagation argument consumes at a
single scale. -/
theorem inconsistency_of_cycle_pairing (face : T → Fin m → F) (γ : T →₀ ℚ)
    (hγ : IsMeshCycle face γ) (p : T → ℝ) (L : ℝ →ₗ[ℚ] ℚ) (hL : L 1 = 1)
    (q : ℚ) (hq : q ≠ 0)
    (hp : γ.sum (fun v c => c • p v) = (q : ℝ)) :
    ¬ ∃ A : F → ℚ, IsCoboundaryReadings face A (fun v => L (p v)) := by
  rintro ⟨A, hA⟩
  have h0 := cycle_pairing_eq_zero face γ A (fun v => L (p v)) hγ hA
  have hq' := pairing_readings γ p L hL (fun v => L (p v)) (fun v => rfl) q hp
  have hcontra : q = 0 := by rw [← hq', h0]
  exact hq hcontra

/-- The certificate at every scale simultaneously. A family of systems
indexed by a type `Idx` of scales, each equipped with its own face map,
its own mesh cycle, its own real periods and its own reading map, is
inconsistent at every scale as soon as every scale's cycle has the same
nonzero rational period pairing `q`. The statement contains no accuracy
parameter: whatever produces the per-scale cycles and their period
pairings -- the geometric input -- the finite propagation from a
nonzero pairing to inconsistency is this single reusable step. -/
theorem inconsistency_at_every_scale {Idx : Type*}
    (face : Idx → T → Fin m → F) (γ : Idx → T →₀ ℚ)
    (hγ : ∀ σ, IsMeshCycle (face σ) (γ σ))
    (p : Idx → T → ℝ) (L : Idx → ℝ →ₗ[ℚ] ℚ) (hL : ∀ σ, L σ 1 = 1)
    (q : ℚ) (hq : q ≠ 0)
    (hp : ∀ σ, (γ σ).sum (fun v c => c • p σ v) = (q : ℝ)) :
    ∀ σ, ¬ ∃ A : F → ℚ,
      IsCoboundaryReadings (face σ) A (fun v => L σ (p σ v)) :=
  fun σ => inconsistency_of_cycle_pairing (face σ) (γ σ) (hγ σ) (p σ)
    (L σ) (hL σ) q hq (hp σ)

end FinitePropagation

end

end WST.Hodge.Leaf92Propagation

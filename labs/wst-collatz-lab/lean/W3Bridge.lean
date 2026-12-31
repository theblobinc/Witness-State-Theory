/-
DRAFT — W3 bridge formalization: Twalways's H2 ⟺ our P2 candidate bound
(work_id: collatz-lts-w3-bridge-20261231. DRAFT in the programme sense: W3
is a bridge between two existing statements, not a submission candidate,
and it discharges neither side. Compile status: rc 0 on prod3, podman
wst-lean:v4.35.0 (Lean 4.35.0, Mathlib 56a00585); axiom audit — every
theorem below depends only on {propext, Classical.choice, Quot.sound},
sorryAx absent; no sorry anywhere in the file. Record:
docs/LTS-W3-BRIDGE-FORMALIZATION-20261231.md.)

STATEMENTS EXTRACTED VERBATIM (sources checked 2026-12-31):

(1) Twalways's step H2, `def H2` at line 54 of the mirror file
    `upstream/open-math-agents-collatz/reductions/CollatzConjecture.collatz_conjecture.R1.H1.R1.lean`
    (desk step `CollatzConjecture.collatz_conjecture.R1.H1.R1.H2`):

      def H2 : Prop :=
        ∃ M : ℕ, 10000 ≤ M ∧
          ∀ n t : ℕ, M ≤ n →
            (n % 128 = 27 ∨ n % 128 = 31 ∨ n % 128 = 39 ∨ n % 128 = 47 ∨
             n % 128 = 63 ∨ n % 128 = 71 ∨ n % 128 = 79 ∨ n % 128 = 91 ∨
             n % 128 = 95 ∨ n % 128 = 103 ∨ n % 128 = 111 ∨ n % 128 = 123 ∨
             n % 128 = 127) →
            (∀ s ≤ t, n ≤ collatzStep^[s] n) →
            let e := ((Finset.range t).filter (fun i => collatzStep^[i] n % 2 = 0)).card
            let o := ((Finset.range t).filter (fun i => collatzStep^[i] n % 2 = 1)).card
            3 ^ o < 2 ^ e →
            2 ^ e * n ^ o ≤ (3 * n + 1) ^ o →
            False

    and their proved lemma `upper_prefix_bound` (line 309 of the same file):

      lemma upper_prefix_bound (n m : ℕ) (hge : ∀ t ≤ m, n ≤ collatzStep^[t] n) :
        2 ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card *
          n ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card *
          collatzStep^[m] n ≤
        (3 * n + 1) ^ ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card * n

    Here `collatzStep` is FormalConjectures' `CollatzConjecture.collatzStep`;
    this module re-states it identically (see `collatzStep` below) so the
    bridge is self-contained on the fleet toolchain.

(2) Our P2 candidate bound (run 804 form;
    `docs/P2_CANDIDATE_BOUND_SKELETON_20261228.md`): at every first crossing
    (least k with D = 2^{A_k} > P = 3^k) of a genuine odd start, with S = S_k
    the closed-form numerator sum and Rg the least genuine realizer of the
    crossing word,
      N := Rg·(D−P) − S ≥ D−P,  equivalently (Rg−1)(D−P) ≥ S.
    Run 894b correction: "genuine" excludes the trivial realizer 1
    (with Rg = least genuine realizer > 1: 0 violations on 499,999 classes).

WHAT THIS MODULE PROVES (no sorry):
  * `affine_form` — the exact closed form `2^e • x_t = 3^o • n + S`, with `S`
    (`sSum`) defined by the recursion the closed form satisfies. This is the
    exact form of their `upper_prefix_bound` (theirs is the inequality
    obtained from it; the audit's notation bridge identifies the two).
  * `counts_det`, `sSum_det` — the counts (e, o) and the sum S depend only on
    the parity word of the prefix, not on the start realizing it.
  * `candidate_descent` — the candidate bound implies its own descent form
    (margin ≥ 1), so the candidate is strictly stronger than descent.
  * `bridge_forward` — **CandidateBound → H2Cutoff**, with M = 10000: the
    direction W4 needs. Given a non-descending prefix of n in the 13 classes
    with a count-crossing at t, take the first crossing t₀ ≤ t and the least
    realizer Rg of its word. If Rg = 1 the word is (odd, even, even, …),
    forcing n ≡ 1 (mod 4), contradicting the 13 classes (all ≡ 3 (mod 4)).
    Otherwise the candidate bound at Rg gives S + (D−P) ≤ Rg·(D−P) ≤ n·(D−P),
    and the affine form then gives x_{t₀}(n) < n, contradicting
    non-descendance. (The proof does not even use H2's second conjunct —
    exactly the audit's remark that `upper_prefix_bound` makes it automatic.)

WHAT THIS MODULE DOES NOT PROVE: the reverse direction. H2 ⇒ CandidateBound
is NOT a reformulation; see the typed obstruction W3-REV-1 in
`docs/LTS-W3-BRIDGE-FORMALIZATION-20261231.md`. In brief: H2 is an
existential cutoff statement about starts ≥ M in 13 classes, while the
candidate bound is a uniform statement about the least realizer of every
word; a word whose least realizer sits below the cutoff, or whose margin
lands in the slack band 1 ≤ N < D−P (descent holds, candidate fails), is
consistent with H2 and refutes the candidate. The bridge is therefore a
one-way transport, which is the direction the programme needs:
candidate bound (W4) ⇒ H2 discharged through Twalways's proved reductions.
-/

import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range
import Mathlib.Data.Nat.Find
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic.Common
import Mathlib.Tactic.Ring

namespace W3Bridge

/-- The unaccelerated Collatz step, identical to FormalConjectures'
    `CollatzConjecture.collatzStep` used throughout Twalways's chain. -/
def collatzStep (n : ℕ) : ℕ := if Even n then n / 2 else 3 * n + 1

/-- Number of even steps among the first `t` iterates of `n`: verbatim the
    count `e` of Twalways's `H2` and `upper_prefix_bound`. -/
def eCount (n t : ℕ) : ℕ :=
  ((Finset.range t).filter (fun i => collatzStep^[i] n % 2 = 0)).card

/-- Number of odd steps among the first `t` iterates of `n`: verbatim `o`. -/
def oCount (n t : ℕ) : ℕ :=
  ((Finset.range t).filter (fun i => collatzStep^[i] n % 2 = 1)).card

/-- The exact `+1` numerator sum `S` of the closed form
    `2^e • x_t = 3^o • n + S`, defined by the recursion the closed form
    satisfies along the orbit: an even step leaves `S` unchanged; an odd
    step sends `S ↦ 3•S + 2^e`. -/
def sSum (n : ℕ) : ℕ → ℕ
  | 0 => 0
  | t + 1 =>
      if collatzStep^[t] n % 2 = 0 then sSum n t
      else 3 * sSum n t + 2 ^ eCount n t

/-- Two starts share a parity word on `[0, t)` when the parities of their
    first `t` iterates agree pointwise. -/
def PatternEq (m n t : ℕ) : Prop :=
  ∀ i < t, collatzStep^[i] m % 2 = collatzStep^[i] n % 2

/-- A count-crossing at prefix length `t`: `3^o < 2^e`. On the accelerated
    skeleton this is our crossing `2^{A_k} > 3^k` with `e = A_k`, `o = k`. -/
def Crossing (n t : ℕ) : Prop := 3 ^ oCount n t < 2 ^ eCount n t

/-- `t` is the first crossing time of `n`. -/
def FirstCrossing (n t : ℕ) : Prop :=
  Crossing n t ∧ ∀ s < t, ¬ Crossing n s

/-- Our P2 candidate bound (run 804 form, run 894b genuine-realizer
    correction), stated uniformly over genuine odd starts and their first
    crossings: `S + (D − P) ≤ m • (D − P)` with `D = 2^e`, `P = 3^o`, i.e.
    `N := m•(D−P) − S ≥ D−P` over ℤ. By `sSum_det`, `S`, `e`, `o` at a first
    crossing depend only on the word, so quantifying over starts here is
    the same as quantifying over words and their least genuine realizers. -/
def CandidateBound : Prop :=
  ∀ m : ℕ, m % 2 = 1 → 1 < m →
    ∀ t : ℕ, FirstCrossing m t →
      sSum m t + (2 ^ eCount m t - 3 ^ oCount m t)
        ≤ m * (2 ^ eCount m t - 3 ^ oCount m t)

/-- The descent form of the candidate bound: margin `N ≥ 1`, i.e.
    `S < m • (D − P)` at every first crossing of a genuine odd start. -/
def CandidateDescent : Prop :=
  ∀ m : ℕ, m % 2 = 1 → 1 < m →
    ∀ t : ℕ, FirstCrossing m t →
      sSum m t < m * (2 ^ eCount m t - 3 ^ oCount m t)

/-- Twalways's `H2` (desk step `…R1.H1.R1.H2`), verbatim in content: the
    `let`-bound counts are unfolded to `eCount`/`oCount`, which are defined
    by exactly those filter-card expressions. -/
def H2Cutoff : Prop :=
  ∃ M : ℕ, 10000 ≤ M ∧
    ∀ n t : ℕ, M ≤ n →
      (n % 128 = 27 ∨ n % 128 = 31 ∨ n % 128 = 39 ∨ n % 128 = 47 ∨
       n % 128 = 63 ∨ n % 128 = 71 ∨ n % 128 = 79 ∨ n % 128 = 91 ∨
       n % 128 = 95 ∨ n % 128 = 103 ∨ n % 128 = 111 ∨ n % 128 = 123 ∨
       n % 128 = 127) →
      (∀ s ≤ t, n ≤ collatzStep^[s] n) →
      3 ^ oCount n t < 2 ^ eCount n t →
      2 ^ eCount n t * n ^ oCount n t ≤ (3 * n + 1) ^ oCount n t →
      False

/-! ## Step lemmas for the counts -/

lemma filter_card_succ (p : ℕ → Prop) [DecidablePred p] (t : ℕ) :
    ((Finset.range (t + 1)).filter p).card
      = ((Finset.range t).filter p).card + (if p t then 1 else 0) := by
  have hrange : Finset.range (t + 1) = insert t (Finset.range t) := by
    ext i
    simp only [Finset.mem_range, Finset.mem_insert]
    omega
  rw [hrange, Finset.filter_insert]
  by_cases ht : p t
  · rw [if_pos ht, if_pos ht, Finset.card_insert_of_notMem]
    intro h
    have h1 : t ∈ Finset.range t := (Finset.mem_filter.mp h).1
    exact absurd (Finset.mem_range.mp h1) (lt_irrefl t)
  · rw [if_neg ht, if_neg ht, Nat.add_zero]

lemma eCount_succ (n t : ℕ) :
    eCount n (t + 1)
      = eCount n t + (if collatzStep^[t] n % 2 = 0 then 1 else 0) :=
  filter_card_succ _ _

lemma oCount_succ (n t : ℕ) :
    oCount n (t + 1)
      = oCount n t + (if collatzStep^[t] n % 2 = 1 then 1 else 0) :=
  filter_card_succ _ _

lemma eCount_zero (n : ℕ) : eCount n 0 = 0 := by simp [eCount]

lemma oCount_zero (n : ℕ) : oCount n 0 = 0 := by simp [oCount]

/-! ## The exact closed form (the exact content of `upper_prefix_bound`) -/

lemma collatzStep_of_even {x : ℕ} (h : x % 2 = 0) : collatzStep x = x / 2 := by
  unfold collatzStep
  rw [if_pos (Nat.even_iff.mpr h)]

lemma collatzStep_of_odd {x : ℕ} (h : x % 2 = 1) : collatzStep x = 3 * x + 1 := by
  unfold collatzStep
  rw [if_neg]
  intro hev
  have : x % 2 = 0 := Nat.even_iff.mp hev
  omega

/-- The exact affine closed form along any prefix:
    `2^e • x_t = 3^o • n + S`. Twalways's `upper_prefix_bound` is the
    inequality this identity yields on a non-descending prefix
    (`2^e • n^o • x_t ≤ (3n+1)^o • n`); the audit's notation bridge
    identifies the two as the same object, ours kept exact. -/
theorem affine_form (n : ℕ) : ∀ t : ℕ,
    2 ^ eCount n t * collatzStep^[t] n = 3 ^ oCount n t * n + sSum n t := by
  intro t
  induction t with
  | zero => simp [eCount_zero, oCount_zero, sSum]
  | succ t ih =>
    rw [Function.iterate_succ_apply']
    by_cases hx : collatzStep^[t] n % 2 = 0
    · -- even step: e grows by 1, o and S unchanged, x ↦ x / 2
      have hstep : collatzStep (collatzStep^[t] n) = collatzStep^[t] n / 2 :=
        collatzStep_of_even hx
      have h2x : 2 * (collatzStep^[t] n / 2) = collatzStep^[t] n := by omega
      rw [hstep, eCount_succ, oCount_succ, if_pos hx]
      have hodd : ¬ (collatzStep^[t] n % 2 = 1) := by omega
      rw [if_neg hodd]
      have hs : sSum n (t + 1) = sSum n t := if_pos hx
      rw [hs, pow_succ]
      calc 2 ^ eCount n t * 2 * (collatzStep^[t] n / 2)
          = 2 ^ eCount n t * (2 * (collatzStep^[t] n / 2)) := by ring
        _ = 2 ^ eCount n t * collatzStep^[t] n := by rw [h2x]
        _ = 3 ^ oCount n t * n + sSum n t := ih
    · -- odd step: o grows by 1, e unchanged, S ↦ 3S + 2^e, x ↦ 3x + 1
      have hx1 : collatzStep^[t] n % 2 = 1 := by omega
      have hstep : collatzStep (collatzStep^[t] n) = 3 * collatzStep^[t] n + 1 :=
        collatzStep_of_odd hx1
      rw [hstep, eCount_succ, oCount_succ, if_neg hx, if_pos hx1]
      have hs : sSum n (t + 1) = 3 * sSum n t + 2 ^ eCount n t := if_neg hx
      rw [hs, pow_succ]
      calc 2 ^ eCount n t * (3 * collatzStep^[t] n + 1)
          = 3 * (2 ^ eCount n t * collatzStep^[t] n) + 2 ^ eCount n t := by ring
        _ = 3 * (3 ^ oCount n t * n + sSum n t) + 2 ^ eCount n t := by rw [ih]
        _ = 3 ^ oCount n t * 3 * n + (3 * sSum n t + 2 ^ eCount n t) := by ring

/-! ## Word-determinacy of the counts and of S -/

theorem counts_det {m n t : ℕ} (h : PatternEq m n t) :
    eCount m t = eCount n t ∧ oCount m t = oCount n t := by
  have hfilte : (Finset.range t).filter (fun i => collatzStep^[i] m % 2 = 0)
      = (Finset.range t).filter (fun i => collatzStep^[i] n % 2 = 0) := by
    apply Finset.filter_congr
    intro i hi
    have hi' : i < t := Finset.mem_range.mp hi
    rw [h i hi']
  have hfilto : (Finset.range t).filter (fun i => collatzStep^[i] m % 2 = 1)
      = (Finset.range t).filter (fun i => collatzStep^[i] n % 2 = 1) := by
    apply Finset.filter_congr
    intro i hi
    have hi' : i < t := Finset.mem_range.mp hi
    rw [h i hi']
  exact ⟨by unfold eCount; rw [hfilte], by unfold oCount; rw [hfilto]⟩

theorem sSum_det {m n : ℕ} : ∀ {t : ℕ}, PatternEq m n t → sSum m t = sSum n t := by
  intro t
  induction t with
  | zero => intro _; rfl
  | succ t ih =>
    intro h
    have hpar : collatzStep^[t] m % 2 = collatzStep^[t] n % 2 := h t (Nat.lt_succ_self t)
    have ht : PatternEq m n t := fun i hi => h i (lt_of_lt_of_le hi (Nat.le_succ t))
    have hec : eCount m t = eCount n t := (counts_det ht).1
    have hs : sSum m (t + 1)
        = if collatzStep^[t] m % 2 = 0 then sSum m t
          else 3 * sSum m t + 2 ^ eCount m t := rfl
    have hs' : sSum n (t + 1)
        = if collatzStep^[t] n % 2 = 0 then sSum n t
          else 3 * sSum n t + 2 ^ eCount n t := rfl
    rw [hs, hs', ← hpar, ih ht, hec]

/-! ## The candidate bound is strictly stronger than descent -/

theorem candidate_descent (h : CandidateBound) : CandidateDescent := by
  intro m hm1 hmgt t hfc
  have hcb := h m hm1 hmgt t hfc
  have hcross : 3 ^ oCount m t < 2 ^ eCount m t := hfc.1
  have hpos : 1 ≤ 2 ^ eCount m t - 3 ^ oCount m t := by omega
  omega

/-! ## Small-prefix facts used by the bridge -/

/-- No count-crossing occurs at prefix length ≤ 2 from an odd start: the
    counts are (0,0), then (e,o) = (0,1), then (1,1). -/
theorem no_crossing_of_le_two {n : ℕ} (hn : n % 2 = 1) :
    ∀ s ≤ 2, ¬ Crossing n s := by
  intro s hs hcr
  have hs012 : s = 0 ∨ s = 1 ∨ s = 2 := by omega
  rcases hs012 with rfl | rfl | rfl
  · simp [Crossing, eCount_zero, oCount_zero] at hcr
  · have he : eCount n 1 = 0 := by
      rw [eCount_succ, eCount_zero, Function.iterate_zero, id_eq,
        if_neg (by omega : ¬ n % 2 = 0)]
    have ho : oCount n 1 = 1 := by
      rw [oCount_succ, oCount_zero, Function.iterate_zero, id_eq, if_pos hn]
    rw [Crossing, he, ho] at hcr
    simp at hcr
  · have h1odd : collatzStep^[1] n % 2 = 0 := by
      rw [show collatzStep^[1] n = 3 * n + 1 from collatzStep_of_odd hn]
      omega
    have he1 : eCount n 1 = 0 := by
      rw [eCount_succ, eCount_zero, Function.iterate_zero, id_eq,
        if_neg (by omega : ¬ n % 2 = 0)]
    have ho1 : oCount n 1 = 1 := by
      rw [oCount_succ, oCount_zero, Function.iterate_zero, id_eq, if_pos hn]
    have he : eCount n 2 = 1 := by
      rw [eCount_succ, he1, if_pos h1odd]
    have ho : oCount n 2 = 1 := by
      rw [oCount_succ, ho1]
      have : ¬ (collatzStep^[1] n % 2 = 1) := by omega
      rw [if_neg this]
    rw [Crossing, he, ho] at hcr
    simp at hcr

/-- Every one of the 13 surviving classes is ≡ 3 (mod 4) — and odd. -/
theorem classes_mod {n : ℕ}
    (h : n % 128 = 27 ∨ n % 128 = 31 ∨ n % 128 = 39 ∨ n % 128 = 47 ∨
         n % 128 = 63 ∨ n % 128 = 71 ∨ n % 128 = 79 ∨ n % 128 = 91 ∨
         n % 128 = 95 ∨ n % 128 = 103 ∨ n % 128 = 111 ∨ n % 128 = 123 ∨
         n % 128 = 127) :
    n % 4 = 3 ∧ n % 2 = 1 := by
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h <;> omega

/-! ## The bridge: candidate bound ⇒ H2 (the direction W4 needs) -/

theorem bridge_forward (hCB : CandidateBound) : H2Cutoff := by
  refine ⟨10000, le_refl 10000, ?_⟩
  intro n t _hnM hclass hnd hcross _hprefix
  obtain ⟨hn4, hnodd⟩ := classes_mod hclass
  classical
  -- t₀: the first crossing time of n (exists: t is one; least is ≤ t).
  obtain ⟨t₀, ht₀cross, ht₀min, ht₀le⟩ :
      ∃ t₀, Crossing n t₀ ∧ (∀ s < t₀, ¬ Crossing n s) ∧ t₀ ≤ t := by
    refine ⟨Nat.find ⟨t, hcross⟩, Nat.find_spec ⟨t, hcross⟩,
      fun s hs => Nat.find_min ⟨t, hcross⟩ hs, Nat.find_min' ⟨t, hcross⟩ hcross⟩
  -- Rg: the least realizer of the first-crossing word (n itself realizes it).
  obtain ⟨Rg, hRg, hRgmin⟩ :
      ∃ Rg, (Rg % 2 = 1 ∧ PatternEq Rg n t₀) ∧ ∀ m < Rg, ¬ (m % 2 = 1 ∧ PatternEq m n t₀) := by
    have hex : ∃ m, m % 2 = 1 ∧ PatternEq m n t₀ := ⟨n, hnodd, fun i _ => rfl⟩
    exact ⟨Nat.find hex, Nat.find_spec hex, fun m hm => Nat.find_min hex hm⟩
  obtain ⟨hRgodd, hRgpat⟩ := hRg
  have hRg_le : Rg ≤ n := by
    by_contra hgt
    push_neg at hgt
    exact hRgmin n hgt ⟨hnodd, fun i _ => rfl⟩
  -- counts and S at t₀ are word-determined: Rg and n share them.
  obtain ⟨hec, hoc⟩ := counts_det hRgpat
  have hsS : sSum Rg t₀ = sSum n t₀ := sSum_det hRgpat
  by_cases hRg1 : Rg = 1
  · -- The trivial realizer's word is (odd, even, even, …): its second
    -- iterate is even, forcing n ≡ 1 (mod 4) — but the classes are ≡ 3.
    have ht₀3 : 3 ≤ t₀ := by
      by_contra hlt
      push_neg at hlt
      have : t₀ ≤ 2 := by omega
      exact no_crossing_of_le_two hnodd t₀ this ht₀cross
    have h2 : collatzStep^[2] Rg % 2 = collatzStep^[2] n % 2 := hRgpat 2 (by omega)
    have hRg2 : collatzStep^[2] Rg = 2 := by
      rw [hRg1]
      show collatzStep (collatzStep (1 : ℕ)) = 2
      rw [show collatzStep (1 : ℕ) = 4 from collatzStep_of_odd (by norm_num),
        show collatzStep (4 : ℕ) = 2 from collatzStep_of_even (by norm_num)]
    have hn2 : collatzStep^[2] n % 2 = 0 := by rw [← h2, hRg2]
    have hstep1 : collatzStep^[1] n = 3 * n + 1 := collatzStep_of_odd hnodd
    have hstep2 : collatzStep^[2] n = (3 * n + 1) / 2 := by
      have h1e : Even (3 * n + 1) := by
        rw [Nat.even_iff]
        omega
      rw [show collatzStep^[2] n = collatzStep (collatzStep^[1] n) from rfl, hstep1]
      unfold collatzStep
      rw [if_pos h1e]
    rw [hstep2] at hn2
    omega
  · -- The genuine case: apply the candidate bound at Rg's first crossing.
    have hRggt : 1 < Rg := by omega
    have hfc : FirstCrossing Rg t₀ := by
      refine ⟨?_, ?_⟩
      · show 3 ^ oCount Rg t₀ < 2 ^ eCount Rg t₀
        rw [hec, hoc]
        exact ht₀cross
      · intro s hs hcr
        have hpat : PatternEq Rg n s := fun i hi => hRgpat i (lt_of_lt_of_le hi (le_of_lt hs))
        obtain ⟨hes, hos⟩ := counts_det hpat
        have hcrn : Crossing n s := by
          show 3 ^ oCount n s < 2 ^ eCount n s
          rw [← hes, ← hos]
          exact hcr
        exact ht₀min s hs hcrn
    have hcb := hCB Rg hRgodd hRggt t₀ hfc
    rw [hec, hoc, hsS] at hcb
    -- The crossing data at t₀, in n's counts (Rg's agree by determinacy).
    have hPD : 3 ^ oCount n t₀ < 2 ^ eCount n t₀ := ht₀cross
    have hcb2 : sSum n t₀ + (2 ^ eCount n t₀ - 3 ^ oCount n t₀)
        ≤ n * (2 ^ eCount n t₀ - 3 ^ oCount n t₀) :=
      le_trans hcb (Nat.mul_le_mul hRg_le le_rfl)
    have haff := affine_form n t₀
    have hnd0 : n ≤ collatzStep^[t₀] n := hnd t₀ ht₀le
    have hD : 2 ^ eCount n t₀
        = (2 ^ eCount n t₀ - 3 ^ oCount n t₀) + 3 ^ oCount n t₀ :=
      (Nat.sub_add_cancel hPD.le).symm
    have key : n * 2 ^ eCount n t₀
        = n * (2 ^ eCount n t₀ - 3 ^ oCount n t₀) + n * 3 ^ oCount n t₀ := by
      conv_lhs => rw [hD]
      rw [mul_add]
    have hcomm1 : 2 ^ eCount n t₀ * n = n * 2 ^ eCount n t₀ := Nat.mul_comm _ _
    have hcomm2 : 3 ^ oCount n t₀ * n = n * 3 ^ oCount n t₀ := Nat.mul_comm _ _
    have hlt : 2 ^ eCount n t₀ * collatzStep^[t₀] n
        < 2 ^ eCount n t₀ * n := by omega
    have hxlt : collatzStep^[t₀] n < n := by
      by_contra hge
      push_neg at hge
      have hle := Nat.mul_le_mul_left (2 ^ eCount n t₀) hge
      omega
    omega

end W3Bridge

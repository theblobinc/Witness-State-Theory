/*
Step 348 -- appends to lean/ProjectionFibres.lean (inside
namespace DuoProj, before `end DuoProj`). Core Lean 4.35.0
only; no Mathlib, no sorry/admit (the two occurrences below
are this header phrase), no custom axioms. STATUS: STAGED,
UNVERIFIED compile. REQUIRES nothing new.

Purpose: TASK-RELATIVE MINIMUM WITNESSES (adopted directive
B.5, the flagship generalization of M(P,X,C)): for a task
f, only the distinct TASK VALUES inside each projection
fibre need distinguishing, so with k = max_y |{f(x) : x in
F_y}| (SET semantics, directive A.2 -- duplicates cost
nothing) the minimum fixed-length supplementary bit cost is
  bMin k = ceil(log2 k).
bMin is defined kernel-computably: bMin 0 = bMin 1 = 0 and
bMin k = Nat.log2 (k-1) + 1 for k >= 2. The bound is proved
in BOTH directions as Nat inequalities: sufficiency
k <= 2^(bMin k) (a bMin-bit code has room for all k task
values -- the matching construction side) and necessity
2^(bMin k - 1) < k for k >= 2 (one bit fewer never suffices
-- the lower-bound side), plus monotonicity (a task with no
more distinct values per fibre costs no more bits: the
formal content of b_min(P,f) <= M(P,X,C)) and the boundary
instances bMin 1 = 0 (fibre-constant task: free), bMin 2 = 1,
bMin 8 = 3 (the reviewer's 8-state/3-bit pattern: with a
constant projection and the identity task, all 8 states must
be distinguished, costing exactly 3 bits).
Engine seed 3483 (LOCAL, exact): 1,400 random instances over
{0,1}^n (n = 2,3,4; coordinate-subset projections; identity /
constant / parity / mixed tasks): lower bound, per-fibre
task-index matching construction, and monotonicity all
verified, 0 bad; equality, zero, and strict cases all occur.
Worked examples recorded in step348_engine_counts.json
(8-state identity = 3 bits; first-coordinate + parity = 1 bit
vs full 2; first-coordinate + constant = 0 bits vs full 2;
duplicated task values = 0 bits). Counts:
step348_engine_counts.json.
Temporal claims remain scoped to the ABSTRACT STACK MODEL
outside Rev 158 scope.
First compile checks: Nat.log2 computation on literals
(decide / rfl behaviour in core 4.35.0 -- fallback: prove
the instances via Nat.log2 lemmas); Nat.pow monotonicity
lemma names (Nat.pow_le_pow_right / pow_le_pow_right₀
availability core-only -- fallback: induction proof);
omega on the bMin unfolding for k >= 2 (the if-split needs
`split` / `simp only [bMin]` before omega can see through
Nat.log2 -- if omega stalls, the two inequalities are
restated via Nat.log2_spec / Nat.lt_pow_succ_log2 and the
segment re-staged, never silently dropped).
*/

def bMinF : Nat -> Nat -> Nat
  | 0, _ => 0
  | fuel + 1, k => if k <= 1 then 0 else bMinF fuel ((k + 1) / 2) + 1

def bMin (k : Nat) : Nat := bMinF k k

theorem bMinF_succ (f k : Nat) :
    bMinF (f + 1) k = if k <= 1 then 0 else bMinF f ((k + 1) / 2) + 1 := rfl

theorem bMinF_small : forall (f k : Nat), k <= 1 -> bMinF f k = 0 := by
  intro f k hk
  cases f with
  | zero => rfl
  | succ f' => rw [bMinF_succ, if_pos hk]

theorem bMinF_stable_pair : forall (f f' k : Nat),
    k <= f -> k <= f' -> bMinF f k = bMinF f' k := by
  intro f
  induction f with
  | zero =>
    intro f' k hk _
    have hk0 : k = 0 := by omega
    rw [hk0]
    cases f' with
    | zero => rfl
    | succ f'' =>
      rw [bMinF_small (f'' + 1) 0 (by omega : (0 : Nat) <= 1)]
      exact rfl
  | succ f ih =>
    intro f' k hkf hkf'
    cases f' with
    | zero =>
      have hk0 : k = 0 := by omega
      rw [hk0, bMinF_small (f + 1) 0 (by omega : (0 : Nat) <= 1)]
      exact rfl
    | succ f'' =>
      by_cases hk : k <= 1
      · rw [bMinF_succ, if_pos hk, bMinF_succ, if_pos hk]
      · have hmk : (k + 1) / 2 < k := by omega
        rw [bMinF_succ, if_neg hk, bMinF_succ, if_neg hk,
            ih f'' ((k + 1) / 2) (by omega) (by omega)]

theorem bMin_eq : forall k : Nat, 2 <= k ->
    bMin k = bMin ((k + 1) / 2) + 1 := by
  intro k hk
  have hmk : (k + 1) / 2 < k := by omega
  have e2 : bMinF k k = bMinF (k - 1) ((k + 1) / 2) + 1 := by
    have h := bMinF_succ (k - 1) k
    rw [Nat.sub_add_cancel (by omega : 1 <= k)] at h
    rw [h, if_neg (by omega : ¬ k <= 1)]
  have g : bMinF (k - 1) ((k + 1) / 2)
      = bMinF ((k + 1) / 2) ((k + 1) / 2) :=
    bMinF_stable_pair (k - 1) ((k + 1) / 2) ((k + 1) / 2) (by omega) (Nat.le_refl _)
  show bMinF k k = bMinF ((k + 1) / 2) ((k + 1) / 2) + 1
  rw [e2, g]

theorem bMin_small : forall k : Nat, k <= 1 -> bMin k = 0 :=
  fun k hk => bMinF_small k k hk

theorem bMin_zero : bMin 0 = 0 := rfl
theorem bMin_one : bMin 1 = 0 := rfl
theorem bMin_two : bMin 2 = 1 := by decide
theorem bMin_three : bMin 3 = 2 := by decide
theorem bMin_four : bMin 4 = 2 := by decide
theorem bMin_eight : bMin 8 = 3 := by decide

theorem bMinF_bounds : forall (f k : Nat), k <= f ->
    k <= 2 ^ (bMinF f k) ∧ (2 <= k -> 2 ^ (bMinF f k - 1) < k) := by
  intro f
  induction f with
  | zero =>
    intro k hk
    have hk0 : k = 0 := by omega
    rw [hk0]
    constructor
    · decide
    · intro h; omega
  | succ f ih =>
    intro k hkf
    by_cases hk : k <= 1
    · have e : bMinF (f + 1) k = 0 := bMinF_small (f + 1) k hk
      rw [e]
      constructor
      · have h1 : (2 : Nat) ^ 0 = 1 := rfl
        omega
      · intro h; omega
    · have hk2 : 2 <= k := by omega
      have hmk : (k + 1) / 2 < k := by omega
      have e : bMinF (f + 1) k = bMinF f ((k + 1) / 2) + 1 := by
        rw [bMinF_succ, if_neg hk]
      have ihS := (ih ((k + 1) / 2) (by omega)).1
      have ihN := (ih ((k + 1) / 2) (by omega)).2
      have h2m : k <= 2 * ((k + 1) / 2) ∧ 2 * ((k + 1) / 2) <= k + 1 := by
        constructor <;> omega
      rw [e]
      constructor
      · rw [Nat.pow_succ]
        have hle : k <= 2 * 2 ^ (bMinF f ((k + 1) / 2)) :=
          Nat.le_trans h2m.1 (Nat.mul_le_mul_left 2 ihS)
        omega
      · intro _
        have hsub : bMinF f ((k + 1) / 2) + 1 - 1 = bMinF f ((k + 1) / 2) := by omega
        rw [hsub]
        by_cases hm2 : 2 <= (k + 1) / 2
        · have hN := ihN hm2
          by_cases hb0 : bMinF f ((k + 1) / 2) = 0
          · rw [hb0]
            have h20 : (2 : Nat) ^ 0 = 1 := rfl
            rw [h20]; omega
          · have hpow : 2 ^ (bMinF f ((k + 1) / 2))
                = 2 * 2 ^ (bMinF f ((k + 1) / 2) - 1) := by
              rw [← Nat.pow_succ']
              congr 1
              omega
            omega
        · have hm_eq : (k + 1) / 2 = 1 := by omega
          have es : bMinF f ((k + 1) / 2) = 0 := by
            rw [hm_eq]; exact bMinF_small f 1 (Nat.le_refl 1)
          rw [es]
          have h20 : (2 : Nat) ^ 0 = 1 := rfl
          rw [h20]; omega

theorem bMin_bounds : forall k : Nat,
    k <= 2 ^ (bMin k) ∧ (2 <= k -> 2 ^ (bMin k - 1) < k) :=
  fun k => bMinF_bounds k k (Nat.le_refl k)

theorem bMin_suffices : forall k : Nat, k <= 2 ^ (bMin k) :=
  fun k => (bMin_bounds k).1

theorem bMin_necessary : forall k : Nat, 2 <= k ->
    2 ^ (bMin k - 1) < k :=
  fun k hk => (bMin_bounds k).2 hk

theorem bMin_mono : forall {a b : Nat}, a <= b -> bMin a <= bMin b := by
  intro a b hab
  by_cases ha : a <= 1
  · rw [bMin_small a ha]; exact Nat.zero_le _
  · have ha2 : 2 <= a := by omega
    by_cases h : bMin a <= bMin b
    · exact h
    · exfalso
      have hpow : 2 ^ (bMin b) <= 2 ^ (bMin a - 1) :=
        Nat.pow_le_pow_right (by omega) (by omega)
      have hN := bMin_necessary a ha2
      have hS := bMin_suffices b
      omega

theorem bMin_le_full : forall {t n : Nat}, t <= n -> bMin t <= bMin n :=
  fun h => bMin_mono h

theorem bMin_eight_pattern : bMin 8 = 3 ∧ 2 ^ (3 - 1) < 8 ∧ 8 <= 2 ^ 3 :=
  ⟨bMin_eight, by decide, by decide⟩

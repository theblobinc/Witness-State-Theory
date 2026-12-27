import CollatzModular.CoreArith
namespace CollatzLab

/-- Lean 024: average witness <= 1 never returns (generalises
    avg_one_no_cycle023 from cumA = k to cumA <= k). -/
theorem avg_le_no_cycle024 (k n : Nat) (hk : 1 <= k) (hn : 0 < n)
    (hA : cumA k n <= k) (hret : oddIt k n = n) : False := by
  have hmono : 2 ^ (cumA k n) <= 2 ^ k := two_pow_mono024 hA
  have hlt := two_pow_lt_three_pow023 k hk
  exact subthreshold_no_cycle024 k n hk hn (by omega) hret

/-- Lean 024: cumulative witness of the constant-a family. -/
theorem cumAOf_const024 (c : Nat) : forall k, cumAOf (fun _ => c) k = k * c := by
  intro k
  induction k with
  | zero => exact (Nat.zero_mul c).symm
  | succ k ih =>
    have hrec : cumAOf (fun _ => c) (k + 1)
        = cumAOf (fun _ => c) k + c := rfl
    rw [hrec, ih]
    have hsm : (k + 1) * c = k * c + c := by
      rw [Nat.add_mul, Nat.one_mul]
    exact hsm.symm

/-- Lean 024: 2^(k * 2) = 4^k, the constant-2 contraction. -/
theorem two_pow_mul_two024 : forall k, 2 ^ (k * 2) = 4 ^ k := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    have e : (k + 1) * 2 = (k * 2 + 1) + 1 := by omega
    rw [e, Nat.pow_succ, Nat.pow_succ, ih]
    have h4 : 4 ^ (k + 1) = 4 ^ k * 4 := Nat.pow_succ 4 k
    omega

/-- Lean 024: 4^k is positive. -/
theorem four_pow_pos024 : forall k, 0 < 4 ^ k := by
  intro k
  induction k with
  | zero => decide
  | succ k ih => rw [Nat.pow_succ]; exact Nat.mul_pos ih (by decide)

/-- Lean 024: S_k for the constant-2 family, in sum form:
    SsumOf (fun _ => 2) k + 3^k = 4^k (i.e. S_k = 4^k - 3^k). -/
theorem SsumOf_twos024 : forall k, SsumOf (fun _ => 2) k + 3 ^ k = 4 ^ k := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    have hrec : SsumOf (fun _ => 2) (k + 1)
        = 3 * SsumOf (fun _ => 2) k + 2 ^ (cumAOf (fun _ => 2) k) := rfl
    rw [hrec, cumAOf_const024, two_pow_mul_two024]
    have h3 : 3 ^ (k + 1) = 3 ^ k * 3 := Nat.pow_succ 3 k
    have h4 : 4 ^ (k + 1) = 4 ^ k * 4 := Nat.pow_succ 4 k
    omega

/-- Lean 024: 3^k < 4^k for k >= 1 (same induction shape as
    two_pow_lt_three_pow023). -/
theorem three_pow_lt_four_pow024 : forall k, 1 <= k -> 3 ^ k < 4 ^ k := by
  intro k
  induction k with
  | zero => intro h; omega
  | succ k ih =>
    intro hk
    by_cases hk0 : k = 0
    · subst hk0; decide
    · have ih' := ih (by omega)
      have hpos : 0 < 4 ^ k := four_pow_pos024 k
      rw [Nat.pow_succ, Nat.pow_succ]
      omega

/-- Lean 024: the constant-2 family sits strictly ABOVE the
    cycle threshold: 3^k < 2^(A_k) with A_k = 2k. The threshold
    therefore does NOT exclude all-2s returns -- and indeed the
    trivial cycle at n = 1 has all witnesses 2. Threshold
    exclusion is one-sided, stated honestly. -/
theorem twos_above_threshold024 (k : Nat) (hk : 1 <= k) :
    3 ^ k < 2 ^ (cumAOf (fun _ => 2) k) := by
  rw [cumAOf_const024, two_pow_mul_two024]
  exact three_pow_lt_four_pow024 k hk

/-- Lean 024: a trajectory with constant witness c <= 1 can
    never return (the constant-family form of the threshold:
    cumA k n = k * c <= k). Together with 023 this closes every
    constant family at or below average 1; constant 2 is above
    threshold (twos_above_threshold024) and constant c >= 3 has
    A_k = k * c with 2^(k*c) > 3^k as well, so no constant family
    is excluded by the threshold alone beyond c <= 1. -/
theorem const_le_one_no_cycle024 (k n c : Nat) (hk : 1 <= k) (hn : 0 < n)
    (hc : c <= 1) (h : forall i, aOf (oddIt i n) = c)
    (hret : oddIt k n = n) : False := by
  have hA : cumA k n = k * c := by
    have h1 : cumAOf (fun i => aOf (oddIt i n)) k = cumA k n := cumA_traj n k
    have h2 : cumAOf (fun i => aOf (oddIt i n)) k
        = cumAOf (fun _ => c) k := cumAOf_congr h k
    rw [← h1, h2, cumAOf_const024]
  have hle : cumA k n <= k := by
    rw [hA]
    calc k * c <= k * 1 := Nat.mul_le_mul_left k hc
      _ = k := Nat.mul_one k
  exact avg_le_no_cycle024 k n hk hn hle hret


/-- Lean 025: sub-threshold trajectories strictly grow, and the
    constant families c >= 3 sit above the cycle threshold
    (Stage 3/4). Lean 024 showed sub-threshold trajectories never
    RETURN (subthreshold_no_cycle024). The closed form says more:
    2^(A_k) * n_k = 3^k * n + S_k with S_k > 0 for k >= 1, so if
    2^(A_k) <= 3^k then n_k <= n would force
    3^k * n + S_k = 2^(A_k) * n_k <= 3^k * n, a contradiction:
    sub-threshold trajectories strictly GROW (never descend, never
    return). Contrapositively, any descent step n_k < n or return
    forces the trajectory above threshold somewhere -- the descent
    the target theorem needs can only happen above threshold.
    On the other side, every constant family c >= 3 also sits
    strictly above threshold (2^(k*c) = (2^c)^k >= 8^k > 3^k),
    completing the constant-family picture of 023/024: c <= 1
    below/at, c = 2 and c >= 3 above. Above threshold does NOT
    imply a cycle (the all-2s family realises the trivial cycle
    at n = 1; most above-threshold trajectories are not cycles).
    Not a proof of Collatz: the uniform bound on non-descending
    runs remains open. -/
theorem subthreshold_growth025 (k n : Nat) (hk : 1 <= k) (hn : 0 < n)
    (hA : 2 ^ (cumA k n) <= 3 ^ k) : n < oddIt k n := by
  have hcf := closed_form k n
  have hS := Ssum_pos k n hk
  by_cases hle : oddIt k n <= n
  · have h1 : 2 ^ (cumA k n) * oddIt k n <= 2 ^ (cumA k n) * n :=
      Nat.mul_le_mul_left _ hle
    have h2 : 2 ^ (cumA k n) * n <= 3 ^ k * n :=
      Nat.mul_le_mul_right _ hA
    omega
  · omega

/-- Lean 025: sub-threshold trajectories never descend (the
    no-descent form of subthreshold_growth025). -/
theorem subthreshold_no_descent025 (k n : Nat) (hk : 1 <= k) (hn : 0 < n)
    (hA : 2 ^ (cumA k n) <= 3 ^ k) (hdesc : oddIt k n <= n) : False := by
  have hg := subthreshold_growth025 k n hk hn hA
  omega

/-- Lean 025: average witness <= 1 trajectories strictly grow
    (the growth form of avg_le_no_cycle024). -/
theorem avg_le_growth025 (k n : Nat) (hk : 1 <= k) (hn : 0 < n)
    (hA : cumA k n <= k) : n < oddIt k n := by
  have hmono : 2 ^ (cumA k n) <= 2 ^ k := two_pow_mono024 hA
  have hlt := two_pow_lt_three_pow023 k hk
  exact subthreshold_growth025 k n hk hn (by omega)

/-- Lean 025: powers are monotone in the base. -/
theorem pow_le_pow_base025 (a b : Nat) (hab : a <= b) :
    forall k, a ^ k <= b ^ k := by
  intro k
  induction k with
  | zero => exact Nat.le_refl _
  | succ k ih =>
    rw [Nat.pow_succ, Nat.pow_succ]
    exact Nat.mul_le_mul ih hab

/-- Lean 025: b^k is positive for b >= 1. -/
theorem pow_pos025 (b : Nat) (hb : 0 < b) : forall k, 0 < b ^ k := by
  intro k
  induction k with
  | zero => rw [Nat.pow_zero]; exact Nat.zero_lt_one
  | succ k ih => rw [Nat.pow_succ]; exact Nat.mul_pos ih hb

/-- Lean 025: 3^k < b^k for any base b >= 4 and k >= 1. -/
theorem three_pow_lt_pow025 (b : Nat) (hb : 4 <= b) :
    forall k, 1 <= k -> 3 ^ k < b ^ k := by
  intro k
  induction k with
  | zero => intro h; omega
  | succ k ih =>
    intro hk
    by_cases hk0 : k = 0
    · subst hk0
      have : 3 ^ 1 < b ^ 1 := by
        rw [Nat.pow_one, Nat.pow_one]; omega
      exact this
    · have ih' := ih (by omega)
      have hpos : 0 < b ^ k := pow_pos025 b (by omega) k
      rw [Nat.pow_succ, Nat.pow_succ]
      have h1 : 3 ^ k * 3 < b ^ k * 3 :=
        Nat.mul_lt_mul_of_pos_right ih' (by decide)
      have h2 : b ^ k * 3 <= b ^ k * b :=
        Nat.mul_le_mul_left _ (by omega)
      omega

/-- Lean 025: 2^(m + c) = 2^m * 2^c (induction on c, core only). -/
theorem two_pow_add025 : forall (m c : Nat), 2 ^ (m + c) = 2 ^ m * 2 ^ c := by
  intro m c
  induction c with
  | zero => rw [Nat.add_zero, Nat.pow_zero, Nat.mul_one]
  | succ c ih =>
    have e : m + (c + 1) = (m + c) + 1 := by omega
    rw [e, Nat.pow_succ, ih, Nat.pow_succ, Nat.mul_assoc]

/-- Lean 025: 2^(k * c) = (2^c)^k, the constant-c contraction. -/
theorem two_pow_mul_const025 (c : Nat) :
    forall k, 2 ^ (k * c) = (2 ^ c) ^ k := by
  intro k
  induction k with
  | zero => rw [Nat.zero_mul, Nat.pow_zero, Nat.pow_zero]
  | succ k ih =>
    have e : (k + 1) * c = k * c + c := by
      rw [Nat.add_mul, Nat.one_mul]
    rw [e, two_pow_add025, ih, Nat.pow_succ]

/-- Lean 025: every constant family c >= 3 sits strictly ABOVE
    the cycle threshold: 3^k < 2^(A_k) with A_k = k * c, since
    2^(k*c) = (2^c)^k >= 8^k > 3^k. With 023 (c = 1 below) and
    024 (c = 2 above, c <= 1 never returns) this completes the
    constant-family threshold picture. Above threshold does not
    imply a cycle; it only means the threshold alone cannot
    exclude one. -/
theorem const_ge_three_above_threshold025 (c k : Nat) (hc : 3 <= c)
    (hk : 1 <= k) : 3 ^ k < 2 ^ (cumAOf (fun _ => c) k) := by
  rw [cumAOf_const024, two_pow_mul_const025]
  have h8 : 8 <= 2 ^ c := by
    have h := two_pow_mono024 (m := 3) (n := c) hc
    have h3 : (2 : Nat) ^ 3 = 8 := by decide
    omega
  have hle : 8 ^ k <= (2 ^ c) ^ k := pow_le_pow_base025 8 (2 ^ c) h8 k
  have hlt : 3 ^ k < 8 ^ k := three_pow_lt_pow025 8 (by decide) k hk
  omega


/-- Lean 026: descent forces above-threshold, and the general
    constant-family closed form (Stage 3/4). Lean 025 proved
    sub-threshold trajectories strictly grow. This block names
    the contrapositive as the lab's working descent criterion:
    ANY k-step descent (or non-growth) forces the trajectory
    strictly above the cycle threshold, 3^k < 2^(A_k) -- in
    particular cumA k n > k, so a descending run's average
    witness exceeds 1 and in fact exceeds log2(3) in witnessed
    integer form. Descent can only happen above threshold; the
    remaining open question (Stage 3) is whether above-threshold
    non-descending runs can persist indefinitely for fixed n0.
    Second, the constant families get their general closed form:
    for c >= 2, (2^c - 3) * S_k + 3^k = (2^c)^k, in sum form
    (no truncated subtraction on S_k itself). Specialisations:
    c = 2 gives S_k + 3^k = 4^k (SsumOf_twos024); c = 1 is the
    degenerate case 2^c - 3 < 0 in integers, handled separately
    by SsumOf_ones (023). Not a proof of Collatz. -/
theorem descent_above_threshold026 (k n : Nat) (hk : 1 <= k) (hn : 0 < n)
    (hdesc : oddIt k n <= n) : 3 ^ k < 2 ^ (cumA k n) := by
  by_cases hA : 2 ^ (cumA k n) <= 3 ^ k
  · have hg := subthreshold_growth025 k n hk hn hA
    omega
  · omega

/-- Lean 026: strict-descent form of descent_above_threshold026. -/
theorem strict_descent_above_threshold026 (k n : Nat) (hk : 1 <= k)
    (hn : 0 < n) (hdesc : oddIt k n < n) : 3 ^ k < 2 ^ (cumA k n) :=
  descent_above_threshold026 k n hk hn (Nat.le_of_lt hdesc)

/-- Lean 026: any descending run has cumulative witness > k
    (average witness > 1, a weak but fully general corollary of
    the threshold form: 2^(A_k) > 3^k > 2^k forces A_k > k). -/
theorem descent_cumA_gt026 (k n : Nat) (hk : 1 <= k) (hn : 0 < n)
    (hdesc : oddIt k n <= n) : k < cumA k n := by
  have hgt := descent_above_threshold026 k n hk hn hdesc
  by_cases hle : cumA k n <= k
  · have hmono : 2 ^ (cumA k n) <= 2 ^ k := two_pow_mono024 hle
    have hlt : 2 ^ k < 3 ^ k := two_pow_lt_three_pow023 k hk
    omega
  · omega

/-- Lean 026: non-growth form -- if a trajectory has not grown
    after k >= 1 steps it is above threshold (covers both descent
    and return in one statement). -/
theorem nongrowth_above_threshold026 (k n : Nat) (hk : 1 <= k)
    (hn : 0 < n) (hng : oddIt k n <= n) : 3 ^ k < 2 ^ (cumA k n) :=
  descent_above_threshold026 k n hk hn hng

/-- Lean 026: the general constant-family closed form, sum form:
    (2^c - 3) * SsumOf (fun _ => c) k + 3^k = (2^c)^k for c >= 2.
    Induction: S_{k+1} = 3 * S_k + (2^c)^k (via cumAOf_const024
    and two_pow_mul_const025), and
    (2^c - 3)(3 S_k + (2^c)^k) + 3^(k+1)
      = 3 ((2^c - 3) S_k + 3^k) + (2^c - 3)(2^c)^k
      = 3 (2^c)^k + (2^c - 3)(2^c)^k = (2^c)^(k+1). -/
theorem SsumOf_const026 (c : Nat) (hc : 2 <= c) :
    forall k, (2 ^ c - 3) * SsumOf (fun _ => c) k + 3 ^ k = (2 ^ c) ^ k := by
  have hr4 : 4 <= 2 ^ c := by
    have h := two_pow_mono024 (m := 2) (n := c) hc
    have h2 : (2 : Nat) ^ 2 = 4 := by decide
    omega
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    have hrec : SsumOf (fun _ => c) (k + 1)
        = 3 * SsumOf (fun _ => c) k + 2 ^ (cumAOf (fun _ => c) k) := rfl
    rw [hrec, cumAOf_const024, two_pow_mul_const025]
    have h3 : 3 ^ (k + 1) = 3 ^ k * 3 := Nat.pow_succ 3 k
    have hr : (2 ^ c) ^ (k + 1) = (2 ^ c) ^ k * 2 ^ c := Nat.pow_succ (2 ^ c) k
    have hdist : (2 ^ c - 3) * (3 * SsumOf (fun _ => c) k + (2 ^ c) ^ k)
        = 3 * ((2 ^ c - 3) * SsumOf (fun _ => c) k)
          + (2 ^ c - 3) * (2 ^ c) ^ k := by
      rw [Nat.mul_add]
      congr 1
      rw [← Nat.mul_assoc, Nat.mul_comm (2 ^ c - 3) 3, Nat.mul_assoc]
    have hge : 3 <= 2 ^ c := by omega
    have hmul2 : (2 ^ c - 3) * (2 ^ c) ^ k + 3 * (2 ^ c) ^ k
        = (2 ^ c) ^ k * 2 ^ c := by
      have e1 : ((2 ^ c - 3) + 3) * (2 ^ c) ^ k = (2 ^ c) ^ k * 2 ^ c := by
        rw [Nat.sub_add_cancel hge, Nat.mul_comm]
      rw [Nat.add_mul] at e1
      exact e1
    rw [hdist, h3, hr]
    omega

/-- Lean 026: the c = 2 closed form recovered from the general
    form ((4 - 3) * S_k = S_k), agreeing with SsumOf_twos024. -/
theorem SsumOf_const_two026 (k : Nat) :
    SsumOf (fun _ => 2) k + 3 ^ k = 4 ^ k := by
  have h := SsumOf_const026 2 (by decide) k
  have h4 : (2 : Nat) ^ 2 = 4 := by decide
  rw [h4] at h
  omega


/- Lean 027: terminal semantics (minimum-realizer campaign directive
    section 2; the directive's slot "026" was already used by
    descent_above_threshold026, so this block is 027 -- nothing is
    renumbered). The arithmetic map allows T(1) = 1 (terminal
    self-recurrence); a GENUINE chain never encounters terminal 1
    before its final prescribed transition. The predicates below keep
    the two apart over the existing ChainTo020, whose results are
    preserved unchanged. Mandatory regression (directive section 2):
    W = (4, 2) is realized arithmetically by 5 -> 1 -> 1, which is
    NOT genuine; its minimum genuine realizer is 133 -> 25 -> 19. -/

/-- Arithmetic chain: exactly ChainTo020 (T(1) = 1 permitted). -/
def ArithmeticChain027 (L : List Nat) (n m : Nat) : Prop :=
  ChainTo020 L n m

/-- A transition out of n is active iff n is not the terminal 1. -/
def ActiveTransition027 (n : Nat) : Prop := n ≠ 1

/-- Terminal arrival at step k. -/
def TerminalArrival027 (k n : Nat) : Prop := oddIt k n = 1

/-- Terminal self-recurrence: the arithmetic fixed point at 1. -/
def TerminalSelfRecurrence027 : Prop := T 1 = 1 ∧ aOf 1 = 2

/-- Genuine chain: an arithmetic chain whose trajectory does not
    encounter terminal 1 at any proper prefix step j < L.length
    (step 0 included: a genuine chain does not start at 1 either,
    for a nonempty prescription). -/
def GenuineChain027 (L : List Nat) (n m : Nat) : Prop :=
  ChainTo020 L n m ∧ ∀ j, j < L.length → oddIt j n ≠ 1

/-- Non-descending chain relative to the start. -/
def NonDescendingChain027 (L : List Nat) (n : Nat) : Prop :=
  ∀ j, j ≤ L.length → n ≤ oddIt j n

/-- Strict descent after k steps. -/
def StrictDescent027 (k n : Nat) : Prop := oddIt k n < n

/-- Unresolved continuation: a genuine chain with no descent
    observed along it (typed NoDescentObserved; NOT a proof that
    no continuation descends). -/
def UnresolvedContinuation027 (L : List Nat) (n m : Nat) : Prop :=
  GenuineChain027 L n m ∧ ¬ StrictDescent027 L.length n

/-- Lean 027: the terminal fixed point, by computation. -/
theorem terminal_self_recurrence027 : TerminalSelfRecurrence027 := by
  show T 1 = 1 ∧ aOf 1 = 2
  constructor <;> decide

/-- Lean 027: every genuine chain is an arithmetic chain. -/
theorem genuine_imp_arith027 {L : List Nat} {n m : Nat}
    (h : GenuineChain027 L n m) : ArithmeticChain027 L n m := h.1

/-- Lean 027: the arithmetic (4,2) chain from 5 exists
    (5 -> 1 -> 1 through the terminal fixed point). -/
theorem arith42_5_027 : ArithmeticChain027 [4, 2] 5 1 := by
  show ∃ mid, (3 * 5 + 1 = 2 ^ 4 * mid ∧ aOf 5 = 4) ∧ ChainTo020 [2] mid 1
  refine ⟨1, ⟨by decide, by decide⟩, ?_⟩
  show ∃ mid, (3 * 1 + 1 = 2 ^ 2 * mid ∧ aOf 1 = 2) ∧ ChainTo020 [] mid 1
  exact ⟨1, ⟨by decide, by decide⟩, rfl⟩

/-- Lean 027: that chain is NOT genuine -- it arrives at terminal 1
    at step 1, a proper prefix of the length-2 prescription. -/
theorem arith42_5_not_genuine027 : ¬ GenuineChain027 [4, 2] 5 1 := by
  intro h
  have h1 := h.2 1 (by decide)
  exact h1 (by decide)

/-- Lean 027: the terminal self-loop (2) at 1 is arithmetic but not
    genuine (it starts at terminal 1). -/
theorem selfloop_1_not_genuine027 : ¬ GenuineChain027 [2] 1 1 := by
  intro h
  have h0 := h.2 0 (by decide)
  exact h0 rfl

/-- Lean 027: the minimum genuine (4,2) realizer 133 IS genuine:
    133 -> 25 -> 19, no terminal encounter at steps 0 or 1. -/
theorem genuine42_133_027 : GenuineChain027 [4, 2] 133 19 := by
  constructor
  · show ∃ mid, (3 * 133 + 1 = 2 ^ 4 * mid ∧ aOf 133 = 4) ∧ ChainTo020 [2] mid 19
    refine ⟨25, ⟨by decide, by decide⟩, ?_⟩
    show ∃ mid, (3 * 25 + 1 = 2 ^ 2 * mid ∧ aOf 25 = 2) ∧ ChainTo020 [] mid 19
    exact ⟨19, ⟨by decide, by decide⟩, rfl⟩
  · intro j hj
    have hlen : ([4, 2] : List Nat).length = 2 := rfl
    have hj2 : j = 0 ∨ j = 1 := by omega
    rcases hj2 with rfl | rfl <;> decide


/- Lean 028: exact endpoint affine shift under modulus lifting
    (minimum-realizer campaign directive section 3, endpoint half).
    If n' = n + q * 2^(A+1) shares the first k witnesses with n
    (same cumA A and same Ssum S), then its endpoint shifts by
    exactly 2 * 3^k * q: m(q) = m + 2 * 3^k * q. The abstract form
    is pure closed-form algebra; the trajectory form feeds both
    starts through closed_form and cancels the common factor 2^A.
    The same-witness hypothesis (hA, hS) is stated, not assumed
    away: it is exactly the residue-class condition of section 3. -/

/-- Lean 028, abstract form: the closed form is affine in the
    starting value with slope 3^k / 2^A, in sum form. -/
theorem endpoint_shift028 (A k n m S q : Nat)
    (hform : 2 ^ A * m = 3 ^ k * n + S) :
    2 ^ A * (m + 2 * 3 ^ k * q) = 3 ^ k * (n + q * 2 ^ (A + 1)) + S := by
  have hpow : 2 ^ (A + 1) = 2 ^ A * 2 := Nat.pow_succ 2 A
  have e1 : 2 ^ A * (2 * 3 ^ k * q) = 3 ^ k * (q * 2 ^ (A + 1)) := by
    rw [hpow]
    ac_rfl
  calc 2 ^ A * (m + 2 * 3 ^ k * q)
      = 2 ^ A * m + 2 ^ A * (2 * 3 ^ k * q) := Nat.mul_add _ _ _
    _ = (3 ^ k * n + S) + 3 ^ k * (q * 2 ^ (A + 1)) := by rw [hform, e1]
    _ = 3 ^ k * (n + q * 2 ^ (A + 1)) + S := by rw [Nat.mul_add]; omega

/-- Lean 028, trajectory form: two starts in the same residue
    class modulo 2^(A+1) with the same first-k witnesses have
    endpoints differing by exactly 2 * 3^k * q. -/
theorem endpoint_shift_traj028 (k n n' q : Nat)
    (hA : cumA k n' = cumA k n) (hS : Ssum k n' = Ssum k n)
    (hn' : n' = n + q * 2 ^ (cumA k n + 1)) :
    oddIt k n' = oddIt k n + 2 * 3 ^ k * q := by
  have h1 := closed_form k n
  have h2 := closed_form k n'
  rw [hA, hS] at h2
  have h3 := endpoint_shift028 (cumA k n) k n (oddIt k n) (Ssum k n) q h1
  rw [← hn'] at h3
  have h4 : 2 ^ (cumA k n) * oddIt k n'
      = 2 ^ (cumA k n) * (oddIt k n + 2 * 3 ^ k * q) := by
    rw [h2]
    exact h3.symm
  exact Nat.mul_left_cancel (pow_two_pos014 (cumA k n)) h4

/- Lean 029: unique modular extension coefficient (directive
    section 3, coefficient half). The lift coefficient q0 of
    section 3 is characterized by a congruence modulo 2^b with
    multiplier c = 3^(k+1), coprime to 2^b. Congruences are
    stated as % equalities (core Lean has no [MOD n] notation).
    Two facts are proved: (i) UNIQUENESS -- at most one
    coefficient in [0, 2^b) can satisfy the congruence, because
    the coprime multiplier can be cancelled from the
    divisibility 2^b | c * (q2 - q1) (the same Nat.Coprime
    cancellation used in ones_dvd_succ023), via the helper
    dvd_sub_of_mod_eq029; (ii) FORMULA VERIFICATION -- given a
    modular inverse inv of c modulo 2^b (hypothesis hinv, not
    assumed to exist in general), the section-3 formula
    q0 = ((2^(b-1) + 2^b - X) * inv) % 2^b, for a reduced target
    X < 2^b, satisfies the target congruence and q0 < 2^b.
    Existence of inv for odd c is the remaining obligation,
    recorded in STATE.md. -/

/-- Lean 029 helper: equal residues and a <= b give
    M | (b - a), proved from Nat.div_add_mod. -/
theorem dvd_sub_of_mod_eq029 (M a b : Nat) (hle : a <= b)
    (h : a % M = b % M) : M ∣ b - a := by
  have ha : M * (a / M) + a % M = a := Nat.div_add_mod a M
  have hb : M * (b / M) + b % M = b := Nat.div_add_mod b M
  have hdist : M * (b / M - a / M) = M * (b / M) - M * (a / M) :=
    Nat.mul_sub_left_distrib M _ _
  exact ⟨b / M - a / M, by omega⟩

/-- Lean 029, uniqueness: the extension coefficient modulo 2^b
    is unique in [0, 2^b) when the multiplier is coprime to 2^b. -/
theorem coeff_unique029 (b c q1 q2 : Nat)
    (hc : Nat.Coprime (2 ^ b) c)
    (h1 : q1 < 2 ^ b) (h2 : q2 < 2 ^ b)
    (h : (c * q1) % 2 ^ b = (c * q2) % 2 ^ b) : q1 = q2 := by
  rcases Nat.le_total q1 q2 with hle | hle
  · have hdvd : 2 ^ b ∣ c * (q2 - q1) := by
      have h' := dvd_sub_of_mod_eq029 (2 ^ b) (c * q1) (c * q2)
        (Nat.mul_le_mul_left c hle) h
      rw [Nat.mul_sub_left_distrib]
      exact h'
    have hd2 : 2 ^ b ∣ (q2 - q1) := hc.dvd_of_dvd_mul_left hdvd
    have hlt : q2 - q1 < 2 ^ b := by omega
    have hz : q2 - q1 = 0 := Nat.eq_zero_of_dvd_of_lt hd2 hlt
    omega
  · have hdvd : 2 ^ b ∣ c * (q1 - q2) := by
      have h' := dvd_sub_of_mod_eq029 (2 ^ b) (c * q2) (c * q1)
        (Nat.mul_le_mul_left c hle) h.symm
      rw [Nat.mul_sub_left_distrib]
      exact h'
    have hd2 : 2 ^ b ∣ (q1 - q2) := hc.dvd_of_dvd_mul_left hdvd
    have hlt : q1 - q2 < 2 ^ b := by omega
    have hz : q1 - q2 = 0 := Nat.eq_zero_of_dvd_of_lt hd2 hlt
    omega

/-- Lean 029: the multiplier 3^(k+1) of the lifting congruence is
    coprime to every 2^b (it is odd, in witnessed form). -/
theorem three_pow_succ_coprime029 (k b : Nat) :
    Nat.Coprime (2 ^ b) (3 ^ (k + 1)) :=
  Nat.Coprime.pow b (k + 1) (by decide)

/-- Lean 029, formula verification: with inv a modular inverse
    of c modulo 2^b, the direct-lifting coefficient
    q0 = ((2^(b-1) + 2^b - X) * inv) % 2^b satisfies the target
    congruence (X + c * q0) % 2^b = 2^(b-1) % 2^b, and
    q0 < 2^b. -/
theorem coeff_formula029 (b c X inv : Nat) (hb : 1 <= b)
    (hX : X < 2 ^ b)
    (hinv : (c * inv) % 2 ^ b = 1 % 2 ^ b) :
    ((2 ^ (b - 1) + 2 ^ b - X) * inv) % 2 ^ b < 2 ^ b
    ∧ (X + c * (((2 ^ (b - 1) + 2 ^ b - X) * inv) % 2 ^ b)) % 2 ^ b
        = 2 ^ (b - 1) % 2 ^ b := by
  have hMpos : 0 < 2 ^ b := two_pow_pos023 b
  have hM2 : 2 <= 2 ^ b := by
    have h := two_pow_mono024 (m := 1) (n := b) hb
    simpa using h
  have h1mod : (1 : Nat) % 2 ^ b = 1 := Nat.mod_eq_of_lt (by omega)
  rw [h1mod] at hinv
  refine ⟨Nat.mod_lt _ hMpos, ?_⟩
  have s1 : (c * (((2 ^ (b - 1) + 2 ^ b - X) * inv) % 2 ^ b)) % 2 ^ b
      = (c * ((2 ^ (b - 1) + 2 ^ b - X) * inv)) % 2 ^ b := by
    simp only [Nat.mul_mod, Nat.mod_mod]
  have s2 : (c * ((2 ^ (b - 1) + 2 ^ b - X) * inv)) % 2 ^ b
      = (2 ^ (b - 1) + 2 ^ b - X) % 2 ^ b := by
    have e2 : c * ((2 ^ (b - 1) + 2 ^ b - X) * inv)
        = (2 ^ (b - 1) + 2 ^ b - X) * (c * inv) := by ac_rfl
    rw [e2, Nat.mul_mod, hinv, Nat.mul_one, Nat.mod_mod]
  have s3 : (X + c * (((2 ^ (b - 1) + 2 ^ b - X) * inv) % 2 ^ b)) % 2 ^ b
      = (X + (2 ^ (b - 1) + 2 ^ b - X)) % 2 ^ b := by
    have h := Nat.add_mod X (c * (((2 ^ (b - 1) + 2 ^ b - X) * inv) % 2 ^ b)) (2 ^ b)
    rw [s1, s2] at h
    rw [h, ← Nat.add_mod]
  have e4 : X + (2 ^ (b - 1) + 2 ^ b - X) = 2 ^ (b - 1) + 2 ^ b := by
    have hle : X <= 2 ^ (b - 1) + 2 ^ b :=
      calc X <= 2 ^ b := Nat.le_of_lt hX
        _ <= 2 ^ (b - 1) + 2 ^ b := Nat.le_add_left _ _
    exact Nat.add_sub_cancel' hle
  rw [s3, e4, Nat.add_mod, Nat.mod_self, Nat.add_zero, Nat.mod_mod]

/- Lean 030: prefix nesting (directive section 4, substrate).
    A chain realizing an extended witness list L ++ [b] realizes
    the prefix L, ending at the trajectory value oddIt L.length n;
    the same holds for genuine chains (no terminal encounter at
    any proper prefix of L either). This is the Lean form of
    "realizers of an extension are realizers of the prefix", from
    which minimum-realizer monotonicity R(W_{k+1}) >= R(W_k)
    follows once R is defined; the set-inclusion content is what
    is proved here. -/

/-- Lean 030: chains split at an appended final witness. -/
theorem chain_prefix030 : forall (L : List Nat) (b n m : Nat),
    ChainTo020 (L ++ [b]) n m -> ChainTo020 L n (oddIt L.length n) := by
  intro L
  induction L with
  | nil =>
    intro b n m h
    exact rfl
  | cons a as ih =>
    intro b n m h
    obtain ⟨mid, ⟨heq, haof⟩, htail⟩ := h
    have hT : T n = mid := chain_head_T020 heq haof
    refine ⟨mid, ⟨heq, haof⟩, ?_⟩
    have h := ih b mid m htail
    have hlen : (a :: as).length = as.length + 1 := rfl
    show ChainTo020 as mid (oddIt (a :: as).length n)
    rw [hlen]
    show ChainTo020 as mid (oddIt as.length (T n))
    rw [hT]
    exact h

/-- Lean 030: genuine chains split at an appended final witness
    (the prefix is genuine: terminal encounters at proper prefix
    steps of L are also proper prefix steps of L ++ [b]). -/
theorem genuine_prefix030 (L : List Nat) (b n m : Nat)
    (h : GenuineChain027 (L ++ [b]) n m) :
    GenuineChain027 L n (oddIt L.length n) := by
  constructor
  · exact chain_prefix030 L b n m h.1
  · intro j hj
    apply h.2 j
    have hlen : (L ++ [b]).length = L.length + 1 := by
      rw [List.length_append]
      rfl
    omega


/- Lean 031: infinite realizability, part 1 (directive section 5,
    statements A and B). The minimum-realizer sequence R(W_k) of an
    infinite witness sequence is a monotone sequence of naturals
    (monotonicity substrate: Lean 030). Two abstract facts about
    such sequences are proved here, for an arbitrary f : Nat -> Nat
    standing for k |-> R(W_k):
    (A) if f strictly increases at every step, then f is unbounded
        (in particular it tends to infinity);
    (B) if f is monotone and bounded, then f eventually stabilizes.
    Together: infinitely many strict increases force unboundedness
    is the contrapositive companion of (B) -- a bounded monotone
    realizer sequence can strictly increase only finitely often. -/

/-- Lean 031 (section 5A, step bound): a sequence that strictly
    increases at every step grows at least linearly. -/
theorem strict_step_lower031 : forall (f : Nat -> Nat),
    (forall k : Nat, f k < f (k + 1)) ->
    forall k : Nat, f 0 + k <= f k := by
  intro f hs k
  induction k with
  | zero => exact Nat.le_refl _
  | succ k ih =>
    have h := hs k
    omega

/-- Lean 031 (section 5A): strict increase at every step implies
    unboundedness. -/
theorem strict_everywhere_unbounded031 : forall (f : Nat -> Nat),
    (forall k : Nat, f k < f (k + 1)) ->
    forall B : Nat, exists k : Nat, B < f k := by
  intro f hs B
  exact ⟨B + 1, by have h := strict_step_lower031 f hs (B + 1); omega⟩

/-- Lean 031 (section 5B): a monotone bounded sequence of naturals
    eventually stabilizes. Proof by induction on the bound: either
    some value attains the bound B + 1, after which monotonicity and
    the bound pin every later value to B + 1; or no value attains
    it, and the bound B applies. -/
theorem bounded_mono_stabilizes031 : forall (B : Nat) (f : Nat -> Nat),
    (forall i j : Nat, i <= j -> f i <= f j) ->
    (forall k : Nat, f k <= B) ->
    exists N : Nat, forall k : Nat, N <= k -> f k = f N := by
  intro B
  induction B with
  | zero =>
    intro f hm hb
    exact ⟨0, fun k _ => by have h1 := hb k; have h0 := hb 0; omega⟩
  | succ B ih =>
    intro f hm hb
    by_cases h : exists k : Nat, f k = B + 1
    · obtain ⟨k0, hk0⟩ := h
      exact ⟨k0, fun k hk => by
        have hle := hm k0 k hk
        have hub := hb k
        omega⟩
    · apply ih f hm
      intro k
      have hub := hb k
      have hne : f k ≠ B + 1 := fun hf => h ⟨k, hf⟩
      omega

/- Lean 032: infinite realizability, part 2 (directive section 5,
    statements C and D, and the quantifier distinction). P k n is
    read "n realizes the length-k prefix of the infinite witness
    sequence" (for the lab: GenuineChain027 of the length-k prefix).
    The one structural hypothesis is prefix nesting -- realizers of
    a longer prefix realize every shorter prefix -- which is Lean
    030 (genuine_prefix030) iterated. Proved here:
    (C) if a realizer sequence f stabilizes at N and each f k
        realizes prefix k, then the single integer f N realizes
        every prefix;
    (D) if one integer realizes every prefix, the constant sequence
        is a bounded monotone realizer sequence; and the easy
        quantifier direction (exists n, forall k) -> (forall k,
        exists n).
    Combined with Lean 031: for nested P, a bounded monotone
    realizer sequence exists iff a single integer realizes every
    finite prefix. The converse quantifier direction (forall k,
    exists n) -> (exists n, forall k) is NOT asserted: it is false
    for arbitrary nested P (the all-ones family is the lab's
    counterexample: every finite prefix is realized, no single
    positive integer realizes all of them). -/

/-- Lean 032: nesting iterated downward. -/
theorem realize_down032 : forall (P : Nat -> Nat -> Prop),
    (forall (n k : Nat), P (k + 1) n -> P k n) ->
    forall (n m k : Nat), k <= m -> P m n -> P k n := by
  intro P hnest n m
  induction m with
  | zero =>
    intro k hk hp
    have hkz : k = 0 := by omega
    subst hkz
    exact hp
  | succ m ih =>
    intro k hk hp
    by_cases hkm : k = m + 1
    · subst hkm
      exact hp
    · have hk' : k <= m := by omega
      exact ih k hk' (hnest n m hp)

/-- Lean 032 (section 5C): a stabilized realizer sequence yields a
    single integer realizing every prefix. -/
theorem single_of_stable032 : forall (P : Nat -> Nat -> Prop),
    (forall (n k : Nat), P (k + 1) n -> P k n) ->
    forall (f : Nat -> Nat),
    (forall k : Nat, P k (f k)) ->
    (exists N : Nat, forall k : Nat, N <= k -> f k = f N) ->
    exists n : Nat, forall k : Nat, P k n := by
  intro P hnest f hreal hstab
  obtain ⟨N, hN⟩ := hstab
  refine ⟨f N, fun k => ?_⟩
  by_cases hk : k <= N
  · exact realize_down032 P hnest (f N) N k hk (hreal N)
  · have hge : N <= k := by omega
    have hfk : f k = f N := hN k hge
    rw [← hfk]
    exact hreal k

/-- Lean 032 (sections 5B+5C): a bounded monotone realizer sequence
    yields a single integer realizing every prefix. -/
theorem single_of_bounded_mono032 : forall (P : Nat -> Nat -> Prop),
    (forall (n k : Nat), P (k + 1) n -> P k n) ->
    forall (f : Nat -> Nat) (B : Nat),
    (forall k : Nat, P k (f k)) ->
    (forall i j : Nat, i <= j -> f i <= f j) ->
    (forall k : Nat, f k <= B) ->
    exists n : Nat, forall k : Nat, P k n := by
  intro P hnest f B hreal hm hb
  exact single_of_stable032 P hnest f hreal
    (bounded_mono_stabilizes031 B f hm hb)

/-- Lean 032 (section 5D): a single integer realizing every prefix
    gives a bounded monotone realizer sequence (the constant one),
    and in particular the (forall k, exists n) statement. The
    converse is not claimed (see the block header). -/
theorem single_imp_bounded_seq032 : forall (P : Nat -> Nat -> Prop),
    (exists n : Nat, forall k : Nat, P k n) ->
    (exists f : Nat -> Nat, (forall k : Nat, P k (f k)) /\
      (forall i j : Nat, i <= j -> f i <= f j) /\
      (exists B : Nat, forall k : Nat, f k <= B)) /\
    (forall k : Nat, exists n : Nat, P k n) := by
  intro P h
  obtain ⟨n, hn⟩ := h
  constructor
  · exact ⟨fun _ => n, hn, fun i j _ => Nat.le_refl _, ⟨n, fun _ => Nat.le_refl _⟩⟩
  · exact fun k => ⟨n, hn k⟩


/- Lean 033: repeated-block affine composition (directive section
    7, first part). A witness block B of length p has P = 3^p,
    D = 2^(A(B)), S = S(B), and its (pre-division) affine step is
    x |-> P * x + S; the genuine block map is F_B(x) = (P*x + S)/D,
    defined exactly when D divides P*x + S. blockIter033 P S j n is
    the j-fold pre-division iterate. Its exact closed form is
        blockIter033 P S j n = P^j * n + blockIter033 P S j 0,
    where the correction term blockIter033 P S j 0 is exactly the
    block analogue of S_k in the closed form (for the Collatz block
    it equals S * (1 + P + ... + P^(j-1))). -/

/-- Lean 033: j-fold pre-division affine iterate of x |-> P*x + S. -/
def blockIter033 (P S : Nat) : Nat -> Nat -> Nat
  | 0, n => n
  | (j + 1), n => P * blockIter033 P S j n + S

/-- Lean 033: exact affine composition formula for repeated blocks. -/
theorem blockIter_formula033 : forall (P S j n : Nat),
    blockIter033 P S j n = P ^ j * n + blockIter033 P S j 0 := by
  intro P S j
  induction j with
  | zero =>
    intro n
    have h0 : blockIter033 P S 0 0 = 0 := rfl
    show n = P ^ 0 * n + blockIter033 P S 0 0
    rw [h0, Nat.pow_zero, Nat.one_mul, Nat.add_zero]
  | succ j ih =>
    intro n
    have hcorr : blockIter033 P S (j + 1) 0
        = P * blockIter033 P S j 0 + S := rfl
    have hpow : P ^ (j + 1) * n = P * (P ^ j * n) := by
      rw [Nat.pow_succ, ← Nat.mul_assoc, Nat.mul_comm P (P ^ j)]
    show P * blockIter033 P S j n + S
        = P ^ (j + 1) * n + blockIter033 P S (j + 1) 0
    rw [ih n, hcorr, hpow, Nat.mul_add]
    omega

/-- Lean 033: the correction term is the iterate at 0, and the
    formula specializes to it (consistency check). -/
theorem blockIter_zero033 : forall (P S j : Nat),
    blockIter033 P S j 0 = P ^ j * 0 + blockIter033 P S j 0 :=
  fun P S j => blockIter_formula033 P S j 0

/-- Lean 033: block iteration is monotone in the starting value. -/
theorem blockIter_mono033 : forall (P S j : Nat),
    forall a b : Nat, a <= b ->
    blockIter033 P S j a <= blockIter033 P S j b := by
  intro P S j
  induction j with
  | zero => intro a b hab; exact hab
  | succ j ih =>
    intro a b hab
    have h := ih a b hab
    show P * blockIter033 P S j a + S <= P * blockIter033 P S j b + S
    have hmul : P * blockIter033 P S j a <= P * blockIter033 P S j b :=
      Nat.mul_le_mul_left P h
    omega

/- Lean 034: expanding periodic block exclusion (directive section
    7, second part). For a repeated block with P > D, set
    e(n) = (P - D) * n + S. The genuine iterates n_j satisfy the
    exact identity D^j * e(n_j) = P^j * e(n) (one step:
    e(F_B(n)) = (P/D) * e(n), denominators cleared). Hence
    D^j divides P^j * e(n) for every j; coprimality of P^j and D^j
    then gives D^j | e(n) for every j, which forces e(n) = 0 --
    impossible since e(n) >= S >= 1. So no positive integer
    realizes an expanding block forever. The divisibility input is
    stated as an explicit hypothesis (generated by genuine
    iteration, via the identity above); the exclusion itself is
    proved in full. -/

/-- Lean 034: n < 2^n. -/
theorem lt_two_pow034 : forall n : Nat, n < 2 ^ n := by
  intro n
  induction n with
  | zero => decide
  | succ n ih =>
    have h2 : (2 : Nat) ^ (n + 1) = 2 ^ n * 2 := Nat.pow_succ 2 n
    have hpos : 0 < 2 ^ n := two_pow_pos023 n
    omega

/-- Lean 034: if every power D^j (D >= 2) divides e, then e = 0. -/
theorem eq_zero_of_forall_pow_dvd034 : forall (D e : Nat),
    2 <= D -> (forall j : Nat, D ^ j ∣ e) -> e = 0 := by
  intro D e hD hdvd
  by_cases h : e = 0
  · exact h
  · have hle : D ^ e <= e := Nat.le_of_dvd (by omega) (hdvd e)
    have hmono : 2 ^ e <= D ^ e := Nat.pow_le_pow_left hD e
    have hlt : e < 2 ^ e := lt_two_pow034 e
    omega

/-- Lean 034: the identity D^j * e(n_j) = P^j * e(n) yields the
    divisibility D^j | P^j * e(n). -/
theorem dvd_of_iter_identity034 : forall (P D S n : Nat),
    (forall j : Nat, exists nj : Nat,
      D ^ j * ((P - D) * nj + S) = P ^ j * ((P - D) * n + S)) ->
    forall j : Nat, D ^ j ∣ P ^ j * ((P - D) * n + S) := by
  intro P D S n hid j
  obtain ⟨nj, hnj⟩ := hid j
  exact ⟨(P - D) * nj + S, hnj.symm⟩

/-- Lean 034: coprimality of the Collatz block powers:
    (2^A)^j and (3^p)^j are coprime. -/
theorem coprime_pow_pow034 : forall (A p j : Nat),
    Nat.Coprime ((2 ^ A) ^ j) ((3 ^ p) ^ j) := by
  intro A p j
  exact Nat.Coprime.pow j j (Nat.Coprime.pow A p (by decide))

/-- Lean 034 (expanding block exclusion): P > D, S >= 1, n >= 1,
    coprime powers, and the iteration divisibility together are
    contradictory -- no positive integer realizes the expanding
    block B^infinity. -/
theorem expanding_block_excluded034 : forall (P D S n : Nat),
    D < P -> 2 <= D -> 1 <= S -> 1 <= n ->
    (forall j : Nat, Nat.Coprime (D ^ j) (P ^ j)) ->
    (forall j : Nat, D ^ j ∣ P ^ j * ((P - D) * n + S)) ->
    False := by
  intro P D S n hPD hD hS hn hcop hdvd
  have hdiv : forall j : Nat, D ^ j ∣ ((P - D) * n + S) :=
    fun j => (hcop j).dvd_of_dvd_mul_left (hdvd j)
  have hz : (P - D) * n + S = 0 :=
    eq_zero_of_forall_pow_dvd034 D _ hD hdiv
  omega

/- Lean 035: contracting periodic block fixed-point necessity
    (directive section 7, third part). For D > P, a fixed point of
    the genuine block map, D * n = P * n + S (the fixed-point
    equation with the division cleared), forces the exact rational
    fixed-point relation (D - P) * n = S, i.e. n = S / (D - P)
    with (D - P) dividing S exactly. The fixed point is unique
    when it exists. Contracting blocks are NOT excluded in
    general: any nontrivial cycle candidate must pass exactly this
    integrality check plus independent exact verification (the
    trivial block cycle at n = 1 is the known passing example). -/

/-- Lean 035: a contracting block fixed point satisfies
    (D - P) * n = S. -/
theorem fixed_point_eq035 : forall (P D S n : Nat),
    P < D -> D * n = P * n + S -> (D - P) * n = S := by
  intro P D S n hPD hfix
  have h : (D - P) * n + P * n = D * n := by
    rw [← Nat.add_mul, Nat.sub_add_cancel (Nat.le_of_lt hPD)]
  omega

/-- Lean 035: the fixed-point relation says (D - P) divides S,
    with quotient exactly n (n = S / (D - P) in exact form). -/
theorem fixed_point_dvd035 : forall (P D S n : Nat),
    P < D -> D * n = P * n + S -> (D - P) ∣ S := by
  intro P D S n hPD hfix
  exact ⟨n, (fixed_point_eq035 P D S n hPD hfix).symm⟩

/-- Lean 035: the contracting block fixed point is unique. -/
theorem fixed_point_unique035 : forall (P D S a b : Nat),
    P < D -> (D - P) * a = S -> (D - P) * b = S -> a = b := by
  intro P D S a b hPD ha hb
  have hpos : 0 < D - P := by omega
  have heq : (D - P) * a = (D - P) * b := by rw [ha, hb]
  exact Nat.mul_left_cancel hpos heq


/- Lean 036: the non-descent upper-bound theorem (directive
    section 8). At a prefix j of a witness sequence write
    P = 3^j, D = 2^(A_j), S = S_j. The exact trajectory identity
    is D * n_j = P * n + S (n the starting value, n_j the value
    after j accelerated steps). If the trajectory has NOT
    descended at step j (n <= n_j) and D > P, then clearing the
    identity gives (D - P) * n <= S, hence the explicit upper
    bound n <= S / (D - P). This is the upper witness U of the
    dual-bound framework: every non-descending realizer of the
    prefix lies at or below it. The identity and the non-descent
    are stated as explicit hypotheses; the bound is proved in
    full. -/

/-- Lean 036: non-descent at a step with D > P forces the
    inequality (D - P) * n <= S. -/
theorem nondescent_ineq036 : forall (D P S n nj : Nat),
    P < D -> D * nj = P * n + S -> n <= nj -> (D - P) * n <= S := by
  intro D P S n nj hPD hid hnd
  have hsplit : (D - P) * n + P * n = D * n := by
    rw [← Nat.add_mul, Nat.sub_add_cancel (Nat.le_of_lt hPD)]
  have hle : D * n <= D * nj := Nat.mul_le_mul_left D hnd
  omega

/-- Lean 036: the explicit upper bound n <= S / (D - P). -/
theorem nondescent_upper036 : forall (D P S n nj : Nat),
    P < D -> D * nj = P * n + S -> n <= nj ->
    n <= S / (D - P) := by
  intro D P S n nj hPD hid hnd
  have h1 : (D - P) * n <= S := nondescent_ineq036 D P S n nj hPD hid hnd
  have h2 : n * (D - P) <= S := by
    rw [Nat.mul_comm]
    exact h1
  have hpos : 0 < D - P := by omega
  exact (Nat.le_div_iff_mul_le hpos).mpr h2

/-- Lean 036: contrapositive form. If n exceeds the upper bound
    at a step with D > P, that step is a strict descent,
    whatever the trajectory identity gives for n_j. -/
theorem descent_of_above_upper036 : forall (D P S n nj : Nat),
    P < D -> D * nj = P * n + S -> S / (D - P) < n -> nj < n := by
  intro D P S n nj hPD hid hgt
  by_cases h : n <= nj
  · have hup := nondescent_upper036 D P S n nj hPD hid h
    omega
  · omega

/- Lean 037: dual-bound accumulation and monotonicity (directive
    sections 8 and 9). U(W_k) is the minimum of the per-prefix
    upper bounds S_j / (D_j - P_j) over the contracting prefixes
    j <= k; as k grows the minimum can only shrink (the upper
    witness is antitone in the prefix), while the minimum
    genuine realizer R(W_k) can only grow (Lean 030, prefix
    nesting). This block proves the accumulation step: a value
    under two upper bounds is under their minimum, a value over
    a lower bound and under an upper bound from a LATER prefix
    still respects the earlier bound, and the combined bound
    from two contracting steps of one trajectory. -/

/-- Lean 037: two upper bounds combine into their minimum. -/
theorem upper_min037 : forall (n U1 U2 : Nat),
    n <= U1 -> n <= U2 -> n <= Nat.min U1 U2 := by
  intro n U1 U2 h1 h2
  exact Nat.le_min.mpr ⟨h1, h2⟩

/-- Lean 037: the running upper witness is antitone: extending
    the prefix replaces U by min U U', which is <= U. -/
theorem upper_antitone037 : forall (U U' : Nat),
    Nat.min U U' <= U := fun U U' => Nat.min_le_left U U'

/-- Lean 037: combined non-descent bound from two contracting
    steps of the same trajectory: a starting value that has not
    descended at either step lies under both per-step bounds,
    hence under their minimum. -/
theorem combined_upper037 : forall (D1 P1 S1 D2 P2 S2 n n1 n2 : Nat),
    P1 < D1 -> D1 * n1 = P1 * n + S1 -> n <= n1 ->
    P2 < D2 -> D2 * n2 = P2 * n + S2 -> n <= n2 ->
    n <= Nat.min (S1 / (D1 - P1)) (S2 / (D2 - P2)) := by
  intro D1 P1 S1 D2 P2 S2 n n1 n2 h1 hid1 hnd1 h2 hid2 hnd2
  have hu1 := nondescent_upper036 D1 P1 S1 n n1 h1 hid1 hnd1
  have hu2 := nondescent_upper036 D2 P2 S2 n n2 h2 hid2 hnd2
  exact upper_min037 n _ _ hu1 hu2

/-- Lean 037: the feasible interval only shrinks as the upper
    witness accumulates: membership in the interval with the
    extended (min) upper bound implies membership with the
    original upper bound. -/
theorem interval_shrinks037 : forall (R U U' n : Nat),
    R <= n -> n <= Nat.min U U' -> R <= n /\ n <= U := by
  intro R U U' n hR hn
  have hU : n <= U := Nat.le_trans hn (Nat.min_le_left U U')
  exact ⟨hR, hU⟩

/- Lean 038: the dual-bound feasibility criterion and the empty
    intersection exclusion (directive section 9). Let R be a
    lower witness (every genuine realizer n of the prefix has
    R <= n; R(W_k) itself is such a witness) and U an upper
    witness (every non-descending genuine realizer n of the
    prefix has n <= U; U(W_k) from Lean 036/037 is such a
    witness). The feasible interval is the set of n with
    R <= n <= U. It is nonempty iff R <= U. If R > U the
    interval is empty: NO integer is a non-descending genuine
    realizer of the prefix -- the entire residue class of the
    prefix is excluded from non-descending realization, and any
    genuine trajectory realizing the prefix is forced to have
    descended at or before the step that produced U. Derived
    states of section 9 (FeasibleInterval, SingletonCandidate,
    EmptyIntersection, ForcedDescent) are the cases below. -/

/-- Lean 038: feasibility of the dual-bound interval is exactly
    R <= U. -/
theorem feasible_iff038 : forall (R U : Nat),
    (exists n : Nat, R <= n /\ n <= U) <-> R <= U := by
  intro R U
  constructor
  · intro h
    obtain ⟨n, h1, h2⟩ := h
    omega
  · intro h
    exact ⟨R, Nat.le_refl R, h⟩

/-- Lean 038 (EmptyIntersection): if U < R, no integer lies in
    the feasible interval. -/
theorem empty_interval038 : forall (R U : Nat),
    U < R -> ¬ exists n : Nat, R <= n /\ n <= U := by
  intro R U hRU h
  obtain ⟨n, h1, h2⟩ := h
  omega

/-- Lean 038 (the R > U exclusion criterion): a genuine
    realizer above the lower witness cannot be non-descending
    once R exceeds the upper witness. -/
theorem dual_bound_excludes038 : forall (R U n : Nat),
    U < R -> R <= n -> n <= U -> False := by
  intro R U n hRU h1 h2
  omega

/-- Lean 038 (SingletonCandidate): if R = U, the only possible
    non-descending genuine realizer in the interval is R
    itself. -/
theorem singleton038 : forall (R U n : Nat),
    R = U -> R <= n -> n <= U -> n = R := by
  intro R U n hRU h1 h2
  omega

/-- Lean 038 (ForcedDescent): let a trajectory satisfy the
    exact identity at a contracting step (P < D), start at a
    genuine realizer n with lower witness R <= n, and suppose
    the step's upper bound S / (D - P) is already below R.
    Then the trajectory has strictly descended at that step:
    n_j < n. Combined with Lean 036 this is the finite
    exclusion mechanism of the dual-bound framework. -/
theorem forced_descent038 : forall (D P S R n nj : Nat),
    P < D -> D * nj = P * n + S -> R <= n ->
    S / (D - P) < R -> nj < n := by
  intro D P S R n nj hPD hid hR hU
  by_cases h : n <= nj
  · have hup := nondescent_upper036 D P S n nj hPD hid h
    omega
  · omega


/- Lean 039: mixed and eventually periodic witness families
    (directive section 6, building on sections 7's Lean 033-035).
    A periodic witness block B of length p with valuation sum
    A(B) has P = 3^p, D = 2^(A(B)) and correction S = S(B) from
    the closed form. The concrete (P, D, S) values used below are
    recomputed from the witness tuples by the run-34 driver
    (data/families_039_summary.json):
      (2,1):     P=9,  D=8,  S=7    expanding
      (1,2):     P=9,  D=8,  S=5    expanding
      (1,1,2):   P=27, D=16, S=19   expanding
      (1,2,1):   P=27, D=16, S=23   expanding
      (2,1,1):   P=27, D=16, S=29   expanding
      (1,1,1,2): P=81, D=32, S=65   expanding
      (1,1,2,2): P=81, D=64, S=73   expanding
      (1,3):     P=9,  D=16, S=5    contracting, 7 does not divide 5
      (1,1,3):   P=27, D=32, S=19   contracting, 5 does not divide 19
      (1,2,2):   P=27, D=32, S=23   contracting, 5 does not divide 23
      (1,2,3):   P=27, D=64, S=23   contracting, 37 does not divide 23
    Expanding families: no positive integer realizes B^infinity
    (Lean 034 applied). Contracting families listed: no block
    cycle exists, because a cycle would force (D - P) | S
    (Lean 035), which fails. Contracting blocks are NOT excluded
    in general -- only these cycle candidates are, by the exact
    integrality check. Eventually periodic sequences with an
    expanding tail block are excluded by the same theorem
    applied at the tail start: the finite head is irrelevant.
    Alternating blocks compose to a single affine block
    (affine_comp039), so they reduce to the periodic case. -/

/-- Lean 039: a Collatz-shaped expanding block (P = 3^p,
    D = 2^A, P > D) has no positive-integer infinite realizer.
    This is Lean 034 with the coprimality supplied by
    coprime_pow_pow034. -/
theorem periodic_expanding_excluded039 : forall (A p S n : Nat),
    1 <= A -> 2 ^ A < 3 ^ p -> 1 <= S -> 1 <= n ->
    (forall j : Nat, (2 ^ A) ^ j ∣ (3 ^ p) ^ j * ((3 ^ p - 2 ^ A) * n + S)) ->
    False := by
  intro A p S n hA hPD hS hn hdvd
  have hD : 2 <= 2 ^ A := by
    cases A with
    | zero => omega
    | succ A' =>
      have hpos : 0 < 2 ^ A' := two_pow_pos023 A'
      have h2 : (2 : Nat) ^ (A' + 1) = 2 ^ A' * 2 := Nat.pow_succ 2 A'
      omega
  exact expanding_block_excluded034 (3 ^ p) (2 ^ A) S n hPD hD hS hn
    (fun j => coprime_pow_pow034 A p j) hdvd

/-- Lean 039, family (2,1): P=9, D=8, S=7, expanding. -/
theorem fam_21_039 : forall n : Nat, 1 <= n ->
    (forall j : Nat, (2 ^ 3) ^ j ∣ (3 ^ 2) ^ j * ((3 ^ 2 - 2 ^ 3) * n + 7)) ->
    False :=
  fun n hn hdvd => periodic_expanding_excluded039 3 2 7 n
    (by decide) (by decide) (by decide) hn hdvd

/-- Lean 039, family (1,2): P=9, D=8, S=5, expanding. -/
theorem fam_12_039 : forall n : Nat, 1 <= n ->
    (forall j : Nat, (2 ^ 3) ^ j ∣ (3 ^ 2) ^ j * ((3 ^ 2 - 2 ^ 3) * n + 5)) ->
    False :=
  fun n hn hdvd => periodic_expanding_excluded039 3 2 5 n
    (by decide) (by decide) (by decide) hn hdvd

/-- Lean 039, family (1,1,2): P=27, D=16, S=19, expanding. -/
theorem fam_112_039 : forall n : Nat, 1 <= n ->
    (forall j : Nat, (2 ^ 4) ^ j ∣ (3 ^ 3) ^ j * ((3 ^ 3 - 2 ^ 4) * n + 19)) ->
    False :=
  fun n hn hdvd => periodic_expanding_excluded039 4 3 19 n
    (by decide) (by decide) (by decide) hn hdvd

/-- Lean 039, family (1,2,1): P=27, D=16, S=23, expanding. -/
theorem fam_121_039 : forall n : Nat, 1 <= n ->
    (forall j : Nat, (2 ^ 4) ^ j ∣ (3 ^ 3) ^ j * ((3 ^ 3 - 2 ^ 4) * n + 23)) ->
    False :=
  fun n hn hdvd => periodic_expanding_excluded039 4 3 23 n
    (by decide) (by decide) (by decide) hn hdvd

/-- Lean 039, family (2,1,1): P=27, D=16, S=29, expanding. -/
theorem fam_211_039 : forall n : Nat, 1 <= n ->
    (forall j : Nat, (2 ^ 4) ^ j ∣ (3 ^ 3) ^ j * ((3 ^ 3 - 2 ^ 4) * n + 29)) ->
    False :=
  fun n hn hdvd => periodic_expanding_excluded039 4 3 29 n
    (by decide) (by decide) (by decide) hn hdvd

/-- Lean 039, family (1,1,1,2): P=81, D=32, S=65, expanding. -/
theorem fam_1112_039 : forall n : Nat, 1 <= n ->
    (forall j : Nat, (2 ^ 5) ^ j ∣ (3 ^ 4) ^ j * ((3 ^ 4 - 2 ^ 5) * n + 65)) ->
    False :=
  fun n hn hdvd => periodic_expanding_excluded039 5 4 65 n
    (by decide) (by decide) (by decide) hn hdvd

/-- Lean 039, family (1,1,2,2): P=81, D=64, S=73, expanding. -/
theorem fam_1122_039 : forall n : Nat, 1 <= n ->
    (forall j : Nat, (2 ^ 6) ^ j ∣ (3 ^ 4) ^ j * ((3 ^ 4 - 2 ^ 6) * n + 73)) ->
    False :=
  fun n hn hdvd => periodic_expanding_excluded039 6 4 73 n
    (by decide) (by decide) (by decide) hn hdvd

/-- Lean 039: a contracting block whose fixed-point integrality
    check fails, (D - P) does not divide S, has no block cycle:
    no n satisfies the cleared fixed-point equation. -/
theorem contracting_no_fixed039 : forall (P D S n : Nat),
    P < D -> ¬ (D - P) ∣ S -> D * n = P * n + S -> False := by
  intro P D S n hPD hnd hfix
  exact hnd (fixed_point_dvd035 P D S n hPD hfix)

/-- Lean 039, family (1,3): P=9, D=16, S=5; 7 does not divide 5,
    so the (1,3) block has no cycle. -/
theorem fam_13_nocycle039 : forall n : Nat, 16 * n = 9 * n + 5 -> False :=
  fun n hfix => contracting_no_fixed039 9 16 5 n
    (by decide) (by decide) hfix

/-- Lean 039, family (1,1,3): P=27, D=32, S=19; 5 does not
    divide 19, so the (1,1,3) block has no cycle. -/
theorem fam_113_nocycle039 : forall n : Nat, 32 * n = 27 * n + 19 -> False :=
  fun n hfix => contracting_no_fixed039 27 32 19 n
    (by decide) (by decide) hfix

/-- Lean 039, family (1,2,2): P=27, D=32, S=23; 5 does not
    divide 23, so the (1,2,2) block has no cycle. -/
theorem fam_122_nocycle039 : forall n : Nat, 32 * n = 27 * n + 23 -> False :=
  fun n hfix => contracting_no_fixed039 27 32 23 n
    (by decide) (by decide) hfix

/-- Lean 039, family (1,2,3): P=27, D=64, S=23; 37 does not
    divide 23, so the (1,2,3) block has no cycle. -/
theorem fam_123_nocycle039 : forall n : Nat, 64 * n = 27 * n + 23 -> False :=
  fun n hfix => contracting_no_fixed039 27 64 23 n
    (by decide) (by decide) hfix

/-- Lean 039 (eventually periodic): if a witness sequence is
    eventually periodic with an expanding tail block, and m >= 1
    is the value at the start of the tail, the tail's iteration
    divisibility at m is already contradictory -- the finite
    head plays no role. Same statement as
    periodic_expanding_excluded039, recorded separately because
    the quantifier structure (existence of a head, then a tail
    start m) is the eventually-periodic content of section 6. -/
theorem eventually_periodic_expanding039 : forall (A p S m : Nat),
    1 <= A -> 2 ^ A < 3 ^ p -> 1 <= S -> 1 <= m ->
    (forall j : Nat, (2 ^ A) ^ j ∣ (3 ^ p) ^ j * ((3 ^ p - 2 ^ A) * m + S)) ->
    False :=
  fun A p S m hA hPD hS hm hdvd =>
    periodic_expanding_excluded039 A p S m hA hPD hS hm hdvd

/-- Lean 039: two affine blocks compose to one affine block:
    x |-> P1*x + S1 followed by x |-> P2*x + S2 is
    x |-> (P2*P1)*x + (P2*S1 + S2). Alternating witness blocks
    therefore reduce to a single periodic block with multiplied
    P and D, so the periodic analysis covers them. -/
theorem affine_comp039 : forall (P1 S1 P2 S2 n : Nat),
    P2 * (P1 * n + S1) + S2 = (P2 * P1) * n + (P2 * S1 + S2) := by
  intro P1 S1 P2 S2 n
  rw [Nat.mul_add, ← Nat.mul_assoc, Nat.add_assoc]


/- Lean 040: non-descending realizability, the section 5E analogues
    of Lean 031/032, with the precise existence conditions that
    distinguish R_nd from R. Q k n is read "n is a genuine
    non-descending realizer of the length-k prefix" (genuine chain,
    n > 1, and every prescribed prefix value at least n). The one
    structural hypothesis is prefix nesting, as in Lean 032.
    The difference from section 5 for R: a non-descending realizer
    need not exist at all for a given prefix -- existence is exactly
    feasibility of the dual-bound interval of Lean 038. Hence every
    statement below is conditional on the realizers it quantifies
    over; no existence is asserted. Proved here:
    (E1) nesting iterated for Q;
    (E2) a bounded monotone sequence of non-descending realizers
         stabilizes to a single integer realizing every prefix
         non-descendingly (via Lean 031 + 032);
    (E3) a single integer realizing every prefix gives a bounded
         monotone realizer sequence and the (forall k, exists n)
         statement (via Lean 032; converse not claimed);
    (E4) existence of a non-descending realizer inside the
         dual-bound interval forces R <= U: an empty interval
         (R > U) excludes non-descending realization of the whole
         prefix, for every k, with no further hypothesis;
    (E5) a bounded monotone R_nd sequence (where defined along an
         infinite non-descendingly realizable sequence) eventually
         stabilizes (Lean 031 applied). -/

/-- Lean 040 (E1): non-descending realizers nest downward. -/
theorem nd_down040 : forall (Q : Nat -> Nat -> Prop),
    (forall (n k : Nat), Q (k + 1) n -> Q k n) ->
    forall (n m k : Nat), k <= m -> Q m n -> Q k n :=
  fun Q hnest n m k hk h => realize_down032 Q hnest n m k hk h

/-- Lean 040 (E2): a bounded monotone sequence of non-descending
    realizers yields a single integer that non-descendingly
    realizes every prefix. -/
theorem nd_single_of_bounded_mono040 : forall (Q : Nat -> Nat -> Prop),
    (forall (n k : Nat), Q (k + 1) n -> Q k n) ->
    forall (f : Nat -> Nat) (B : Nat),
    (forall k : Nat, Q k (f k)) ->
    (forall i j : Nat, i <= j -> f i <= f j) ->
    (forall k : Nat, f k <= B) ->
    exists n : Nat, forall k : Nat, Q k n :=
  fun Q hnest f B hreal hm hb =>
    single_of_bounded_mono032 Q hnest f B hreal hm hb

/-- Lean 040 (E3): one integer non-descendingly realizing every
    prefix gives a bounded monotone realizer sequence. -/
theorem nd_single_imp_bounded_seq040 : forall (Q : Nat -> Nat -> Prop),
    (exists n : Nat, forall k : Nat, Q k n) ->
    (exists f : Nat -> Nat, (forall k : Nat, Q k (f k)) /\
      (forall i j : Nat, i <= j -> f i <= f j) /\
      (exists B : Nat, forall k : Nat, f k <= B)) /\
    (forall k : Nat, exists n : Nat, Q k n) :=
  fun Q h => single_imp_bounded_seq032 Q h

/-- Lean 040 (E4, necessity): if some n in the dual-bound interval
    [R, U] non-descendingly realizes a prefix, then R <= U. -/
theorem nd_exists_needs_feasible040 : forall (Q : Nat -> Nat -> Prop)
    (k R U : Nat),
    (exists n : Nat, R <= n /\ n <= U /\ Q k n) -> R <= U := by
  intro Q k R U h
  obtain ⟨n, h1, h2, _⟩ := h
  omega

/-- Lean 040 (E4, exclusion): if R > U then NO integer in the
    interval non-descendingly realizes the prefix -- the whole
    residue class is excluded, by Lean 038. -/
theorem nd_empty_excludes040 : forall (Q : Nat -> Nat -> Prop)
    (k R U : Nat),
    U < R -> ¬ exists n : Nat, R <= n /\ n <= U /\ Q k n := by
  intro Q k R U hRU h
  obtain ⟨n, h1, h2, _⟩ := h
  exact dual_bound_excludes038 R U n hRU h1 h2

/-- Lean 040 (E5): a bounded monotone non-descending realizer
    sequence eventually stabilizes. -/
theorem nd_stabilizes040 : forall (B : Nat) (f : Nat -> Nat),
    (forall i j : Nat, i <= j -> f i <= f j) ->
    (forall k : Nat, f k <= B) ->
    exists N : Nat, forall k : Nat, N <= k -> f k = f N :=
  fun B f hm hb => bounded_mono_stabilizes031 B f hm hb


/- Lean 041: general irregular witness sequences (directive section
    13, "040 onward"). Nothing here assumes periodicity, eventual
    periodicity, or any regularity of the witness sequence: Q k n is
    an arbitrary prefix predicate ("n genuinely realizes the
    length-k prefix"), subject only to prefix nesting. The central
    result is the exact quantifier dichotomy behind the lab's three
    distinct claims -- (1) every finite prefix is realizable,
    (2) an infinite sequence is arithmetically consistent,
    (3) one finite positive integer realizes every prefix:
    for any monotone sequence f of prefix realizers, EITHER some
    single integer realizes every prefix, OR f is unbounded.
    Equivalently: if no single integer realizes every prefix, then
    every monotone realizer sequence is unbounded -- the minimum
    realizers R(W_k) cannot stay bounded without collapsing to a
    single realizer. This is the irregular-sequence form of Lean
    031/032; it does NOT prove unboundedness for non-descending
    sequences (that remains the open descent problem). Proved:
    (G1) nesting iterated for arbitrary Q;
    (G2) the dichotomy (via Lean 032 + classical case split on
         boundedness);
    (G3) no single realizer implies every monotone realizer
         sequence is unbounded;
    (G4) dual-bound exclusion (Lean 038) restated for arbitrary
         irregular prefixes: R > U excludes the whole prefix. -/

/-- Lean 041 (G1): realizers of an arbitrary prefix predicate
    nest downward. -/
theorem irr_down041 : forall (Q : Nat -> Nat -> Prop),
    (forall (n k : Nat), Q (k + 1) n -> Q k n) ->
    forall (n m k : Nat), k <= m -> Q m n -> Q k n :=
  fun Q hnest n m k hk h => realize_down032 Q hnest n m k hk h

/-- Lean 041 (G2, the dichotomy): for a monotone realizer
    sequence of an arbitrary nested prefix predicate, either one
    single integer realizes every prefix, or the sequence is
    unbounded. The two cases are exactly claims (3) and
    not-(3)-with-(1) of the lab's central distinction. -/
theorem irr_unbounded_or_single041 : forall (Q : Nat -> Nat -> Prop),
    (forall (n k : Nat), Q (k + 1) n -> Q k n) ->
    forall (f : Nat -> Nat),
    (forall k : Nat, Q k (f k)) ->
    (forall i j : Nat, i <= j -> f i <= f j) ->
    (exists n : Nat, forall k : Nat, Q k n) \/
    (forall B : Nat, exists k : Nat, B < f k) := by
  intro Q hnest f hreal hmono
  by_cases h : exists B : Nat, forall k : Nat, f k <= B
  · left
    obtain ⟨B, hB⟩ := h
    exact single_of_bounded_mono032 Q hnest f B hreal hmono hB
  · right
    intro B
    apply Classical.byContradiction
    intro hc
    apply h
    refine ⟨B, fun k => ?_⟩
    have hk : ¬ B < f k := fun hlt => hc ⟨k, hlt⟩
    omega

/-- Lean 041 (G3): if no single integer realizes every prefix,
    then every monotone realizer sequence is unbounded. Applied
    to f = R(W_k) (monotone by Lean 027/030): bounded minimum
    realizers would force a single realizer of the whole
    infinite sequence. -/
theorem irr_no_single_imp_unbounded041 : forall (Q : Nat -> Nat -> Prop),
    (forall (n k : Nat), Q (k + 1) n -> Q k n) ->
    forall (f : Nat -> Nat),
    (forall k : Nat, Q k (f k)) ->
    (forall i j : Nat, i <= j -> f i <= f j) ->
    (¬ exists n : Nat, forall k : Nat, Q k n) ->
    forall B : Nat, exists k : Nat, B < f k := by
  intro Q hnest f hreal hmono hns B
  match irr_unbounded_or_single041 Q hnest f hreal hmono with
  | Or.inl h => exact absurd h hns
  | Or.inr h => exact h B

/-- Lean 041 (G4): dual-bound exclusion for an arbitrary
    irregular prefix -- if R > U, no integer in [R, U] realizes
    the prefix (Lean 038), whatever the witness pattern. -/
theorem irr_empty_excludes041 : forall (Q : Nat -> Nat -> Prop)
    (k R U : Nat),
    U < R -> ¬ exists n : Nat, R <= n /\ n <= U /\ Q k n := by
  intro Q k R U hRU h
  obtain ⟨n, h1, h2, _⟩ := h
  exact dual_bound_excludes038 R U n hRU h1 h2


/- Lean 042: the joint R_nd / dual-bound theorem (directive sections
    8, 9 and 13 "040 onward", strengthened descent arguments).
    Lean 041 gave the dichotomy for an arbitrary nested prefix
    predicate; Lean 040 gave it for non-descending realizers with
    the dual-bound interval kept separate. Here the two are joined:
    Q k n is "n genuinely non-descendingly realizes the length-k
    prefix", R k is the minimum genuine realizer lower bound and
    U k the section-8 non-descent upper bound, linked to Q only by
    the two bound properties every genuine non-descending realizer
    satisfies: R k <= n (minimality) and n <= U k (the non-descent
    inequalities of section 8). Proved:
    (H1) a single integer realizing every prefix non-descendingly
         lies in EVERY dual-bound interval [R k, U k];
    (H2) hence every such interval is nonempty (R k <= U k);
    (H3) one empty interval (U k < R k at some k) excludes a single
         non-descending realizer of the whole infinite sequence;
    (H4) the R_nd dichotomy: a monotone sequence of non-descending
         realizers either collapses to a single realizer of every
         prefix or is unbounded (Lean 041 applied);
    (H5) one empty interval forces EVERY monotone sequence of
         non-descending realizers to be unbounded.
    Honest scope: H3/H5 exclude a single realizer / bounded
    realizer sequences for prefixes whose interval empties; they do
    not show every non-descending prefix's interval eventually
    empties -- that is the open descent problem. -/

/-- Lean 042 (H1): a single non-descending realizer of every
    prefix lies in every dual-bound interval. -/
theorem nd_single_in_all_intervals042 : forall (Q : Nat -> Nat -> Prop)
    (R U : Nat -> Nat),
    (forall (k n : Nat), Q k n -> R k <= n) ->
    (forall (k n : Nat), Q k n -> n <= U k) ->
    forall n : Nat, (forall k : Nat, Q k n) ->
    forall k : Nat, R k <= n /\ n <= U k :=
  fun Q R U hlow hup n hn k => ⟨hlow k n (hn k), hup k n (hn k)⟩

/-- Lean 042 (H2): a single non-descending realizer forces every
    dual-bound interval nonempty. -/
theorem nd_single_imp_intervals_nonempty042 : forall (Q : Nat -> Nat -> Prop)
    (R U : Nat -> Nat),
    (forall (k n : Nat), Q k n -> R k <= n) ->
    (forall (k n : Nat), Q k n -> n <= U k) ->
    (exists n : Nat, forall k : Nat, Q k n) ->
    forall k : Nat, R k <= U k := by
  intro Q R U hlow hup h k
  obtain ⟨n, hn⟩ := h
  have hI := nd_single_in_all_intervals042 Q R U hlow hup n hn k
  omega

/-- Lean 042 (H3): one empty dual-bound interval excludes a
    single integer non-descendingly realizing every prefix. -/
theorem nd_empty_imp_no_single042 : forall (Q : Nat -> Nat -> Prop)
    (R U : Nat -> Nat),
    (forall (k n : Nat), Q k n -> R k <= n) ->
    (forall (k n : Nat), Q k n -> n <= U k) ->
    (exists k : Nat, U k < R k) ->
    ¬ exists n : Nat, forall k : Nat, Q k n := by
  intro Q R U hlow hup hex hsingle
  obtain ⟨k, hk⟩ := hex
  have hle := nd_single_imp_intervals_nonempty042 Q R U hlow hup hsingle k
  omega

/-- Lean 042 (H4): the R_nd dichotomy -- a monotone sequence of
    non-descending realizers either collapses to one integer
    realizing every prefix, or is unbounded. -/
theorem nd_unbounded_or_single042 : forall (Q : Nat -> Nat -> Prop),
    (forall (n k : Nat), Q (k + 1) n -> Q k n) ->
    forall (f : Nat -> Nat),
    (forall k : Nat, Q k (f k)) ->
    (forall i j : Nat, i <= j -> f i <= f j) ->
    (exists n : Nat, forall k : Nat, Q k n) \/
    (forall B : Nat, exists k : Nat, B < f k) :=
  fun Q hnest f hreal hmono =>
    irr_unbounded_or_single041 Q hnest f hreal hmono

/-- Lean 042 (H5): one empty dual-bound interval forces every
    monotone sequence of non-descending realizers to be
    unbounded -- the bounded case of the dichotomy would be a
    single realizer, which H3 excludes. -/
theorem nd_empty_imp_unbounded042 : forall (Q : Nat -> Nat -> Prop)
    (R U : Nat -> Nat),
    (forall (n k : Nat), Q (k + 1) n -> Q k n) ->
    (forall (k n : Nat), Q k n -> R k <= n) ->
    (forall (k n : Nat), Q k n -> n <= U k) ->
    (exists k : Nat, U k < R k) ->
    forall (f : Nat -> Nat),
    (forall k : Nat, Q k (f k)) ->
    (forall i j : Nat, i <= j -> f i <= f j) ->
    forall B : Nat, exists k : Nat, B < f k :=
  fun Q R U hnest hlow hup hex f hreal hmono =>
    irr_no_single_imp_unbounded041 Q hnest f hreal hmono
      (nd_empty_imp_no_single042 Q R U hlow hup hex)


/- Lean 043: empty dual-bound intervals PERSIST under extension
    (directive sections 8, 9 and 13 "040 onward", strengthened
    descent arguments -- interval-emptying along extensions).
    Lean 042 joined R_nd with the dual bound at a single prefix.
    Here the interval dynamics along an extending prefix sequence
    are formalized: R is nondecreasing under extension (Lean 027/032
    minimality) and U is nonincreasing under extension (Lean 036/037:
    U is a minimum over a growing set of prefix bounds). Given only
    those two monotonicity properties, proved:
    (I1) intervals nest: for k <= j, R k <= R j and U j <= U k;
    (I2) emptiness persists pointwise: U k < R k at some k implies
         U j < R j at every later j >= k;
    (I3) emptiness persists existentially: one empty interval gives
         an empty interval at every later stage;
    (I4) one empty interval excludes a single non-descending
         realizer of every later-extended sequence as well (via
         Lean 042 H3 applied at the persisted stage);
    (I5) one empty interval forces every monotone sequence of
         non-descending realizers unbounded, with the witness stage
         taken at any prescribed later stage (via Lean 042 H5).
    Honest scope: persistence says an exclusion, once obtained, is
    never lost by extending the prefix; it does NOT show an empty
    interval is ever reached for a given non-descending sequence --
    that remains the open descent problem. -/

/-- Lean 043 (I1): dual-bound intervals nest under extension. -/
theorem interval_nests043 : forall (R U : Nat -> Nat),
    (forall i j : Nat, i <= j -> R i <= R j) ->
    (forall i j : Nat, i <= j -> U j <= U i) ->
    forall k j : Nat, k <= j -> R k <= R j /\ U j <= U k :=
  fun R U hR hU k j hkj => ⟨hR k j hkj, hU k j hkj⟩

/-- Lean 043 (I2): an empty interval stays empty at every later
    stage. -/
theorem empty_persists043 : forall (R U : Nat -> Nat),
    (forall i j : Nat, i <= j -> R i <= R j) ->
    (forall i j : Nat, i <= j -> U j <= U i) ->
    forall k j : Nat, k <= j -> U k < R k -> U j < R j := by
  intro R U hR hU k j hkj hempty
  have h1 := hR k j hkj
  have h2 := hU k j hkj
  omega

/-- Lean 043 (I3): one empty interval yields empty intervals at
    arbitrarily late stages: past any prescribed j there is a
    stage m >= j whose interval is empty. -/
theorem empty_persists_later043 : forall (R U : Nat -> Nat),
    (forall i j : Nat, i <= j -> R i <= R j) ->
    (forall i j : Nat, i <= j -> U j <= U i) ->
    (exists k : Nat, U k < R k) ->
    forall j : Nat, exists m : Nat, j <= m /\ U m < R m := by
  intro R U hR hU hex j
  obtain ⟨k, hk⟩ := hex
  exact ⟨k + j, by omega,
    empty_persists043 R U hR hU k (k + j) (by omega) hk⟩

/-- Lean 043 (I4): a persisted empty interval excludes a single
    non-descending realizer, at any prescribed later stage. -/
theorem empty_persists_no_single043 : forall (Q : Nat -> Nat -> Prop)
    (R U : Nat -> Nat),
    (forall i j : Nat, i <= j -> R i <= R j) ->
    (forall i j : Nat, i <= j -> U j <= U i) ->
    (forall (k n : Nat), Q k n -> R k <= n) ->
    (forall (k n : Nat), Q k n -> n <= U k) ->
    forall k j : Nat, k <= j -> U k < R k ->
    ¬ exists n : Nat, forall t : Nat, Q t n := by
  intro Q R U hR hU hlow hup k j hkj hempty
  have hpersist := empty_persists043 R U hR hU k j hkj hempty
  exact nd_empty_imp_no_single042 Q R U hlow hup ⟨j, hpersist⟩

/-- Lean 043 (I5): a persisted empty interval forces every
    monotone sequence of non-descending realizers unbounded. -/
theorem empty_persists_unbounded043 : forall (Q : Nat -> Nat -> Prop)
    (R U : Nat -> Nat),
    (forall (n k : Nat), Q (k + 1) n -> Q k n) ->
    (forall i j : Nat, i <= j -> R i <= R j) ->
    (forall i j : Nat, i <= j -> U j <= U i) ->
    (forall (k n : Nat), Q k n -> R k <= n) ->
    (forall (k n : Nat), Q k n -> n <= U k) ->
    forall k j : Nat, k <= j -> U k < R k ->
    forall (f : Nat -> Nat),
    (forall t : Nat, Q t (f t)) ->
    (forall i j : Nat, i <= j -> f i <= f j) ->
    forall B : Nat, exists t : Nat, B < f t := by
  intro Q R U hnest hR hU hlow hup k j hkj hempty f hreal hmono
  have hpersist := empty_persists043 R U hR hU k j hkj hempty
  exact nd_empty_imp_unbounded042 Q R U hnest hlow hup ⟨j, hpersist⟩ f hreal hmono


/- Lean 044: cumulative lift representation and growth bounds
    (directive sections 4 and 6, and section 13 "040 onward":
    R(W_k) growth as a named object). Directive section 4 asks for
    the cumulative representation of the minimum realizer in terms
    of the per-step lift coefficients q_i and moduli M_i, and for
    the strict-lift lower bound R(W_{k+1}) - R(W_k) >= M_k. Here,
    for abstract sequences R, S, q, M linked only by the section-3
    extension recurrence R(i+1) = R i + q i * M i and its
    cumulative companion S(i+1) = S i + q i * M i with S 0 the
    typed initial condition (value 0 in the code layer, exempt):
    (J0) a product bound: 1 <= a and 1 <= b give b <= a * b and
         1 <= a * b (the arithmetic fact behind every lift bound);
    (J1) the cumulative representation: R k = R 0 + S k for all k;
    (J2) if every lift is strict (q i >= 1) and every modulus is
         positive (M i >= 1), then S k >= k for all k;
    (J3) hence under all-strict lifts R k >= R 0 + k: minimum
         realizers grow at least linearly along any prefix whose
         every extension strictly lifts;
    (J4) the single-step strict-lift bound of section 4:
         R k + M k <= R (k+1) whenever step k strictly lifts.
    The second half treats the concrete all-ones family, whose
    genuine minimum realizers g_k satisfy g 0 = 1 and
    g(k+1) = 2 * g k + 1 (values 1, 3, 7, 15, ...; the closed form
    g_k = 2^(k+1) - 1 and the recurrence are verified
    computationally in data/growth_044_summary.json):
    (J5) every g k is positive;
    (J6) each step grows by at least 2;
    (J7) the linear lower bound g k >= 2 * k + 1;
    (J8) hence the all-ones minimum realizers are unbounded.
    Honest scope: J3 is a conditional growth rate -- it does NOT
    show every extension of a non-descending sequence strictly
    lifts, which remains the open descent problem in cumulative
    form. J5-J8 concern one concrete expanding family only. -/

/-- Lean 044 (J0): product bounds used by the lift estimates. -/
theorem prod_bounds044 : forall a b : Nat, 1 <= a -> 1 <= b ->
    b <= a * b /\ 1 <= a * b := by
  intro a b ha hb
  obtain ⟨c, hc⟩ := Nat.exists_eq_add_of_le ha
  have hmul : a * b = b + c * b := by rw [hc, Nat.add_mul, Nat.one_mul]
  omega

/-- Lean 044 (J1): the cumulative representation of section 4:
    R k = R 0 + S k, where S accumulates the lift terms
    q i * M i. -/
theorem cum_rep044 : forall (R S q M : Nat -> Nat),
    S 0 = 0 ->
    (forall i : Nat, R (i + 1) = R i + q i * M i) ->
    (forall i : Nat, S (i + 1) = S i + q i * M i) ->
    forall k : Nat, R k = R 0 + S k := by
  intro R S q M hS0 hR hS k
  induction k with
  | zero => omega
  | succ k ih =>
    have hr := hR k
    have hs := hS k
    omega

/-- Lean 044 (J2): under all-strict lifts and positive moduli,
    the cumulative lift sum grows at least linearly: S k >= k. -/
theorem cum_ge044 : forall (S q M : Nat -> Nat),
    S 0 = 0 ->
    (forall i : Nat, S (i + 1) = S i + q i * M i) ->
    (forall i : Nat, 1 <= q i) ->
    (forall i : Nat, 1 <= M i) ->
    forall k : Nat, k <= S k := by
  intro S q M hS0 hS hq hM k
  induction k with
  | zero => omega
  | succ k ih =>
    have hs := hS k
    have hp := (prod_bounds044 (q k) (M k) (hq k) (hM k)).2
    omega

/-- Lean 044 (J3): under all-strict lifts, minimum realizers grow
    at least linearly: R k >= R 0 + k. -/
theorem cum_growth044 : forall (R S q M : Nat -> Nat),
    S 0 = 0 ->
    (forall i : Nat, R (i + 1) = R i + q i * M i) ->
    (forall i : Nat, S (i + 1) = S i + q i * M i) ->
    (forall i : Nat, 1 <= q i) ->
    (forall i : Nat, 1 <= M i) ->
    forall k : Nat, R 0 + k <= R k := by
  intro R S q M hS0 hR hS hq hM k
  have hrep := cum_rep044 R S q M hS0 hR hS k
  have hge := cum_ge044 S q M hS0 hS hq hM k
  omega

/-- Lean 044 (J4): the single-step strict-lift bound of
    section 4: a strict lift at step k raises the minimum
    realizer by at least the current modulus M k. -/
theorem strict_lift_bound044 : forall (R q M : Nat -> Nat),
    (forall i : Nat, R (i + 1) = R i + q i * M i) ->
    forall k : Nat, 1 <= q k -> 1 <= M k -> R k + M k <= R (k + 1) := by
  intro R q M hR k hq hM
  have hr := hR k
  have hp := (prod_bounds044 (q k) (M k) hq hM).1
  omega

/-- Lean 044 (J5): the all-ones realizer sequence (g 0 = 1,
    g(k+1) = 2 * g k + 1) is everywhere positive. -/
theorem ones_pos044 : forall (f : Nat -> Nat),
    f 0 = 1 ->
    (forall k : Nat, f (k + 1) = 2 * f k + 1) ->
    forall k : Nat, 1 <= f k := by
  intro f hf0 hf k
  induction k with
  | zero => omega
  | succ k ih =>
    have h := hf k
    omega

/-- Lean 044 (J6): each all-ones step grows by at least 2. -/
theorem ones_step_growth044 : forall (f : Nat -> Nat),
    f 0 = 1 ->
    (forall k : Nat, f (k + 1) = 2 * f k + 1) ->
    forall k : Nat, f k + 2 <= f (k + 1) := by
  intro f hf0 hf k
  have hpos := ones_pos044 f hf0 hf k
  have h := hf k
  omega

/-- Lean 044 (J7): the all-ones linear lower bound
    g k >= 2 * k + 1. -/
theorem ones_lb044 : forall (f : Nat -> Nat),
    f 0 = 1 ->
    (forall k : Nat, f (k + 1) = 2 * f k + 1) ->
    forall k : Nat, 2 * k + 1 <= f k := by
  intro f hf0 hf k
  induction k with
  | zero => omega
  | succ k ih =>
    have hstep := ones_step_growth044 f hf0 hf k
    omega

/-- Lean 044 (J8): the all-ones minimum realizers are unbounded:
    past any bound B some prefix length has realizer above B. -/
theorem ones_unbounded044 : forall (f : Nat -> Nat),
    f 0 = 1 ->
    (forall k : Nat, f (k + 1) = 2 * f k + 1) ->
    forall B : Nat, exists k : Nat, B < f k := by
  intro f hf0 hf B
  exact ⟨B, by have h := ones_lb044 f hf0 hf B; omega⟩
end CollatzLab

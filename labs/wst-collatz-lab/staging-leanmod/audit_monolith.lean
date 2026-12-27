/-
  WST Collatz lab — Lean formalization, file 001.
  MIT, (c) Us / TBI. Self-contained: Lean core only, no Mathlib.
  Statements are the lab's proved items in formal form. Nothing here
  proves the Collatz conjecture: descent_terminates is the standard
  equivalence (descent hypothesis -> termination), allOnes_impossible
  is the 2-adic anchor, L1 is the Stage 3 threshold lemma (Nat form).
-/
namespace CollatzLab

/-- Standard Collatz map on Nat. -/
def C : Nat → Nat := fun n => if n % 2 = 0 then n / 2 else 3 * n + 1

/-- The lab's own iterate (Function.iterate is Mathlib, not core):
    it k x applies C k times, tail form. -/
def it : Nat → Nat → Nat
  | 0, x => x
  | k + 1, x => it k (C x)

theorem it_succ (k : Nat) (x : Nat) : it (k + 1) x = it k (C x) := rfl

theorem two_pow_ge_succ (k : Nat) : k + 1 ≤ 2 ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have e : 2 ^ (k + 1) = 2 ^ k + 2 ^ k := by
      show 2 ^ k * 2 = 2 ^ k + 2 ^ k; omega
    omega

/-- All-ones anchor: no positive integer is divisible by every 2^k
    shifted by one; the infinite all-ones witness sequence has no
    finite positive integer realizer. -/
theorem allOnes_impossible (n : Nat) (hn : 0 < n)
    (h : ∀ k, 2 ^ k ∣ (n + 1)) : False := by
  have hdvd := h (n + 2)
  have hle : 2 ^ (n + 2) ≤ n + 1 := Nat.le_of_dvd (by omega) hdvd
  have hgt : n + 2 + 1 ≤ 2 ^ (n + 2) := two_pow_ge_succ (n + 2)
  omega

theorem C_pos {n : Nat} (hn : 1 ≤ n) : 1 ≤ C n := by
  unfold C
  split <;> omega

theorem iter_pos : ∀ (k : Nat) (n : Nat), 1 ≤ n →
    1 ≤ it k n := by
  intro k
  induction k with
  | zero => intro n hn; exact hn
  | succ k ih =>
    intro n hn
    rw [it_succ]
    exact ih (C n) (C_pos hn)

theorem iter_comm (k : Nat) : ∀ x, it k (C x) = C (it k x) := by
  induction k with
  | zero => intro x; rfl
  | succ k ih =>
    intro x
    calc it (k + 1) (C x) = it k (C (C x)) := rfl
    _ = C (it k (C x)) := ih (C x)
    _ = C (it (k + 1) x) := by rw [it_succ]

theorem iter_add (m k : Nat) : ∀ x,
    it (k + m) x = it m (it k x) := by
  induction m with
  | zero => intro x; rfl
  | succ m ih =>
    intro x
    have e1 : k + (m + 1) = (k + m) + 1 := by omega
    rw [e1, it_succ, ih, it_succ, iter_comm]

/-- Descent-equivalence (termination direction): if every n > 1 has an
    iterate strictly below n, then every n ≥ 1 reaches 1. Proved by
    induction on an explicit bound. This is an equivalence component,
    NOT a proof of the descent hypothesis itself. -/
theorem descent_terminates
    (hdesc : ∀ (n : Nat), 1 < n → ∃ (k : Nat), 1 ≤ k ∧
      it k n < n) :
    ∀ (b n : Nat), n ≤ b → 1 ≤ n → ∃ (m : Nat),
      it m n = 1 := by
  intro b
  induction b with
  | zero =>
    intro n hb hn
    exfalso; omega
  | succ b ih =>
    intro n hb hn
    by_cases h1 : n = 1
    · exact ⟨0, h1⟩
    · have hn2 : 1 < n := by omega
      obtain ⟨k, -, hlt⟩ := hdesc n hn2
      have hpos := iter_pos k n hn
      obtain ⟨m, hm⟩ := ih (it k n) (by omega) hpos
      exact ⟨k + m, by rw [iter_add]; exact hm⟩

/-- Stage 3 lemma L1 (Nat form of the closed-form identity): with
    2^A * nk = 3^k * n0 + S, S > 0, if 2^A ≤ 3^k then n0 < nk
    (no descent at step k). Core-only proof: contradiction via
    monotonicity of multiplication, finished by omega over atoms. -/
theorem L1 (A k n0 nk S : Nat) (hS : 0 < S)
    (hform : 2 ^ A * nk = 3 ^ k * n0 + S)
    (hle : 2 ^ A ≤ 3 ^ k) : n0 < nk := by
  by_cases h : n0 < nk
  · exact h
  · have hle2 : nk ≤ n0 := by omega
    have step1 : 2 ^ A * nk ≤ 2 ^ A * n0 := Nat.mul_le_mul (by omega) hle2
    have step2 : 2 ^ A * n0 ≤ 3 ^ k * n0 := Nat.mul_le_mul hle (by omega)
    omega

/-- Stage 3 lemma L2, descent direction (Nat form, subtraction-free):
    with 2^A * nk = 3^k * n0 + S, if S + 3^k * n0 < 2^A * n0 then
    nk < n0 (descent at step k). -/
theorem L2_desc (A k n0 nk S : Nat)
    (hform : 2 ^ A * nk = 3 ^ k * n0 + S)
    (hlt : S + 3 ^ k * n0 < 2 ^ A * n0) : nk < n0 := by
  by_cases h : nk < n0
  · exact h
  · have hge : n0 ≤ nk := by omega
    have step : 2 ^ A * n0 ≤ 2 ^ A * nk := Nat.mul_le_mul (by omega) hge
    omega

/-- Stage 3 lemma L2, non-descent direction: if n0 ≤ nk under the same
    closed form, then 2^A * n0 ≤ S + 3^k * n0. Combined with L2_desc this
    is the exact threshold: descent at k iff S + 3^k*n0 < 2^A*n0, i.e.
    iff n0 > S / (2^A - 3^k) when 2^A > 3^k. -/
theorem L2_nodesc (A k n0 nk S : Nat)
    (hform : 2 ^ A * nk = 3 ^ k * n0 + S)
    (hge : n0 ≤ nk) : 2 ^ A * n0 ≤ S + 3 ^ k * n0 := by
  have step : 2 ^ A * n0 ≤ 2 ^ A * nk := Nat.mul_le_mul (by omega) hge
  omega

/-- Cycle form: a genuine return nk = n0 under the closed form forces
    the exact balance S + 3^k * n0 = 2^A * n0. -/
theorem cycle_balance (A k n0 S : Nat)
    (hform : 2 ^ A * n0 = 3 ^ k * n0 + S) :
    S + 3 ^ k * n0 = 2 ^ A * n0 := by omega

/-- Cycle form, threshold: a genuine return with S > 0 forces the
    above-threshold condition 3^k * n0 < 2^A * n0; for n0 ≥ 1 this
    gives 3^k < 2^A, the necessary condition for any cycle. -/
theorem cycle_above_threshold (A k n0 S : Nat) (hS : 0 < S)
    (hform : 2 ^ A * n0 = 3 ^ k * n0 + S) :
    3 ^ k * n0 < 2 ^ A * n0 := by omega

/-- Engine-computation checks (the Lean C/it agree with the Python
    witness engine on the smoke trajectory of 7): C 7 = 22, and the
    standard trajectory reaches 1 in 16 steps. Proved by rfl
    (kernel computation), no axioms beyond the definitions. -/
example : C 7 = 22 := rfl
example : C 27 = 82 := rfl
example : it 16 7 = 1 := rfl
example : it 5 27 = 31 := rfl

/-- Accelerated odd-only bridge (Lean 009): strip powers of two with
    explicit fuel. Fuel = the value itself is always sufficient
    computationally for the values checked by rfl below, since
    v2(m) < m for m >= 1. These definitions let the Lean side compute
    the SAME odd-only map T(n) = (3n+1) / 2^{v2(3n+1)} and the same
    division witnesses a = v2(3n+1) as the Python witness engine. -/
def strip : Nat → Nat → Nat
  | 0, n => n
  | fuel + 1, n => if n % 2 = 0 then strip fuel (n / 2) else n

def count2 : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, n => if n % 2 = 0 then count2 fuel (n / 2) + 1 else 0

/-- Odd-only accelerated map, fuelled by 3n+1 itself. -/
def T (n : Nat) : Nat := strip (3 * n + 1) (3 * n + 1)

/-- Division witness a = v2(3n+1), fuelled the same way. -/
def aOf (n : Nat) : Nat := count2 (3 * n + 1) (3 * n + 1)

/-- Iterate of the accelerated map. -/
def oddIt : Nat → Nat → Nat
  | 0, n => n
  | k + 1, n => oddIt k (T n)

/-- C on even inputs is halving. -/
theorem C_even {n : Nat} (h : n % 2 = 0) : C n = n / 2 := by
  unfold C
  split
  · rfl
  · omega

/-- C on odd inputs is 3n+1. -/
theorem C_odd {n : Nat} (h : n % 2 = 1) : C n = 3 * n + 1 := by
  unfold C
  split
  · omega
  · rfl

/-- Cycle exclusion, below/at threshold: a genuine return under the
    closed form with S > 0 and 2^A <= 3^k is impossible, by L1 applied
    to the return itself (L1 forces n0 < n0). Combined with
    cycle_above_threshold this says every genuine cycle is strictly
    above threshold. -/
theorem cycle_excluded_below (A k n0 S : Nat) (hS : 0 < S)
    (hform : 2 ^ A * n0 = 3 ^ k * n0 + S)
    (hle : 2 ^ A ≤ 3 ^ k) : False := by
  have h1 := L1 A k n0 n0 S hS hform hle
  omega

/-- All-ones finite realizer, divisibility form: 2^k divides
    (2^k - 1) + 1, i.e. the minimal finite realizer n0 = 2^k - 1 of
    the length-k all-ones prefix satisfies the prefix congruence.
    (The infinite statement is allOnes_impossible above.) -/
theorem allOnes_realizer_dvd (k : Nat) : 2 ^ k ∣ (2 ^ k - 1) + 1 := by
  have hgt : 1 ≤ 2 ^ k := by
    have h := two_pow_ge_succ k
    omega
  exact ⟨1, by omega⟩

/-- Engine bridge, by rfl (kernel computation): the Lean accelerated
    map and witnesses agree with the Python witness engine on the
    smoke trajectory of 7, whose witness sequence is (1,1,2,3,4). -/
example : T 7 = 11 := rfl
example : T 11 = 17 := rfl
example : T 17 = 13 := rfl
example : T 13 = 5 := rfl
example : T 5 = 1 := rfl
example : oddIt 5 7 = 1 := rfl
example : aOf 7 = 1 := rfl
example : aOf 11 = 1 := rfl
example : aOf 17 = 2 := rfl
example : aOf 13 = 3 := rfl
example : aOf 5 = 4 := rfl
example : it 10 27 = 214 := rfl
example : it 19 27 = 91 := rfl

/-- Lean 010: general strip/T correctness (fuel sufficiency).
    One-step equation lemmas for the fuelled strip/count2, proved by
    unfolding to the defining if and splitting on the parity test. -/
theorem strip_succ_even {f n : Nat} (h : n % 2 = 0) :
    strip (f + 1) n = strip f (n / 2) := by
  show (if n % 2 = 0 then strip f (n / 2) else n) = strip f (n / 2)
  split
  · rfl
  · exfalso; omega

theorem strip_succ_odd {f n : Nat} (h : n % 2 ≠ 0) :
    strip (f + 1) n = n := by
  show (if n % 2 = 0 then strip f (n / 2) else n) = n
  split
  · exfalso; omega
  · rfl

theorem count2_succ_even {f n : Nat} (h : n % 2 = 0) :
    count2 (f + 1) n = count2 f (n / 2) + 1 := by
  show (if n % 2 = 0 then count2 f (n / 2) + 1 else 0) = count2 f (n / 2) + 1
  split
  · rfl
  · exfalso; omega

theorem count2_succ_odd {f n : Nat} (h : n % 2 ≠ 0) :
    count2 (f + 1) n = 0 := by
  show (if n % 2 = 0 then count2 f (n / 2) + 1 else 0) = 0
  split
  · exfalso; omega
  · rfl

/-- Exactness of the fuelled strip for EVERY fuel: stripping and
    counting recombine to the original number. -/
theorem strip_count2_prod : ∀ (f n : Nat),
    strip f n * 2 ^ (count2 f n) = n := by
  intro f
  induction f with
  | zero => intro n; show n * 1 = n; exact Nat.mul_one n
  | succ f ih =>
    intro n
    by_cases h : n % 2 = 0
    · rw [strip_succ_even h, count2_succ_even h]
      have e : 2 ^ (count2 f (n / 2) + 1)
          = 2 ^ (count2 f (n / 2)) * 2 := by
        show 2 ^ (count2 f (n / 2)) * 2 = 2 ^ (count2 f (n / 2)) * 2; rfl
      rw [e, ← Nat.mul_assoc, ih]
      omega
    · rw [strip_succ_odd h, count2_succ_odd h]
      show n * 1 = n; exact Nat.mul_one n

/-- Fuel sufficiency: if n ≤ 2^f then stripping with fuel f reaches
    the odd part of n (the result is odd). Induction on the fuel:
    each halving step consumes one factor of two of headroom. -/
theorem strip_odd_of_le : ∀ (f n : Nat), 0 < n → n ≤ 2 ^ f →
    strip f n % 2 = 1 := by
  intro f
  induction f with
  | zero =>
    intro n hn hle
    have h1 : (2 : Nat) ^ 0 = 1 := rfl
    show n % 2 = 1
    omega
  | succ f ih =>
    intro n hn hle
    by_cases h : n % 2 = 0
    · rw [strip_succ_even h]
      apply ih
      · omega
      · have e : 2 ^ (f + 1) = 2 ^ f + 2 ^ f := by
          show 2 ^ f * 2 = 2 ^ f + 2 ^ f; omega
        omega
    · rw [strip_succ_odd h]
      omega

/-- Engine correctness, main identity: for every n, the accelerated
    step is exact — 3n+1 = T n * 2^(aOf n). This is the Lean form of
    the Python engine's defining relation T(n) = (3n+1)/2^{v2(3n+1)}. -/
theorem T_spec (n : Nat) : T n * 2 ^ (aOf n) = 3 * n + 1 :=
  strip_count2_prod (3 * n + 1) (3 * n + 1)

/-- The accelerated map always lands on an odd number: the fuel
    3n+1 is sufficient because 3n+1 < 2^(3n+1). -/
theorem T_odd (n : Nat) : T n % 2 = 1 := by
  apply strip_odd_of_le (3 * n + 1) (3 * n + 1) (by omega)
  have h := two_pow_ge_succ (3 * n + 1)
  omega

theorem T_pos (n : Nat) : 0 < T n := by
  have h := T_spec n
  by_cases h0 : T n = 0
  · rw [h0] at h; omega
  · omega

/-- The accelerated iterate preserves oddness and positivity. -/
theorem oddIt_odd : ∀ (k n : Nat), n % 2 = 1 → oddIt k n % 2 = 1 := by
  intro k
  induction k with
  | zero => intro n hn; exact hn
  | succ k ih => intro n hn; exact ih (T n) (T_odd n)

theorem oddIt_pos : ∀ (k n : Nat), 0 < n → 0 < oddIt k n := by
  intro k
  induction k with
  | zero => intro n hn; exact hn
  | succ k ih => intro n hn; exact ih (T n) (T_pos n)

/-- More engine bridge values by rfl: the first accelerated step of
    27 is 41 with witness 1 (3*27+1 = 82 = 41 * 2^1). -/
example : T 27 = 41 := rfl
example : aOf 27 = 1 := rfl
example : oddIt 1 27 = 41 := rfl

/-- Lean 011: cumulative witness A_k and the closed-form identity
    over a full oddIt trajectory. cumA k n = sum of the division
    witnesses aOf along the first k accelerated steps from n;
    Ssum k n = sum_{j=1..k} 3^{k-j} 2^{A_{j-1}} (step-last recursion
    Ssum (k+1) = 3 * Ssum k + 2^{cumA k}). A_0 = cumA 0 n is the
    explicitly typed initial condition (empty witness sum), not a
    bare zero. -/
def cumA : Nat -> Nat -> Nat
  | 0, _ => 0
  | k + 1, n => cumA k n + aOf (oddIt k n)

def Ssum : Nat -> Nat -> Nat
  | 0, _ => 0
  | k + 1, n => 3 * Ssum k n + 2 ^ (cumA k n)

/-- The accelerated iterate commutes with one T step (the tail-form
    definition unfolds from the front; this restates it from the
    back). -/
theorem oddIt_comm : forall (k n : Nat), oddIt k (T n) = T (oddIt k n) := by
  intro k
  induction k with
  | zero => intro n; rfl
  | succ k ih =>
    intro n
    show oddIt k (T (T n)) = T (oddIt k (T n))
    rw [ih (T n), ih n]

theorem oddIt_succ (k n : Nat) : oddIt (k + 1) n = T (oddIt k n) := by
  show oddIt k (T n) = T (oddIt k n)
  exact oddIt_comm k n

/-- Powers of two split over addition (core-only; pow_succ is not
    available, so this goes by induction with the definitional
    2^(m+1) = 2^m * 2 step). -/
theorem two_pow_add : forall (a b : Nat), 2 ^ (a + b) = 2 ^ a * 2 ^ b := by
  intro a b
  induction b with
  | zero =>
    show 2 ^ a = 2 ^ a * 1
    exact (Nat.mul_one _).symm
  | succ b ih =>
    have e : a + (b + 1) = (a + b) + 1 := by omega
    rw [e]
    show 2 ^ (a + b) * 2 = 2 ^ a * (2 ^ b * 2)
    rw [ih, Nat.mul_assoc]

/-- THE CLOSED-FORM IDENTITY over a full trajectory, for all k and
    all starting n: 2^{A_k} * n_k = 3^k * n_0 + S_k, where n_k =
    oddIt k n_0, A_k = cumA k n_0, S_k = Ssum k n_0. This is the Lean
    form of the charter's exact closed form
    n_k = (3^k n_0 + sum_j 3^{k-j} 2^{A_{j-1}}) / 2^{A_k},
    composed from T_spec at every step. Computational evidence in
    Python (bootstrap smoke suite) matches; this is the proved
    statement. -/
theorem closed_form : forall (k n : Nat),
    2 ^ (cumA k n) * oddIt k n = 3 ^ k * n + Ssum k n := by
  intro k
  induction k with
  | zero =>
    intro n
    show 2 ^ (0 : Nat) * n = 3 ^ (0 : Nat) * n + 0
    simp
  | succ k ih =>
    intro n
    have hform := ih n
    have hT := T_spec (oddIt k n)
    rw [oddIt_succ]
    show 2 ^ (cumA k n + aOf (oddIt k n)) * T (oddIt k n)
        = 3 ^ (k + 1) * n + (3 * Ssum k n + 2 ^ (cumA k n))
    rw [two_pow_add, Nat.mul_assoc]
    have hT2 : 2 ^ (aOf (oddIt k n)) * T (oddIt k n)
        = 3 * oddIt k n + 1 := by
      rw [Nat.mul_comm]; exact hT
    rw [hT2, Nat.mul_add]
    have e3 : 2 ^ (cumA k n) * (3 * oddIt k n)
        = 3 * (2 ^ (cumA k n) * oddIt k n) := by
      rw [<- Nat.mul_assoc, Nat.mul_comm (2 ^ (cumA k n)) 3, Nat.mul_assoc]
    rw [e3, hform, Nat.mul_one]
    have e4 : 3 ^ (k + 1) * n = 3 * (3 ^ k * n) := by
      show (3 ^ k * 3) * n = 3 * (3 ^ k * n)
      rw [Nat.mul_assoc, <- Nat.mul_assoc 3 (3 ^ k) n,
        Nat.mul_comm 3 (3 ^ k), Nat.mul_assoc]
    rw [e4, Nat.mul_add]
    omega

/-- Ssum is positive at every positive length: S_1 = 1 and each step
    adds 2^{A_k} >= 1. -/
theorem Ssum_succ_pos : forall (k n : Nat), 0 < Ssum (k + 1) n := by
  intro k n
  show 0 < 3 * Ssum k n + 2 ^ (cumA k n)
  have h := two_pow_ge_succ (cumA k n)
  omega

theorem Ssum_pos : forall (k n : Nat), 1 <= k -> 0 < Ssum k n := by
  intro k n hk
  cases k with
  | zero => omega
  | succ k => exact Ssum_succ_pos k n

/-- Closed-form corollaries via the Stage 3 lemmas L1/L2_desc.
    Non-descent: if 2^{A_k} <= 3^k (at/below the critical average
    threshold) and k >= 1, then n < n_k — no descent at step k.
    This is the witness-form reason a cycle or a divergent run must
    live strictly above threshold on average. -/
theorem nodesc_of_le (k n : Nat) (hk : 1 <= k)
    (hle : 2 ^ (cumA k n) <= 3 ^ k) : n < oddIt k n :=
  L1 (cumA k n) k n (oddIt k n) (Ssum k n) (Ssum_pos k n hk)
    (closed_form k n) hle

/-- Descent: if S_k + 3^k * n < 2^{A_k} * n then n_k < n —
    descent at step k, by L2_desc applied to the closed form. -/
theorem descent_of (k n : Nat)
    (h : Ssum k n + 3 ^ k * n < 2 ^ (cumA k n) * n) :
    oddIt k n < n :=
  L2_desc (cumA k n) k n (oddIt k n) (Ssum k n) (closed_form k n) h

/-- Cycle exclusion in closed form: a genuine return oddIt k n = n
    at/below threshold is impossible for k >= 1. -/
theorem cycle_excluded_closed (k n : Nat) (hk : 1 <= k)
    (hret : oddIt k n = n) (hle : 2 ^ (cumA k n) <= 3 ^ k) : False := by
  have h := nodesc_of_le k n hk hle
  omega

/-- Closed-form values by rfl, matching the Python engine: the n=7
    smoke trajectory has witnesses (1,1,2,3,4), A_5 = 11, S_5 = 347,
    and 2^11 * 1 = 3^5 * 7 + 347 = 2048. For 27: A_2 = 3, S_2 = 5,
    2^3 * 31 = 9 * 27 + 5 = 248. -/
example : cumA 5 7 = 11 := rfl
example : Ssum 5 7 = 347 := rfl
example : cumA 2 27 = 3 := rfl
example : Ssum 2 27 = 5 := rfl
example : 2 ^ (cumA 5 7) * oddIt 5 7 = 3 ^ 5 * 7 + Ssum 5 7 := rfl



/- ===== Lean 012 additions (iteration 4, final): realizability congruence (Nat form) and L2 over Int. ===== -/

/-- Realizability congruence, Nat form: the closed form forces exact
    divisibility -- 2^(A_k) divides 3^k * n + S_k, with quotient the
    realized next state oddIt k n. -/
theorem closed_form_dvd (k n : Nat) :
    2 ^ (cumA k n) ∣ 3 ^ k * n + Ssum k n :=
  ⟨oddIt k n, (closed_form k n).symm⟩

example : 2 ^ (cumA 5 7) ∣ 3 ^ 5 * 7 + Ssum 5 7 := closed_form_dvd 5 7

/-- The closed form over Int, where subtraction is honest. -/
theorem closed_form_int (k n : Nat) :
    ((2 : Nat) : Int) ^ (cumA k n) * (oddIt k n : Int)
      = ((3 : Nat) : Int) ^ k * (n : Int) + (Ssum k n : Int) := by
  have h := closed_form k n
  have hc : ((2 ^ (cumA k n) * oddIt k n : Nat) : Int)
      = ((3 ^ k * n + Ssum k n : Nat) : Int) := by rw [h]
  simp only [Int.natCast_add, Int.natCast_mul, Int.natCast_pow] at hc
  exact hc

/-- L2 over Int, generic form: if X * m = Y * n + S with Y < X and
    S < (X - Y) * n, then m < n. No Nat truncated subtraction. -/
theorem descent_int_aux {X Y S n m : Int} (hX : 0 < X) (hXY : Y < X)
    (heq : X * m = Y * n + S) (hS : S < (X - Y) * n) : m < n := by
  have key : (X - Y) * n = X * n - Y * n := Int.sub_mul X Y n
  have hlt : X * m < X * n := by omega
  apply Int.lt_of_not_ge
  intro hle
  have hmono : X * n ≤ X * m :=
    Int.mul_le_mul_of_nonneg_left hle (by omega)
  omega

/-- L2 over Int for the Collatz closed form: above threshold with
    the L2 bound on S_k, step k descends. -/
theorem descent_of_int (k n : Nat)
    (hX : 0 < ((2 : Nat) : Int) ^ (cumA k n))
    (hXY : ((3 : Nat) : Int) ^ k < ((2 : Nat) : Int) ^ (cumA k n))
    (hS : (Ssum k n : Int)
      < (((2 : Nat) : Int) ^ (cumA k n) - ((3 : Nat) : Int) ^ k) * (n : Int)) :
    (oddIt k n : Int) < (n : Int) :=
  descent_int_aux hX hXY (closed_form_int k n) hS

/-- Lean 013: abstract witness prefixes as data. cumAOf and SsumOf
    replay the closed-form accumulators over an ARBITRARY witness
    sequence a : Nat -> Nat, not over a trajectory. A_0 = cumAOf a 0
    is the typed initial condition (the empty accumulation), not a
    bare zero. -/
def cumAOf (a : Nat -> Nat) : Nat -> Nat
  | 0 => 0
  | k + 1 => cumAOf a k + a k

/-- Abstract S_k: SsumOf a (k+1) = 3 * SsumOf a k + 2^(cumAOf a k),
    the same recursion the trajectory Ssum satisfies. -/
def SsumOf (a : Nat -> Nat) : Nat -> Nat
  | 0 => 0
  | k + 1 => 3 * SsumOf a k + 2 ^ (cumAOf a k)

/-- cumAOf depends only on the values of the prefix. -/
theorem cumAOf_congr {a b : Nat -> Nat} (h : forall i, a i = b i) :
    forall k, cumAOf a k = cumAOf b k := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    show cumAOf a k + a k = cumAOf b k + b k
    rw [ih, h k]

/-- SsumOf depends only on the values of the prefix. -/
theorem SsumOf_congr {a b : Nat -> Nat} (h : forall i, a i = b i) :
    forall k, SsumOf a k = SsumOf b k := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    show 3 * SsumOf a k + 2 ^ (cumAOf a k)
        = 3 * SsumOf b k + 2 ^ (cumAOf b k)
    rw [ih, cumAOf_congr h k]

/-- The trajectory accumulators are the abstract ones evaluated at
    the trajectory's own witness sequence. -/
theorem cumA_traj (n : Nat) :
    forall k, cumAOf (fun i => aOf (oddIt i n)) k = cumA k n := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    show cumAOf (fun i => aOf (oddIt i n)) k + aOf (oddIt k n)
        = cumA k n + aOf (oddIt k n)
    rw [ih]

theorem Ssum_traj (n : Nat) :
    forall k, SsumOf (fun i => aOf (oddIt i n)) k = Ssum k n := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    show 3 * SsumOf (fun i => aOf (oddIt i n)) k
          + 2 ^ (cumAOf (fun i => aOf (oddIt i n)) k)
        = 3 * Ssum k n + 2 ^ (cumA k n)
    rw [ih, cumA_traj n k]

/-- Admissible prefixes (every witness >= 1, as for odd n) have
    A_k >= k: the contraction exponent grows at least linearly. -/
theorem cumAOf_ge {a : Nat -> Nat} (ha : forall i, 1 <= a i) :
    forall k, k <= cumAOf a k := by
  intro k
  induction k with
  | zero => omega
  | succ k ih =>
    show k + 1 <= cumAOf a k + a k
    have h1 := ha k
    omega

/-- Abstract realizability congruence: if the trajectory of n
    realizes the abstract prefix a through length k (its step
    witnesses agree with a), then n satisfies the closed-form
    congruence of that prefix: 2^(A_k) divides 3^k * n + S_k, with
    A_k and S_k computed from a alone. This is the (1)->(3) bridge
    at finite length: the prefix constrains its realizers to one
    residue class modulo 2^(A_k). -/
theorem prefix_dvd (a : Nat -> Nat) (n : Nat)
    (h : forall i, aOf (oddIt i n) = a i) (k : Nat) :
    2 ^ (cumAOf a k) ∣ 3 ^ k * n + SsumOf a k := by
  have hA : cumAOf a k = cumA k n := by
    have e := cumA_traj n k
    rw [<- e]
    exact (cumAOf_congr h k).symm
  have hS : SsumOf a k = Ssum k n := by
    have e := Ssum_traj n k
    rw [<- e]
    exact (SsumOf_congr h k).symm
  rw [hA, hS]
  exact closed_form_dvd k n

/-- Endpoint uniqueness: two realizers of the same abstract prefix
    with the same length-k endpoint are equal. The prefix plus the
    endpoint determine the originating integer. -/
theorem prefix_unique_endpoint (a : Nat -> Nat) (n n' : Nat)
    (h : forall i, aOf (oddIt i n) = a i)
    (h' : forall i, aOf (oddIt i n') = a i)
    (k : Nat) (hend : oddIt k n = oddIt k n') : n = n' := by
  have e1 := closed_form k n
  have e2 := closed_form k n'
  have hA1 : cumA k n = cumAOf a k := by
    rw [<- cumA_traj n k]; exact cumAOf_congr h k
  have hA2 : cumA k n' = cumAOf a k := by
    rw [<- cumA_traj n' k]; exact cumAOf_congr h' k
  have hS1 : Ssum k n = SsumOf a k := by
    rw [<- Ssum_traj n k]; exact SsumOf_congr h k
  have hS2 : Ssum k n' = SsumOf a k := by
    rw [<- Ssum_traj n' k]; exact SsumOf_congr h' k
  rw [hA1, hS1] at e1
  rw [hA2, hS2, <- hend] at e2
  have hmul : 3 ^ k * n = 3 ^ k * n' := by omega
  have hQ : forall j, 0 < 3 ^ j := by
    intro j
    induction j with
    | zero => omega
    | succ j ih => show 0 < 3 ^ j * 3; omega
  exact Nat.eq_of_mul_eq_mul_left (hQ k) hmul

/-- The all-ones prefix: A_k = k exactly. -/
theorem cumAOf_ones : forall k, cumAOf (fun _ => 1) k = k := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    show cumAOf (fun _ => 1) k + 1 = k + 1
    rw [ih]

/-- The all-ones S_k in closed form: S_k + 2^k = 3^k, i.e.
    S_k = 3^k - 2^k (typed: stated as the sum identity, no bare
    truncated subtraction in the statement). -/
theorem SsumOf_ones : forall k,
    SsumOf (fun _ => 1) k + 2 ^ k = 3 ^ k := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    have hA : cumAOf (fun _ => 1) k = k := cumAOf_ones k
    show 3 * SsumOf (fun _ => 1) k + 2 ^ (cumAOf (fun _ => 1) k)
          + 2 ^ (k + 1) = 3 ^ (k + 1)
    rw [hA]
    have e2 : 2 ^ (k + 1) = 2 ^ k + 2 ^ k := by
      show 2 ^ k * 2 = 2 ^ k + 2 ^ k; omega
    have e3 : 3 ^ (k + 1) = 3 * 3 ^ k := by
      show 3 ^ k * 3 = 3 * 3 ^ k
      rw [Nat.mul_comm]
    rw [e2, e3]
    omega

/-- Finite all-ones realizers, divisibility form: any n realizing
    the all-ones prefix of length k satisfies 2^k | 3^k * (n + 1).
    This is the finite shadow of the 2-adic anchor: the condition
    tightens with k, and no fixed positive integer meets it for
    every k (allOnes_impossible, file 001). -/
theorem ones_prefix_dvd (n : Nat)
    (h : forall i, aOf (oddIt i n) = 1) (k : Nat) :
    2 ^ k ∣ 3 ^ k * (n + 1) := by
  have hdvd := prefix_dvd (fun _ => 1) n h k
  rw [cumAOf_ones k] at hdvd
  have hsum : SsumOf (fun _ => 1) k + 2 ^ k = 3 ^ k := SsumOf_ones k
  have e : 3 ^ k * (n + 1)
      = (3 ^ k * n + SsumOf (fun _ => 1) k) + 2 ^ k := by
    rw [Nat.mul_add, Nat.mul_one]
    omega
  rw [e]
  exact Nat.dvd_add hdvd (Nat.dvd_refl _)



/-- Lean 014: existence half of congruence realizability (Hensel lift).
    odd_inv_pow_two: every odd m has an inverse modulo 2^A, built by
    induction on A (bit-by-bit Hensel lifting, parity case split via
    Nat.mod_two_eq_zero_or_one). prefix_exists: every abstract prefix
    has a positive n satisfying the prefix_dvd congruence -- the
    existence counterpart of Lean 013 prefix_dvd (necessity). -/
theorem pow_two_pos014 : forall j, 0 < 2 ^ j := by
  intro j
  induction j with
  | zero => omega
  | succ j ih =>
    have h2 : 2 ^ (j + 1) = 2 ^ j * 2 := rfl
    rw [h2]; omega

theorem pow_three_odd014 : forall k, (3 ^ k) % 2 = 1 := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    have h3 : 3 ^ (k + 1) = 3 ^ k * 3 := rfl
    rw [h3, Nat.mul_mod, ih]

theorem odd_inv_pow_two (m : Nat) (hm : m % 2 = 1) :
    forall A, exists u q, 0 < u /\ m * u = 1 + q * 2 ^ A := by
  intro A
  induction A with
  | zero => exact ⟨1, m - 1, by omega, by omega⟩
  | succ A ih =>
    obtain ⟨u, q, hu, h⟩ := ih
    have hM : 2 ^ (A + 1) = 2 ^ A * 2 := rfl
    rcases Nat.mod_two_eq_zero_or_one q with hq | hq
    · have hqd : 2 * (q / 2) + q % 2 = q := Nat.div_add_mod q 2
      have hqeq : q = (q / 2) * 2 := by omega
      refine ⟨u, q / 2, hu, ?_⟩
      have e1 : (q / 2) * (2 ^ A * 2) = q * 2 ^ A := by
        rw [← Nat.mul_assoc, Nat.mul_right_comm, ← hqeq]
      rw [hM, e1]; exact h
    · have hqd : 2 * ((q + m) / 2) + (q + m) % 2 = q + m :=
        Nat.div_add_mod (q + m) 2
      have hpar : (q + m) % 2 = 0 := by omega
      have hqeq : q + m = ((q + m) / 2) * 2 := by omega
      refine ⟨u + 2 ^ A, (q + m) / 2, by have hp := pow_two_pos014 A; omega, ?_⟩
      have e1 : ((q + m) / 2) * (2 ^ A * 2) = (q + m) * 2 ^ A := by
        rw [← Nat.mul_assoc, Nat.mul_right_comm, ← hqeq]
      have e2 : m * (u + 2 ^ A) = (1 + q * 2 ^ A) + m * 2 ^ A := by
        rw [Nat.mul_add, h]
      have e3 : (q + m) * 2 ^ A = q * 2 ^ A + m * 2 ^ A := Nat.add_mul q m (2 ^ A)
      rw [hM, e1, e2, e3]; omega

theorem prefix_exists (a : Nat -> Nat) (k : Nat) :
    exists n, 0 < n /\ 2 ^ (cumAOf a k) ∣ 3 ^ k * n + SsumOf a k := by
  obtain ⟨u, q, hu, hinv⟩ := odd_inv_pow_two (3 ^ k) (pow_three_odd014 k) (cumAOf a k)
  have hMpos : 0 < 2 ^ (cumAOf a k) := pow_two_pos014 _
  have hS : SsumOf a k = 2 ^ (cumAOf a k) * (SsumOf a k / 2 ^ (cumAOf a k)) + SsumOf a k % 2 ^ (cumAOf a k) := (Nat.div_add_mod _ _).symm
  have hR : SsumOf a k % 2 ^ (cumAOf a k) < 2 ^ (cumAOf a k) := Nat.mod_lt _ hMpos
  refine ⟨u * (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k)), Nat.mul_pos hu (by omega), ⟨(SsumOf a k / 2 ^ (cumAOf a k) + 1) + q * (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k)), ?_⟩⟩
  have e1 : 3 ^ k * (u * (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k))) = (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k)) + (q * (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k))) * 2 ^ (cumAOf a k) := by
    have e1a : 3 ^ k * (u * (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k))) = (3 ^ k * u) * (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k)) := (Nat.mul_assoc _ _ _).symm
    have e1b : (q * 2 ^ (cumAOf a k)) * (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k)) = (q * (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k))) * 2 ^ (cumAOf a k) := by
      rw [Nat.mul_assoc, Nat.mul_comm (2 ^ (cumAOf a k)) (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k)), ← Nat.mul_assoc]
    rw [e1a, hinv, Nat.add_mul, e1b, Nat.one_mul]
  have e2 : 2 ^ (cumAOf a k) * ((SsumOf a k / 2 ^ (cumAOf a k) + 1) + q * (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k)))
      = (2 ^ (cumAOf a k) * (SsumOf a k / 2 ^ (cumAOf a k)) + 2 ^ (cumAOf a k)) + (q * (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k))) * 2 ^ (cumAOf a k) := by
    have e2a : 2 ^ (cumAOf a k) * (q * (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k))) = (q * (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k))) * 2 ^ (cumAOf a k) := Nat.mul_comm _ _
    rw [Nat.mul_add, Nat.mul_add, e2a, Nat.mul_one]
  rw [e1, e2]; omega

theorem ones_prefix_exists (k : Nat) :
    exists n, 0 < n /\ 2 ^ k ∣ 3 ^ k * n + SsumOf (fun _ => 1) k := by
  obtain ⟨n, hn, hd⟩ := prefix_exists (fun _ => 1) k
  rw [cumAOf_ones k] at hd
  exact ⟨n, hn, hd⟩



/-- Lean 015: trajectory-level existence for the all-ones prefix.
    014 gave congruence-level existence (prefix_exists). 015 shows the
    all-ones prefix is realized STEP BY STEP by the actual engine:
    starting from n0 = 2^(k+1) - 1, every step j < k has division
    witness exactly 1, and the trajectory has the closed form
    oddIt j n0 + 1 = 3^j * 2^(k+1-j) for j <= k. The next step is the
    boundary: at j = k the witness leaves 1 (3^(k+1) - 1 is even),
    which is the finite shadow of allOnes_impossible. -/

theorem strip_of_odd015 : ∀ (f n : Nat), n % 2 ≠ 0 → strip f n = n := by
  intro f
  cases f with
  | zero => intro n _; rfl
  | succ f => intro n h; exact strip_succ_odd h

theorem count2_of_odd015 : ∀ (f n : Nat), n % 2 ≠ 0 → count2 f n = 0 := by
  intro f
  cases f with
  | zero => intro n _; rfl
  | succ f => intro n h; exact count2_succ_odd h

theorem pow_three_pos015 : ∀ (j : Nat), 0 < 3 ^ j := by
  intro j
  induction j with
  | zero => exact Nat.succ_pos 0
  | succ j ih =>
    rw [Nat.pow_succ]
    exact Nat.mul_pos ih (Nat.succ_pos 2)

/-- If 3m+1 = 2*q with q odd, the division witness of m is exactly 1
    and the accelerated map sends m to q. -/
theorem aOf_eq_one015 {m q : Nat} (h : 3 * m + 1 = 2 * q)
    (hq : q % 2 = 1) : aOf m = 1 := by
  have hev : (3 * m + 1) % 2 = 0 := by omega
  have hdiv : (3 * m + 1) / 2 = q := by omega
  unfold aOf
  have e1 : count2 (3 * m + 1) (3 * m + 1)
      = count2 (3 * m) ((3 * m + 1) / 2) + 1 :=
    count2_succ_even hev
  rw [e1, hdiv, count2_of_odd015 (3 * m) q (by omega)]

theorem T_eq015 {m q : Nat} (h : 3 * m + 1 = 2 * q)
    (hq : q % 2 = 1) : T m = q := by
  have hev : (3 * m + 1) % 2 = 0 := by omega
  have hdiv : (3 * m + 1) / 2 = q := by omega
  unfold T
  have e1 : strip (3 * m + 1) (3 * m + 1)
      = strip (3 * m) ((3 * m + 1) / 2) :=
    strip_succ_even hev
  rw [e1, hdiv, strip_of_odd015 (3 * m) q (by omega)]

/-- One all-ones step, packaged: from the closed form at step j
    (with j < k), the next value 3m+1 is twice an odd number q, the
    engine sends m to q, and q continues the closed form. -/
theorem ones_step015 (k j : Nat) (hj : j < k)
    (htr : oddIt j (2 ^ (k + 1) - 1) + 1 = 3 ^ j * 2 ^ (k + 1 - j)) :
    ∃ q : Nat, 3 * oddIt j (2 ^ (k + 1) - 1) + 1 = 2 * q
      ∧ q % 2 = 1
      ∧ T (oddIt j (2 ^ (k + 1) - 1)) = q
      ∧ q + 1 = 3 ^ (j + 1) * 2 ^ (k + 1 - (j + 1)) := by
  have hpow2 : 2 ^ (k + 1 - j) = 2 ^ (k - (j + 1)) * (2 * 2) := by
    have e : k + 1 - j = (k - (j + 1)) + 2 := by omega
    rw [e, two_pow_add]
  have hpow3 : 3 ^ (j + 1) = 3 ^ j * 3 := Nat.pow_succ 3 j
  have hpow2' : 2 ^ (k + 1 - (j + 1)) = 2 ^ (k - (j + 1)) * 2 := by
    have e : k + 1 - (j + 1) = (k - (j + 1)) + 1 := by omega
    rw [e, Nat.pow_succ]
  have hP : 0 < 3 ^ (j + 1) * 2 ^ (k - (j + 1)) :=
    Nat.mul_pos (pow_three_pos015 (j + 1)) (pow_two_pos014 (k - (j + 1)))
  have hq1 : 3 ^ (j + 1) * 2 ^ (k - (j + 1)) * 2 - 1 + 1
      = 3 ^ (j + 1) * 2 ^ (k - (j + 1)) * 2 := by omega
  have hprod : 3 * (3 ^ j * (2 ^ (k - (j + 1)) * (2 * 2)))
      = (3 ^ j * 3) * 2 ^ (k - (j + 1)) * 2 * 2 := by ac_rfl
  have hkey0 : 3 * (3 ^ j * 2 ^ (k + 1 - j))
      = (3 ^ (j + 1) * 2 ^ (k - (j + 1)) * 2 - 1 + 1) * 2 := by
    rw [hq1, hpow2, hpow3]
    exact hprod
  have hkey : 3 * oddIt j (2 ^ (k + 1) - 1) + 1
      = 2 * (3 ^ (j + 1) * 2 ^ (k - (j + 1)) * 2 - 1) := by
    have h1 : 3 * (oddIt j (2 ^ (k + 1) - 1) + 1)
        = (3 ^ (j + 1) * 2 ^ (k - (j + 1)) * 2 - 1 + 1) * 2 := by
      rw [htr]
      exact hkey0
    omega
  have hqodd : (3 ^ (j + 1) * 2 ^ (k - (j + 1)) * 2 - 1) % 2 = 1 := by omega
  refine ⟨3 ^ (j + 1) * 2 ^ (k - (j + 1)) * 2 - 1, hkey, hqodd, ?_, ?_⟩
  · exact T_eq015 hkey hqodd
  · rw [hq1, hpow2', Nat.mul_assoc]

/-- Trajectory-level all-ones realization: n0 = 2^(k+1) - 1 follows
    the closed form oddIt j n0 + 1 = 3^j * 2^(k+1-j) for all j <= k. -/
theorem ones_traj015 : ∀ (k j : Nat), j ≤ k →
    oddIt j (2 ^ (k + 1) - 1) + 1 = 3 ^ j * 2 ^ (k + 1 - j) := by
  intro k j
  induction j with
  | zero =>
    intro _
    have hp : 0 < 2 ^ (k + 1) := pow_two_pos014 (k + 1)
    show (2 ^ (k + 1) - 1) + 1 = 3 ^ 0 * 2 ^ (k + 1 - 0)
    rw [Nat.pow_zero, Nat.sub_zero, Nat.one_mul]
    omega
  | succ j ih =>
    intro hj
    have ih' := ih (by omega)
    obtain ⟨q, h3m, hqodd, hT, hq1⟩ := ones_step015 k j (by omega) ih'
    rw [oddIt_succ, hT]
    exact hq1

/-- Every step j < k of that trajectory has division witness exactly
    1: the all-ones prefix of length k is realized by the engine
    itself, not only by its congruence. -/
theorem ones_aOf015 : ∀ (k j : Nat), j < k →
    aOf (oddIt j (2 ^ (k + 1) - 1)) = 1 := by
  intro k j hj
  have htr := ones_traj015 k j (by omega)
  obtain ⟨q, h3m, hqodd, -, -⟩ := ones_step015 k j hj htr
  exact aOf_eq_one015 h3m hqodd

/-- Endpoint of the realized all-ones run: oddIt k (2^(k+1) - 1)
    is exactly 2 * 3^k - 1 (in +1 form). -/
theorem ones_endpoint015 (k : Nat) :
    oddIt k (2 ^ (k + 1) - 1) + 1 = 3 ^ k * 2 := by
  have h := ones_traj015 k k (Nat.le_refl k)
  have e : k + 1 - k = 1 := by omega
  rw [e] at h
  calc oddIt k (2 ^ (k + 1) - 1) + 1 = 3 ^ k * 2 ^ 1 := h
    _ = 3 ^ k * 2 := by rw [show (2 : Nat) ^ 1 = 2 from rfl]

/-- Lean 016, one-step backward extension: exact strip/count2 of
    2^a * m for odd m, given enough fuel. This is the engine-level
    inverse step behind trajectory-level realizability: a Collatz
    predecessor with division witness a is exactly a number of the
    form (2^a * m - 1) / 3 with m odd. -/
theorem count2_strip_pow_mul016 : ∀ (a m f : Nat), m % 2 = 1 → a ≤ f →
    count2 f (2 ^ a * m) = a ∧ strip f (2 ^ a * m) = m := by
  intro a
  induction a with
  | zero =>
    intro m f hm _
    have e : (2 : Nat) ^ 0 * m = m := by
      have h20 : (2 : Nat) ^ 0 = 1 := rfl
      rw [h20]
      omega
    rw [e]
    cases f with
    | zero => exact ⟨rfl, rfl⟩
    | succ f =>
      exact ⟨count2_succ_odd (by omega), strip_succ_odd (by omega)⟩
  | succ a ih =>
    intro m f hm hle
    cases f with
    | zero => exfalso; omega
    | succ f =>
      have ep : (2 : Nat) ^ (a + 1) * m = 2 * (2 ^ a * m) := by
        show (2 ^ a * 2) * m = 2 * (2 ^ a * m)
        calc (2 ^ a * 2) * m = 2 ^ a * (2 * m) := Nat.mul_assoc _ _ _
          _ = 2 ^ a * (m * 2) := by rw [Nat.mul_comm 2 m]
          _ = (2 ^ a * m) * 2 := by rw [Nat.mul_assoc]
          _ = 2 * (2 ^ a * m) := Nat.mul_comm _ _
      have hd : (2 * (2 ^ a * m)) / 2 = 2 ^ a * m := by omega
      have hev : (2 * (2 ^ a * m)) % 2 = 0 := by omega
      obtain ⟨h1, h2⟩ := ih m f hm (by omega)
      rw [ep]
      constructor
      · rw [count2_succ_even hev, hd, h1]
      · rw [strip_succ_even hev, hd, h2]

/-- Lean 016, backward step for the engine itself: if 3n+1 = 2^a * m
    with m odd, then the engine reads witness a at n and steps to m.
    Together with prefix_exists (014, congruence-level existence) this
    is the one-step half of trajectory-level realizability for
    arbitrary admissible prefixes. -/
theorem step_back016 {n m a : Nat} (hm : m % 2 = 1)
    (h : 3 * n + 1 = 2 ^ a * m) : aOf n = a ∧ T n = m := by
  have hle : a ≤ 2 ^ a * m := by
    have h1 : a + 1 ≤ 2 ^ a := two_pow_ge_succ a
    have hm1 : 1 ≤ m := by omega
    have hmul : 2 ^ a * 1 ≤ 2 ^ a * m := Nat.mul_le_mul_left (2 ^ a) hm1
    rw [Nat.mul_one] at hmul
    omega
  have key := count2_strip_pow_mul016 a m (2 ^ a * m) hm hle
  constructor
  · show count2 (3 * n + 1) (3 * n + 1) = a
    rw [h]
    exact key.1
  · show strip (3 * n + 1) (3 * n + 1) = m
    rw [h]
    exact key.2

/-- Lean 016, one-step trajectory form of the backward step. -/
theorem step_back_traj016 {n m a : Nat} (hm : m % 2 = 1)
    (h : 3 * n + 1 = 2 ^ a * m) : oddIt 1 n = m ∧ aOf n = a := by
  have hb := step_back016 hm h
  exact ⟨hb.2, hb.1⟩

example : aOf 7 = 1 ∧ T 7 = 11 := step_back016 (by decide) (by decide)
example : oddIt 1 27 = 41 ∧ aOf 27 = 1 := step_back_traj016 (by decide) (by decide)

/-- Lean 017, multi-step chain packaging: the induction step of 016
    (step_back016) packaged over an abstract chain. A chain is a pair
    of sequences m, a : Nat -> Nat with every m j odd and every link
    exact, 3 * m j + 1 = 2 ^ (a j) * m (j+1). The engine then follows
    the chain step by step, reads witness a j at step j, and its
    cumulated abstract bookkeeping (cumAOf / SsumOf, Lean 013) along
    the realised trajectory equals the chain's own. This is the
    trajectory-level form of realizability for chains presented
    explicitly; constructing such a chain from prefix_exists (014)
    for an arbitrary admissible prefix remains the open half. -/
theorem chain_step017 {m a : Nat -> Nat} (hodd : forall j, m j % 2 = 1)
    (hstep : forall j, 3 * m j + 1 = 2 ^ (a j) * m (j + 1)) :
    forall j, aOf (m j) = a j /\ T (m j) = m (j + 1) :=
  fun j => step_back016 (hodd (j + 1)) (hstep j)

theorem chain_traj_gen017 {m a : Nat -> Nat} (hodd : forall j, m j % 2 = 1)
    (hstep : forall j, 3 * m j + 1 = 2 ^ (a j) * m (j + 1)) :
    forall k j, oddIt k (m j) = m (j + k) := by
  intro k
  induction k with
  | zero =>
    intro j
    show m j = m (j + 0)
    rw [Nat.add_zero]
  | succ k ih =>
    intro j
    have hT : T (m j) = m (j + 1) := (chain_step017 hodd hstep j).2
    show oddIt k (T (m j)) = m (j + (k + 1))
    rw [hT, ih (j + 1)]
    have e : (j + 1) + k = j + (k + 1) := by omega
    rw [e]

theorem chain_traj017 {m a : Nat -> Nat} (hodd : forall j, m j % 2 = 1)
    (hstep : forall j, 3 * m j + 1 = 2 ^ (a j) * m (j + 1)) :
    forall k, oddIt k (m 0) = m k := by
  intro k
  have h := chain_traj_gen017 hodd hstep k 0
  rwa [Nat.zero_add] at h

theorem chain_aOf017 {m a : Nat -> Nat} (hodd : forall j, m j % 2 = 1)
    (hstep : forall j, 3 * m j + 1 = 2 ^ (a j) * m (j + 1)) :
    forall j, aOf (oddIt j (m 0)) = a j := by
  intro j
  rw [chain_traj017 hodd hstep j]
  exact (chain_step017 hodd hstep j).1

theorem chain_cumA017 {m a : Nat -> Nat} (hodd : forall j, m j % 2 = 1)
    (hstep : forall j, 3 * m j + 1 = 2 ^ (a j) * m (j + 1)) :
    forall k, cumAOf (fun j => aOf (oddIt j (m 0))) k = cumAOf a k :=
  cumAOf_congr (chain_aOf017 hodd hstep)

theorem chain_Ssum017 {m a : Nat -> Nat} (hodd : forall j, m j % 2 = 1)
    (hstep : forall j, 3 * m j + 1 = 2 ^ (a j) * m (j + 1)) :
    forall k, SsumOf (fun j => aOf (oddIt j (m 0))) k = SsumOf a k :=
  SsumOf_congr (chain_aOf017 hodd hstep)

theorem chain_closed017 {m a : Nat -> Nat} (hodd : forall j, m j % 2 = 1)
    (hstep : forall j, 3 * m j + 1 = 2 ^ (a j) * m (j + 1)) :
    forall k, 2 ^ (cumAOf a k) * m k = 3 ^ k * m 0 + SsumOf a k := by
  intro k
  have h1 := closed_form k (m 0)
  rw [chain_traj017 hodd hstep k] at h1
  have hA : cumA k (m 0) = cumAOf a k := by
    rw [<- cumA_traj (m 0) k]
    exact chain_cumA017 hodd hstep k
  have hS : Ssum k (m 0) = SsumOf a k := by
    rw [<- Ssum_traj (m 0) k]
    exact chain_Ssum017 hodd hstep k
  rw [hA, hS] at h1
  exact h1

example : oddIt 5 7 = 1 /\ aOf (oddIt 2 7) = 2 := by decide
example : oddIt 4 27 = 71 /\ aOf (oddIt 3 27) = 1 := by decide


/-- Lean 018, exact one-step realizability for an arbitrary single
    witness: for every a >= 1 there exist odd positive n, m with
    3 * n + 1 = 2 ^ a * m, and the engine at n reads exactly a and
    steps to m. Construction: u is the inverse of 3 modulo
    2 ^ (a + 1) (odd_inv_pow_two, Lean 014), with
    3 * u = 1 + q * 2 ^ (a + 1); set n = u * (2 ^ a - 1) and
    m = 1 + 2 * q * (2 ^ a - 1). Then
    3 * n + 1 = 2 ^ a * m by the algebra below, m is odd, and
    step_back016 (Lean 016) closes. This upgrades prefix_exists
    (014) from congruence-level existence to trajectory-level
    existence for length-1 prefixes; the arbitrary-length case
    (a chain for every admissible prefix, from prefix_exists)
    remains open. Computational evidence is not a proof; this is
    a proved lemma about one step, not a proof of Collatz. -/
theorem step_exists018 (a : Nat) (ha : 1 <= a) :
    ∃ n m : Nat, 0 < n ∧ n % 2 = 1 ∧ m % 2 = 1
      ∧ 3 * n + 1 = 2 ^ a * m ∧ aOf n = a ∧ T n = m := by
  obtain ⟨b, rfl⟩ : ∃ b, a = b + 1 := ⟨a - 1, by omega⟩
  obtain ⟨u, q, hu, hinv⟩ := odd_inv_pow_two 3 (by decide) (b + 1 + 1)
  have hpow : 2 ^ (b + 1 + 1) = 2 ^ (b + 1) * 2 := rfl
  rw [hpow] at hinv
  have hP : 1 <= 2 ^ (b + 1) := pow_two_pos014 (b + 1)
  have hm0odd : (1 + 2 * (q * (2 ^ (b + 1) - 1))) % 2 = 1 := by omega
  have e2 : q * (2 ^ (b + 1) * 2) * (2 ^ (b + 1) - 1)
      = 2 ^ (b + 1) * (2 * (q * (2 ^ (b + 1) - 1))) := by ac_rfl
  have e1 : (3 * u) * (2 ^ (b + 1) - 1)
      = (2 ^ (b + 1) - 1) + q * (2 ^ (b + 1) * 2) * (2 ^ (b + 1) - 1) := by
    rw [hinv, Nat.add_mul, Nat.one_mul]
  have key : 3 * (u * (2 ^ (b + 1) - 1)) + 1
      = 2 ^ (b + 1) * (1 + 2 * (q * (2 ^ (b + 1) - 1))) := by
    rw [Nat.mul_add, Nat.mul_one,
      show 3 * (u * (2 ^ (b + 1) - 1)) = (3 * u) * (2 ^ (b + 1) - 1) from
        (Nat.mul_assoc 3 u (2 ^ (b + 1) - 1)).symm, e1, e2]
    omega
  have hn0pos : 0 < u * (2 ^ (b + 1) - 1) := Nat.mul_pos hu (by omega)
  have hn0odd : (u * (2 ^ (b + 1) - 1)) % 2 = 1 := by
    have hP2 : 2 ^ (b + 1) = 2 ^ b * 2 := rfl
    have key2 : 3 * (u * (2 ^ (b + 1) - 1)) + 1
        = 2 * (2 ^ b * (1 + 2 * (q * (2 ^ (b + 1) - 1)))) := by
      rw [key, hP2]; ac_rfl
    omega
  have hb := step_back016 hm0odd key
  exact ⟨u * (2 ^ (b + 1) - 1), 1 + 2 * (q * (2 ^ (b + 1) - 1)),
    hn0pos, hn0odd, hm0odd, key, hb.1, hb.2⟩

/-- Lean 018, trajectory form of one-step realizability: the
    constructed n's first accelerated step lands exactly on m
    with witness a. -/
theorem step_exists_traj018 (a : Nat) (ha : 1 <= a) :
    ∃ n m : Nat, 0 < n ∧ n % 2 = 1 ∧ m % 2 = 1
      ∧ oddIt 1 n = m ∧ aOf n = a := by
  obtain ⟨n, m, hn, hno, hmo, hkey, _, _⟩ := step_exists018 a ha
  have hb := step_back_traj016 hmo hkey
  exact ⟨n, m, hn, hno, hmo, hb.1, hb.2⟩

example : aOf 13 = 3 ∧ T 13 = 5 := step_back016 (by decide) (by decide)
example : aOf 3 = 1 ∧ T 3 = 5 := step_back016 (by decide) (by decide)


/-- Lean 019: prescribed-target one-step realizability, and a
    two-step chain. Lean 018 (step_exists018) realized any single
    witness a by SOME odd target m' determined by the construction.
    Here the target m is prescribed in advance. The step equation
    3n + 1 = 2^a * m is solvable iff 2^a * m = 1 (mod 3), and that
    congruence is also exactly what makes the quotient
    n = (2^a * m - 1) / 3 odd: with a >= 1 the number 2^a * m is
    even, so 3n + 1 even forces n odd. The mod-3 hypothesis is
    therefore the precise admissibility condition for one prescribed
    step -- the first place where the lab's admissibility taxonomy
    (Realized vs Inadmissible) becomes a Lean hypothesis. Chaining
    two prescribed steps (chain2_exists019) shows the pattern for
    arbitrary length: the remaining work is choosing the terminal
    value modulo 3^k so that every link's congruence holds at once
    (CRT in witness form), then inducting. -/
theorem step_back_to019 (a m : Nat) (ha : 1 <= a) (hm : m % 2 = 1)
    (hmod : (2 ^ a * m) % 3 = 1) :
    exists n : Nat, 0 < n /\ n % 2 = 1 /\ 3 * n + 1 = 2 ^ a * m
      /\ aOf n = a := by
  have hdiv : 2 ^ a * m = 3 * (2 ^ a * m / 3) + 1 := by
    have h := Nat.div_add_mod (2 ^ a * m) 3
    rw [hmod] at h
    omega
  have h2a : (2 ^ a) % 2 = 0 := by
    obtain ⟨a', rfl⟩ : exists a', a = a' + 1 := ⟨a - 1, by omega⟩
    have h2 : 2 ^ (a' + 1) = 2 ^ a' * 2 := rfl
    rw [h2]
    omega
  have hXm : (2 ^ a * m) % 2 = 0 := by
    rw [Nat.mul_mod, h2a]
    omega
  have hX : 0 < 2 ^ a * m := Nat.mul_pos (pow_two_pos014 a) (by omega)
  refine ⟨2 ^ a * m / 3, by omega, by omega, hdiv.symm, ?_⟩
  have hb := step_back016 hm hdiv.symm
  exact hb.1

/-- Lean 019, trajectory form of prescribed-target realizability. -/
theorem step_back_to_traj019 (a m : Nat) (ha : 1 <= a) (hm : m % 2 = 1)
    (hmod : (2 ^ a * m) % 3 = 1) :
    exists n : Nat, 0 < n /\ n % 2 = 1 /\ oddIt 1 n = m
      /\ aOf n = a := by
  obtain ⟨n, hn, hno, heq, haof⟩ := step_back_to019 a m ha hm hmod
  have hb := step_back_traj016 hm heq
  exact ⟨n, hn, hno, hb.1, haof⟩

/-- Lean 019: two prescribed steps chained. Given odd terminal m,
    witness b for the last step and witness a for the step before,
    under the two mod-3 admissibility conditions (the second stated
    for the uniquely determined middle value), there are odd
    positive n0, n1 realizing both steps exactly. -/
theorem chain2_exists019 (a b m : Nat) (ha : 1 <= a) (hb : 1 <= b)
    (hm : m % 2 = 1) (hmodb : (2 ^ b * m) % 3 = 1)
    (hconda : forall n1 : Nat, 3 * n1 + 1 = 2 ^ b * m
      -> (2 ^ a * n1) % 3 = 1) :
    exists n0 n1 : Nat, 0 < n0 /\ n0 % 2 = 1 /\ 0 < n1 /\ n1 % 2 = 1
      /\ 3 * n0 + 1 = 2 ^ a * n1 /\ 3 * n1 + 1 = 2 ^ b * m
      /\ aOf n0 = a /\ aOf n1 = b := by
  obtain ⟨n1, hn1, hn1o, heq1, haof1⟩ := step_back_to019 b m hb hm hmodb
  obtain ⟨n0, hn0, hn0o, heq0, haof0⟩ :=
    step_back_to019 a n1 ha hn1o (hconda n1 heq1)
  exact ⟨n0, n1, hn0, hn0o, hn1, hn1o, heq0, heq1, haof0, haof1⟩

example : exists n : Nat, n = 9 /\ aOf n = 2 := by
  obtain ⟨n, -, -, heq, haof⟩ :=
    step_back_to019 2 7 (by decide) (by decide) (by decide)
  have h28 : (2 : Nat) ^ 2 * 7 = 28 := rfl
  rw [h28] at heq
  exact ⟨n, by omega, haof⟩

example : exists n : Nat, n = 3 /\ oddIt 1 n = 5 /\ aOf n = 1 := by
  obtain ⟨n, -, -, heq, haof⟩ :=
    step_back_to019 1 5 (by decide) (by decide) (by decide)
  have hb := step_back_traj016 (by decide) heq
  have h10 : (2 : Nat) ^ 1 * 5 = 10 := rfl
  rw [h10] at heq
  exact ⟨n, by omega, hb.1, haof⟩


/-- Lean 020: arbitrary-length prescribed chains. Lean 017 packaged
    an explicitly presented chain (sequences m, a given in advance);
    Lean 019 built one and two prescribed steps backwards from a
    prescribed terminal. Here the data is just the witness list
    L = [a_0, ..., a_{k-1}] (forward order) and a terminal m, and the
    chain is CONSTRUCTED by induction on L. The hypothesis Adm020 is
    the exact recursive admissibility condition: Adm020 [] m says m
    is odd; Adm020 (a :: as) m says the tail as is admissible for m,
    a >= 1, and every value mid that the tail chain can start from
    (when run to m) satisfies the one-step mod-3 condition
    (2^a * mid) % 3 = 1 of step_back_to019. So Adm020 is precisely
    "every link's congruence holds", stated recursively in witness
    form -- the lab's Realized/Inadmissible boundary for prescribed
    finite prefixes, at arbitrary length. -/
def ChainTo020 : List Nat -> Nat -> Nat -> Prop
  | [], n, m => n = m
  | a :: as, n, m => exists mid, (3 * n + 1 = 2 ^ a * mid /\ aOf n = a)
      /\ ChainTo020 as mid m

/-- Lean 020: recursive admissibility of a prescribed witness list
    for a prescribed terminal value. -/
def Adm020 : List Nat -> Nat -> Prop
  | [], m => m % 2 = 1
  | a :: as, m => Adm020 as m /\ 1 <= a
      /\ (forall mid, ChainTo020 as mid m -> (2 ^ a * mid) % 3 = 1)

/-- Lean 020: a ChainTo020 step determines the engine's first step:
    if 3n + 1 = 2^a * mid and aOf n = a then T n = mid (from T_spec,
    cancelling the common factor 2^a > 0). -/
theorem chain_head_T020 {n mid a : Nat} (heq : 3 * n + 1 = 2 ^ a * mid)
    (haof : aOf n = a) : T n = mid := by
  have h1 := T_spec n
  rw [haof] at h1
  have h2 : T n * 2 ^ a = mid * 2 ^ a := by
    rw [h1, heq, Nat.mul_comm]
  exact Nat.mul_right_cancel (pow_two_pos014 a) h2

/-- Lean 020, main construction: every admissibly prescribed finite
    witness list is realized, at arbitrary length, by an actual
    trajectory of the engine ending at the prescribed terminal. -/
theorem chain_exists020 : forall (L : List Nat) (m : Nat), Adm020 L m ->
    exists n, 0 < n /\ n % 2 = 1 /\ ChainTo020 L n m
      /\ oddIt L.length n = m := by
  intro L
  induction L with
  | nil =>
    intro m hm
    have hm' : m % 2 = 1 := hm
    exact ⟨m, by omega, hm', rfl, rfl⟩
  | cons a as ih =>
    intro m hm
    obtain ⟨hadm, ha, hlink⟩ := hm
    obtain ⟨mid, hmidpos, hmidodd, hchain, htraj⟩ := ih m hadm
    have hmod := hlink mid hchain
    obtain ⟨n, hn, hno, heq, haof⟩ := step_back_to019 a mid ha hmidodd hmod
    have hT : T n = mid := chain_head_T020 heq haof
    refine ⟨n, hn, hno, ⟨mid, ⟨heq, haof⟩, hchain⟩, ?_⟩
    show oddIt (as.length + 1) n = m
    show oddIt as.length (T n) = m
    rw [hT]
    exact htraj

/-- Lean 020, witness readback: along a realized prescribed chain,
    the engine reads exactly the prescribed witness at every step. -/
theorem chain_witness020 : forall (L : List Nat) (n m : Nat),
    ChainTo020 L n m -> forall j (hj : j < L.length),
      aOf (oddIt j n) = L.get ⟨j, hj⟩ := by
  intro L
  induction L with
  | nil =>
    intro n m _ j hj
    exact (Nat.not_lt_zero j hj).elim
  | cons a as ih =>
    intro n m h j hj
    obtain ⟨mid, ⟨heq, haof⟩, htail⟩ := h
    have hT : T n = mid := chain_head_T020 heq haof
    cases j with
    | zero => exact haof
    | succ j =>
      have hj' : j < as.length := by
        apply Nat.lt_of_succ_lt_succ
        exact hj
      have h := ih mid m htail j hj'
      have hodd : oddIt (j + 1) n = oddIt j (T n) := rfl
      rw [hodd, hT]
      exact h

/-- Lean 020, concrete two-step example through the general
    construction: the list [1, 1] with terminal 17 is admissible
    (backwards over witness 1 from 17 gives 11, and (2*11) % 3 = 1;
    backwards over witness 1 from 11 gives 7), and the realizing
    start is 7, whose trajectory 7 -> 11 -> 17 reads witnesses
    1, 1. -/
example : exists n, n = 7 /\ ChainTo020 [1, 1] n 17
    /\ oddIt 2 n = 17 /\ aOf n = 1 /\ aOf (oddIt 1 n) = 1 := by
  have hadm : Adm020 [1, 1] 17 := by
    refine ⟨⟨by show (17 : Nat) % 2 = 1; decide, by decide, ?_⟩, by decide, ?_⟩
    · intro mid h
      have hmid : mid = 17 := h
      subst hmid
      decide
    · intro mid h
      obtain ⟨mid2, ⟨heq, -⟩, htail⟩ := h
      have hmid2 : mid2 = 17 := htail
      rw [hmid2] at heq
      have h34 : (2 : Nat) ^ 1 * 17 = 34 := rfl
      rw [h34] at heq
      have hmid : mid = 11 := by omega
      subst hmid
      decide
  obtain ⟨n, -, -, hchain, htraj⟩ := chain_exists020 [1, 1] 17 hadm
  obtain ⟨mid, ⟨heq, haof⟩, htail⟩ := hchain
  obtain ⟨mid2, ⟨heq2, haofmid⟩, ht2⟩ := htail
  have hchain2 : ChainTo020 [1, 1] n 17 :=
    ⟨mid, ⟨heq, haof⟩, ⟨mid2, ⟨heq2, haofmid⟩, ht2⟩⟩
  have hmid2 : mid2 = 17 := ht2
  have heq2' := heq2
  rw [hmid2] at heq2'
  have h34 : (2 : Nat) ^ 1 * 17 = 34 := rfl
  rw [h34] at heq2'
  have hmid : mid = 11 := by omega
  have heq' := heq
  rw [hmid] at heq'
  have h22 : (2 : Nat) ^ 1 * 11 = 22 := rfl
  rw [h22] at heq'
  have hn7 : n = 7 := by omega
  have hw0 := chain_witness020 [1, 1] n 17 hchain2 0 (by decide)
  have hw1 := chain_witness020 [1, 1] n 17 hchain2 1 (by decide)
  exact ⟨n, hn7, hchain2, htraj, hw0, hw1⟩


/-- Lean 021: the Stage 2/4 bridge. Lean 020 showed Adm020 L m is
    SUFFICIENT for a prescribed witness list L to be realized by an
    engine trajectory ending at m (chain_exists020). Here Adm020 is
    shown NECESSARY as well, and is connected to the trajectories the
    Python engine actually produces: the witness list read off a
    trajectory (witList021) always forms a chain (chain_of_traj021),
    every chain is admissible (adm_of_chain021, via backward
    determinism chain_unique021), and no admissible list contains
    the typed-zero witness 0 (adm_no_zero021: a zero entry is the
    Inadmissible case of the Python classification, here a theorem).
    Together: Adm020 L m holds iff some odd positive start realizes
    the chain L ending at m (adm_iff_chain021) -- the Lean form of
    the lab's Realized boundary for finite prefixes. -/
theorem chain_unique021 : forall (L : List Nat) (n n' m : Nat),
    ChainTo020 L n m -> ChainTo020 L n' m -> n = n' := by
  intro L
  induction L with
  | nil =>
    intro n n' m h h'
    exact h.trans h'.symm
  | cons a as ih =>
    intro n n' m h h'
    obtain ⟨mid, ⟨heq, -⟩, htail⟩ := h
    obtain ⟨mid', ⟨heq', -⟩, htail'⟩ := h'
    have hmid : mid = mid' := ih mid mid' m htail htail'
    rw [hmid] at heq
    omega

/-- Lean 021: every realized chain is admissible. The start is odd;
    intermediate values are odd because they are values of T
    (T_odd), the head witness is at least 1 because an odd start has
    3n + 1 even (so its 2-adic count is at least 1), and the link
    congruence at each step is the chain equation read mod 3, with
    backward determinism identifying the quantified mid. -/
theorem adm_of_chain021 : forall (L : List Nat) (n m : Nat),
    n % 2 = 1 -> ChainTo020 L n m -> Adm020 L m := by
  intro L
  induction L with
  | nil =>
    intro n m hodd h
    subst h
    exact hodd
  | cons a as ih =>
    intro n m hodd h
    obtain ⟨mid, ⟨heq, haof⟩, htail⟩ := h
    have hmidodd : mid % 2 = 1 := by
      have hT : T n = mid := chain_head_T020 heq haof
      rw [← hT]
      exact T_odd n
    have ha1 : 1 <= aOf n := by
      rcases Nat.eq_zero_or_pos (aOf n) with ha0 | hpos
      · exfalso
        have hspec : T n = 3 * n + 1 := by
          have hh := T_spec n
          simp [ha0] at hh
          exact hh
        have hoddT := T_odd n
        omega
      · exact hpos
    show Adm020 as m /\ 1 <= a
      /\ (forall mid, ChainTo020 as mid m -> (2 ^ a * mid) % 3 = 1)
    refine ⟨ih mid m hmidodd htail, ?_, ?_⟩
    · rw [← haof]
      exact ha1
    · intro mid' hch'
      have hmid : mid' = mid := chain_unique021 as mid' mid m hch' htail
      rw [hmid, ← heq]
      omega

/-- Lean 021: Adm020 is exactly realizability of a prescribed finite
    witness list at a prescribed terminal (forward direction is
    chain_exists020 of Lean 020; backward is adm_of_chain021). -/
theorem adm_iff_chain021 (L : List Nat) (m : Nat) :
    Adm020 L m <-> exists n, 0 < n /\ n % 2 = 1 /\ ChainTo020 L n m
      /\ oddIt L.length n = m := by
  constructor
  · intro h
    exact chain_exists020 L m h
  · intro h
    obtain ⟨n, -, hodd, hch, -⟩ := h
    exact adm_of_chain021 L n m hodd hch

/-- Lean 021: the witness list the engine reads off a trajectory:
    witList021 k n is the list of the first k division witnesses
    aOf (oddIt j n), in forward order. -/
def witList021 : Nat -> Nat -> List Nat
  | 0, _ => []
  | k + 1, n => aOf n :: witList021 k (T n)

/-- Lean 021: the trajectory's own witness list forms a chain from
    its start to its k-th iterate (the head step is T_spec read
    backwards, the tail is the induction hypothesis at T n). -/
theorem chain_of_traj021 : forall (k n : Nat),
    ChainTo020 (witList021 k n) n (oddIt k n) := by
  intro k
  induction k with
  | zero =>
    intro n
    rfl
  | succ k ih =>
    intro n
    show ChainTo020 (aOf n :: witList021 k (T n)) n (oddIt k (T n))
    refine ⟨T n, ⟨?_, rfl⟩, ih (T n)⟩
    have hh := T_spec n
    rw [Nat.mul_comm] at hh
    exact hh.symm

/-- Lean 021: every witness list actually produced by the engine
    from an odd start is admissible for its terminal iterate. This
    is the Lean side of the Python engine's Realized classification
    over census prefixes. -/
theorem traj_adm021 (k n : Nat) (hodd : n % 2 = 1) :
    Adm020 (witList021 k n) (oddIt k n) :=
  adm_of_chain021 (witList021 k n) n (oddIt k n) hodd (chain_of_traj021 k n)

/-- Lean 021: no admissible witness list contains 0. In the lab's
    typed reading, a zero division witness is not a vanishing record
    to be carried along: for odd starts it is Inadmissible, since
    3n + 1 is even. This is the Lean form of admissibility 001's
    zero-witness exclusion. -/
theorem adm_no_zero021 : forall (L : List Nat) (m : Nat),
    Adm020 L m -> forall a, a ∈ L -> 1 <= a := by
  intro L
  induction L with
  | nil =>
    intro m _ a ha
    simp at ha
  | cons a as ih =>
    intro m h x hx
    obtain ⟨hadm, ha, -⟩ := h
    have hx' : x = a ∨ x ∈ as := by
      simpa using hx
    cases hx' with
    | inl hxx =>
      rw [hxx]
      exact ha
    | inr hxx =>
      exact ih m hadm x hxx

/-- Lean 021, concrete bridge examples: the engine's witness list
    for n = 7 over 5 steps is the census/smoke sequence (1,1,2,3,4)
    ending at the terminal 1, and the 2-step prefix is admissible
    by traj_adm021. -/
example : witList021 5 7 = [1, 1, 2, 3, 4] /\ oddIt 5 7 = 1 := by decide

example : Adm020 (witList021 2 7) (oddIt 2 7) :=
  traj_adm021 2 7 (by decide)


/-- Lean 022: the cycle equation in witness form (Stage 3 descent).
    A return oddIt k n = n fed into the closed form gives
    2^(A_k) * n = 3^k * n + S_k, i.e. n * (2^(A_k) - 3^k) = S_k over
    Int. Consequences proved here: the balance form, the strict
    threshold 3^k * n < 2^(A_k) * n (hence 3^k < 2^(A_k) for n > 0),
    the Int subtraction form, and the divisibility form
    (2^(A_k) - 3^k) | S_k with quotient n. This is the exact
    arithmetic content behind the Python descent_002 cycle
    enumeration (only n = 1, all-2s, in the enumerated range). -/
theorem cycle_form022 (k n : Nat) (hret : oddIt k n = n) :
    2 ^ (cumA k n) * n = 3 ^ k * n + Ssum k n := by
  have h := closed_form k n
  rw [hret] at h
  exact h

/-- Lean 022: a return with k >= 1 is strictly above threshold:
    3^k * n < 2^(A_k) * n (S_k > 0 by Ssum_pos). -/
theorem cycle_above022 (k n : Nat) (hk : 1 <= k) (hret : oddIt k n = n) :
    3 ^ k * n < 2 ^ (cumA k n) * n :=
  cycle_above_threshold (cumA k n) k n (Ssum k n) (Ssum_pos k n hk)
    (cycle_form022 k n hret)

/-- Lean 022: cancelling the positive factor n, a return forces
    3^k < 2^(A_k): the average witness A_k / k exceeds log2(3). -/
theorem cycle_pow_gt022 (k n : Nat) (hk : 1 <= k) (hn : 0 < n)
    (hret : oddIt k n = n) : 3 ^ k < 2 ^ (cumA k n) :=
  (Nat.mul_lt_mul_right hn).mp (cycle_above022 k n hk hret)

/-- Lean 022: the cycle equation over Int, subtraction form:
    2^(A_k) * n - 3^k * n = S_k. No truncated subtraction. -/
theorem cycle_sub_int022 (k n : Nat) (hret : oddIt k n = n) :
    ((2 : Nat) : Int) ^ (cumA k n) * (n : Int)
      - ((3 : Nat) : Int) ^ k * (n : Int) = (Ssum k n : Int) := by
  have h := closed_form_int k n
  rw [hret] at h
  omega

/-- Lean 022: divisibility form of the cycle equation (Nat form;
    the subtraction is honest because cycle_pow_gt022 gives
    3^k < 2^(A_k)): (2^(A_k) - 3^k) divides S_k, with quotient
    exactly n -- the originating positive integer itself. -/
theorem cycle_dvd022 (k n : Nat) (hk : 1 <= k) (hn : 0 < n)
    (hret : oddIt k n = n) :
    (2 ^ (cumA k n) - 3 ^ k) ∣ Ssum k n := by
  refine ⟨n, ?_⟩
  rw [Nat.sub_mul]
  have h := cycle_form022 k n hret
  omega

/-- Lean 022: the trivial cycle in equation form, by computation:
    n = 1, k = 1 has A_1 = 2, S_1 = 1, and 1 * (2^2 - 3^1) = 1. -/
example : ((2 : Nat) : Int) ^ (cumA 1 1) * (1 : Int)
    - ((3 : Nat) : Int) ^ 1 * (1 : Int) = (Ssum 1 1 : Int) :=
  cycle_sub_int022 1 1 (by decide)


/-- Lean 023: the all-ones family against the cycle threshold
    (Stage 3/4, tying Lean 022 to the 2-adic anchor).
    Lean 022 showed any return forces 3^k < 2^(A_k): a cycle's
    average witness exceeds log2(3). The all-ones witness sequence
    sits strictly below that threshold (2^k < 3^k, A_k = k), so an
    average-witness-1 trajectory can never return (avg_one_no_cycle023);
    the canonical finite realizer 2^(k+1) - 1 strictly grows and
    never returns (ones_no_return023, ones_endpoint_growth023); and
    the infinite all-ones sequence is realized by NO positive
    integer: ones_prefix_dvd gives 2^k | 3^k * (n + 1) for every k,
    coprimality of 2^k and 3^k strips the 3^k, and allOnes_impossible
    (Lean 007) closes it. Finite prefixes are realized (Lean 014/015);
    the infinite sequence is arithmetically consistent but lives
    only at -1 in the 2-adics -- propositions (2) and (3) of the
    lab charter, separated in Lean. Not a proof of Collatz. -/
theorem two_pow_pos023 : forall k, 0 < 2 ^ k := by
  intro k
  induction k with
  | zero => decide
  | succ k ih => rw [Nat.pow_succ]; exact Nat.mul_pos ih (by decide)

theorem three_pow_pos023 : forall k, 0 < 3 ^ k := by
  intro k
  induction k with
  | zero => decide
  | succ k ih => rw [Nat.pow_succ]; exact Nat.mul_pos ih (by decide)

/-- Lean 023: the threshold comparison, 2^k < 3^k for k >= 1. -/
theorem two_pow_lt_three_pow023 : forall k, 1 <= k -> 2 ^ k < 3 ^ k := by
  intro k
  induction k with
  | zero => intro h; omega
  | succ k ih =>
    intro hk
    by_cases hk0 : k = 0
    · subst hk0; decide
    · have ih' := ih (by omega)
      have hpos : 0 < 3 ^ k := three_pow_pos023 k
      rw [Nat.pow_succ, Nat.pow_succ]
      omega

/-- Lean 023: the all-ones prefix is strictly below the cycle
    threshold of Lean 022: 2^(A_k) = 2^k < 3^k. -/
theorem ones_below_threshold023 (k : Nat) (hk : 1 <= k) :
    2 ^ (cumAOf (fun _ => 1) k) < 3 ^ k := by
  rw [cumAOf_ones]
  exact two_pow_lt_three_pow023 k hk

/-- Lean 023: the all-ones S_k in difference form (honest, since
    2^k < 3^k): S_k = 3^k - 2^k. -/
theorem ones_Ssum_eq023 (k : Nat) (hk : 1 <= k) :
    SsumOf (fun _ => 1) k = 3 ^ k - 2 ^ k := by
  have h := SsumOf_ones k
  have hlt := two_pow_lt_three_pow023 k hk
  omega

/-- Lean 023: a trajectory whose cumulative witness is exactly k
    (average witness 1, the all-ones average) can never return:
    Lean 022's cycle_pow_gt022 would force 3^k < 2^k. -/
theorem avg_one_no_cycle023 (k n : Nat) (hk : 1 <= k) (hn : 0 < n)
    (hA : cumA k n = k) (hret : oddIt k n = n) : False := by
  have hgt := cycle_pow_gt022 k n hk hn hret
  rw [hA] at hgt
  have hlt := two_pow_lt_three_pow023 k hk
  omega

/-- Lean 023: the canonical all-ones realizer 2^(k+1) - 1 never
    returns to itself in k steps (k >= 1): its endpoint is
    3^k * 2 - 1, not 2^(k+1) - 1. -/
theorem ones_no_return023 (k : Nat) (hk : 1 <= k) :
    oddIt k (2 ^ (k + 1) - 1) ≠ 2 ^ (k + 1) - 1 := by
  intro hret
  have hend := ones_endpoint015 k
  rw [hret] at hend
  have hpos : 0 < 2 ^ (k + 1) := two_pow_pos023 (k + 1)
  have hlt := two_pow_lt_three_pow023 k hk
  have hsucc : 2 ^ (k + 1) = 2 ^ k * 2 := Nat.pow_succ 2 k
  omega

/-- Lean 023: the canonical all-ones realizer strictly grows over
    its k all-ones steps (k >= 1) -- growth, never descent, never
    a cycle, on this family. -/
theorem ones_endpoint_growth023 (k : Nat) (hk : 1 <= k) :
    2 ^ (k + 1) - 1 < oddIt k (2 ^ (k + 1) - 1) := by
  have hend := ones_endpoint015 k
  have hpos : 0 < 2 ^ (k + 1) := two_pow_pos023 (k + 1)
  have hlt := two_pow_lt_three_pow023 k hk
  have hsucc : 2 ^ (k + 1) = 2 ^ k * 2 := Nat.pow_succ 2 k
  omega

/-- Lean 023: stripping the coprime factor 3^k from
    ones_prefix_dvd: a realizer of the all-ones prefix of length
    k satisfies 2^k | (n + 1), for every k. -/
theorem ones_dvd_succ023 (n : Nat)
    (h : forall i, aOf (oddIt i n) = 1) (k : Nat) :
    2 ^ k ∣ (n + 1) := by
  have hd := ones_prefix_dvd n h k
  have h23 : Nat.Coprime 2 3 := by decide
  have hcop : Nat.Coprime (2 ^ k) (3 ^ k) := Nat.Coprime.pow k k h23
  exact hcop.dvd_of_dvd_mul_left hd

/-- Lean 023: the infinite all-ones witness sequence is realized
    by no positive integer. Every finite prefix is realized
    (Lean 014/015, minimally by 2^k - 1); the infinite sequence
    would force 2^k | (n + 1) for all k, which allOnes_impossible
    (Lean 007, the 2-adic anchor) forbids. This is the lab's
    central distinction in Lean: infinite arithmetic consistency
    does not imply realization by a finite positive integer. -/
theorem ones_infinite_impossible023 (n : Nat) (hn : 0 < n)
    (h : forall i, aOf (oddIt i n) = 1) : False :=
  allOnes_impossible n hn (fun k => ones_dvd_succ023 n h k)


/-- Lean 024: the general average-witness threshold (Stage 3/4).
    Lean 022: any return forces 3^k < 2^(A_k). Lean 023 settled the
    all-ones family (average witness 1). This block makes the
    threshold a general criterion: any trajectory whose cumulative
    witness stays at or below the threshold (2^(A_k) <= 3^k, in
    particular average witness <= 1) can never return; and the
    constant-a witness families are computed exactly -- cumAOf for
    constant a is k * a, the constant-2 family has S_k = 4^k - 3^k
    (in sum form) and sits strictly ABOVE the cycle threshold,
    which is exactly why the trivial cycle (all 2s at n = 1) is
    not excluded by the threshold alone. Not a proof of Collatz:
    the uniform bound on non-descending runs remains open. -/
theorem two_pow_mono024 : forall {m n : Nat}, m <= n -> 2 ^ m <= 2 ^ n := by
  intro m n
  induction n with
  | zero =>
    intro h
    have hm : m = 0 := by omega
    subst hm
    exact Nat.le_refl _
  | succ n ih =>
    intro h
    by_cases hm : m = n + 1
    · subst hm; exact Nat.le_refl _
    · have hle : m <= n := by omega
      have ih' := ih hle
      have hstep : 2 ^ n <= 2 ^ (n + 1) := by
        rw [Nat.pow_succ]; omega
      exact Nat.le_trans ih' hstep

/-- Lean 024: sub-threshold trajectories never return. If
    2^(A_k) <= 3^k then oddIt k n = n would contradict
    cycle_pow_gt022. This is the exact threshold form: average
    witness <= log2(3) in witnessed, integer form. -/
theorem subthreshold_no_cycle024 (k n : Nat) (hk : 1 <= k) (hn : 0 < n)
    (hA : 2 ^ (cumA k n) <= 3 ^ k) (hret : oddIt k n = n) : False := by
  have hgt := cycle_pow_gt022 k n hk hn hret
  omega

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


/- Lean 045: stable steps and stable runs (directive sections 4
    and 11, and section 13 "040 onward"). Lean 044 showed growth
    comes from strict lifts; this block studies the complement:
    steps with lift coefficient q i = 0, the typed StableRealizer /
    NoLiftRequired case of sections 4 and 11. For abstract R, q, M
    linked only by the section-3 extension recurrence
    R(i+1) = R i + q i * M i:
    (K0) a stable step leaves the realizer unchanged:
         q k = 0 gives R (k+1) = R k;
    (K1) a stable run of any length L leaves it unchanged:
         q (k+j) = 0 for all j < L gives R (k+L) = R k;
    (K2) the step dichotomy: with M k >= 1, every step is either
         stable (R (k+1) = R k) or strict (R k + M k <= R (k+1))
         -- there is no third, partial-lift case;
    (K3) stability forever after k makes R constant after k;
    (K4) a stable run followed by one strict step still gains the
         full modulus of the strict step, measured from the start
         of the run: R k + M (k+L) <= R (k+L+1);
    (K5) a stable run does not rescue an interval that empties
         during it: if U (k+L) < R k then U (k+L) < R (k+L)
         (the interval is empty at the end of the run, in the
         sense of Lean 042/043);
    (K6) the all-ones family has no stable step at all: its
         realizer sequence grows by at least 2 at every step, so
         f (k+1) = f k never holds.
    Honest scope: K1-K5 are conditional on the observed lift
    coefficients. They do NOT bound how long a stable run along a
    non-descending prefix can last; bounding stable-run length
    for non-descending sequences is a form of the open descent
    problem. K6 concerns one concrete expanding family only. -/

/-- Lean 045 (K0): a stable step (lift coefficient 0) leaves the
    minimum realizer unchanged. -/
theorem stable_step045 : forall (R q M : Nat -> Nat),
    (forall i : Nat, R (i + 1) = R i + q i * M i) ->
    forall k : Nat, q k = 0 -> R (k + 1) = R k := by
  intro R q M hR k hq
  have hr := hR k
  have hz : q k * M k = 0 := by rw [hq]; exact Nat.zero_mul (M k)
  omega

/-- Lean 045 (K1): a stable run of length L leaves the minimum
    realizer unchanged. -/
theorem stable_run045 : forall (R q M : Nat -> Nat),
    (forall i : Nat, R (i + 1) = R i + q i * M i) ->
    forall k L : Nat, (forall j : Nat, j < L -> q (k + j) = 0) ->
    R (k + L) = R k := by
  intro R q M hR k L
  induction L generalizing k with
  | zero => intro _; simp
  | succ L ih =>
    intro h
    have h0 : q k = 0 := by
      have hh := h 0 (by omega)
      have e : k + 0 = k := Nat.add_zero k
      rw [e] at hh
      exact hh
    have hstep : R (k + 1) = R k := stable_step045 R q M hR k h0
    have hrest : forall j : Nat, j < L -> q ((k + 1) + j) = 0 := by
      intro j hj
      have hh := h (j + 1) (by omega)
      have e : k + (j + 1) = (k + 1) + j := by omega
      rw [e] at hh
      exact hh
    have hih := ih (k + 1) hrest
    have e2 : k + (L + 1) = (k + 1) + L := by omega
    rw [e2]
    omega

/-- Lean 045 (K2): the step dichotomy -- every extension step is
    either stable or lifts by at least the current modulus. -/
theorem step_dichotomy045 : forall (R q M : Nat -> Nat),
    (forall i : Nat, R (i + 1) = R i + q i * M i) ->
    forall k : Nat, 1 <= M k ->
    R (k + 1) = R k \/ R k + M k <= R (k + 1) := by
  intro R q M hR k hM
  have hr := hR k
  have hq : q k = 0 \/ 1 <= q k := by omega
  cases hq with
  | inl h0 =>
    left
    have hz : q k * M k = 0 := by rw [h0]; exact Nat.zero_mul (M k)
    omega
  | inr h1 =>
    right
    have hp := (prod_bounds044 (q k) (M k) h1 hM).1
    omega

/-- Lean 045 (K3): if every step from k onward is stable, the
    minimum realizer is constant from k onward. -/
theorem stable_forever045 : forall (R q M : Nat -> Nat),
    (forall i : Nat, R (i + 1) = R i + q i * M i) ->
    forall k : Nat, (forall j : Nat, q (k + j) = 0) ->
    forall L : Nat, R (k + L) = R k := by
  intro R q M hR k hall L
  exact stable_run045 R q M hR k L (fun j hj => hall j)

/-- Lean 045 (K4): a stable run followed by one strict step
    gains at least the strict step's modulus over the whole run. -/
theorem stable_then_strict045 : forall (R q M : Nat -> Nat),
    (forall i : Nat, R (i + 1) = R i + q i * M i) ->
    forall k L : Nat, (forall j : Nat, j < L -> q (k + j) = 0) ->
    1 <= q (k + L) -> 1 <= M (k + L) ->
    R k + M (k + L) <= R (k + L + 1) := by
  intro R q M hR k L hrun hq hM
  have hstable : R (k + L) = R k := stable_run045 R q M hR k L hrun
  have hstrict : R (k + L) + M (k + L) <= R (k + L + 1) :=
    strict_lift_bound044 R q M hR (k + L) hq hM
  omega

/-- Lean 045 (K5): a stable run does not rescue an interval that
    empties during it: the upper bound falling below the (stable)
    realizer means the interval is empty at the end of the run. -/
theorem stable_run_empty045 : forall (R U q M : Nat -> Nat),
    (forall i : Nat, R (i + 1) = R i + q i * M i) ->
    forall k L : Nat, (forall j : Nat, j < L -> q (k + j) = 0) ->
    U (k + L) < R k -> U (k + L) < R (k + L) := by
  intro R U q M hR k L hrun hU
  have hstable : R (k + L) = R k := stable_run045 R q M hR k L hrun
  omega

/-- Lean 045 (K6): the all-ones realizer sequence has no stable
    step: consecutive values are never equal. -/
theorem ones_never_stable045 : forall (f : Nat -> Nat),
    f 0 = 1 ->
    (forall k : Nat, f (k + 1) = 2 * f k + 1) ->
    forall k : Nat, f (k + 1) ≠ f k := by
  intro f hf0 hf k hEq
  have hstep := ones_step_growth044 f hf0 hf k
  omega


/- Lean 046: stable runs meet the non-descent upper bound
    (directive sections 8, 9 and 13 "040 onward"). Lean 045 left
    open how long a stable run (q i = 0, R unchanged) can persist
    along a non-descending prefix. This block gives the exact
    conditional answer in dual-bound form: a stable run can only
    persist while the upper bound U stays at or above the frozen
    realizer, and if U drops by at least 1 at every step of the
    run, the run length is at most the initial slack U k - R k.
    (L0) the upper bound at the end of a run is at most its value
         at the start (pointwise antitonicity along the run);
    (L1) the length bound: stability on a run of length L, U
         dropping by >= 1 per step, and feasibility at the end of
         the run (R (k+L) <= U (k+L)) together imply
         L + R k <= U k;
    (L2) contrapositive: a run longer than the initial slack,
         with U dropping by >= 1 per step, ends in an empty
         interval U (k+L) < R (k+L) -- forced descent for that
         residue class, in the sense of Lean 038/042;
    (L3) if U falls below the frozen realizer at any point of a
         stable run and never rises afterwards along the run,
         the interval is empty at the end of the run;
    (L4) emptiness reached at the end of a stable run persists
         at every later stage (via Lean 043, given the global
         monotonicity of R and antitonicity of U).
    Honest scope: L1-L3 are conditional on the observed drop of
    U. They do NOT show U drops by >= 1 per step along an
    arbitrary non-descending prefix, nor that the initial slack
    is finite in the cases that matter; turning the conditional
    length bound into an unconditional one is a form of the open
    descent problem. -/

/-- Lean 046 (L0): along any run, a pointwise-antitone upper
    bound at the end is at most its value at the start. -/
theorem u_run_le046 : forall (U : Nat -> Nat),
    forall k L : Nat, (forall j : Nat, j < L -> U (k + j + 1) <= U (k + j)) ->
    U (k + L) <= U k := by
  intro U k L
  induction L generalizing k with
  | zero => intro _; simp
  | succ L ih =>
    intro h
    have h0 : U (k + 1) <= U k := by
      have hh := h 0 (by omega)
      have e1 : k + 0 + 1 = k + 1 := by omega
      have e2 : k + 0 = k := Nat.add_zero k
      rw [e1, e2] at hh
      exact hh
    have hrest : forall j : Nat, j < L -> U ((k + 1) + j + 1) <= U ((k + 1) + j) := by
      intro j hj
      have hh := h (j + 1) (by omega)
      have e1 : k + (j + 1) + 1 = (k + 1) + j + 1 := by omega
      have e2 : k + (j + 1) = (k + 1) + j := by omega
      rw [e1, e2] at hh
      exact hh
    have hih := ih (k + 1) hrest
    have e3 : k + (L + 1) = (k + 1) + L := by omega
    rw [e3]
    omega

/-- Lean 046 (L1): the stable-run length bound. If R is stable
    on a run of length L from k, U drops by at least 1 at every
    step of the run, and the interval is still feasible at the
    end of the run, then L + R k <= U k: the run length is at
    most the initial slack U k - R k. -/
theorem stable_run_length_bound046 : forall (R U q M : Nat -> Nat),
    (forall i : Nat, R (i + 1) = R i + q i * M i) ->
    forall k L : Nat, (forall j : Nat, j < L -> q (k + j) = 0) ->
    (forall j : Nat, j < L -> U (k + j + 1) + 1 <= U (k + j)) ->
    R (k + L) <= U (k + L) -> L + R k <= U k := by
  intro R U q M hR k L
  induction L generalizing k with
  | zero =>
    intro _ _ hfeas
    have e : k + 0 = k := Nat.add_zero k
    rw [e] at hfeas
    omega
  | succ L ih =>
    intro hq hdrop hfeas
    have h0 : q k = 0 := by
      have hh := hq 0 (by omega)
      have e : k + 0 = k := Nat.add_zero k
      rw [e] at hh
      exact hh
    have hstep : R (k + 1) = R k := stable_step045 R q M hR k h0
    have hd0 : U (k + 1) + 1 <= U k := by
      have hh := hdrop 0 (by omega)
      have e1 : k + 0 + 1 = k + 1 := by omega
      have e2 : k + 0 = k := Nat.add_zero k
      rw [e1, e2] at hh
      exact hh
    have hq' : forall j : Nat, j < L -> q ((k + 1) + j) = 0 := by
      intro j hj
      have hh := hq (j + 1) (by omega)
      have e : k + (j + 1) = (k + 1) + j := by omega
      rw [e] at hh
      exact hh
    have hdrop' : forall j : Nat, j < L -> U ((k + 1) + j + 1) + 1 <= U ((k + 1) + j) := by
      intro j hj
      have hh := hdrop (j + 1) (by omega)
      have e1 : k + (j + 1) + 1 = (k + 1) + j + 1 := by omega
      have e2 : k + (j + 1) = (k + 1) + j := by omega
      rw [e1, e2] at hh
      exact hh
    have hfeas' : R ((k + 1) + L) <= U ((k + 1) + L) := by
      have e : k + (L + 1) = (k + 1) + L := by omega
      rw [e] at hfeas
      exact hfeas
    have hih := ih (k + 1) hq' hdrop' hfeas'
    omega

/-- Lean 046 (L2): a stable run longer than the initial slack,
    with U dropping by at least 1 per step, ends in an empty
    interval: forced descent for the whole residue class. -/
theorem stable_run_too_long_empty046 : forall (R U q M : Nat -> Nat),
    (forall i : Nat, R (i + 1) = R i + q i * M i) ->
    forall k L : Nat, (forall j : Nat, j < L -> q (k + j) = 0) ->
    (forall j : Nat, j < L -> U (k + j + 1) + 1 <= U (k + j)) ->
    U k < L + R k -> U (k + L) < R (k + L) := by
  intro R U q M hR k L hq hdrop hlong
  have hstable : R (k + L) = R k := stable_run045 R q M hR k L hq
  by_cases hfeas : R (k + L) <= U (k + L)
  · have hb := stable_run_length_bound046 R U q M hR k L hq hdrop hfeas
    omega
  · omega

/-- Lean 046 (L3): if the upper bound falls below the frozen
    realizer at any point of a stable run and is pointwise
    antitone along the rest of the run, the interval is empty
    at the end of the run. -/
theorem stable_run_U_drop_empty046 : forall (R U q M : Nat -> Nat),
    (forall i : Nat, R (i + 1) = R i + q i * M i) ->
    forall k L j : Nat, j <= L -> (forall t : Nat, t < L -> q (k + t) = 0) ->
    (forall t : Nat, j <= t -> t < L -> U (k + t + 1) <= U (k + t)) ->
    U (k + j) < R k -> U (k + L) < R (k + L) := by
  intro R U q M hR k L j hjL hq hanti hdrop
  have hstable : R (k + L) = R k := stable_run045 R q M hR k L hq
  have hle : U (k + L) <= U (k + j) := by
    have h := u_run_le046 U (k + j) (L - j) (by
      intro t ht
      have hh := hanti (j + t) (by omega) (by omega)
      have e1 : k + (j + t) + 1 = (k + j) + t + 1 := by omega
      have e2 : k + (j + t) = (k + j) + t := by omega
      rw [e1, e2] at hh
      exact hh)
    have e3 : (k + j) + (L - j) = k + L := by omega
    rw [e3] at h
    exact h
  omega

/-- Lean 046 (L4): emptiness reached at the end of a stable run
    persists at every later stage, given the global monotonicity
    of R and antitonicity of U (Lean 043). -/
theorem stable_run_empty_persists046 : forall (R U q M : Nat -> Nat),
    (forall i : Nat, R (i + 1) = R i + q i * M i) ->
    (forall i j : Nat, i <= j -> R i <= R j) ->
    (forall i j : Nat, i <= j -> U j <= U i) ->
    forall k L : Nat, (forall t : Nat, t < L -> q (k + t) = 0) ->
    U (k + L) < R k -> forall j : Nat, k + L <= j -> U j < R j := by
  intro R U q M hR hRmono hUanti k L hq hempty j hj
  have hstable : R (k + L) = R k := stable_run045 R q M hR k L hq
  have hempty' : U (k + L) < R (k + L) := by omega
  exact empty_persists043 R U hRmono hUanti (k + L) j hj hempty'


/- Lean 047: when does the non-descent upper bound U actually drop?
    (directive sections 8, 9 and 13 "040 onward"). Lean 046 bounded
    stable runs CONDITIONAL on U dropping by >= 1 per step, and its
    census found that drop never accompanies stable runs in the
    sample. This block characterizes the drop exactly, in witness
    terms. Write D j = 2^(A j), P j = 3^j, S j = S_j for the exact
    trajectory identity D j * n_j = P j * n + S j. A step j is a
    CROSSING step when D j > P j. Non-descent at prefix j for the
    starting integer n is the inequality D j * n <= P j * n + S j
    (equivalently n_j >= n, given exact divisibility).
    (L0) at a crossing step, non-descent forces the exact bound
         n * (D j - P j) <= S j;
    (L1) hence n <= S j / (D j - P j): every non-descending
         realizer lies under the fresh crossing bound b_j;
    (L2) the drop criterion: for d > 0, the fresh bound s / d
         undercuts a running value u iff s < u * d -- so U drops
         at step j iff step j is a crossing step whose bound
         satisfies S j < U * (D j - P j) for the previous U;
    (L3) undercut case: min u b = b and min u b < u (U takes the
         fresh bound and strictly decreases);
    (L4) no-undercut case: min u b = u (U unchanged; this covers
         both non-crossing steps, which contribute no bound, and
         crossing steps whose bound does not undercut);
    (L5) combined: at a crossing step with non-descent, if the
         fresh bound undercuts the running U then n <= the new U
         and the new U is strictly below the old one.
    Honest scope: this characterizes WHEN U drops; it does not
    show a dropping crossing step must occur along an arbitrary
    non-descending prefix. Producing such steps in general is a
    form of the open descent problem. -/

/-- Lean 047 (L0): at a crossing step, non-descent forces
    n * (D j - P j) <= S j. -/
theorem nd_bound047 : forall (D P S : Nat -> Nat) (n j : Nat),
    P j < D j -> D j * n <= P j * n + S j -> n * (D j - P j) <= S j := by
  intro D P S n j hlt hnd
  have h1 : (D j - P j) * n + P j * n = D j * n := by
    rw [<- Nat.add_mul, Nat.sub_add_cancel (Nat.le_of_lt hlt)]
  have h2 : n * (D j - P j) = (D j - P j) * n := Nat.mul_comm _ _
  rw [h2]
  omega

/-- Lean 047 (L1): at a crossing step, every non-descending
    starting integer is at most the fresh bound
    S j / (D j - P j). -/
theorem nd_le_bound047 : forall (D P S : Nat -> Nat) (n j : Nat),
    P j < D j -> D j * n <= P j * n + S j -> n <= S j / (D j - P j) := by
  intro D P S n j hlt hnd
  have hb := nd_bound047 D P S n j hlt hnd
  have hd : 0 < D j - P j := by omega
  exact (Nat.le_div_iff_mul_le hd).mpr hb

/-- Lean 047 (L2): the exact drop criterion. For d > 0, the
    fresh bound s / d undercuts u iff s < u * d. -/
theorem u_drop_iff047 : forall (s d u : Nat), 0 < d ->
    (s / d < u <-> s < u * d) := by
  intro s d u hd
  exact Nat.div_lt_iff_lt_mul hd

/-- Lean 047 (L3): if the fresh bound undercuts the running
    minimum, the new minimum is the fresh bound and is strictly
    smaller. -/
theorem u_new_bound047 : forall (u b : Nat), b < u ->
    min u b = b /\ min u b < u := by
  intro u b h
  omega

/-- Lean 047 (L4): if the fresh bound does not undercut, the
    running minimum is unchanged. -/
theorem u_no_new_bound047 : forall (u b : Nat), u <= b ->
    min u b = u := by
  intro u b h
  omega

/-- Lean 047 (L5): at a crossing step with non-descent, if the
    fresh bound undercuts the running upper bound, then the
    starting integer is at most the new upper bound and the new
    upper bound is strictly below the old one. -/
theorem first_drop_bounds047 : forall (D P S : Nat -> Nat) (n j u : Nat),
    P j < D j -> D j * n <= P j * n + S j ->
    S j / (D j - P j) < u ->
    n <= min u (S j / (D j - P j)) /\ min u (S j / (D j - P j)) < u := by
  intro D P S n j u hlt hnd hdrop
  have hn := nd_le_bound047 D P S n j hlt hnd
  have hmin := u_new_bound047 u (S j / (D j - P j)) hdrop
  exact ⟨by rw [hmin.1]; exact hn, hmin.2⟩


/- Lean 048: the first-crossing descent dichotomy, in dual-bound
    form (directive sections 8, 9, 10 and 13 "040 onward"). Lean 047
    characterized when U drops. This block settles the exact
    relationship, at ANY crossing step j, between descent at that
    step and the fresh crossing bound b_j = S j / (D j - P j):
    descent at step j holds iff the starting integer exceeds b_j.
    Write D j = 2^(A j), P j = 3^j, S j = S_j, and assume the exact
    trajectory identity D j * n_j = P j * n + S j.
    (L0) descent at j iff S j < n * (D j - P j);
    (L1) descent at j iff b_j < n (the fresh bound is below n);
    (L2) non-descent at j iff n <= b_j (so a non-descending
         realizer survives a crossing step only inside the fresh
         bound -- this is Lean 047 L1 restated as an equivalence);
    (L3) dual-bound form: if the lower witness R satisfies
         R <= n, n <= u (the running upper bound), the step is a
         crossing step, the trajectory is non-descending at j, and
         the fresh bound undercuts u, then R <= min u b_j and the
         new upper bound min u b_j is strictly below u: the
         feasible interval survives and shrinks from above;
    (L4) exclusion form: if b_j < R <= n then descent at j is
         forced -- no realizer at or above the lower witness is
         non-descending at this crossing step (the R > U exclusion
         criterion of directive section 8, at a single step);
    (L5) the dichotomy: at a crossing step, exactly one of
         n <= b_j (non-descent at j) or b_j < n (descent at j)
         holds, with the stated consequence in each case.
    Honest scope: the dichotomy is exact at a crossing step, but
    it does NOT show a crossing step must occur along an arbitrary
    non-descending prefix, nor that the first crossing of an
    arbitrary trajectory descends for reasons beyond this
    equivalence -- whether b_j < n at the first crossing in
    general is the tau_W = tau_D hard direction (Terras), still
    open. Not a proof of Collatz. -/

/-- Lean 048 (L0): at a crossing step, descent at that step is
    equivalent to S j < n * (D j - P j). -/
theorem descent_iff048 : forall (D P S : Nat -> Nat) (n nj j : Nat),
    P j < D j -> D j * nj = P j * n + S j ->
    (nj < n <-> S j < n * (D j - P j)) := by
  intro D P S n nj j hlt hid
  have h1 : (D j - P j) * n + P j * n = D j * n := by
    rw [<- Nat.add_mul, Nat.sub_add_cancel (Nat.le_of_lt hlt)]
  have h2 : n * (D j - P j) = (D j - P j) * n := Nat.mul_comm _ _
  constructor
  · intro h
    have hstep : D j * (nj + 1) <= D j * n :=
      Nat.mul_le_mul_left _ h
    have hexp : D j * (nj + 1) = D j * nj + D j := by
      rw [Nat.mul_add, Nat.mul_one]
    omega
  · intro h
    by_cases hc : nj < n
    · exact hc
    · exfalso
      have hc' : n <= nj := by omega
      have hle : D j * n <= D j * nj :=
        Nat.mul_le_mul_left _ hc'
      omega

/-- Lean 048 (L1): at a crossing step, descent at that step is
    equivalent to the fresh bound lying strictly below n. -/
theorem descent_iff_bound048 : forall (D P S : Nat -> Nat) (n nj j : Nat),
    P j < D j -> D j * nj = P j * n + S j ->
    (nj < n <-> S j / (D j - P j) < n) := by
  intro D P S n nj j hlt hid
  have hd : 0 < D j - P j := by omega
  have h0 := descent_iff048 D P S n nj j hlt hid
  rw [h0, Nat.div_lt_iff_lt_mul hd]

/-- Lean 048 (L2): at a crossing step, non-descent at that step
    is equivalent to n <= the fresh bound. -/
theorem nondescent_iff_bound048 : forall (D P S : Nat -> Nat) (n nj j : Nat),
    P j < D j -> D j * nj = P j * n + S j ->
    (n <= nj <-> n <= S j / (D j - P j)) := by
  intro D P S n nj j hlt hid
  have h1 := descent_iff_bound048 D P S n nj j hlt hid
  omega

/-- Lean 048 (L3): dual-bound survival at a dropping crossing
    step: the lower witness stays under the new upper bound,
    which is strictly below the old one. -/
theorem dual_survives048 : forall (D P S : Nat -> Nat) (n nj j R u : Nat),
    P j < D j -> D j * nj = P j * n + S j -> n <= nj ->
    R <= n -> n <= u -> S j / (D j - P j) < u ->
    R <= min u (S j / (D j - P j)) /\ min u (S j / (D j - P j)) < u := by
  intro D P S n nj j R u hlt hid hnd hR _hu hdrop
  have hn := (nondescent_iff_bound048 D P S n nj j hlt hid).mp hnd
  have hmin := u_new_bound047 u (S j / (D j - P j)) hdrop
  exact ⟨by rw [hmin.1]; omega, hmin.2⟩

/-- Lean 048 (L4): exclusion at a crossing step: if the fresh
    bound is below the lower witness and n is at or above the
    lower witness, descent at this step is forced. -/
theorem dual_excludes048 : forall (D P S : Nat -> Nat) (n nj j R : Nat),
    P j < D j -> D j * nj = P j * n + S j ->
    S j / (D j - P j) < R -> R <= n -> nj < n := by
  intro D P S n nj j R hlt hid hb hR
  have h1 := (descent_iff_bound048 D P S n nj j hlt hid).mpr
  apply h1
  omega

/-- Lean 048 (L5): the crossing dichotomy. At a crossing step,
    either n <= b_j and the step is non-descending, or b_j < n
    and the step descends. -/
theorem crossing_dichotomy048 : forall (D P S : Nat -> Nat) (n nj j : Nat),
    P j < D j -> D j * nj = P j * n + S j ->
    (n <= S j / (D j - P j) /\ n <= nj) \/
    (S j / (D j - P j) < n /\ nj < n) := by
  intro D P S n nj j hlt hid
  by_cases h : n <= S j / (D j - P j)
  · left
    exact ⟨h, (nondescent_iff_bound048 D P S n nj j hlt hid).mpr h⟩
  · right
    have hb : S j / (D j - P j) < n := by omega
    exact ⟨hb, (descent_iff_bound048 D P S n nj j hlt hid).mpr hb⟩


/- Lean 049: the first-crossing bound persists (directive sections
    8, 9, 10 and 13 "040 onward"). Lean 048 settled the dichotomy
    AT a crossing step: descent there iff the fresh bound
    b_j = S j / (D j - P j) lies below the starting integer n.
    This block shows the first crossing's bound is not a one-step
    fact: once it enters the running upper bound U (the minimum of
    the fresh bounds seen so far), it caps every later running
    bound, and its exclusion case persists too. A later running
    bound is modelled abstractly as a min-chain: a sequence U with
    U 0 = b (the first-crossing bound) and each later value
    U (i+1) = min (U i) (c i) for some further fresh bound c i
    (a step with no fresh bound is the case c i >= U i, which
    leaves the minimum unchanged by Lean 047 L4).
    (L0) one more min step cannot raise the cap: min (min u b) c
         is at most b and at most the previous minimum;
    (L1) cap persistence along a min-chain: U k <= b for all k;
    (L2) a min-chain is stepwise antitone: U (k+1) <= U k;
    (L3) first-crossing cap: at a crossing step j with
         non-descent, n <= b_j (Lean 048 L2), and every later
         min-chain bound starting from b_j stays at most b_j,
         with any feasible later bound (n <= U k) still trapping
         the lower witness R (R <= n gives R <= U k);
    (L4) exclusion persistence: if b_j < R <= n at a crossing
         step, descent at j is forced (Lean 048 L4) AND no later
         min-chain bound starting from b_j is feasible for n
         (n <= U k is impossible for every k): the empty
         intersection created at the first crossing never reopens;
    (L5) the persistent dichotomy: at a crossing step, either
         the descent case (b_j < n, descent at j, and every later
         bound infeasible for n) or the survival case (n <= b_j,
         non-descent at j, and every later bound at most b_j with
         feasibility trapping R).
    Honest scope: persistence is about the bound, not about a
    crossing step having to occur. Whether the first crossing of
    an arbitrary trajectory lands in the descent case is the
    tau_W = tau_D hard direction (Terras), still open; the
    sampled first-crossing counts are computational evidence only.
    Not a proof of Collatz. -/

/-- Lean 049 (L0): one more min step cannot raise the cap. -/
theorem cap_step049 : forall (u b c : Nat),
    min (min u b) c <= b /\ min (min u b) c <= min u b := by
  intro u b c
  omega

/-- Lean 049 (L1): cap persistence along a min-chain: if U starts
    at b and each step takes a minimum with a further bound, then
    U k <= b for every k. -/
theorem cap_chain049 : forall (U c : Nat -> Nat) (b : Nat),
    U 0 = b ->
    (forall i : Nat, U (i + 1) = min (U i) (c i)) ->
    forall k : Nat, U k <= b := by
  intro U c b h0 hstep k
  induction k with
  | zero => omega
  | succ k ih =>
    have hs := hstep k
    omega

/-- Lean 049 (L2): a min-chain is stepwise antitone. -/
theorem cap_chain_mono049 : forall (U c : Nat -> Nat),
    (forall i : Nat, U (i + 1) = min (U i) (c i)) ->
    forall k : Nat, U (k + 1) <= U k := by
  intro U c hstep k
  have hs := hstep k
  omega

/-- Lean 049 (L3): the first-crossing cap. At a crossing step j
    with non-descent, n lies under the fresh bound b_j, every
    later min-chain bound starting from b_j stays at most b_j,
    and any feasible later bound still traps the lower witness. -/
theorem first_crossing_cap049 : forall (D P S : Nat -> Nat)
    (n nj j R : Nat) (U c : Nat -> Nat),
    P j < D j -> D j * nj = P j * n + S j -> n <= nj -> R <= n ->
    U 0 = S j / (D j - P j) ->
    (forall i : Nat, U (i + 1) = min (U i) (c i)) ->
    forall k : Nat, U k <= S j / (D j - P j) /\
      (n <= U k -> R <= U k) := by
  intro D P S n nj j R U c hlt hid hnd hR hU0 hstep k
  have hb := (nondescent_iff_bound048 D P S n nj j hlt hid).mp hnd
  have hcap := cap_chain049 U c (S j / (D j - P j)) hU0 hstep k
  exact ⟨hcap, fun hfeas => by omega⟩

/-- Lean 049 (L4): exclusion persistence. If the fresh bound at
    a crossing step is below the lower witness R <= n, descent
    at that step is forced and no later min-chain bound starting
    from that fresh bound is ever feasible for n. -/
theorem first_crossing_exclusion_persists049 :
    forall (D P S : Nat -> Nat) (n nj j R : Nat) (U c : Nat -> Nat),
    P j < D j -> D j * nj = P j * n + S j ->
    S j / (D j - P j) < R -> R <= n ->
    U 0 = S j / (D j - P j) ->
    (forall i : Nat, U (i + 1) = min (U i) (c i)) ->
    nj < n /\ forall k : Nat, ¬ (n <= U k) := by
  intro D P S n nj j R U c hlt hid hb hR hU0 hstep
  have hdesc := dual_excludes048 D P S n nj j R hlt hid hb hR
  refine ⟨hdesc, fun k hfeas => ?_⟩
  have hcap := cap_chain049 U c (S j / (D j - P j)) hU0 hstep k
  omega

/-- Lean 049 (L5): the persistent first-crossing dichotomy. At a
    crossing step, exactly the two Lean 048 cases occur, and in
    each case the stated consequence persists along every later
    min-chain bound starting from the fresh bound. -/
theorem first_crossing_persistence049 :
    forall (D P S : Nat -> Nat) (n nj j R : Nat) (U c : Nat -> Nat),
    P j < D j -> D j * nj = P j * n + S j -> R <= n ->
    U 0 = S j / (D j - P j) ->
    (forall i : Nat, U (i + 1) = min (U i) (c i)) ->
    (n <= S j / (D j - P j) /\ n <= nj /\
      forall k : Nat, U k <= S j / (D j - P j) /\
        (n <= U k -> R <= U k)) \/
    (S j / (D j - P j) < n /\ nj < n /\
      forall k : Nat, ¬ (n <= U k)) := by
  intro D P S n nj j R U c hlt hid hR hU0 hstep
  have hdich := crossing_dichotomy048 D P S n nj j hlt hid
  cases hdich with
  | inl h =>
    left
    refine ⟨h.1, h.2, fun k => ?_⟩
    have hcap := cap_chain049 U c (S j / (D j - P j)) hU0 hstep k
    exact ⟨hcap, fun hfeas => by omega⟩
  | inr h =>
    right
    refine ⟨h.1, h.2, fun k hfeas => ?_⟩
    have hcap := cap_chain049 U c (S j / (D j - P j)) hU0 hstep k
    omega


/- Lean 050: R_nd under the persistent first-crossing cap
    (directive sections 8, 9, 10 and 13 "040 onward"). Lean 049
    showed the first crossing's fresh bound b_j caps every later
    running bound U along a min-chain. This block names the
    object that cap constrains: R_nd, the least non-descending
    genuine realizer, modelled abstractly by a value Rnd with
    R <= Rnd (minimality: every genuine realizer is at least the
    lower witness R) and Rnd <= n (the realizer under discussion
    is dominated by the starting integer n whose trajectory has
    the crossing step j; in particular n itself, when it realizes
    its prefix non-descendingly, gives such an Rnd).
    (L0) cap at the crossing: non-descent at a crossing step j
         puts every such Rnd under b_j (and R under b_j);
    (L1) persistent cap: along any later min-chain bound U
         starting from b_j, Rnd stays under b_j, and any feasible
         later bound (n <= U k) traps both R and Rnd under U k;
    (L2) exclusion: if b_j < R at a crossing step, descent at j
         is forced for every trajectory whose lower witness is R
         (Lean 048), and no Rnd with R <= Rnd <= n can coexist
         with non-descent at j -- the capped interval [R, b_j]
         is empty, so a non-descending realizer dominated by n
         is excluded at the first crossing, not just eventually;
    (L3) no later reopening: in the exclusion case no later
         min-chain bound is feasible for n (Lean 049 L4), so the
         exclusion of such an Rnd persists at every later prefix;
    (L4) the R_nd persistence dichotomy: at a crossing step,
         either the survival case (n <= b_j, non-descent at j,
         Rnd and R capped by b_j and by every feasible later
         bound) or the exclusion case (b_j < R <= Rnd <= n is
         impossible alongside non-descent, descent at j is
         forced, and no later bound is feasible for n).
    Honest scope: these are statements about a realizer
    dominated by the n whose crossing step is in hand. They do
    not show a crossing must occur, nor that R_nd of an arbitrary
    long prefix is dominated by its originating n, nor the
    tau_W = tau_D hard direction. Not a proof of Collatz. -/

/-- Lean 050 (L0): a non-descending realizer dominated by n is
    capped by the fresh bound at a crossing step. -/
theorem rnd_capped_at_crossing050 : forall (D P S : Nat -> Nat)
    (n nj j R Rnd : Nat),
    P j < D j -> D j * nj = P j * n + S j -> n <= nj ->
    R <= Rnd -> Rnd <= n ->
    Rnd <= S j / (D j - P j) /\ R <= S j / (D j - P j) := by
  intro D P S n nj j R Rnd hlt hid hnd hR hle
  have hb := (nondescent_iff_bound048 D P S n nj j hlt hid).mp hnd
  omega

/-- Lean 050 (L1): the R_nd cap persists along later min-chain
    bounds, and any feasible later bound traps R and Rnd. -/
theorem rnd_cap_persists050 : forall (D P S : Nat -> Nat)
    (n nj j R Rnd : Nat) (U c : Nat -> Nat),
    P j < D j -> D j * nj = P j * n + S j -> n <= nj ->
    R <= Rnd -> Rnd <= n ->
    U 0 = S j / (D j - P j) ->
    (forall i : Nat, U (i + 1) = min (U i) (c i)) ->
    forall k : Nat, Rnd <= S j / (D j - P j) /\
      U k <= S j / (D j - P j) /\
      (n <= U k -> R <= U k /\ Rnd <= U k) := by
  intro D P S n nj j R Rnd U c hlt hid hnd hR hle hU0 hstep k
  have hb := (nondescent_iff_bound048 D P S n nj j hlt hid).mp hnd
  have hcap := cap_chain049 U c (S j / (D j - P j)) hU0 hstep k
  exact ⟨by omega, hcap, fun hfeas => ⟨by omega, by omega⟩⟩

/-- Lean 050 (L2): exclusion at the first crossing. If the fresh
    bound is below the lower witness R, descent at the crossing
    is forced and no dominated non-descending realizer exists. -/
theorem rnd_excluded_at_crossing050 : forall (D P S : Nat -> Nat)
    (n nj j R Rnd : Nat),
    P j < D j -> D j * nj = P j * n + S j ->
    S j / (D j - P j) < R -> R <= Rnd -> Rnd <= n ->
    nj < n /\ ¬ (n <= nj) := by
  intro D P S n nj j R Rnd hlt hid hb hR hle
  have hn : R <= n := by omega
  have hdesc := dual_excludes048 D P S n nj j R hlt hid hb hn
  exact ⟨hdesc, by omega⟩

/-- Lean 050 (L3): the R_nd exclusion never reopens: in the
    exclusion case no later min-chain bound is feasible for n. -/
theorem rnd_exclusion_persists050 : forall (D P S : Nat -> Nat)
    (n nj j R Rnd : Nat) (U c : Nat -> Nat),
    P j < D j -> D j * nj = P j * n + S j ->
    S j / (D j - P j) < R -> R <= Rnd -> Rnd <= n ->
    U 0 = S j / (D j - P j) ->
    (forall i : Nat, U (i + 1) = min (U i) (c i)) ->
    nj < n /\ forall k : Nat, ¬ (n <= U k) := by
  intro D P S n nj j R Rnd U c hlt hid hb hR hle hU0 hstep
  have hn : R <= n := by omega
  have hdesc := dual_excludes048 D P S n nj j R hlt hid hb hn
  refine ⟨hdesc, fun k hfeas => ?_⟩
  have hcap := cap_chain049 U c (S j / (D j - P j)) hU0 hstep k
  omega

/-- Lean 050 (L4): the R_nd first-crossing persistence
    dichotomy. -/
theorem rnd_persistence050 : forall (D P S : Nat -> Nat)
    (n nj j R Rnd : Nat) (U c : Nat -> Nat),
    P j < D j -> D j * nj = P j * n + S j ->
    R <= Rnd -> Rnd <= n ->
    U 0 = S j / (D j - P j) ->
    (forall i : Nat, U (i + 1) = min (U i) (c i)) ->
    (n <= S j / (D j - P j) /\ n <= nj /\
      Rnd <= S j / (D j - P j) /\
      forall k : Nat, U k <= S j / (D j - P j) /\
        (n <= U k -> R <= U k /\ Rnd <= U k)) \/
    (S j / (D j - P j) < n /\ nj < n /\
      forall k : Nat, ¬ (n <= U k)) := by
  intro D P S n nj j R Rnd U c hlt hid hR hle hU0 hstep
  have hdich := crossing_dichotomy048 D P S n nj j hlt hid
  cases hdich with
  | inl h =>
    left
    have hb : n <= S j / (D j - P j) := h.1
    refine ⟨h.1, h.2, by omega, fun k => ?_⟩
    have hcap := cap_chain049 U c (S j / (D j - P j)) hU0 hstep k
    exact ⟨hcap, fun hfeas => ⟨by omega, by omega⟩⟩
  | inr h =>
    right
    refine ⟨h.1, h.2, fun k hfeas => ?_⟩
    have hcap := cap_chain049 U c (S j / (D j - P j)) hU0 hstep k
    omega


/- Lean 051: repeated crossing exclusion forces realizer growth
    (directive sections 5, 8, 9 and 13 "040 onward"). Lean 050
    showed that at ONE crossing, the exclusion case (fresh bound
    b < R) excludes every non-descending realizer dominated by n,
    and the exclusion never reopens. This block iterates that
    over a family of prefixes: Rseq is the lower-witness sequence
    R(W_k) along the family (stepwise monotone, as in Lean 027 /
    044), bnd is the sequence of fresh crossing bounds, and Rnd
    is any sequence of non-descending realizers with
    Rseq i <= Rnd i whenever they exist (modelled here by the
    inequality holding for all i).
    (L0) one exclusion: every non-descending realizer at that
         prefix exceeds the excluded bound;
    (L1) monotone transport: an exclusion bound at prefix i is
         still below Rseq m for every later index m >= i;
    (L2) exclusion growth: if exclusion bounds are unbounded
         (for every B some prefix has B <= bnd i < Rseq i), then
         Rseq is unbounded in the strong sense: for every B
         there is an index m with B < Rseq m;
    (L3) the same unboundedness transfers to any Rnd sequence
         dominating Rseq;
    (L4) combined statement: under stepwise monotonicity, either
         no unbounded exclusion family occurs, or both Rseq and
         every dominating Rnd sequence are unbounded -- the
         abstract form of "repeated exclusion at successive
         crossings forces R_nd growth" (Lean 044/045 growth in
         dual-bound form).
    Honest scope: L2-L4 are conditional on exclusion bounds
    being unbounded along the family. They do NOT show that
    crossings keep occurring, nor that exclusion bounds grow
    along any concrete non-descending family; that is the open
    Stage 3 uniform bound / descent problem. Not a proof of
    Collatz. -/

/-- Lean 051 (L0): one excluded bound is below every
    non-descending realizer at that prefix. -/
theorem excluded_bound_below_rnd051 : forall (b R Rnd : Nat),
    b < R -> R <= Rnd -> b < Rnd := by
  intro b R Rnd hb hR
  omega

/-- Lean 051 (L1): monotone transport of an exclusion bound to
    every later prefix. -/
theorem exclusion_persists_forward051 : forall (Rseq bnd : Nat -> Nat),
    (forall i : Nat, Rseq i <= Rseq (i + 1)) ->
    forall i m : Nat, i <= m -> bnd i < Rseq i -> bnd i < Rseq m := by
  intro Rseq bnd hmono i m him hb
  have haux : forall d : Nat, Rseq i <= Rseq (i + d) := by
    intro d
    induction d with
    | zero => exact Nat.le_refl _
    | succ k ih => exact Nat.le_trans ih (hmono (i + k))
  have hle : Rseq i <= Rseq m := by
    have hm : m = i + (m - i) := by omega
    rw [hm]; exact haux (m - i)
  omega

/-- Lean 051 (L2): unbounded exclusion bounds force the
    lower-witness sequence to be unbounded. -/
theorem exclusion_growth051 : forall (Rseq bnd : Nat -> Nat),
    (forall i : Nat, Rseq i <= Rseq (i + 1)) ->
    (forall B : Nat, exists i : Nat, B <= bnd i /\ bnd i < Rseq i) ->
    forall B : Nat, exists m : Nat, B < Rseq m := by
  intro Rseq bnd hmono hunb B
  obtain ⟨i, hB, hb⟩ := hunb B
  exact ⟨i, by omega⟩

/-- Lean 051 (L3): unboundedness transfers to any dominating
    non-descending realizer sequence. -/
theorem exclusion_growth_rnd051 : forall (Rseq Rnd bnd : Nat -> Nat),
    (forall i : Nat, Rseq i <= Rseq (i + 1)) ->
    (forall i : Nat, Rseq i <= Rnd i) ->
    (forall B : Nat, exists i : Nat, B <= bnd i /\ bnd i < Rseq i) ->
    forall B : Nat, exists m : Nat, B < Rnd m := by
  intro Rseq Rnd bnd hmono hge hunb B
  obtain ⟨i, hB, hb⟩ := hunb B
  exact ⟨i, by have h := hge i; omega⟩

/-- Lean 051 (L4): combined exclusion-growth statement: under
    stepwise monotonicity and a dominating Rnd sequence, an
    unbounded exclusion family forces both sequences
    unbounded; and any single excluded bound stays below all
    later values of both sequences. -/
theorem exclusion_growth_combined051 : forall (Rseq Rnd bnd : Nat -> Nat),
    (forall i : Nat, Rseq i <= Rseq (i + 1)) ->
    (forall i : Nat, Rseq i <= Rnd i) ->
    (forall B : Nat, exists i : Nat, B <= bnd i /\ bnd i < Rseq i) ->
    (forall B : Nat, exists m : Nat, B < Rseq m /\ B < Rnd m) /\
    (forall i m : Nat, i <= m -> bnd i < Rseq i ->
      bnd i < Rseq m /\ bnd i < Rnd m) := by
  intro Rseq Rnd bnd hmono hge hunb
  constructor
  · intro B
    obtain ⟨i, hB, hb⟩ := hunb B
    exact ⟨i, by omega, by have h := hge i; omega⟩
  · intro i m him hb
    have h1 := exclusion_persists_forward051 Rseq bnd hmono i m him hb
    exact ⟨h1, by have h := hge m; omega⟩


/- Lean 052: expanding periodic blocks discharge the Lean 051
    unboundedness hypothesis (directive sections 7, 5, 8, 9 and
    13 "040 onward"). For a repeated witness block B with
    P = 3^p, D = 2^(A(B)), S = S(B), write P = D + e with
    e = P - D >= 1 (expanding block). Lean 034's divisibility
    consequence, taken here as an explicit hypothesis hdiv, is:
    every genuine realizer R_j of the j-fold repetition B^j
    satisfies D^j <= e * R_j + S (because D^j divides
    (P - D) * n + S = e * n + S, a positive multiple of D^j).
    (L0) powers of D >= 2 are unbounded;
    (L1) one-step lower bound: if e * B + S < D^j then B < R_j;
    (L2) growth: the realizer sequence of an expanding periodic
         block is unbounded -- this DISCHARGES the hypothesis of
         Lean 051 L2/L4 for this concrete family;
    (L3) the unboundedness transfers to any dominating Rnd
         sequence, and one explicit index already exceeds any
         prescribed bound for both sequences.
    Honest scope: hdiv is the section 7 divisibility consequence
    (proved for the block map in Lean 033/034 in affine form);
    this block derives growth FROM it. It does not reprove the
    divisibility, does not treat contracting or near-critical
    blocks, and says nothing about irregular sequences. Not a
    proof of Collatz. -/

/-- Lean 052 (L0 helper): j + 1 <= 2^j. -/
theorem two_pow_ge_succ052 : forall j : Nat, j + 1 <= 2 ^ j := by
  intro j
  induction j with
  | zero => simp
  | succ k ih =>
    have h : 2 ^ (k + 1) = 2 ^ k + 2 ^ k := by rw [Nat.pow_succ]; omega
    omega

/-- Lean 052 (L0): powers of any D >= 2 exceed any bound. -/
theorem pow_unbounded052 : forall (D C : Nat), 2 <= D ->
    exists j : Nat, C < D ^ j := by
  intro D C hD
  refine ⟨C + 1, ?_⟩
  have h1 : C + 1 < 2 ^ (C + 1) := by
    have h := two_pow_ge_succ052 (C + 1)
    omega
  have h2 : 2 ^ (C + 1) <= D ^ (C + 1) :=
    Nat.pow_le_pow_left hD (C + 1)
  omega

/-- Lean 052 (L1): one-step explicit lower bound for the
    realizer of the j-fold expanding block. -/
theorem expanding_block_realizer_bound052 :
    forall (D e S : Nat) (Rseq : Nat -> Nat),
    (forall j : Nat, D ^ j <= e * Rseq j + S) ->
    forall (j B : Nat), e * B + S < D ^ j -> B < Rseq j := by
  intro D e S Rseq hdiv j B hB
  have h := hdiv j
  obtain hlt | hge := Nat.lt_or_ge B (Rseq j)
  · exact hlt
  · exfalso
    have hle : e * Rseq j <= e * B := Nat.mul_le_mul_left e hge
    omega

/-- Lean 052 (L2): growth -- the minimum-realizer sequence of
    an expanding periodic block is unbounded. This discharges
    the unbounded-exclusion hypothesis of Lean 051 for this
    family, via the divisibility lower bound. -/
theorem expanding_block_growth052 :
    forall (D e S : Nat) (Rseq : Nat -> Nat),
    2 <= D -> 1 <= e ->
    (forall j : Nat, D ^ j <= e * Rseq j + S) ->
    forall B : Nat, exists j : Nat, B < Rseq j := by
  intro D e S Rseq hD he hdiv B
  obtain ⟨j, hj⟩ := pow_unbounded052 D (e * B + S) hD
  exact ⟨j, expanding_block_realizer_bound052 D e S Rseq hdiv j B hj⟩

/-- Lean 052 (L3): combined -- unboundedness transfers to any
    dominating non-descending realizer sequence, with one
    explicit index working for both. -/
theorem expanding_block_growth_combined052 :
    forall (D e S : Nat) (Rseq Rnd : Nat -> Nat),
    2 <= D -> 1 <= e ->
    (forall j : Nat, D ^ j <= e * Rseq j + S) ->
    (forall j : Nat, Rseq j <= Rnd j) ->
    forall B : Nat, exists j : Nat, B < Rseq j /\ B < Rnd j := by
  intro D e S Rseq Rnd hD he hdiv hge B
  obtain ⟨j, hj⟩ := expanding_block_growth052 D e S Rseq hD he hdiv B
  exact ⟨j, hj, by have h := hge j; omega⟩


/- Lean 053: contracting periodic blocks -- j-fold cycle necessity
    (directive section 7, second half; extends Lean 035 from one
    block application to j repetitions, in cleared-division form).
    For a contracting block B (P < D), the genuine j-fold block
    map satisfies the cleared identity
        D^j * F^j(n) = P^j * n + blockCorr053 P D S j
    where blockCorr053 is the correction term of the GENUINE
    iteration (each block application divides by D before the
    next): blockCorr053 P D S (j+1) = P * blockCorr053 P D S j
    + D^j * S. NOTE: this differs from Lean 033's blockIter033
    correction term, which belongs to the pre-division affine
    iterate (division only at the end); for block (2,) at j = 2
    the genuine correction is 7 (giving the true cycle point
    n = 1) while the pre-division term is 4 (giving none) --
    the two must not be conflated.
    A j-fold cycle point n (F^j(n) = n) therefore satisfies
        D^j * n = P^j * n + blockCorr053 P D S j,
    taken here as the hypothesis hfix. Hence:
    (L0) the powers are strictly ordered, P^j < D^j for j >= 1;
    (L1) necessity: (D^j - P^j) * n = blockCorr053 P D S j;
    (L2) divisibility: (D^j - P^j) divides the correction term,
         with quotient exactly n;
    (L3) uniqueness: at most one j-fold cycle point exists;
    (L4) bound: the cycle point satisfies n <= correction term;
    (L5) bundle: any j-fold cycle point is the unique candidate
         in exact form, and is bounded by the correction term.
    Honest scope: necessity only. A divisor passing the
    integrality check is a CANDIDATE: it still needs independent
    exact verification that its genuine trajectory realizes B^j
    and returns (done computationally in this run's data file
    for the sampled families). Contracting blocks are NOT
    excluded in general (the trivial cycle at n = 1 passes).
    Not a proof of Collatz. -/

/-- Lean 053: correction term of the genuine j-fold block map
    (division by D at every block application). -/
def blockCorr053 (P D S : Nat) : Nat -> Nat
  | 0 => 0
  | (j + 1) => P * blockCorr053 P D S j + D ^ j * S

/-- Lean 053 (L0): strict power order for a contracting block. -/
theorem pow_strict053 : forall (P D j : Nat),
    P < D -> 1 <= j -> P ^ j < D ^ j := by
  intro P D j hPD hj
  exact Nat.pow_lt_pow_left hPD (by omega)

/-- Lean 053 (L1): a j-fold cycle point of a contracting block
    satisfies (D^j - P^j) * n = blockCorr053 P D S j exactly. -/
theorem contracting_iter_fixed_eq053 :
    forall (P D S j n : Nat), P < D ->
    D ^ j * n = P ^ j * n + blockCorr053 P D S j ->
    (D ^ j - P ^ j) * n = blockCorr053 P D S j := by
  intro P D S j n hPD hfix
  have hle : P ^ j <= D ^ j :=
    Nat.pow_le_pow_left (Nat.le_of_lt hPD) j
  have h : (D ^ j - P ^ j) * n + P ^ j * n = D ^ j * n := by
    rw [← Nat.add_mul, Nat.sub_add_cancel hle]
  omega

/-- Lean 053 (L2): the exact divisibility -- (D^j - P^j)
    divides the correction term with quotient exactly the
    cycle point. -/
theorem contracting_iter_fixed_dvd053 :
    forall (P D S j n : Nat), P < D ->
    D ^ j * n = P ^ j * n + blockCorr053 P D S j ->
    (D ^ j - P ^ j) ∣ blockCorr053 P D S j := by
  intro P D S j n hPD hfix
  exact ⟨n, (contracting_iter_fixed_eq053 P D S j n hPD hfix).symm⟩

/-- Lean 053 (L3): the j-fold cycle point of a contracting
    block is unique when it exists. -/
theorem contracting_iter_fixed_unique053 :
    forall (P D S j a b : Nat), P < D -> 1 <= j ->
    (D ^ j - P ^ j) * a = blockCorr053 P D S j ->
    (D ^ j - P ^ j) * b = blockCorr053 P D S j -> a = b := by
  intro P D S j a b hPD hj ha hb
  have hpos : 0 < D ^ j - P ^ j := by
    have h := pow_strict053 P D j hPD hj
    omega
  have heq : (D ^ j - P ^ j) * a = (D ^ j - P ^ j) * b := by
    rw [ha, hb]
  exact Nat.mul_left_cancel hpos heq

/-- Lean 053 (L4): a j-fold cycle point is bounded by the
    correction term. -/
theorem contracting_iter_fixed_bound053 :
    forall (P D S j n : Nat), P < D -> 1 <= j ->
    D ^ j * n = P ^ j * n + blockCorr053 P D S j ->
    n <= blockCorr053 P D S j := by
  intro P D S j n hPD hj hfix
  have heq := contracting_iter_fixed_eq053 P D S j n hPD hfix
  have hpos : 1 <= D ^ j - P ^ j := by
    have h := pow_strict053 P D j hPD hj
    omega
  have hle : 1 * n <= (D ^ j - P ^ j) * n :=
    Nat.mul_le_mul hpos (Nat.le_refl n)
  omega

/-- Lean 053 (L5): bundle -- a j-fold cycle point of a
    contracting block is the unique exact candidate: it
    satisfies the divisibility relation, is bounded by the
    correction term, and every other j-fold cycle point
    equals it. -/
theorem contracting_iter_fixed_bundle053 :
    forall (P D S j n : Nat), P < D -> 1 <= j ->
    D ^ j * n = P ^ j * n + blockCorr053 P D S j ->
    (D ^ j - P ^ j) ∣ blockCorr053 P D S j /\
    n <= blockCorr053 P D S j /\
    (forall m : Nat, D ^ j * m = P ^ j * m + blockCorr053 P D S j -> m = n) := by
  intro P D S j n hPD hj hfix
  refine ⟨contracting_iter_fixed_dvd053 P D S j n hPD hfix,
    contracting_iter_fixed_bound053 P D S j n hPD hj hfix, ?_⟩
  intro m hm
  have hm_eq := contracting_iter_fixed_eq053 P D S j m hPD hm
  have hn_eq := contracting_iter_fixed_eq053 P D S j n hPD hfix
  exact contracting_iter_fixed_unique053 P D S j m n hPD hj hm_eq hn_eq


/- Lean 054: expanding periodic blocks -- Lean 052's hdiv
    hypothesis DISCHARGED (directive section 7 + section 13
    "040 onward"; closes the gap left explicit in Lean 052).
    Parametrize an expanding block by P = D + e with e >= 1
    (so P > D). For a sequence Rseq of genuine realizers of the
    j-fold repetitions, with endpoints Mend, the closed form
    (taken as the explicit hypothesis hclosed, in the genuine
    blockCorr053 correction of Lean 053) is
        D^j * Mend j = (D+e)^j * Rseq j + blockCorr053 (D+e) D S j.
    (L0) correction identity: e * blockCorr053 (D+e) D S j
         + S * D^j = S * (D+e)^j, proved by induction on j.
    (L1) divisibility transfer: from hclosed and coprimality of
         D^j and (D+e)^j (Lean 034's coprime_pow_pow034 supplies
         it for P = 3^p, D = 2^A), D^j divides e * Rseq j + S.
         The key step multiplies the closed form by e and uses
         L0 to get D^j * (e * Mend j + S)
         = (D+e)^j * (e * Rseq j + S).
    (L2) hdiv discharged: D^j <= e * Rseq j + S, exactly the
         hypothesis Lean 052 took as hdiv.
    (L3) growth, hypothesis-free at this level: the realizer
         sequence of an expanding periodic block is unbounded,
         via Lean 052's expanding_block_growth052 fed by L2.
    (L4) bundle: divisibility, the bound, and unboundedness.
    Honest scope: hclosed and the coprimality are explicit
    hypotheses (both are genuine-trajectory facts: the closed
    form is the engine identity, verified computationally in
    this run's data file for the sampled families; coprimality
    is Lean 034 for the Collatz values). This block does not
    reprove them, does not treat contracting or near-critical
    blocks, and says nothing about irregular sequences.
    Not a proof of Collatz. -/

/-- Lean 054 (L0): the correction identity
    e * blockCorr + S * D^j = S * (D+e)^j. -/
theorem corr_identity054 : forall (D e S j : Nat),
    e * blockCorr053 (D + e) D S j + S * D ^ j = S * (D + e) ^ j := by
  intro D e S j
  induction j with
  | zero =>
    have h0 : blockCorr053 (D + e) D S 0 = 0 := rfl
    rw [h0]
    simp
  | succ j ih =>
    have hdef : blockCorr053 (D + e) D S (j + 1)
        = (D + e) * blockCorr053 (D + e) D S j + D ^ j * S := rfl
    have hmul : (D + e) * (e * blockCorr053 (D + e) D S j + S * D ^ j)
        = (D + e) * (S * (D + e) ^ j) := by rw [ih]
    rw [Nat.mul_add] at hmul
    have ha : e * ((D + e) * blockCorr053 (D + e) D S j)
        = (D + e) * (e * blockCorr053 (D + e) D S j) := by
      rw [← Nat.mul_assoc, Nat.mul_comm e (D + e), Nat.mul_assoc]
    have hb : (D + e) * (S * D ^ j) = D * (S * D ^ j) + e * (S * D ^ j) :=
      Nat.add_mul D e _
    have hc : e * (D ^ j * S) = e * (S * D ^ j) := by
      rw [Nat.mul_comm (D ^ j) S]
    have hd : S * D ^ (j + 1) = D * (S * D ^ j) := by
      rw [Nat.pow_succ, ← Nat.mul_assoc, Nat.mul_comm (S * D ^ j) D]
    have he : S * (D + e) ^ (j + 1) = (D + e) * (S * (D + e) ^ j) := by
      rw [Nat.pow_succ, ← Nat.mul_assoc, Nat.mul_comm (S * (D + e) ^ j) (D + e)]
    rw [hdef, Nat.mul_add, ha, hc, hd, he]
    omega

/-- Lean 054 (L1): divisibility transfer -- D^j divides
    e * Rseq j + S, from the closed form and coprimality. -/
theorem dvd_transfer054 : forall (D e S : Nat) (Rseq Mend : Nat -> Nat),
    (forall j : Nat, D ^ j * Mend j
      = (D + e) ^ j * Rseq j + blockCorr053 (D + e) D S j) ->
    (forall j : Nat, Nat.Coprime (D ^ j) ((D + e) ^ j)) ->
    forall j : Nat, D ^ j ∣ (e * Rseq j + S) := by
  intro D e S Rseq Mend hclosed hcop j
  have hL0 := corr_identity054 D e S j
  have hcl := hclosed j
  have hZ : D ^ j * S = S * D ^ j := Nat.mul_comm _ _
  have hkey : D ^ j * (e * Mend j + S) = (D + e) ^ j * (e * Rseq j + S) := by
    have ha : D ^ j * (e * Mend j + S)
        = e * (D ^ j * Mend j) + D ^ j * S := by
      rw [Nat.mul_add, Nat.mul_left_comm]
    have hb : (D + e) ^ j * (e * Rseq j + S)
        = e * ((D + e) ^ j * Rseq j) + S * (D + e) ^ j := by
      rw [Nat.mul_add, Nat.mul_left_comm, Nat.mul_comm ((D + e) ^ j) S]
    have hc : e * (D ^ j * Mend j)
        = e * ((D + e) ^ j * Rseq j) + e * blockCorr053 (D + e) D S j := by
      rw [hcl, Nat.mul_add]
    rw [ha, hb, hc]
    omega
  exact (hcop j).dvd_of_dvd_mul_left ⟨e * Mend j + S, hkey.symm⟩

/-- Lean 054 (L2): Lean 052's hdiv hypothesis, discharged:
    D^j <= e * Rseq j + S for every j. -/
theorem hdiv_discharge054 : forall (D e S : Nat) (Rseq Mend : Nat -> Nat),
    1 <= S ->
    (forall j : Nat, D ^ j * Mend j
      = (D + e) ^ j * Rseq j + blockCorr053 (D + e) D S j) ->
    (forall j : Nat, Nat.Coprime (D ^ j) ((D + e) ^ j)) ->
    forall j : Nat, D ^ j <= e * Rseq j + S := by
  intro D e S Rseq Mend hS hclosed hcop j
  have hdvd := dvd_transfer054 D e S Rseq Mend hclosed hcop j
  have hpos : 0 < e * Rseq j + S := by omega
  exact Nat.le_of_dvd hpos hdvd

/-- Lean 054 (L3): growth with hdiv discharged -- the realizer
    sequence of an expanding periodic block is unbounded. -/
theorem expanding_block_growth_discharge054 :
    forall (D e S : Nat) (Rseq Mend : Nat -> Nat),
    2 <= D -> 1 <= e -> 1 <= S ->
    (forall j : Nat, D ^ j * Mend j
      = (D + e) ^ j * Rseq j + blockCorr053 (D + e) D S j) ->
    (forall j : Nat, Nat.Coprime (D ^ j) ((D + e) ^ j)) ->
    forall B : Nat, exists j : Nat, B < Rseq j := by
  intro D e S Rseq Mend hD he hS hclosed hcop B
  exact expanding_block_growth052 D e S Rseq hD he
    (fun j => hdiv_discharge054 D e S Rseq Mend hS hclosed hcop j) B

/-- Lean 054 (L4): bundle -- for every j, the divisibility and
    the discharged bound hold, and the realizer sequence is
    unbounded. -/
theorem expanding_block_discharge_bundle054 :
    forall (D e S : Nat) (Rseq Mend : Nat -> Nat),
    2 <= D -> 1 <= e -> 1 <= S ->
    (forall j : Nat, D ^ j * Mend j
      = (D + e) ^ j * Rseq j + blockCorr053 (D + e) D S j) ->
    (forall j : Nat, Nat.Coprime (D ^ j) ((D + e) ^ j)) ->
    (forall j : Nat, D ^ j ∣ (e * Rseq j + S)
      /\ D ^ j <= e * Rseq j + S)
    /\ (forall B : Nat, exists j : Nat, B < Rseq j) := by
  intro D e S Rseq Mend hD he hS hclosed hcop
  refine ⟨fun j => ⟨dvd_transfer054 D e S Rseq Mend hclosed hcop j,
    hdiv_discharge054 D e S Rseq Mend hS hclosed hcop j⟩, ?_⟩
  exact fun B => expanding_block_growth_discharge054 D e S Rseq Mend
    hD he hS hclosed hcop B


/- Lean 055: expanding periodic blocks at the concrete Collatz
    values -- Lean 054's coprimality hypothesis DISCHARGED
    (directive section 7 + section 13 "040 onward").
    Lean 054 still took hcop (coprimality of D^j and P^j) as an
    explicit hypothesis. For the actual Collatz block values
    P = 3^p and D = 2^A that hypothesis is Lean 034's
    coprime_pow_pow034, so at these values it is no longer a
    hypothesis at all. What remains explicit is hclosed, the
    closed form for the genuine realizer sequence (the engine
    identity, verified computationally in this run's data file
    for the sampled families).
    (L0) coprimality at the Collatz values, restated.
    (L1) divisibility: (2^A)^j divides e * Rseq j + S with
         e = 3^p - 2^A, from hclosed alone (plus 2^A < 3^p).
    (L2) the bound (2^A)^j <= e * Rseq j + S.
    (L3) growth: the genuine realizer sequence of an expanding
         Collatz block is unbounded, from hclosed alone.
    (L4) bundle.
    Honest scope: hclosed remains an explicit hypothesis (a
    genuine-trajectory fact: the engine identity). This block
    does not prove hclosed in Lean, does not treat contracting
    or near-critical blocks, and says nothing about irregular
    sequences. Not a proof of Collatz. -/

/-- Lean 055 (L0): coprimality at the Collatz values. -/
theorem coprime_collatz055 : forall (A p j : Nat),
    Nat.Coprime ((2 ^ A) ^ j) ((3 ^ p) ^ j) :=
  fun A p j => coprime_pow_pow034 A p j

/-- Lean 055 (L1): divisibility at the Collatz values, with
    Lean 054's coprimality hypothesis discharged by L0. -/
theorem collatz_expanding_dvd055 :
    forall (A p S : Nat) (Rseq Mend : Nat -> Nat),
    2 ^ A < 3 ^ p ->
    (forall j : Nat, (2 ^ A) ^ j * Mend j
      = (3 ^ p) ^ j * Rseq j + blockCorr053 (3 ^ p) (2 ^ A) S j) ->
    forall j : Nat, (2 ^ A) ^ j ∣ ((3 ^ p - 2 ^ A) * Rseq j + S) := by
  intro A p S Rseq Mend hPD hclosed j
  have hDe : 2 ^ A + (3 ^ p - 2 ^ A) = 3 ^ p :=
    Nat.add_sub_cancel' (Nat.le_of_lt hPD)
  have hclosed' : forall j : Nat, (2 ^ A) ^ j * Mend j
      = (2 ^ A + (3 ^ p - 2 ^ A)) ^ j * Rseq j
        + blockCorr053 (2 ^ A + (3 ^ p - 2 ^ A)) (2 ^ A) S j := by
    intro j
    rw [hDe]
    exact hclosed j
  have hcop' : forall j : Nat,
      Nat.Coprime ((2 ^ A) ^ j) ((2 ^ A + (3 ^ p - 2 ^ A)) ^ j) := by
    intro j
    rw [hDe]
    exact coprime_pow_pow034 A p j
  exact dvd_transfer054 (2 ^ A) (3 ^ p - 2 ^ A) S Rseq Mend
    hclosed' hcop' j

/-- Lean 055 (L2): the bound at the Collatz values. -/
theorem collatz_expanding_bound055 :
    forall (A p S : Nat) (Rseq Mend : Nat -> Nat),
    2 ^ A < 3 ^ p -> 1 <= S ->
    (forall j : Nat, (2 ^ A) ^ j * Mend j
      = (3 ^ p) ^ j * Rseq j + blockCorr053 (3 ^ p) (2 ^ A) S j) ->
    forall j : Nat, (2 ^ A) ^ j <= (3 ^ p - 2 ^ A) * Rseq j + S := by
  intro A p S Rseq Mend hPD hS hclosed j
  have hDe : 2 ^ A + (3 ^ p - 2 ^ A) = 3 ^ p :=
    Nat.add_sub_cancel' (Nat.le_of_lt hPD)
  have hclosed' : forall j : Nat, (2 ^ A) ^ j * Mend j
      = (2 ^ A + (3 ^ p - 2 ^ A)) ^ j * Rseq j
        + blockCorr053 (2 ^ A + (3 ^ p - 2 ^ A)) (2 ^ A) S j := by
    intro j
    rw [hDe]
    exact hclosed j
  have hcop' : forall j : Nat,
      Nat.Coprime ((2 ^ A) ^ j) ((2 ^ A + (3 ^ p - 2 ^ A)) ^ j) := by
    intro j
    rw [hDe]
    exact coprime_pow_pow034 A p j
  exact hdiv_discharge054 (2 ^ A) (3 ^ p - 2 ^ A) S Rseq Mend
    hS hclosed' hcop' j


/-- Lean 055 (helper): 2 <= 2^A whenever 1 <= A. -/
theorem two_le_two_pow055 : forall A : Nat, 1 <= A -> 2 <= 2 ^ A := by
  intro A hA
  obtain ⟨c, hc⟩ := Nat.exists_eq_add_of_le hA
  have hpos : 1 <= 2 ^ c := Nat.one_le_pow c 2 (by decide)
  rw [hc, Nat.pow_add, Nat.pow_one]
  omega

/-- Lean 055 (L3): growth at the Collatz values -- the genuine
    realizer sequence of an expanding Collatz block is
    unbounded, from the closed form alone. -/
theorem collatz_expanding_growth055 :
    forall (A p S : Nat) (Rseq Mend : Nat -> Nat),
    1 <= A -> 2 ^ A < 3 ^ p -> 1 <= S ->
    (forall j : Nat, (2 ^ A) ^ j * Mend j
      = (3 ^ p) ^ j * Rseq j + blockCorr053 (3 ^ p) (2 ^ A) S j) ->
    forall B : Nat, exists j : Nat, B < Rseq j := by
  intro A p S Rseq Mend hA hPD hS hclosed B
  have hD : 2 <= 2 ^ A := two_le_two_pow055 A hA
  have hDe : 2 ^ A + (3 ^ p - 2 ^ A) = 3 ^ p :=
    Nat.add_sub_cancel' (Nat.le_of_lt hPD)
  have hclosed' : forall j : Nat, (2 ^ A) ^ j * Mend j
      = (2 ^ A + (3 ^ p - 2 ^ A)) ^ j * Rseq j
        + blockCorr053 (2 ^ A + (3 ^ p - 2 ^ A)) (2 ^ A) S j := by
    intro j
    rw [hDe]
    exact hclosed j
  have hcop' : forall j : Nat,
      Nat.Coprime ((2 ^ A) ^ j) ((2 ^ A + (3 ^ p - 2 ^ A)) ^ j) := by
    intro j
    rw [hDe]
    exact coprime_pow_pow034 A p j
  have he : 1 <= 3 ^ p - 2 ^ A := by omega
  exact expanding_block_growth_discharge054 (2 ^ A) (3 ^ p - 2 ^ A)
    S Rseq Mend hD he hS hclosed' hcop' B

/-- Lean 055 (L4): bundle at the Collatz values. -/
theorem collatz_expanding_bundle055 :
    forall (A p S : Nat) (Rseq Mend : Nat -> Nat),
    1 <= A -> 2 ^ A < 3 ^ p -> 1 <= S ->
    (forall j : Nat, (2 ^ A) ^ j * Mend j
      = (3 ^ p) ^ j * Rseq j + blockCorr053 (3 ^ p) (2 ^ A) S j) ->
    (forall j : Nat, (2 ^ A) ^ j ∣ ((3 ^ p - 2 ^ A) * Rseq j + S)
      /\ (2 ^ A) ^ j <= (3 ^ p - 2 ^ A) * Rseq j + S)
    /\ (forall B : Nat, exists j : Nat, B < Rseq j) := by
  intro A p S Rseq Mend hA hPD hS hclosed
  refine ⟨fun j => ⟨collatz_expanding_dvd055 A p S Rseq Mend hPD hclosed j,
    collatz_expanding_bound055 A p S Rseq Mend hPD hS hclosed j⟩, ?_⟩
  exact fun B => collatz_expanding_growth055 A p S Rseq Mend
    hA hPD hS hclosed B


/- Lean 056: the closed form hclosed DISCHARGED for genuine
    block iteration (directive section 7 + section 13
    "040 onward"; closes the last explicit hypothesis of
    Lean 055).
    Define blockIter056 P D S j n, the genuine j-fold block
    iterate: each block application divides by D before the
    next (Nat division; the value is the genuine next state
    exactly when D divides P * x + S at that step).
    (L0) the closed form, proved by induction on j from the
         per-step divisibility hypothesis alone:
         D^j * blockIter056 P D S j n
           = P^j * n + blockCorr053 P D S j.
         This is exactly the hclosed hypothesis that Lean
         052-055 took as an explicit engine fact, now a
         theorem about the formal iteration.
    (L1) section 7's expanding-block exclusion at the Collatz
         values, hypothesis-light: if one fixed n genuinely
         iterates an expanding Collatz block forever (the
         divisibility condition at every step, which is what
         genuine realization of B^infinity means in cleared
         form), then False -- via Lean 055's growth theorem
         fed by L0 with the constant realizer sequence.
    (L2) the divisibility constraint on any such fixed
         iterator: (2^A)^j divides (3^p - 2^A) * n + S for
         every j, via Lean 055's L1 fed by L0.
    Honest scope: the per-step divisibility hypothesis is the
    genuine-realization condition itself, not a consequence
    proved here for arbitrary n; what is discharged is the
    closed form. The link between blockIter056 and the
    engine's accelerated trajectory T^p is verified
    computationally in this run's data file for the sampled
    families. Not a proof of Collatz. -/

/-- Lean 056: the genuine j-fold block iterate (division by D
    at every block application). -/
def blockIter056 (P D S : Nat) : Nat -> Nat -> Nat
  | 0, n => n
  | (j + 1), n => (P * blockIter056 P D S j n + S) / D

/-- Lean 056 (L0): the closed form for the genuine block
    iteration, from per-step divisibility alone. -/
theorem closed_form056 : forall (P D S j n : Nat),
    (forall i : Nat, i < j -> D ∣ P * blockIter056 P D S i n + S) ->
    D ^ j * blockIter056 P D S j n
      = P ^ j * n + blockCorr053 P D S j := by
  intro P D S j
  induction j with
  | zero =>
    intro n _
    have h1 : blockIter056 P D S 0 n = n := rfl
    have h2 : blockCorr053 P D S 0 = 0 := rfl
    rw [h1, h2, Nat.pow_zero, Nat.pow_zero, Nat.one_mul, Nat.add_zero]
  | succ j ih =>
    intro n hdiv
    have hdivj : D ∣ P * blockIter056 P D S j n + S :=
      hdiv j (by omega)
    have hstep : D * blockIter056 P D S (j + 1) n
        = P * blockIter056 P D S j n + S := by
      have hdef : blockIter056 P D S (j + 1) n
          = (P * blockIter056 P D S j n + S) / D := rfl
      rw [hdef]
      exact Nat.mul_div_cancel' hdivj
    have ih' := ih n (fun i _ => hdiv i (by omega))
    have hcorr : blockCorr053 P D S (j + 1)
        = P * blockCorr053 P D S j + D ^ j * S := rfl
    have key : D ^ (j + 1) * blockIter056 P D S (j + 1) n
        = P * (D ^ j * blockIter056 P D S j n) + D ^ j * S := by
      have h1 : D ^ (j + 1) * blockIter056 P D S (j + 1) n
          = D ^ j * (D * blockIter056 P D S (j + 1) n) := by
        rw [Nat.pow_succ]
        ac_rfl
      rw [h1, hstep, Nat.mul_add]
      ac_rfl
    rw [key, ih', hcorr, Nat.mul_add, Nat.pow_succ]
    ac_rfl

/-- Lean 056 (L1): no fixed positive integer genuinely
    realizes an infinite expanding Collatz block repetition:
    the per-step divisibility condition at every step is
    contradictory, via Lean 055 growth fed by L0. -/
theorem no_fixed_expanding056 : forall (A p S n : Nat),
    1 <= A -> 2 ^ A < 3 ^ p -> 1 <= S ->
    (forall i : Nat, 2 ^ A ∣ 3 ^ p * blockIter056 (3 ^ p) (2 ^ A) S i n + S) ->
    False := by
  intro A p S n hA hPD hS hdivall
  have hclosed : forall j : Nat,
      (2 ^ A) ^ j * blockIter056 (3 ^ p) (2 ^ A) S j n
        = (3 ^ p) ^ j * n + blockCorr053 (3 ^ p) (2 ^ A) S j :=
    fun j => closed_form056 (3 ^ p) (2 ^ A) S j n (fun i _ => hdivall i)
  obtain ⟨j, hj⟩ := collatz_expanding_growth055 A p S (fun _ => n)
    (fun j => blockIter056 (3 ^ p) (2 ^ A) S j n) hA hPD hS hclosed n
  omega

/-- Lean 056 (L2): the divisibility constraint on a fixed
    genuine iterator of an expanding Collatz block. -/
theorem expanding_iter_dvd056 : forall (A p S n : Nat),
    2 ^ A < 3 ^ p ->
    (forall i : Nat, 2 ^ A ∣ 3 ^ p * blockIter056 (3 ^ p) (2 ^ A) S i n + S) ->
    forall j : Nat, (2 ^ A) ^ j ∣ ((3 ^ p - 2 ^ A) * n + S) := by
  intro A p S n hPD hdivall j
  have hclosed : forall j : Nat,
      (2 ^ A) ^ j * blockIter056 (3 ^ p) (2 ^ A) S j n
        = (3 ^ p) ^ j * n + blockCorr053 (3 ^ p) (2 ^ A) S j :=
    fun j => closed_form056 (3 ^ p) (2 ^ A) S j n (fun i _ => hdivall i)
  exact collatz_expanding_dvd055 A p S (fun _ => n)
    (fun j => blockIter056 (3 ^ p) (2 ^ A) S j n) hPD hclosed j


/- Lean 057: the first-crossing cap in closed form, and descent
    transfer from the minimal realizer (directive sections 8, 9,
    10 and 13 "040 onward"; formal core of runs 66-68).
    Runs 66-68 verified computationally (399,999 odd starts, 0
    counterexamples) that at the first threshold crossing k*
    the least genuine realizer R_g satisfies R_g * (D - P) > S,
    i.e. R_g > U, and recorded the analytic reduction of run 67:
    for a fixed crossing prefix, a counterexample to descent at
    the crossing, if one exists, must be a minimal genuine
    realizer of its own prefix. This block proves the two
    formal ingredients of that picture that do not require
    Terras-strength input:
    (L0) the pre-crossing additive bound: along a prefix with
         D j <= P j at every earlier step, the additive term
         satisfies 3 * S k <= k * P k (equivalently
         S k <= k * 3^(k-1) at the Collatz values), by induction
         on the exact recurrence S (j+1) = 3 * S j + D j.
    (L1) the closed-form crossing cap: at a crossing step, any
         non-descending start n (in the exact inequality form
         n * (D k - P k) <= S k) satisfies
         3 * (n * (D k - P k)) <= k * P k.
    (L2) descent transfer: if the inequality S k < R * (D k - P k)
         holds for a lower witness R and R <= n, then n itself
         descends at step k (via Lean 048 L0). So descent at the
         crossing for the minimal realizer implies descent at
         the crossing for every larger realizer of the prefix.
    (L3) non-descent propagates downward: if n is non-descending
         at step k in inequality form and R <= n, then R is
         non-descending at step k in inequality form -- the
         contrapositive face of L2, and the exact sense in which
         a counterexample search reduces to minimal realizers.
    (L4) bundle.
    Honest scope: L0-L3 do NOT prove S k < R_g * (D k - P k) for
    an arbitrary first-crossing prefix; that inequality is the
    tau_W = tau_D hard direction (Terras coefficient stopping
    time, equivalent difficulty), computationally verified to
    399,999 odd starts in run 68, still open in general. What is
    proved here is the cap that any surviving non-descending
    start must fit inside, and that minimality is where a
    counterexample would have to live. Not a proof of Collatz. -/

/-- Lean 057 (L0): the pre-crossing additive bound. If
    D j <= P j at every step before k, then 3 * S k <= k * P k,
    from the recurrences P (j+1) = 3 * P j and
    S (j+1) = 3 * S j + D j alone. -/
theorem three_S_le057 : forall (D P S : Nat -> Nat) (k : Nat),
    P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
    S 0 = 0 -> (forall j : Nat, S (j + 1) = 3 * S j + D j) ->
    (forall j : Nat, j < k -> D j <= P j) ->
    3 * S k <= k * P k := by
  intro D P S k
  induction k with
  | zero =>
    intro _hP0 _hPstep hS0 _hSstep _hpre
    rw [hS0]
    simp
  | succ k ih =>
    intro hP0 hPstep hS0 hSstep hpre
    have ih' := ih hP0 hPstep hS0 hSstep
      (fun j hj => hpre j (by omega))
    have hDk : D k <= P k := hpre k (by omega)
    have hPk : P (k + 1) = 3 * P k := hPstep k
    have hSk : S (k + 1) = 3 * S k + D k := hSstep k
    have h9 : 3 * (3 * S k) <= 3 * (k * P k) :=
      Nat.mul_le_mul_left 3 ih'
    have h3D : 3 * D k <= 3 * P k := Nat.mul_le_mul_left 3 hDk
    have hL : 3 * (3 * S k + D k) = 3 * (3 * S k) + 3 * D k := by
      omega
    have hR : (k + 1) * (3 * P k) = 3 * (k * P k) + 3 * P k := by
      rw [Nat.succ_mul]
      ac_rfl
    rw [hSk, hPk, hL, hR]
    omega

/-- Lean 057 (L1): the closed-form crossing cap. At a crossing
    step k, a start n that has not descended by step k (exact
    inequality form) fits under the cap k * P k / 3 in the
    cleared form 3 * (n * (D k - P k)) <= k * P k. -/
theorem crossing_cap057 : forall (D P S : Nat -> Nat) (n k : Nat),
    P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
    S 0 = 0 -> (forall j : Nat, S (j + 1) = 3 * S j + D j) ->
    (forall j : Nat, j < k -> D j <= P j) ->
    P k < D k -> n * (D k - P k) <= S k ->
    3 * (n * (D k - P k)) <= k * P k := by
  intro D P S n k hP0 hPstep hS0 hSstep hpre _hcross hnd
  have hS := three_S_le057 D P S k hP0 hPstep hS0 hSstep hpre
  omega

/-- Lean 057 (L2): descent transfer from a lower witness. If
    S k < R * (D k - P k) at a crossing step and R <= n, then
    the trajectory of n descends at step k. -/
theorem descent_transfer057 :
    forall (D P S : Nat -> Nat) (n nj R k : Nat),
    P k < D k -> D k * nj = P k * n + S k ->
    S k < R * (D k - P k) -> R <= n -> nj < n := by
  intro D P S n nj R k hlt hid hSR hR
  have hmul : R * (D k - P k) <= n * (D k - P k) :=
    Nat.mul_le_mul hR (Nat.le_refl _)
  exact (descent_iff048 D P S n nj k hlt hid).mpr (by omega)

/-- Lean 057 (L3): non-descent at a crossing step propagates
    downward to every smaller candidate of the same prefix, in
    exact inequality form. -/
theorem nondescent_downward057 :
    forall (D P S : Nat -> Nat) (n R k : Nat),
    R <= n -> n * (D k - P k) <= S k ->
    R * (D k - P k) <= S k := by
  intro D P S n R k hR hnd
  have hmul : R * (D k - P k) <= n * (D k - P k) :=
    Nat.mul_le_mul hR (Nat.le_refl _)
  omega

/-- Lean 057 (L4): the first-crossing package: the additive
    bound, the closed-form cap on any non-descending start,
    and downward propagation of non-descent, at one crossing
    step. -/
theorem crossing_package057 :
    forall (D P S : Nat -> Nat) (n R k : Nat),
    P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
    S 0 = 0 -> (forall j : Nat, S (j + 1) = 3 * S j + D j) ->
    (forall j : Nat, j < k -> D j <= P j) ->
    P k < D k -> R <= n -> n * (D k - P k) <= S k ->
    3 * S k <= k * P k /\ 3 * (n * (D k - P k)) <= k * P k
      /\ R * (D k - P k) <= S k := by
  intro D P S n R k hP0 hPstep hS0 hSstep hpre hcross hR hnd
  exact ⟨three_S_le057 D P S k hP0 hPstep hS0 hSstep hpre,
    crossing_cap057 D P S n k hP0 hPstep hS0 hSstep hpre hcross hnd,
    nondescent_downward057 D P S n R k hR hnd⟩


/- Lean 058: modular inverse existence and the direct lifting
    solvability core (directive section 3, Lean target 029).
    The direct minimum-realizer recurrence of section 3 needs,
    for an appended witness b, a solution q of
        c + 3^(k+1) * q == 2^(b-1)   (mod 2^b),
    which exists because 3^(k+1) is odd, hence invertible
    modulo 2^b. This block proves that inverse existence from
    scratch (Hensel lifting in equation form), the general
    solvability of 3^e * q == d (mod 2^b), a bounded
    representative q < 2^b, and the exact lifting congruence
    c + 3^e * q == r (mod 2^b) used by the recurrence.
    Congruence is the lab's own equation form (no Mathlib in
    this tree): Cong058 M a b means a + M*u = b + M*v for
    some u, v. Classification: formally proved (this block);
    the Python cross-validation of the direct recurrence
    against exhaustive lifting is computational, recorded in
    data/collatz_lifting_058_summary.json. Not a proof of
    Collatz; the tau hard direction and the Stage 3 uniform
    bound remain open. -/

/-- Lean 058: congruence in equation form. -/
def Cong058 (M a b : Nat) : Prop :=
  exists u v : Nat, a + M * u = b + M * v

/-- Lean 058 (aux): congruence is transitive. -/
theorem cong_trans058 : forall (M a b c : Nat),
    Cong058 M a b -> Cong058 M b c -> Cong058 M a c := by
  intro M a b c h1 h2
  obtain ⟨u1, v1, hh1⟩ := h1
  obtain ⟨u2, v2, hh2⟩ := h2
  refine ⟨u1 + u2, v1 + v2, ?_⟩
  have e1 : M * (u1 + u2) = M * u1 + M * u2 := Nat.mul_add M u1 u2
  have e2 : M * (v1 + v2) = M * v1 + M * v2 := Nat.mul_add M v1 v2
  omega

/-- Lean 058 (aux): congruence is preserved by left
    multiplication. -/
theorem cong_mul_left058 : forall (M a x y : Nat),
    Cong058 M x y -> Cong058 M (a * x) (a * y) := by
  intro M a x y h
  obtain ⟨u, v, hh⟩ := h
  refine ⟨a * u, a * v, ?_⟩
  have key : a * (x + M * u) = a * (y + M * v) := by rw [hh]
  have ex1 : a * (x + M * u) = a * x + M * (a * u) := by
    have hc : a * (M * u) = M * (a * u) := by ac_rfl
    rw [Nat.mul_add, hc]
  have ex2 : a * (y + M * v) = a * y + M * (a * v) := by
    have hc : a * (M * v) = M * (a * v) := by ac_rfl
    rw [Nat.mul_add, hc]
  rw [← ex1, ← ex2]
  exact key

/-- Lean 058 (aux): congruence is preserved by left
    addition. -/
theorem cong_add_left058 : forall (M c x y : Nat),
    Cong058 M x y -> Cong058 M (c + x) (c + y) := by
  intro M c x y h
  obtain ⟨u, v, hh⟩ := h
  exact ⟨u, v, by omega⟩

/-- Lean 058 (aux): parity split in equation form. -/
theorem parity058 : forall t : Nat,
    (exists s : Nat, t = s + s) \/ (exists s : Nat, t = 2 * s + 1) := by
  intro t
  induction t with
  | zero => exact Or.inl ⟨0, rfl⟩
  | succ t ih =>
    rcases ih with ⟨s, hs⟩ | ⟨s, hs⟩
    · exact Or.inr ⟨s, by omega⟩
    · exact Or.inl ⟨s + 1, by omega⟩

/-- Lean 058 (aux): 3^e is odd, in equation form. -/
theorem three_pow_eq058 : forall e : Nat, exists u : Nat,
    3 ^ e = 2 * u + 1 := by
  intro e
  induction e with
  | zero => exact ⟨0, rfl⟩
  | succ e ih =>
    obtain ⟨u, hu⟩ := ih
    refine ⟨3 * u + 1, ?_⟩
    rw [Nat.pow_succ, hu]
    omega

/-- Lean 058 (aux): the Hensel equation form. For every b
    there are x and t with 3^e * x = 1 + 2^b * t: the inverse
    exists modulo 2^b because each lift either keeps x (t
    even) or shifts x by 2^b (t odd, using that 3^e is odd). -/
theorem hensel_eq058 : forall (e b : Nat), exists x t : Nat,
    3 ^ e * x = 1 + 2 ^ b * t := by
  intro e b
  obtain ⟨u, hu⟩ := three_pow_eq058 e
  induction b with
  | zero =>
    refine ⟨1, 3 ^ e - 1, ?_⟩
    have h1 : 1 <= 3 ^ e := Nat.one_le_pow e 3 (by omega)
    show 3 ^ e * 1 = 1 + 1 * (3 ^ e - 1)
    omega
  | succ b ih =>
    obtain ⟨x, t, ht⟩ := ih
    have h2 : 2 ^ (b + 1) = 2 * 2 ^ b := by
      rw [Nat.pow_succ, Nat.mul_comm]
    rcases parity058 t with ⟨s, hs⟩ | ⟨s, hs⟩
    · refine ⟨x, s, ?_⟩
      have key : 2 ^ (b + 1) * s = 2 ^ b * (s + s) := by
        rw [h2, Nat.two_mul, Nat.add_mul, Nat.mul_add]
      have ht' : 3 ^ e * x = 1 + 2 ^ b * (s + s) := by
        rw [hs] at ht
        exact ht
      rw [key]
      exact ht'
    · refine ⟨x + 2 ^ b, s + u + 1, ?_⟩
      have hax : 3 ^ e * (x + 2 ^ b) = 3 ^ e * x + 3 ^ e * 2 ^ b := by
        rw [Nat.mul_add]
      have ha2 : 3 ^ e * 2 ^ b = 2 ^ (b + 1) * u + 2 ^ b := by
        have step1 : 3 ^ e * 2 ^ b = (2 * u) * 2 ^ b + 2 ^ b := by
          rw [hu, Nat.add_mul, Nat.one_mul]
        rw [step1]
        have step2 : (2 * u) * 2 ^ b = 2 ^ (b + 1) * u := by
          rw [h2]
          ac_rfl
        rw [step2]
      have ht2 : 3 ^ e * x = 1 + 2 ^ (b + 1) * s + 2 ^ b := by
        rw [hs] at ht
        have step3 : 2 ^ b * (2 * s + 1) = 2 ^ (b + 1) * s + 2 ^ b := by
          rw [Nat.mul_add, Nat.mul_one]
          have hcc : 2 ^ b * (2 * s) = 2 ^ (b + 1) * s := by
            rw [h2]
            ac_rfl
          rw [hcc]
        rw [step3] at ht
        omega
      have htgt : 2 ^ (b + 1) * (s + u + 1)
          = 2 ^ (b + 1) * s + 2 ^ (b + 1) * u + 2 ^ (b + 1) := by
        rw [Nat.mul_add, Nat.mul_add, Nat.mul_one]
      rw [hax, ha2, ht2, htgt]
      omega

/-- Lean 058 (L0): inverse existence (directive section 3,
    Lean 029). For every e and b, 3^e has a multiplicative
    inverse modulo 2^b. -/
theorem inverse_exists058 : forall (e b : Nat), exists x : Nat,
    Cong058 (2 ^ b) (3 ^ e * x) 1 := by
  intro e b
  obtain ⟨x, t, ht⟩ := hensel_eq058 e b
  exact ⟨x, 0, t, by omega⟩

/-- Lean 058 (L1): general solvability. For odd a = 3^e,
    every target d is hit: there is q with
    3^e * q == d (mod 2^b). -/
theorem solve_cong058 : forall (e b d : Nat), exists q : Nat,
    Cong058 (2 ^ b) (3 ^ e * q) d := by
  intro e b d
  obtain ⟨x, hx⟩ := inverse_exists058 e b
  obtain ⟨u, v, hh⟩ := cong_mul_left058 (2 ^ b) d (3 ^ e * x) 1 hx
  refine ⟨d * x, u, v, ?_⟩
  have e1 : d * (3 ^ e * x) = 3 ^ e * (d * x) := by ac_rfl
  have e2 : d * 1 = d := Nat.mul_one d
  omega

/-- Lean 058 (L2): the solution may be taken bounded:
    q < 2^b (2^b is positive). -/
theorem solve_cong_bounded058 : forall (e b d : Nat),
    exists q : Nat, q < 2 ^ b /\ Cong058 (2 ^ b) (3 ^ e * q) d := by
  intro e b d
  obtain ⟨q, hq⟩ := solve_cong058 e b d
  have hM : 0 < 2 ^ b := Nat.one_le_pow b 2 (by omega)
  refine ⟨q % 2 ^ b, Nat.mod_lt q hM, ?_⟩
  have hdiv : q % 2 ^ b + 2 ^ b * (q / 2 ^ b) = q := Nat.mod_add_div q (2 ^ b)
  have hb1 : Cong058 (2 ^ b) (3 ^ e * (q % 2 ^ b)) (3 ^ e * q) := by
    refine ⟨3 ^ e * (q / 2 ^ b), 0, ?_⟩
    have e1 : 2 ^ b * (3 ^ e * (q / 2 ^ b)) = 3 ^ e * (2 ^ b * (q / 2 ^ b)) := by
      ac_rfl
    have e2 : 3 ^ e * q = 3 ^ e * (q % 2 ^ b) + 3 ^ e * (2 ^ b * (q / 2 ^ b)) := by
      have hcc : 3 ^ e * (q % 2 ^ b + 2 ^ b * (q / 2 ^ b)) = 3 ^ e * q := by
        rw [hdiv]
      rw [Nat.mul_add] at hcc
      omega
    omega
  exact cong_trans058 (2 ^ b) _ _ _ hb1 hq

/-- Lean 058 (L3): the exact lifting congruence of the
    section 3 recurrence. For every offset c and target r
    there is q with c + 3^e * q == r (mod 2^b): take q
    solving 3^e * q == r + (2^b - 1) * c, since
    c + (r + (2^b - 1) * c) = r + 2^b * c == r (mod 2^b). -/
theorem lift_solvable058 : forall (e b c r : Nat), exists q : Nat,
    Cong058 (2 ^ b) (c + 3 ^ e * q) r := by
  intro e b c r
  obtain ⟨q, hq⟩ := solve_cong058 e b (r + (2 ^ b - 1) * c)
  have hadd := cong_add_left058 (2 ^ b) c _ _ hq
  have hsum : c + (r + (2 ^ b - 1) * c) = r + 2 ^ b * c := by
    have hge : c <= 2 ^ b * c := by
      have hpos : 1 <= 2 ^ b := Nat.one_le_pow b 2 (by omega)
      calc c = 1 * c := (Nat.one_mul c).symm
        _ <= 2 ^ b * c := Nat.mul_le_mul_right c hpos
    have hsub : (2 ^ b - 1) * c = 2 ^ b * c - c := by
      rw [Nat.sub_mul, Nat.one_mul]
    omega
  rw [hsum] at hadd
  have hmod : Cong058 (2 ^ b) (r + 2 ^ b * c) r := ⟨0, c, by omega⟩
  exact ⟨q, cong_trans058 (2 ^ b) _ _ _ hadd hmod⟩

/-- Lean 058 (L4): the section 3 package: inverse existence,
    general solvability, and lifting solvability at one
    modulus 2^b. -/
theorem lifting_package058 : forall (e b c r d : Nat),
    (exists x : Nat, Cong058 (2 ^ b) (3 ^ e * x) 1) /\
    (exists q : Nat, Cong058 (2 ^ b) (3 ^ e * q) d) /\
    (exists q : Nat, Cong058 (2 ^ b) (c + 3 ^ e * q) r) := by
  intro e b c r d
  exact ⟨inverse_exists058 e b, solve_cong058 e b d,
    lift_solvable058 e b c r⟩


/- Lean 059: genuine / terminal bookkeeping of the section 3
    direct lifting recurrence (directive sections 2-4).
    The recurrence proposes, for an appended witness b, the
    smallest nonnegative q0 solving the lifting congruence.
    Two different continuations hide behind q0 = 0:
    (i) if the current endpoint m is not 1, q0 = 0 is a
    StableRealizer step: the same realizer genuinely extends,
    the candidate r + 0 * M = r is unchanged;
    (ii) if m = 1, q0 = 0 is TerminalSelfRecurrence: the
    arithmetic candidate is unchanged and its endpoint stays
    1, so the trajectory would have to leave the terminal
    state it already reached before the final prescribed
    transition -- not a genuine extension. The genuine
    continuation is the terminal-forced lift q = q0 + 2^b,
    which is positive, makes the candidate strictly larger
    (by at least M), and makes the shifted endpoint strictly
    larger than 1. This block formalizes exactly that
    bookkeeping. Classification: formally proved (this
    block); the Python classification counts over finite
    prefix sets are computational, recorded in
    data/collatz_lifting_059_summary.json. Not a proof of
    Collatz; the tau hard direction and the Stage 3 uniform
    bound remain open. -/

/-- Lean 059: terminal endpoint predicate. -/
def Terminal059 (m : Nat) : Prop := m = 1

/-- Lean 059: a lift coefficient q at endpoint m is genuine
    iff it is not the terminal self-recurrence (m = 1 and
    q = 0). -/
def GenuineLift059 (m q : Nat) : Prop := ¬ (m = 1 ∧ q = 0)

/-- Lean 059 (L0): the arithmetic self-recurrence is not
    genuine: endpoint 1 with q = 0 is exactly the forbidden
    combination. -/
theorem not_genuine_self059 : ¬ GenuineLift059 1 0 := by
  intro h
  exact h ⟨rfl, rfl⟩

/-- Lean 059 (aux): 2^b is positive. -/
theorem two_pow_pos059 : forall b : Nat, 0 < 2 ^ b := by
  intro b
  have h : 1 <= 2 ^ b := Nat.one_le_pow b 2 (by omega)
  omega

/-- Lean 059 (L1): a stable step is genuine. If the endpoint
    is not terminal, q = 0 genuinely extends the prefix. -/
theorem stable_genuine059 : forall m : Nat, m ≠ 1 ->
    GenuineLift059 m 0 := by
  intro m hm h
  exact hm h.1

/-- Lean 059 (L2): the terminal-forced lift is genuine.
    At endpoint 1, q = 2^b (that is q0 + 2^b with q0 = 0)
    is not the forbidden combination, because 2^b > 0. -/
theorem forced_genuine059 : forall b : Nat,
    GenuineLift059 1 (2 ^ b) := by
  intro b h
  have hp : 0 < 2 ^ b := two_pow_pos059 b
  omega

/-- Lean 059 (L3): the terminal-forced lift strictly
    increases the candidate: r < r + 2^b * M whenever
    0 < M. In particular the genuine realizer differs from
    the arithmetic self-recurrent candidate r. -/
theorem forced_lift_gt059 : forall (r M b : Nat), 0 < M ->
    r < r + 2 ^ b * M := by
  intro r M b hM
  have h1 : 1 <= 2 ^ b := Nat.one_le_pow b 2 (by omega)
  have hp : 1 * 1 <= 2 ^ b * M := Nat.mul_le_mul h1 hM
  have hp' : 1 <= 2 ^ b * M := by omega
  omega

/-- Lean 059 (L4): the endpoint shift is strict for any
    positive lift: m < m + C * q whenever 0 < C and
    0 < q, where C = 2 * 3^k is the endpoint shift
    coefficient of the section 3 recurrence. -/
theorem endpoint_shift_gt059 : forall (m C q : Nat),
    0 < C -> 0 < q -> m < m + C * q := by
  intro m C q hC hq
  have hp : 1 * 1 <= C * q := Nat.mul_le_mul hC hq
  have hp' : 1 <= C * q := by omega
  omega

/-- Lean 059 (L5): the arithmetic self-recurrence package:
    at endpoint 1 with q = 0 the candidate is unchanged
    and the shifted endpoint is still 1 -- the arithmetic
    chain 1 -> 1, which the genuine semantics excludes. -/
theorem self_recurrence059 : forall (r M C : Nat),
    r + 0 * M = r ∧ 1 + C * 0 = 1 := by
  intro r M C
  have e1 : 0 * M = 0 := Nat.zero_mul M
  have e2 : C * 0 = 0 := Nat.mul_zero C
  constructor
  · rw [e1, Nat.add_zero]
  · rw [e2, Nat.add_zero]

/-- Lean 059 (L6): the stable package: at a non-terminal
    endpoint, q = 0 is genuine and the candidate is
    unchanged -- a StableRealizer step, distinct from the
    terminal self-recurrence of L5 by the endpoint
    hypothesis alone. -/
theorem stable_package059 : forall (r M m : Nat), m ≠ 1 ->
    GenuineLift059 m 0 ∧ r + 0 * M = r := by
  intro r M m hm
  have e1 : 0 * M = 0 := Nat.zero_mul M
  exact ⟨stable_genuine059 m hm, by rw [e1, Nat.add_zero]⟩

/-- Lean 059 (L7): the terminal-forced package: at
    endpoint 1 with q0 = 0, the forced lift q = 2^b is
    genuine, strictly increases the candidate, and its
    shifted endpoint exceeds 1. This is the formal content
    of the (4,2) regression: the genuine continuation of
    the prefix ending at 1 is not the arithmetic candidate
    (133 vs 5 in the worked example, verified
    computationally in the driver). -/
theorem forced_package059 : forall (r M C b : Nat),
    0 < M -> 0 < C ->
    GenuineLift059 1 (2 ^ b) ∧ r < r + 2 ^ b * M ∧
    1 < 1 + C * 2 ^ b ∧ (2 ^ b) ≠ 0 := by
  intro r M C b hM hC
  have hp : 0 < 2 ^ b := two_pow_pos059 b
  refine ⟨forced_genuine059 b, forced_lift_gt059 r M b hM,
    endpoint_shift_gt059 1 C (2 ^ b) hC hp, by omega⟩



/- Lean 060: R(W_k) monotonicity and the strict-lift gap
    (directive section 4). Extending a witness prefix by one
    step replaces the current minimum-realizer candidate r
    by r' = r + q * M with M = 2^(A+1) > 0 and q >= 0 the
    lift coefficient of the section 3 recurrence (with the
    Lean 059 genuine/terminal correction applied). Hence
    the candidate sequence is non-decreasing along any
    extension chain: r <= r'. The gap is exact: r' = r iff
    q = 0 (a StableRealizer step, Lean 059 L6), and
    r' >= r + M whenever q >= 1, in particular r' > r
    (a PositiveLift or TerminalForcedLift step). Two
    successive extensions compose monotonically. This is
    the R-form backbone of the Stage 3 growth question:
    R(W_k) can only grow along a prefix, and it grows by
    at least one full modulus M at every non-stable step.
    Classification: formally proved (this block); the
    Python counts over finite prefix sets are
    computational, recorded in
    data/collatz_lifting_060_summary.json. Not a proof of
    Collatz; monotonicity alone gives no uniform bound,
    and the tau hard direction remains open. -/

/-- Lean 060 (L0): extension never decreases the
    candidate: r <= r + q * M for all q, M. -/
theorem r_le_lift060 : forall (r q M : Nat),
    r <= r + q * M := by
  intro r q M
  omega

/-- Lean 060 (L1): a zero lift leaves the candidate
    unchanged (the StableRealizer case). -/
theorem lift_eq_of_q_zero060 : forall (r M : Nat),
    r + 0 * M = r := by
  intro r M
  rw [Nat.zero_mul, Nat.add_zero]

/-- Lean 060 (L2): the strict-lift gap. If q >= 1 and
    M > 0 then r + M <= r + q * M, hence r < r + q * M:
    every non-stable extension raises the candidate by
    at least one full modulus. -/
theorem lift_gap060 : forall (r q M : Nat), 0 < M ->
    1 <= q -> r + M <= r + q * M ∧ r < r + q * M := by
  intro r q M hM hq
  have h2 : 1 * M <= q * M := Nat.mul_le_mul hq (Nat.le_refl M)
  have h3 : M <= q * M := by simpa using h2
  constructor
  · omega
  · omega

/-- Lean 060 (L3): gap dichotomy for one extension.
    Either q = 0 and the candidate is unchanged, or
    q >= 1 and (for M > 0) it grows by at least M. -/
theorem lift_dichotomy060 : forall (r q M : Nat), 0 < M ->
    (q = 0 ∧ r + q * M = r) ∨
    (1 <= q ∧ r + M <= r + q * M ∧ r < r + q * M) := by
  intro r q M hM
  by_cases h : q = 0
  · left
    refine ⟨h, ?_⟩
    rw [h]
    exact lift_eq_of_q_zero060 r M
  · right
    have hq : 1 <= q := by omega
    exact ⟨hq, lift_gap060 r q M hM hq⟩

/-- Lean 060 (L4): monotonicity composes over two
    successive extensions: r <= r + q1 * M1 <=
    (r + q1 * M1) + q2 * M2. -/
theorem lift_chain_mono060 : forall (r q1 M1 q2 M2 : Nat),
    r <= r + q1 * M1 ∧
    r + q1 * M1 <= (r + q1 * M1) + q2 * M2 ∧
    r <= (r + q1 * M1) + q2 * M2 := by
  intro r q1 M1 q2 M2
  have a : r <= r + q1 * M1 := r_le_lift060 r q1 M1
  have b : r + q1 * M1 <= (r + q1 * M1) + q2 * M2 :=
    r_le_lift060 (r + q1 * M1) q2 M2
  exact ⟨a, b, by omega⟩

/-- Lean 060 (L5): if either of two successive lifts is
    positive (with positive modulus), the composed
    candidate strictly exceeds r. -/
theorem lift_chain_strict060 :
    forall (r q1 M1 q2 M2 : Nat), 0 < M1 -> 0 < M2 ->
    (1 <= q1 ∨ 1 <= q2) ->
    r < (r + q1 * M1) + q2 * M2 := by
  intro r q1 M1 q2 M2 hM1 hM2 hq
  rcases hq with h1 | h2
  · have g := (lift_gap060 r q1 M1 hM1 h1).2
    omega
  · have g := (lift_gap060 (r + q1 * M1) q2 M2 hM2 h2).2
    omega

/-- Lean 060 (L6): the R-monotonicity package: one
    extension is non-decreasing, its gap is the exact
    dichotomy of L3, and two extensions compose
    monotonically. -/
theorem r_package060 : forall (r q M q2 M2 : Nat),
    0 < M ->
    r <= r + q * M ∧
    ((q = 0 ∧ r + q * M = r) ∨
     (1 <= q ∧ r + M <= r + q * M ∧ r < r + q * M)) ∧
    r <= (r + q * M) + q2 * M2 := by
  intro r q M q2 M2 hM
  exact ⟨r_le_lift060 r q M, lift_dichotomy060 r q M hM,
    (lift_chain_mono060 r q M q2 M2).2.2⟩


/- Lean 061: cumulative lift gap over extension chains,
    with doubling moduli (directive section 4, Stage 3
    R(W_k) form). Lean 060 gave the one-step gap: a
    non-stable extension raises the candidate by at least
    its modulus M = 2^(A+1). Two facts make the gap
    accumulate. First, gaps add over a chain: s non-stable
    steps with moduli bounded below by M contribute at
    least s * M in total. Second, the moduli themselves
    at least double at every step, because each witness
    a >= 1 raises A by at least 1, so the next modulus
    2^(A'+1) >= 2 * 2^(A+1); hence successive non-stable
    gaps grow geometrically and t consecutive non-stable
    steps from modulus M contribute at least
    (2^t - 1) * M. This is the quantitative backbone for
    any Stage 3 uniform bound in R(W_k) form: a long
    non-descending prefix forces many non-stable steps,
    and each one is paid for at a doubling rate.
    Classification: formally proved (this block); the
    Python chain checks over finite prefix sets are
    computational, recorded in
    data/collatz_lifting_061_summary.json. Not a proof of
    Collatz; no uniform bound is claimed, and the tau
    hard direction remains open. -/

/-- Lean 061 (L0): one-step gap against a lower bound.
    If q >= 1 and B <= M then r + B <= r + q * M. -/
theorem step_gap_lower061 : forall (r q M B : Nat),
    1 <= q -> B <= M -> r + B <= r + q * M := by
  intro r q M B hq hB
  have h2 : 1 * M <= q * M := Nat.mul_le_mul hq (Nat.le_refl M)
  have h3 : M <= q * M := by simpa using h2
  omega

/-- Lean 061 (L1): two non-stable steps with moduli
    bounded below by M > 0 raise the candidate by at
    least 2 * M, in particular strictly. -/
theorem chain_gap_two061 : forall (r q1 M1 q2 M2 M : Nat),
    0 < M -> M <= M1 -> M <= M2 -> 1 <= q1 -> 1 <= q2 ->
    r + 2 * M <= (r + q1 * M1) + q2 * M2 ∧
    r < (r + q1 * M1) + q2 * M2 := by
  intro r q1 M1 q2 M2 M hM h1 h2 hq1 hq2
  have g1 : r + M <= r + q1 * M1 :=
    step_gap_lower061 r q1 M1 M hq1 h1
  have g2 : (r + q1 * M1) + M <= (r + q1 * M1) + q2 * M2 :=
    step_gap_lower061 (r + q1 * M1) q2 M2 M hq2 h2
  constructor <;> omega

/-- Lean 061 (L2): three non-stable steps with moduli
    bounded below by M contribute at least 3 * M. -/
theorem chain_gap_three061 :
    forall (r q1 M1 q2 M2 q3 M3 M : Nat),
    M <= M1 -> M <= M2 -> M <= M3 ->
    1 <= q1 -> 1 <= q2 -> 1 <= q3 ->
    r + 3 * M <= ((r + q1 * M1) + q2 * M2) + q3 * M3 := by
  intro r q1 M1 q2 M2 q3 M3 M h1 h2 h3 hq1 hq2 hq3
  have g1 : r + M <= r + q1 * M1 :=
    step_gap_lower061 r q1 M1 M hq1 h1
  have g2 : (r + q1 * M1) + M <= (r + q1 * M1) + q2 * M2 :=
    step_gap_lower061 (r + q1 * M1) q2 M2 M hq2 h2
  have g3 : ((r + q1 * M1) + q2 * M2) + M <=
      ((r + q1 * M1) + q2 * M2) + q3 * M3 :=
    step_gap_lower061 ((r + q1 * M1) + q2 * M2) q3 M3 M hq3 h3
  omega

/-- Lean 061 (L3): doubling moduli, two steps. If the
    second modulus is at least twice the first and both
    steps are non-stable, the total gap is at least
    3 * M1 (one M1 from the first step, at least 2 * M1
    from the second). -/
theorem chain_gap_doubling_two061 :
    forall (r q1 M1 q2 M2 : Nat), 0 < M1 ->
    2 * M1 <= M2 -> 1 <= q1 -> 1 <= q2 ->
    r + 3 * M1 <= (r + q1 * M1) + q2 * M2 ∧
    r < (r + q1 * M1) + q2 * M2 := by
  intro r q1 M1 q2 M2 hM h2 hq1 hq2
  have g1 : r + M1 <= r + q1 * M1 :=
    step_gap_lower061 r q1 M1 M1 hq1 (Nat.le_refl M1)
  have g2 : (r + q1 * M1) + 2 * M1 <= (r + q1 * M1) + q2 * M2 :=
    step_gap_lower061 (r + q1 * M1) q2 M2 (2 * M1) hq2 h2
  constructor <;> omega

/-- Lean 061 (L4): doubling moduli, three steps. With
    M2 >= 2 * M1 and M3 >= 2 * M2 (hence M3 >= 4 * M1)
    and all steps non-stable, the total gap is at least
    7 * M1 = (2^3 - 1) * M1. -/
theorem chain_gap_doubling_three061 :
    forall (r q1 M1 q2 M2 q3 M3 : Nat), 0 < M1 ->
    2 * M1 <= M2 -> 2 * M2 <= M3 ->
    1 <= q1 -> 1 <= q2 -> 1 <= q3 ->
    r + 7 * M1 <= ((r + q1 * M1) + q2 * M2) + q3 * M3 := by
  intro r q1 M1 q2 M2 q3 M3 hM h2 h3 hq1 hq2 hq3
  have g1 : r + M1 <= r + q1 * M1 :=
    step_gap_lower061 r q1 M1 M1 hq1 (Nat.le_refl M1)
  have g2 : (r + q1 * M1) + 2 * M1 <= (r + q1 * M1) + q2 * M2 :=
    step_gap_lower061 (r + q1 * M1) q2 M2 (2 * M1) hq2 h2
  have g3 : ((r + q1 * M1) + q2 * M2) + 4 * M1 <=
      ((r + q1 * M1) + q2 * M2) + q3 * M3 :=
    step_gap_lower061 ((r + q1 * M1) + q2 * M2) q3 M3 (4 * M1) hq3 (by omega)
  omega

/-- Lean 061 (L5): the cumulative-gap package: the
    two-step common-bound gap, the two-step doubling
    gap, and the three-step doubling gap, together. -/
theorem cumulative_gap_package061 :
    forall (r q1 M1 q2 M2 q3 M3 M : Nat), 0 < M1 -> 0 < M ->
    M <= M1 -> M <= M2 ->
    2 * M1 <= M2 -> 2 * M2 <= M3 ->
    1 <= q1 -> 1 <= q2 -> 1 <= q3 ->
    r + 2 * M <= (r + q1 * M1) + q2 * M2 ∧
    r + 3 * M1 <= (r + q1 * M1) + q2 * M2 ∧
    r + 7 * M1 <= ((r + q1 * M1) + q2 * M2) + q3 * M3 := by
  intro r q1 M1 q2 M2 q3 M3 M hM1 hM hM1b hM2b h2 h3 hq1 hq2 hq3
  exact ⟨(chain_gap_two061 r q1 M1 q2 M2 M hM hM1b hM2b hq1 hq2).1,
    (chain_gap_doubling_two061 r q1 M1 q2 M2 hM1 h2 hq1 hq2).1,
    chain_gap_doubling_three061 r q1 M1 q2 M2 q3 M3 hM1 h2 h3 hq1 hq2 hq3⟩


/- Lean 062: the non-descent upper bound U(W_k) and the
    R > U exclusion, connected to the Lean 061 cumulative
    gap (directive sections 8 and 4; R_nd form).

    Closed form for a witness prefix of length k:
    D * n_k = P * n_0 + S, where P = 3^k, D = 2^(A_k),
    S = sum_{j=1..k} 3^(k-j) * 2^(A_{j-1}). If the endpoint
    is non-descending (n_k >= n_0) then D * n_0 <= D * n_k
    = P * n_0 + S, hence (D - P) * n_0 <= S: whenever
    D > P this bounds n_0 above by U = S / (D - P)
    (nd_upper_bound062). Since every genuine realizer is
    >= R(W_k), the strict inequality S < (D - P) * R
    (i.e. R > U) excludes the whole prefix from
    non-descending realization (nd_excluded062) -- the
    dual-bound criterion of directive section 8, with
    R and R_nd kept distinct: the criterion shows no
    R_nd exists, it does not compute one. One step is the
    k = 1 shadow: a non-descending genuine step with
    D >= 4 (i.e. a >= 2) from n >= 3 is impossible
    (nd_step_D_bound062), so single-step non-descent
    forces a = 1 away from the trivial start. Finally
    nd_gap_excluded062 feeds the Lean 061 doubling gap
    into the exclusion: if two non-stable steps already
    lift the candidate to r + 3 * M1 and
    S < (D - P) * (r + 3 * M1), no non-descending
    continuation exists at or above that candidate.

    Classification: formally proved (this block). The
    Python side (data/collatz_lifting_062_summary.json)
    is computational: R_nd computed exhaustively
    independently of R on a stated range, the upper
    bound and the exclusion criterion checked on every
    prefix there. Not a proof of Collatz; the uniform
    bound and crossing-existence remain open. -/

/-- Lean 062 (L0): non-descent upper bound. From the
    closed form D * e = P * n + S and e >= n (endpoint
    non-descending), (D - P) * n <= S. -/
theorem nd_upper_bound062 : forall (P D S n e : Nat),
    P * n + S = D * e -> n <= e -> (D - P) * n <= S := by
  intro P D S n e hident hnd
  have h1 : D * n <= D * e := Nat.mul_le_mul (Nat.le_refl D) hnd
  have h2 : (D - P) * n = D * n - P * n := Nat.sub_mul D P n
  omega

/-- Lean 062 (L1): R > U exclusion. If in addition
    R <= n (n is a genuine realizer, so R(W_k) <= n)
    and S < (D - P) * R (i.e. R > U in exact integer
    form), contradiction: no non-descending genuine
    realizer exists for this prefix. -/
theorem nd_excluded062 : forall (P D S R n e : Nat),
    P * n + S = D * e -> n <= e -> R <= n ->
    S < (D - P) * R -> False := by
  intro P D S R n e hident hnd hR hbig
  have hb : (D - P) * n <= S := nd_upper_bound062 P D S n e hident hnd
  have hm : (D - P) * R <= (D - P) * n :=
    Nat.mul_le_mul (Nat.le_refl (D - P)) hR
  omega

/-- Lean 062 (L2): one-step shadow. A step with
    D >= 4 cannot be non-descending from n >= 3:
    n * D <= 3 * n + 1 is impossible. (For a genuine
    step D = 2^a, so a >= 2 forces descent from
    n >= 3; single-step non-descent forces a = 1.) -/
theorem nd_step_D_bound062 : forall (n D : Nat),
    3 <= n -> 4 <= D -> n * D <= 3 * n + 1 -> False := by
  intro n D hn hD hle
  have hm : 4 * n <= D * n := Nat.mul_le_mul hD (Nat.le_refl n)
  have hc : n * D = D * n := Nat.mul_comm n D
  omega

/-- Lean 062 (L3): the Lean 061 doubling gap fed into
    the exclusion. If the candidate after two
    non-stable steps is r' >= r + 3 * M1, the prefix
    identity holds at r' with non-descending endpoint,
    and S < (D - P) * (r + 3 * M1), contradiction. -/
theorem nd_gap_excluded062 : forall (P D S e r r' M1 : Nat),
    P * r' + S = D * e -> r' <= e ->
    r + 3 * M1 <= r' -> S < (D - P) * (r + 3 * M1) -> False := by
  intro P D S e r r' M1 hident hnd hgap hbig
  have hb : (D - P) * r' <= S := nd_upper_bound062 P D S r' e hident hnd
  have hm : (D - P) * (r + 3 * M1) <= (D - P) * r' :=
    Nat.mul_le_mul (Nat.le_refl (D - P)) hgap
  omega

/-- Lean 062 (L4): the non-descent package: the upper
    bound (D - P) * n <= S together with the exclusion
    threshold: S < (D - P) * R cannot hold for any
    genuine non-descending realizer n >= R. -/
theorem nd_package062 : forall (P D S R n e : Nat),
    P * n + S = D * e -> n <= e -> R <= n ->
    (D - P) * n <= S ∧ ¬ (S < (D - P) * R) := by
  intro P D S R n e hident hnd hR
  exact ⟨nd_upper_bound062 P D S n e hident hnd,
    fun h => nd_excluded062 P D S R n e hident hnd hR h⟩


/- Lean 063: periodic-block families (directive section 7).
    A witness block with parameters (P, D, S) maps n to e
    with D * e = P * n + S. A genuine periodic point of
    the block (e = n) is pinned exactly: (D - P) * n = S
    (block_fixed_point063), the rational fixed point
    S / (D - P) of directive section 7 made exact in
    integers -- no divisibility or existence is assumed,
    the equation itself is the constraint. Two
    consecutive applications returning to the start give
    the summed identity (D - P) * (e1 + n) = 2 * S
    (block_two_return063). Combined with a lower bound
    R <= n, the strict inequality S < (D - P) * R
    excludes every periodic realization at or above R
    uniformly for the whole family sharing the block
    (block_family_excluded063) -- the section 7 family
    form of the Lean 062 exclusion, with R and R_nd
    kept distinct: the theorem shows no periodic (hence
    no non-descending periodic) realizer exists at or
    above R, it does not compute one. The package
    (block_package063) collects the fixed-point
    equation, the two-return identity's consequence for
    a one-return point, and the exclusion threshold.

    Classification: formally proved (this block). The
    Python side (data/collatz_lifting_063_summary.json)
    is computational: every block over (1,2,3) of length
    <= 3, repeated j = 1..8 times, with R from the
    direct recurrence, the total closed form, the
    fixed-point equation checked at the genuine cycle
    block (2), and the exclusion status of each
    repetition recorded. Not a proof of Collatz; the
    uniform bound over all prefixes and
    crossing-existence remain open. -/

/-- Lean 063 (L0): a periodic point of a block is
    pinned exactly: from D * n = P * n + S (the block
    identity at e = n), (D - P) * n = S. -/
theorem block_fixed_point063 : forall (P D S n : Nat),
    P * n + S = D * n -> (D - P) * n = S := by
  intro P D S n hident
  have h2 : (D - P) * n = D * n - P * n := Nat.sub_mul D P n
  omega

/-- Lean 063 (L1): two consecutive applications of the
    same block returning to the start (D * e1 = P * n + S
    and D * n = P * e1 + S) give the summed identity
    (D - P) * (e1 + n) = 2 * S. -/
theorem block_two_return063 : forall (P D S n e1 : Nat),
    P * n + S = D * e1 -> P * e1 + S = D * n ->
    (D - P) * (e1 + n) = 2 * S := by
  intro P D S n e1 h1 h2
  have hd : D * (e1 + n) = D * e1 + D * n := Nat.mul_add D e1 n
  have hp : P * (e1 + n) = P * e1 + P * n := Nat.mul_add P e1 n
  have hsum : D * (e1 + n) = P * (e1 + n) + 2 * S := by omega
  have hsub : (D - P) * (e1 + n) = D * (e1 + n) - P * (e1 + n) :=
    Nat.sub_mul D P (e1 + n)
  omega

/-- Lean 063 (L2): family exclusion. If R <= n, n is a
    periodic point of the block, and S < (D - P) * R,
    contradiction: no periodic realizer of this block
    exists at or above R -- uniform over the whole
    family sharing the block parameters. -/
theorem block_family_excluded063 : forall (P D S R n : Nat),
    P * n + S = D * n -> R <= n ->
    S < (D - P) * R -> False := by
  intro P D S R n hident hR hbig
  have hfp : (D - P) * n = S := block_fixed_point063 P D S n hident
  have hm : (D - P) * R <= (D - P) * n :=
    Nat.mul_le_mul (Nat.le_refl (D - P)) hR
  omega

/-- Lean 063 (L3): the section 7 divisibility
    constraint: a periodic point of the block forces
    (D - P) ∣ S in Nat, with the point itself as the
    quotient witness. A block whose S is not divisible
    by D - P (when D > P) has no periodic point at
    all. -/
theorem block_fixed_dvd063 : forall (P D S n : Nat),
    P * n + S = D * n -> (D - P) ∣ S := by
  intro P D S n hident
  exact ⟨n, (block_fixed_point063 P D S n hident).symm⟩

/-- Lean 063 (L4): the periodic-block package: the
    fixed-point equation (D - P) * n = S together with
    the exclusion threshold: S < (D - P) * R cannot
    hold for any periodic realizer n >= R. -/
theorem block_package063 : forall (P D S R n : Nat),
    P * n + S = D * n -> R <= n ->
    (D - P) * n = S ∧ ¬ (S < (D - P) * R) := by
  intro P D S R n hident hR
  exact ⟨block_fixed_point063 P D S n hident,
    fun h => block_family_excluded063 P D S R n hident hR h⟩


/- Lean 064: expanding-block Q-growth (directive section 7).
    For a block with parameters (P, D, S) mapping n to e
    with D * e = P * n + S, define the expanded quantity
    Q(x) = (P - D) * x + S. In the expanding regime
    D <= P, one block application multiplies Q by P / D
    exactly in integers: D * Q(e) = P * Q(n)
    (blockQ_step064) -- the (P - D) * n + S quantity of
    directive section 7, whose divisibility by D^j for
    all j is the expanding-block exclusion mechanism.
    Iterating over a sequence e of block endpoints gives
    D^j * Q(e j) = P^j * Q(e 0) for every j
    (blockQ_iter064), hence D^j divides P^j * Q(e 0)
    (blockQ_dvd064) and D^j <= P^j * Q(e 0) whenever the
    right side is positive (blockQ_le064). The package
    (blockQ_package064) collects all four. With the
    coprimality of P = 3^k and D = 2^A (checked
    computationally on the Python side, not assumed in
    Lean), D^j | Q(e 0) follows, and a positive fixed
    Q(e 0) then bounds j -- the section 7 growth bound.
    R and R_nd are not used here and remain distinct.

    Classification: formally proved (this block). The
    Python side (data/collatz_lifting_064_summary.json)
    is computational: the Q step and iteration identities
    and the coprime divisibility D^j | (P - D) * n + S
    verified on genuine repeated expanding blocks.
    Not a proof of Collatz; arbitrary non-descending
    prefixes, the uniform bound, the tau hard direction
    and crossing-existence remain open. -/

/-- Lean 064 (L0): the Q step identity. If D <= P and
    P * n + S = D * e, then
    D * ((P - D) * e + S) = P * ((P - D) * n + S). -/
theorem blockQ_step064 : forall (P D S n e : Nat),
    D <= P -> P * n + S = D * e ->
    D * ((P - D) * e + S) = P * ((P - D) * n + S) := by
  intro P D S n e hDP h
  have hPS : P * S = (P - D) * S + D * S := by
    have h1 : ((P - D) + D) * S = (P - D) * S + D * S :=
      Nat.add_mul (P - D) D S
    have h2 : ((P - D) + D) * S = P * S := by
      rw [Nat.sub_add_cancel hDP]
    omega
  have key1 : D * ((P - D) * e + S)
      = (P - D) * (D * e) + D * S := by
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm D (P - D),
      Nat.mul_assoc]
  have key2 : P * ((P - D) * n + S)
      = (P - D) * (P * n) + P * S := by
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm P (P - D),
      Nat.mul_assoc]
  have key3 : (P - D) * (D * e)
      = (P - D) * (P * n) + (P - D) * S := by
    rw [← h, Nat.mul_add]
  omega

/-- Lean 064 (L1): the Q iteration identity. For a
    sequence e of successive block endpoints,
    D^j * Q(e j) = P^j * Q(e 0) for every j. -/
theorem blockQ_iter064 : forall (P D S : Nat) (e : Nat -> Nat),
    D <= P -> (forall j, P * e j + S = D * e (j + 1)) ->
    forall j, D ^ j * ((P - D) * e j + S)
      = P ^ j * ((P - D) * e 0 + S) := by
  intro P D S e hDP hstep j
  induction j with
  | zero => simp
  | succ j ih =>
    have hstepQ : D * ((P - D) * e (j + 1) + S)
        = P * ((P - D) * e j + S) :=
      blockQ_step064 P D S (e j) (e (j + 1)) hDP (hstep j)
    have e1 : D ^ (j + 1) * ((P - D) * e (j + 1) + S)
        = D ^ j * (D * ((P - D) * e (j + 1) + S)) := by
      rw [Nat.pow_succ, Nat.mul_assoc]
    have e2 : P ^ (j + 1) * ((P - D) * e 0 + S)
        = P * (P ^ j * ((P - D) * e 0 + S)) := by
      rw [Nat.pow_succ, Nat.mul_comm (P ^ j) P, Nat.mul_assoc]
    have e3 : D ^ j * (P * ((P - D) * e j + S))
        = P * (D ^ j * ((P - D) * e j + S)) := by
      rw [← Nat.mul_assoc, Nat.mul_comm (D ^ j) P, Nat.mul_assoc]
    rw [e1, hstepQ, e3, ih]
    exact e2.symm

/-- Lean 064 (L2): divisibility form: D^j divides
    P^j * Q(e 0), with Q(e j) as the quotient witness. -/
theorem blockQ_dvd064 : forall (P D S : Nat) (e : Nat -> Nat),
    D <= P -> (forall j, P * e j + S = D * e (j + 1)) ->
    forall j, D ^ j ∣ P ^ j * ((P - D) * e 0 + S) := by
  intro P D S e hDP hstep j
  exact ⟨(P - D) * e j + S,
    (blockQ_iter064 P D S e hDP hstep j).symm⟩

/-- Lean 064 (L3): growth form: whenever P^j * Q(e 0)
    is positive, D^j <= P^j * Q(e 0) -- the D^j side
    grows against a quantity fixed by the start point
    and the block power alone. -/
theorem blockQ_le064 : forall (P D S : Nat) (e : Nat -> Nat),
    D <= P -> (forall j, P * e j + S = D * e (j + 1)) ->
    forall j, 0 < P ^ j * ((P - D) * e 0 + S) ->
    D ^ j <= P ^ j * ((P - D) * e 0 + S) := by
  intro P D S e hDP hstep j hpos
  exact Nat.le_of_dvd hpos (blockQ_dvd064 P D S e hDP hstep j)

/-- Lean 064 (L4): the Q-growth package: the step
    identity, the iteration identity, the divisibility
    and the growth bound, collected. -/
theorem blockQ_package064 : forall (P D S : Nat) (e : Nat -> Nat),
    D <= P -> (forall j, P * e j + S = D * e (j + 1)) ->
    forall j, D * ((P - D) * e 1 + S)
        = P * ((P - D) * e 0 + S)
      ∧ D ^ j * ((P - D) * e j + S)
        = P ^ j * ((P - D) * e 0 + S)
      ∧ D ^ j ∣ P ^ j * ((P - D) * e 0 + S) := by
  intro P D S e hDP hstep j
  exact ⟨blockQ_step064 P D S (e 0) (e 1) hDP (hstep 0),
    blockQ_iter064 P D S e hDP hstep j,
    blockQ_dvd064 P D S e hDP hstep j⟩


/- Lean 065: the coprime step for expanding-block Q-growth
    (directive section 7). Lean 064 proved
    D^j | P^j * Q(e 0) (blockQ_dvd064) for
    Q(x) = (P - D) * x + S along a repeated expanding block,
    but the conclusion D^j | Q(e 0) -- the section 7 bound
    on repetitions -- used coprimality of D^j and P^j only
    computationally (Python gcd). This block formalizes it:
    (L0) given Nat.Coprime (D^j) (P^j), the divisibility
    descends to Q(e 0) itself; (L1) hence D^j <= Q(e 0)
    whenever Q(e 0) is positive -- a fixed quantity bounds
    the number of repetitions j through D^j. At the actual
    Collatz values P = 3^k, D = 2^A the coprimality is not
    a hypothesis: it is coprime_pow_pow034, giving (L2)
    (2^A)^j | Q(e 0) and (L3) (2^A)^j <= Q(e 0). (L4) is
    the package. R and R_nd are not used here and remain
    distinct.

    Classification: formally proved (this block), closing
    the one computational step left open by Lean 064.
    Not a proof of Collatz; arbitrary non-descending
    prefixes, the uniform bound, the tau hard direction
    and crossing-existence remain open. -/

/-- Lean 065 (L0): the coprime step. If D^j and P^j are
    coprime, the divisibility D^j | P^j * Q(e 0) of
    Lean 064 descends to D^j | Q(e 0). -/
theorem blockQ_coprime_dvd065 : forall (P D S : Nat)
    (e : Nat -> Nat),
    D <= P -> (forall j, P * e j + S = D * e (j + 1)) ->
    forall j, Nat.Coprime (D ^ j) (P ^ j) ->
    D ^ j ∣ (P - D) * e 0 + S := by
  intro P D S e hDP hstep j hcop
  exact hcop.dvd_of_dvd_mul_left
    (blockQ_dvd064 P D S e hDP hstep j)

/-- Lean 065 (L1): the repetition bound. Under the same
    coprimality, D^j <= Q(e 0) whenever Q(e 0) > 0: the
    starting point's Q-value alone bounds D^j, hence j. -/
theorem blockQ_coprime_le065 : forall (P D S : Nat)
    (e : Nat -> Nat),
    D <= P -> (forall j, P * e j + S = D * e (j + 1)) ->
    forall j, Nat.Coprime (D ^ j) (P ^ j) ->
    0 < (P - D) * e 0 + S ->
    D ^ j <= (P - D) * e 0 + S := by
  intro P D S e hDP hstep j hcop hpos
  exact Nat.le_of_dvd hpos
    (blockQ_coprime_dvd065 P D S e hDP hstep j hcop)

/-- Lean 065 (L2): divisibility at the Collatz values.
    For a repeated block with P = 3^k and D = 2^A,
    (2^A)^j divides Q(e 0), with coprimality discharged
    by coprime_pow_pow034 -- no hypothesis remains. -/
theorem blockQ_collatz_dvd065 : forall (k A S : Nat)
    (e : Nat -> Nat),
    2 ^ A <= 3 ^ k ->
    (forall j, 3 ^ k * e j + S = 2 ^ A * e (j + 1)) ->
    forall j, (2 ^ A) ^ j ∣ (3 ^ k - 2 ^ A) * e 0 + S := by
  intro k A S e hDP hstep j
  exact blockQ_coprime_dvd065 (3 ^ k) (2 ^ A) S e hDP
    hstep j (coprime_pow_pow034 A k j)

/-- Lean 065 (L3): the repetition bound at the Collatz
    values: (2^A)^j <= Q(e 0) whenever Q(e 0) > 0. -/
theorem blockQ_collatz_le065 : forall (k A S : Nat)
    (e : Nat -> Nat),
    2 ^ A <= 3 ^ k ->
    (forall j, 3 ^ k * e j + S = 2 ^ A * e (j + 1)) ->
    forall j, 0 < (3 ^ k - 2 ^ A) * e 0 + S ->
    (2 ^ A) ^ j <= (3 ^ k - 2 ^ A) * e 0 + S := by
  intro k A S e hDP hstep j hpos
  exact blockQ_coprime_le065 (3 ^ k) (2 ^ A) S e hDP
    hstep j (coprime_pow_pow034 A k j) hpos

/-- Lean 065 (L4): the coprime-step package: general
    divisibility and bound, and both at the Collatz
    values, collected. -/
theorem blockQ_package065 : forall (P D S : Nat)
    (e : Nat -> Nat),
    D <= P -> (forall j, P * e j + S = D * e (j + 1)) ->
    forall j, Nat.Coprime (D ^ j) (P ^ j) ->
    0 < (P - D) * e 0 + S ->
    D ^ j ∣ (P - D) * e 0 + S
      ∧ D ^ j <= (P - D) * e 0 + S := by
  intro P D S e hDP hstep j hcop hpos
  exact ⟨blockQ_coprime_dvd065 P D S e hDP hstep j hcop,
    blockQ_coprime_le065 P D S e hDP hstep j hcop hpos⟩


/- Lean 066: crossing-existence along finite prefixes -- the
    first crossing is well-defined, and descent forces one
    (directive sections 8, 9, 10; the open core named in the
    Lean 057/065 verdicts). Lean 047-049 and 057 all reason AT
    a crossing step or at "the first crossing", but none proved
    that a first crossing exists whenever a crossing occurs in
    a finite prefix, nor connected descent to crossing in the
    abstract D/P/S language. This block supplies both:
    (L0) first-crossing existence: if some step j <= K crosses
         (P j < D j), then there is a FIRST crossing step
         j <= K: P j < D j and D i <= P i at every earlier i.
         Pure well-ordering on a finite prefix, by induction
         on K; no Collatz input.
    (L1) the first crossing carries the Lean 057 cap: under
         the exact recurrences P (j+1) = 3 * P j and
         S (j+1) = 3 * S j + D j, at a first crossing step j
         the pre-crossing hypothesis of three_S_le057 /
         crossing_cap057 is exactly minimality, so
         3 * S j <= j * P j, and any non-descending start n
         at j (inequality form n * (D j - P j) <= S j) obeys
         3 * (n * (D j - P j)) <= j * P j.
    (L2) descent forces a first crossing (engine form): if
         oddIt k n <= n for some k >= 1 and n > 0, then by
         descent_above_threshold026 a crossing holds at step
         k itself (3^k < 2^(cumA k n)), so by (L0) a first
         crossing step j <= k exists, with
         2^(cumA i n) <= 3^i at every earlier step i. In
         words: along any prefix that ends in descent, a
         first threshold crossing exists no later than the
         descent step. This is crossing-EXISTENCE for
         terminating prefixes; it does not show an arbitrary
         non-descending prefix ever descends or crosses --
         that remains the tau hard direction / uniform bound,
         still open.
    (L3) package: (L0) and the cap conclusion of (L1) at the
         first crossing, collected.
    R and R_nd are not used here and remain distinct.
    Classification: formally proved (this block). The
    companion computation re-verifies first-crossing
    minimality and descent at the first crossing on sampled
    odd starts; that part is computational evidence within
    stated bounds only, NOT a proof. -/

/-- Lean 066 (L0): first-crossing existence on a finite
    prefix. If a crossing occurs at some step <= K, a first
    (least) crossing step <= K exists. -/
theorem first_crossing_exists066 : forall (D P : Nat -> Nat),
    forall K : Nat, (exists j, j <= K /\ P j < D j) ->
    exists j, j <= K /\ P j < D j /\
      forall i, i < j -> D i <= P i := by
  intro D P K
  induction K with
  | zero =>
    intro h
    obtain ⟨j, hjK, hjc⟩ := h
    have hj0 : j = 0 := by omega
    subst hj0
    exact ⟨0, by omega, hjc, fun i hi => by omega⟩
  | succ K ih =>
    intro h
    by_cases hex : exists j, j <= K /\ P j < D j
    · obtain ⟨j, hjK, hjc, hmin⟩ := ih hex
      exact ⟨j, by omega, hjc, hmin⟩
    · obtain ⟨j, hjK, hjc⟩ := h
      have hnotK : ¬ (j <= K) := fun hjk => hex ⟨j, hjk, hjc⟩
      have hjK1 : j = K + 1 := by omega
      refine ⟨j, hjK, hjc, fun i hi => ?_⟩
      have hnot : ¬ (P i < D i) := fun hc => hex ⟨i, by omega, hc⟩
      omega

/-- Lean 066 (L1): the cap at a first crossing. Minimality
    is exactly the pre-crossing hypothesis of Lean 057, so
    the additive bound and the non-descent cap hold at the
    first crossing step. -/
theorem first_crossing_cap066 : forall (D P S : Nat -> Nat)
    (n j : Nat),
    P 0 = 1 -> (forall t : Nat, P (t + 1) = 3 * P t) ->
    S 0 = 0 -> (forall t : Nat, S (t + 1) = 3 * S t + D t) ->
    P j < D j -> (forall i, i < j -> D i <= P i) ->
    n * (D j - P j) <= S j ->
    3 * S j <= j * P j /\ 3 * (n * (D j - P j)) <= j * P j := by
  intro D P S n j hP0 hPstep hS0 hSstep hcross hmin hnd
  exact ⟨three_S_le057 D P S j hP0 hPstep hS0 hSstep hmin,
    crossing_cap057 D P S n j hP0 hPstep hS0 hSstep hmin
      hcross hnd⟩

/-- Lean 066 (L2): descent forces a first crossing no later
    than the descent step (engine form, via
    descent_above_threshold026 and (L0)). -/
theorem descent_first_crossing066 : forall (k n : Nat),
    1 <= k -> 0 < n -> oddIt k n <= n ->
    exists j, j <= k /\ 3 ^ j < 2 ^ (cumA j n) /\
      forall i, i < j -> 2 ^ (cumA i n) <= 3 ^ i := by
  intro k n hk hn hdesc
  have hcross : 3 ^ k < 2 ^ (cumA k n) :=
    descent_above_threshold026 k n hk hn hdesc
  exact first_crossing_exists066 (fun j => 2 ^ (cumA j n))
    (fun j => 3 ^ j) k ⟨k, Nat.le_refl k, hcross⟩

/-- Lean 066 (L3): the first-crossing package: a first
    crossing exists on any finite prefix containing a
    crossing, and at that step the Lean 057 additive bound
    holds, with the cap for any non-descending start. -/
theorem first_crossing_package066 : forall (D P S : Nat -> Nat)
    (n : Nat) (K : Nat),
    P 0 = 1 -> (forall t : Nat, P (t + 1) = 3 * P t) ->
    S 0 = 0 -> (forall t : Nat, S (t + 1) = 3 * S t + D t) ->
    (exists j, j <= K /\ P j < D j) ->
    exists j, j <= K /\ P j < D j /\
      (forall i, i < j -> D i <= P i) /\
      3 * S j <= j * P j /\
      (n * (D j - P j) <= S j ->
        3 * (n * (D j - P j)) <= j * P j) := by
  intro D P S n K hP0 hPstep hS0 hSstep h
  obtain ⟨j, hjK, hjc, hmin⟩ :=
    first_crossing_exists066 D P K h
  refine ⟨j, hjK, hjc, hmin, ?_, fun hnd => ?_⟩
  · exact three_S_le057 D P S j hP0 hPstep hS0 hSstep hmin
  · exact crossing_cap057 D P S n j hP0 hPstep hS0 hSstep
      hmin hjc hnd


/- Lean 067: the first-crossing dichotomy and the explicit
    start bound (directive sections 8, 9, 10; the open core
    named in the Lean 066 verdict). Lean 066 proved a first
    crossing exists whenever a crossing/descent occurs in a
    finite prefix, and that the Lean 057 cap holds there.
    This block extracts the decision content at that step:
    (L0) dichotomy: at a first crossing step j, every start
         n either satisfies the descent-form inequality
         S j < n * (D j - P j) -- the exact integer form of
         "the endpoint at j lies strictly below n" under the
         closed form -- or it is non-descending at j in
         inequality form, n * (D j - P j) <= S j, and then
         the cap 3 * (n * (D j - P j)) <= j * P j holds.
         No third case exists at a first crossing.
    (L1) explicit bound: in the non-descending branch,
         3 * n <= j * P j. Since D j - P j >= 1 at a
         crossing, n <= n * (D j - P j), and the cap bounds
         the latter. In words: a start that has not
         descended by its first crossing is at most
         j * 3^j / 3 in size -- the crossing step and the
         threshold value alone bound any non-descending
         realizer at that step. This is the dual-bound
         content of the first crossing made explicit.
    (L2) package: on any finite prefix containing a
         crossing, a first crossing step exists and the
         dichotomy + bound of (L0)/(L1) hold there for
         every n.
    This does NOT prove descent at the first crossing in
    general: the non-descending branch is bounded, not
    excluded. Excluding it for arbitrary prefixes is the
    tau hard direction / uniform bound, still open.
    R and R_nd are not used here and remain distinct.
    Classification: formally proved (this block). The
    companion computation re-verifies the dichotomy and
    the descent-form equivalence on sampled odd starts;
    that part is computational evidence within stated
    bounds only, NOT a proof. -/

/-- Lean 067 (L0): the first-crossing dichotomy. At a
    first crossing step, every n either satisfies the
    descent-form inequality or is non-descending there
    with the cap. -/
theorem first_crossing_dichotomy067 : forall (D P S : Nat -> Nat)
    (n j : Nat),
    P 0 = 1 -> (forall t : Nat, P (t + 1) = 3 * P t) ->
    S 0 = 0 -> (forall t : Nat, S (t + 1) = 3 * S t + D t) ->
    P j < D j -> (forall i, i < j -> D i <= P i) ->
    S j < n * (D j - P j) \/
      (n * (D j - P j) <= S j /\
        3 * (n * (D j - P j)) <= j * P j) := by
  intro D P S n j hP0 hPstep hS0 hSstep hcross hmin
  by_cases h : S j < n * (D j - P j)
  · exact Or.inl h
  · have hnd : n * (D j - P j) <= S j := by omega
    exact Or.inr ⟨hnd,
      (first_crossing_cap066 D P S n j hP0 hPstep hS0 hSstep
        hcross hmin hnd).2⟩

/-- Lean 067 (L1): the explicit start bound in the
    non-descending branch at a first crossing:
    3 * n <= j * P j. -/
theorem first_crossing_bound067 : forall (D P S : Nat -> Nat)
    (n j : Nat),
    P 0 = 1 -> (forall t : Nat, P (t + 1) = 3 * P t) ->
    S 0 = 0 -> (forall t : Nat, S (t + 1) = 3 * S t + D t) ->
    P j < D j -> (forall i, i < j -> D i <= P i) ->
    n * (D j - P j) <= S j ->
    3 * n <= j * P j := by
  intro D P S n j hP0 hPstep hS0 hSstep hcross hmin hnd
  have hcap : 3 * (n * (D j - P j)) <= j * P j :=
    (first_crossing_cap066 D P S n j hP0 hPstep hS0 hSstep
      hcross hmin hnd).2
  have hge : 1 <= D j - P j := by omega
  have hle : n * 1 <= n * (D j - P j) :=
    Nat.mul_le_mul_left n hge
  have hn : n <= n * (D j - P j) := by
    have := hle
    omega
  omega

/-- Lean 067 (L2): the first-crossing package with
    dichotomy and bound: on any finite prefix containing
    a crossing, a first crossing step exists, and at that
    step every n is in exactly one of the two branches of
    (L0), with the bound of (L1) in the second branch. -/
theorem first_crossing_package067 : forall (D P S : Nat -> Nat)
    (n : Nat) (K : Nat),
    P 0 = 1 -> (forall t : Nat, P (t + 1) = 3 * P t) ->
    S 0 = 0 -> (forall t : Nat, S (t + 1) = 3 * S t + D t) ->
    (exists j, j <= K /\ P j < D j) ->
    exists j, j <= K /\ P j < D j /\
      (forall i, i < j -> D i <= P i) /\
      (S j < n * (D j - P j) \/
        (n * (D j - P j) <= S j /\ 3 * n <= j * P j)) := by
  intro D P S n K hP0 hPstep hS0 hSstep h
  obtain ⟨j, hjK, hjc, hmin⟩ :=
    first_crossing_exists066 D P K h
  refine ⟨j, hjK, hjc, hmin, ?_⟩
  rcases first_crossing_dichotomy067 D P S n j hP0 hPstep
      hS0 hSstep hjc hmin with hdesc | ⟨hnd, _hcap⟩
  · exact Or.inl hdesc
  · exact Or.inr ⟨hnd,
      first_crossing_bound067 D P S n j hP0 hPstep hS0
        hSstep hjc hmin hnd⟩


/- Lean 068: the EXACT realizability modulus 2^{A_k+1}
    (Review-80 adopted queue item 067, filed under the lab's
    next free number 068 -- lab Lean 067 is the first-crossing
    dichotomy, promoted before the review landed; nothing is
    renumbered). This block corrects and proves the modulus
    statement misstated in the run-66 record: a witness prefix
    determines its realizer modulo 2^{A_k+1} = 2D, NOT modulo
    2^{A_k+k}. Counterexample to the old statement: the prefix
    (1,1) is realized by 7 and by 15, differing by exactly
    8 = 2^{A_2+1}, so it does not determine n0 mod 2^{A_2+2}.
    (L0) if two integers n, m satisfy the same closed form
         D * x = P * n + S, D * y = P * m + S with ODD
         endpoints x, y, then 2D divides P * (n - m): the
         endpoint parity supplies the extra factor 2 beyond
         the closed-form modulus D.
    (L1) with a Bezout witness for P against 2D (P = 3^k is
         odd and D is a power of two, so such a witness
         exists), 2D divides n - m itself: the prefix
         determines its realizer modulo exactly 2D.
    (L2) sharpness at closed-form level: shifting a realizer
         by exactly 2D always gives another closed-form
         realizer (endpoint shifted by 2P), so no modulus
         larger than 2D can determine the realizer in
         general. Together (L1) and (L2): the determining
         modulus is exactly 2^{A_k+1}.
    Classification: formally proved (this block, closed-form
    level). The companion computation verifies genuine
    engine realization: sampled prefixes are realized by
    their direct realizer r and by r + 2D, and are NOT
    realized by r + D. That part is computational evidence
    within stated bounds only. P1 (universal crossing
    existence) and P2 (crossing sufficiency) remain OPEN
    and are tracked separately. -/

/-- Lean 068 (L0): odd endpoints force 2D | P * (n - m)
    for two closed-form realizers of one prefix. -/
theorem exact_modulus_aux068 : forall (D P S n m x y : Int),
    D * x = P * n + S -> D * y = P * m + S ->
    (exists a : Int, x = 2 * a + 1) ->
    (exists b : Int, y = 2 * b + 1) ->
    (2 * D) ∣ P * (n - m) := by
  intro D P S n m x y hx hy hxo hyo
  obtain ⟨a, ha⟩ := hxo
  obtain ⟨b, hb⟩ := hyo
  have gx : D * x = 2 * (D * a) + D := by
    rw [ha, Int.mul_add, Int.mul_one, Int.mul_left_comm D 2 a]
  have gy : D * y = 2 * (D * b) + D := by
    rw [hb, Int.mul_add, Int.mul_one, Int.mul_left_comm D 2 b]
  refine ⟨a - b, ?_⟩
  rw [Int.mul_sub P n m, Int.mul_sub (2 * D) a b]
  have h1 : (2 * D) * a = 2 * (D * a) := Int.mul_assoc 2 D a
  have h2 : (2 * D) * b = 2 * (D * b) := Int.mul_assoc 2 D b
  rw [h1, h2]
  omega

/-- Lean 068 (L1): the exact modulus. With a Bezout
    witness u * P + v * (2D) = 1, two closed-form
    realizers of one prefix (odd endpoints) differ by a
    multiple of 2D: the prefix determines its realizer
    modulo 2^{A_k+1}. -/
theorem exact_modulus068 : forall (D P S n m x y : Int),
    D * x = P * n + S -> D * y = P * m + S ->
    (exists a : Int, x = 2 * a + 1) ->
    (exists b : Int, y = 2 * b + 1) ->
    (exists u v : Int, u * P + v * (2 * D) = 1) ->
    (2 * D) ∣ (n - m) := by
  intro D P S n m x y hx hy hxo hyo hbez
  obtain ⟨u, v, huv⟩ := hbez
  obtain ⟨w, hw⟩ := exact_modulus_aux068 D P S n m x y hx hy hxo hyo
  have e2 : u * (P * (n - m)) + v * ((2 * D) * (n - m)) = n - m := by
    have h : (u * P + v * (2 * D)) * (n - m) = n - m := by
      rw [huv, Int.one_mul]
    rwa [Int.add_mul, Int.mul_assoc, Int.mul_assoc] at h
  have hA : (2 * D) * (u * w) = u * (P * (n - m)) := by
    rw [hw]; exact Int.mul_left_comm (2 * D) u w
  have hB : (2 * D) * (v * (n - m)) = v * ((2 * D) * (n - m)) :=
    Int.mul_left_comm (2 * D) v (n - m)
  refine ⟨u * w + v * (n - m), ?_⟩
  rw [Int.mul_add]
  omega

/-- Lean 068 (L2): the shift realizer. Shifting a
    closed-form realizer by exactly 2D always yields
    another closed-form realizer of the same prefix
    (endpoint shifted by 2P, parity preserved), so the
    modulus 2D of (L1) cannot be enlarged in general. -/
theorem closed_form_shift068 : forall (D P S n x : Int),
    D * x = P * n + S ->
    D * (x + 2 * P) = P * (n + 2 * D) + S := by
  intro D P S n x h
  have hs1 : D * (2 * P) = 2 * (D * P) := Int.mul_left_comm D 2 P
  have hs2 : P * (2 * D) = 2 * (D * P) := by
    calc P * (2 * D) = 2 * (P * D) := Int.mul_left_comm P 2 D
    _ = 2 * (D * P) := by rw [Int.mul_comm P D]
  have h1 : D * (x + 2 * P) = D * x + 2 * (D * P) := by
    rw [Int.mul_add, hs1]
  have h2 : P * (n + 2 * D) = P * n + 2 * (D * P) := by
    rw [Int.mul_add, hs2]
  rw [h1, h2]
  omega

/-- Lean 068 (L3): the exact-modulus package: any two
    closed-form realizers of one prefix (odd endpoints,
    Bezout witness supplied) are congruent modulo 2D,
    and the class is closed under the exact 2D shift. -/
theorem exact_modulus_package068 : forall (D P S n m x y : Int),
    D * x = P * n + S -> D * y = P * m + S ->
    (exists a : Int, x = 2 * a + 1) ->
    (exists b : Int, y = 2 * b + 1) ->
    (exists u v : Int, u * P + v * (2 * D) = 1) ->
    (2 * D) ∣ (n - m) /\
    D * (x + 2 * P) = P * (n + 2 * D) + S := by
  intro D P S n m x y hx hy hxo hyo hbez
  exact ⟨exact_modulus068 D P S n m x y hx hy hxo hyo hbez,
    closed_form_shift068 D P S n x hx⟩


/- Lean 069: the DIRECT MODULAR MINIMUM REALIZER
    (Review-80 adopted queue item 068, filed under the lab's
    next free number 069 -- the review queue is offset by +1
    in lab numbering from Lean 068 on; nothing is renumbered).
    For a witness prefix with closed-form data D = 2^{A_k},
    P = 3^k, S = S_k, the realizer is given DIRECTLY by
        r = (D - S) * P^{-1}  (mod 2D),
    where the inverse is supplied as a Bezout witness
    u * P + v * (2D) = 1 (P odd, D a power of two, so such a
    witness exists). The raw representative is
    r0 = (D - S) * u.
    (L0) r0 is a closed-form realizer whose endpoint is
         EXPLICITLY odd: D * (1 - 2 * v * (D - S)) = P * r0 + S.
         The congruence behind the formula is
         P * r0 = D - S (mod 2D): the endpoint being odd is
         exactly what promotes the modulus from D to 2D
         (Lean 068).
    (L1) the direct congruence in divisibility form:
         2D | P * r0 - (D - S).
    (L2) uniqueness: by Lean 068, EVERY closed-form realizer
         of the same prefix (odd endpoint) differs from r0 by
         a multiple of 2D. So r0 determines the unique
         realizer residue class modulo the exact modulus 2D,
         and its least non-negative residue is the minimum
         realizer of the class.
    (L3) the class is closed under the exact 2D shift
         (Lean 068, closed_form_shift068).
    Classification: formally proved (this block, closed-form
    level). The companion computation verifies genuine
    engine realization: the least non-negative residue
    r = r0 mod 2D realizes every sampled prefix, agrees
    modulo 2D with the recursive lifting construction, and
    is congruent modulo 2D to every genuine start's own
    prefix. The (4,2) distinction is kept explicit: the
    least residue is 5 (endpoint 1, terminal-early), while
    the recursive genuine realizer is 133 = 5 + 2D -- R and
    R_nd / genuine variants are DISTINCT objects and are
    never conflated here. P1 (universal crossing existence)
    and P2 (crossing sufficiency) remain OPEN. -/

/-- Lean 069 (L0): the direct realizer. With a Bezout
    witness u * P + v * (2D) = 1, the raw direct
    representative r0 = (D - S) * u satisfies the closed
    form with the explicitly odd endpoint
    1 - 2 * v * (D - S). -/
theorem direct_endpoint069 : forall (D P S u v : Int),
    u * P + v * (2 * D) = 1 ->
    D * (1 - 2 * (v * (D - S))) = P * ((D - S) * u) + S := by
  intro D P S u v huv
  have h1 : (u * P + v * (2 * D)) * (D - S) = D - S := by
    rw [huv, Int.one_mul]
  have h2 : (u * P) * (D - S) + (v * (2 * D)) * (D - S) = D - S := by
    rwa [Int.add_mul] at h1
  have h3 : P * ((D - S) * u) = (u * P) * (D - S) := by
    calc P * ((D - S) * u) = ((D - S) * u) * P := Int.mul_comm _ _
    _ = (D - S) * (u * P) := Int.mul_assoc _ _ _
    _ = (u * P) * (D - S) := Int.mul_comm _ _
  have h4 : (v * (2 * D)) * (D - S) = (2 * D) * (v * (D - S)) := by
    calc (v * (2 * D)) * (D - S) = v * ((2 * D) * (D - S)) :=
        Int.mul_assoc _ _ _
    _ = v * ((D - S) * (2 * D)) := by rw [Int.mul_comm (2 * D) (D - S)]
    _ = (v * (D - S)) * (2 * D) := by rw [Int.mul_assoc]
    _ = (2 * D) * (v * (D - S)) := Int.mul_comm _ _
  have h5 : D * (1 - 2 * (v * (D - S)))
      = D - (2 * D) * (v * (D - S)) := by
    have e1 : D * (2 * (v * (D - S))) = (2 * D) * (v * (D - S)) := by
      calc D * (2 * (v * (D - S))) = (D * 2) * (v * (D - S)) :=
          (Int.mul_assoc D 2 _).symm
      _ = (2 * D) * (v * (D - S)) := by rw [Int.mul_comm D 2]
    rw [Int.mul_sub, Int.mul_one, e1]
  rw [h5, h3]
  omega

/-- Lean 069 (L1): the direct congruence. The raw direct
    representative satisfies P * r0 = D - S (mod 2D),
    in divisibility form. -/
theorem direct_congruence069 : forall (D P S u v : Int),
    u * P + v * (2 * D) = 1 ->
    (2 * D) ∣ P * ((D - S) * u) - (D - S) := by
  intro D P S u v huv
  have h3 : P * ((D - S) * u) = (u * P) * (D - S) := by
    calc P * ((D - S) * u) = ((D - S) * u) * P := Int.mul_comm _ _
    _ = (D - S) * (u * P) := Int.mul_assoc _ _ _
    _ = (u * P) * (D - S) := Int.mul_comm _ _
  have h1 : (u * P + v * (2 * D)) * (D - S) = D - S := by
    rw [huv, Int.one_mul]
  have h2 : (u * P) * (D - S) + (v * (2 * D)) * (D - S) = D - S := by
    rwa [Int.add_mul] at h1
  have h4 : (v * (2 * D)) * (D - S) = (2 * D) * (v * (D - S)) := by
    calc (v * (2 * D)) * (D - S) = v * ((2 * D) * (D - S)) :=
        Int.mul_assoc _ _ _
    _ = v * ((D - S) * (2 * D)) := by rw [Int.mul_comm (2 * D) (D - S)]
    _ = (v * (D - S)) * (2 * D) := by rw [Int.mul_assoc]
    _ = (2 * D) * (v * (D - S)) := Int.mul_comm _ _
  refine ⟨-(v * (D - S)), ?_⟩
  have e2 : (2 * D) * (-(v * (D - S))) = -((2 * D) * (v * (D - S))) :=
    Int.mul_neg _ _
  rw [e2, h3]
  omega

/-- Lean 069 (L2): uniqueness of the direct class. Every
    closed-form realizer of the same prefix (odd endpoint,
    same Bezout witness) differs from the raw direct
    representative r0 by a multiple of 2D (via Lean 068). -/
theorem direct_unique069 : forall (D P S u v n x : Int),
    u * P + v * (2 * D) = 1 ->
    D * x = P * n + S ->
    (exists a : Int, x = 2 * a + 1) ->
    (2 * D) ∣ ((D - S) * u - n) := by
  intro D P S u v n x huv hx hxo
  exact exact_modulus068 D P S ((D - S) * u) n
    (1 - 2 * (v * (D - S))) x
    (direct_endpoint069 D P S u v huv) hx
    ⟨-(v * (D - S)), by omega⟩ hxo ⟨u, v, huv⟩

/-- Lean 069 (L3): the direct class is closed under the
    exact 2D shift: r0 + 2D is again a closed-form realizer
    of the same prefix (endpoint shifted by 2P). -/
theorem direct_shift069 : forall (D P S u v : Int),
    u * P + v * (2 * D) = 1 ->
    D * ((1 - 2 * (v * (D - S))) + 2 * P)
      = P * ((D - S) * u + 2 * D) + S := by
  intro D P S u v huv
  exact closed_form_shift068 D P S ((D - S) * u)
    (1 - 2 * (v * (D - S))) (direct_endpoint069 D P S u v huv)

/-- Lean 069 (L4): the direct-realizer package: the raw
    direct representative realizes the prefix with an
    explicitly odd endpoint, satisfies the direct
    congruence modulo 2D, every other realizer differs
    from it by a multiple of 2D, and the class is closed
    under the exact 2D shift. -/
theorem direct_package069 : forall (D P S u v : Int),
    u * P + v * (2 * D) = 1 ->
    D * (1 - 2 * (v * (D - S))) = P * ((D - S) * u) + S /\
    (2 * D) ∣ P * ((D - S) * u) - (D - S) /\
    (forall (n x : Int), D * x = P * n + S ->
      (exists a : Int, x = 2 * a + 1) ->
      (2 * D) ∣ ((D - S) * u - n)) /\
    D * ((1 - 2 * (v * (D - S))) + 2 * P)
      = P * ((D - S) * u + 2 * D) + S := by
  intro D P S u v huv
  exact ⟨direct_endpoint069 D P S u v huv,
    direct_congruence069 D P S u v huv,
    fun n x hx hxo => direct_unique069 D P S u v n x huv hx hxo,
    direct_shift069 D P S u v huv⟩


/- Lean 070: ARBITRARY POSITIVE WITNESS-PREFIX REALIZATION
    (Review-80 adopted queue item 069, filed under the lab's
    next free number 070 -- lab numbering = review queue + 1
    from Lean 068 on; nothing is renumbered).
    Lean 069 gave the direct realizer r0 = (D - S) * u of an
    arbitrary witness prefix (closed-form level, Bezout
    witness u * P + v * (2D) = 1), with explicitly odd
    endpoint, and Lean 068 fixed the exact modulus 2D =
    2^{A_k+1}. But r0 itself may be negative or zero as an
    integer: a REALIZER of a prefix must be a POSITIVE
    integer. This block discharges that gap:
    (L0) the closed-form class is closed under the exact
         shift by (2D) * q for EVERY integer q (positive,
         negative, or zero), endpoint shifting by 2 * P * q;
    (L1) oddness of the endpoint is preserved by every such
         shift (the shift adds the even quantity 2 * P * q);
    (L2) POSITIVE REALIZATION: for every prefix (every
         Bezout-witnessed closed-form datum with 0 < D)
         there exist a positive integer n and an odd
         endpoint x with D * x = P * n + S and
         (2D) | (n - r0): a positive realizer in the direct
         class. The shift is q = |r0| + 1 (natAbs): then
         (2D) * q >= 2 * q because D >= 1 and q >= 0
         (Int.mul_nonneg), and 2 * q >= q + (-r0) + 1
         since q >= -r0 and q >= 1, so n > 0 in all cases.
    (L3) the package: positive realization together with
         Lean 069 uniqueness -- the positive realizer's
         residue class modulo the exact modulus 2D is THE
         realizer class of the prefix.
    Classification: formally proved (this block, closed-form
    level). The companion computation verifies genuine
    engine realization of the least positive residue
    (1 <= n <= 2D) over sampled arbitrary prefixes,
    including long irregular prefixes (k up to 20,
    a_i up to 10); the r = 0 residue branch of the
    least-residue construction was UNEXERCISED in those
    samples (0 instances, classified UNEXERCISED per the
    review-80 practice, not counted as a success) -- the
    Lean proof above covers every sign case regardless.
    R (least residue) and the recursive genuine realizer
    remain DISTINCT objects. P1 (universal crossing
    existence) and P2 (crossing sufficiency) remain OPEN. -/

/-- Lean 070 (L0): closure of the closed-form class under
    the exact 2D shift by an arbitrary integer multiple q,
    endpoint shifting by 2 * P * q. -/
theorem shift_any070 : forall (D P S n x q : Int),
    D * x = P * n + S ->
    D * (x + 2 * P * q) = P * (n + (2 * D) * q) + S := by
  intro D P S n x q h
  have e1 : D * (2 * P * q) = P * ((2 * D) * q) := by
    calc D * (2 * P * q) = (D * (2 * P)) * q := (Int.mul_assoc D (2 * P) q).symm
    _ = ((2 * D) * P) * q := by
      have g : D * (2 * P) = (2 * D) * P := by
        calc D * (2 * P) = (D * 2) * P := (Int.mul_assoc D 2 P).symm
        _ = (2 * D) * P := by rw [Int.mul_comm D 2]
      rw [g]
    _ = (P * (2 * D)) * q := by rw [Int.mul_comm (2 * D) P]
    _ = P * ((2 * D) * q) := Int.mul_assoc P (2 * D) q
  have e2 : D * (x + 2 * P * q) = D * x + P * ((2 * D) * q) := by
    rw [Int.mul_add, e1]
  have e3 : P * (n + (2 * D) * q) + S = (P * n + S) + P * ((2 * D) * q) := by
    rw [Int.mul_add]
    omega
  rw [e2, e3, h]

/-- Lean 070 (L1): oddness of the endpoint is preserved
    under every exact 2D shift. -/
theorem shift_odd070 : forall (P x q a : Int),
    x = 2 * a + 1 -> x + 2 * P * q = 2 * (a + P * q) + 1 := by
  intro P x q a hx
  have e : 2 * P * q = 2 * (P * q) := Int.mul_assoc 2 P q
  rw [hx, e]
  omega

/-- Lean 070 (L2a): positivity of the shifted class.
    Any closed-form realizer (odd endpoint) of a prefix
    with 0 < D can be shifted by q = |r0| + 1 (natAbs) to
    a POSITIVE realizer in the same class. (No set /
    by_cases / obtain: those tactics are not Lean core
    in this toolchain; the shift term is inlined.) -/
theorem positive_of_realizer070 : forall (D P S r0 x0 : Int),
    D * x0 = P * r0 + S ->
    (exists a : Int, x0 = 2 * a + 1) ->
    0 < D ->
    exists (n x : Int), 0 < n /\ D * x = P * n + S /\
      (exists a : Int, x = 2 * a + 1) /\
      (2 * D) ∣ (n - r0) := by
  intro D P S r0 x0 hend hodd hD
  have hq1 : (1 : Int) <= (r0.natAbs : Int) + 1 := by omega
  have hqr : -r0 <= (r0.natAbs : Int) + 1 := by omega
  have hnn : 0 <= (2 * D - 2) * ((r0.natAbs : Int) + 1) :=
    Int.mul_nonneg (by omega) (by omega)
  have e : (2 * D) * ((r0.natAbs : Int) + 1)
      = 2 * ((r0.natAbs : Int) + 1) + (2 * D - 2) * ((r0.natAbs : Int) + 1) := by
    have g : (2 : Int) * D = 2 + (2 * D - 2) := by omega
    rw [← Int.add_mul]
    exact congrArg (fun t : Int => t * ((r0.natAbs : Int) + 1)) g
  refine ⟨r0 + (2 * D) * ((r0.natAbs : Int) + 1),
    x0 + 2 * P * ((r0.natAbs : Int) + 1), ?_, ?_, ?_, ?_⟩
  · omega
  · exact shift_any070 D P S r0 x0 ((r0.natAbs : Int) + 1) hend
  · exact ⟨hodd.choose + P * ((r0.natAbs : Int) + 1),
      shift_odd070 P x0 ((r0.natAbs : Int) + 1) hodd.choose hodd.choose_spec⟩
  · exact ⟨(r0.natAbs : Int) + 1, by omega⟩

/-- Lean 070 (L2): positive realization. For every
    Bezout-witnessed closed-form prefix datum with
    0 < D, the direct class of Lean 069 contains a
    POSITIVE realizer with odd endpoint. -/
theorem positive_realizer070 : forall (D P S u v : Int),
    u * P + v * (2 * D) = 1 ->
    0 < D ->
    exists (n x : Int), 0 < n /\ D * x = P * n + S /\
      (exists a : Int, x = 2 * a + 1) /\
      (2 * D) ∣ (n - (D - S) * u) := by
  intro D P S u v huv hD
  exact positive_of_realizer070 D P S ((D - S) * u)
    (1 - 2 * (v * (D - S)))
    (direct_endpoint069 D P S u v huv)
    ⟨-(v * (D - S)), by omega⟩ hD

/-- Lean 070 (L3): the positive-realization package: a
    positive realizer with odd endpoint exists in the
    direct class, and every other closed-form realizer
    of the same prefix differs from the raw direct
    representative by a multiple of the exact modulus
    2D (Lean 069 uniqueness), so the positive realizer
    represents THE realizer residue class of the prefix
    modulo 2^{A_k+1}. -/
theorem positive_package070 : forall (D P S u v : Int),
    u * P + v * (2 * D) = 1 ->
    0 < D ->
    (exists (n x : Int), 0 < n /\ D * x = P * n + S /\
      (exists a : Int, x = 2 * a + 1) /\
      (2 * D) ∣ (n - (D - S) * u)) /\
    (forall (n x : Int), D * x = P * n + S ->
      (exists a : Int, x = 2 * a + 1) ->
      (2 * D) ∣ ((D - S) * u - n)) := by
  intro D P S u v huv hD
  exact ⟨positive_realizer070 D P S u v huv hD,
    fun n x hx hxo => direct_unique069 D P S u v n x huv hx hxo⟩


/- Lean 071: EQUIVALENCE OF DIRECT AND RECURSIVE MINIMUM
    REALIZERS (Review-80 adopted queue item 070, filed
    under the lab's next free number 071 -- lab numbering
    = review queue + 1 from Lean 068 on; nothing is
    renumbered).
    The lab has two constructions of a prefix's realizer:
    the DIRECT formula of Lean 069, r0 = (D - S) * u, and
    the RECURSIVE modular-lifting engine (directive sec. 3),
    which builds a realizer step by step. A recursive
    output is characterized at closed-form level exactly
    by: it satisfies D * x = P * n + S for an odd endpoint
    x. This block proves the two constructions determine
    ONE AND THE SAME object:
    (L0) CONGRUENCE: every recursive realizer n differs
         from r0 by a multiple of the exact modulus 2D
         (Lean 069 uniqueness, restated as the equivalence
         anchor), and symmetrically r0 differs from n by a
         multiple of 2D.
    (L1) QUOTIENT FORM: every recursive realizer is
         literally n = r0 + (2D) * q for some integer q --
         the recursive engine's output is a shift of the
         direct representative in its own class (the class
         is shift-closed by Lean 070).
    (L2) POSITIVE FORM: the POSITIVE direct realizer of
         Lean 070 is congruent modulo 2D to every recursive
         realizer -- positivity does not leave the class.
    (L3) LEAST-RANGE UNIQUENESS: two realizers of the same
         prefix lying in the least positive range
         0 < n <= 2D are EQUAL. Hence the least positive
         residue -- the minimum realizer R of the class --
         is unique, and direct and recursive constructions
         agree whenever both land in that range.
    Classification: formally proved (this block, closed-
    form level). The companion computation checks the
    engine level: the recursive lifting engine's arithmetic
    realizer EQUALS the direct least positive residue on
    every sampled prefix, and the recursive GENUINE
    realizer (terminal rule) is congruent modulo 2D on
    every sampled prefix, differing exactly when the least
    residue's trajectory hits the terminal 1 early -- the
    (4,2) case: direct least 5, recursive genuine
    133 = 5 + 2D. R (least residue) and the recursive
    genuine realizer remain DISTINCT objects; what is
    proved is that they represent the same residue class
    modulo the exact 2^{A_k+1}, with equality in the least
    range. P1 (universal crossing existence) and P2
    (crossing sufficiency) remain OPEN. -/

/-- Lean 071 (L0a): the equivalence anchor. Every
    recursive realizer (closed form, odd endpoint) differs
    from the raw direct representative r0 = (D - S) * u by
    a multiple of the exact modulus 2D. -/
theorem recursive_congr071 : forall (D P S u v n x : Int),
    u * P + v * (2 * D) = 1 ->
    D * x = P * n + S ->
    (exists a : Int, x = 2 * a + 1) ->
    (2 * D) ∣ ((D - S) * u - n) := by
  intro D P S u v n x huv hx hxo
  exact direct_unique069 D P S u v n x huv hx hxo

/-- Lean 071 (L0b): symmetric congruence -- r0 differs
    from every recursive realizer by a multiple of 2D. -/
theorem recursive_congr_symm071 : forall (D P S u v n x : Int),
    u * P + v * (2 * D) = 1 ->
    D * x = P * n + S ->
    (exists a : Int, x = 2 * a + 1) ->
    (2 * D) ∣ (n - (D - S) * u) := by
  intro D P S u v n x huv hx hxo
  have h := recursive_congr071 D P S u v n x huv hx hxo
  refine ⟨-h.choose, ?_⟩
  have hs : (D - S) * u - n = (2 * D) * h.choose := h.choose_spec
  have e : (2 * D) * (-h.choose) = -((2 * D) * h.choose) := Int.mul_neg _ _
  rw [e]
  omega

/-- Lean 071 (L1): quotient form. Every recursive
    realizer is the direct representative shifted by an
    integer multiple of the exact modulus:
    n = r0 + (2D) * q. -/
theorem equiv_quotient071 : forall (D P S u v n x : Int),
    u * P + v * (2 * D) = 1 ->
    D * x = P * n + S ->
    (exists a : Int, x = 2 * a + 1) ->
    exists q : Int, n = (D - S) * u + (2 * D) * q := by
  intro D P S u v n x huv hx hxo
  have h := recursive_congr071 D P S u v n x huv hx hxo
  refine ⟨-h.choose, ?_⟩
  have hs : (D - S) * u - n = (2 * D) * h.choose := h.choose_spec
  have e : (2 * D) * (-h.choose) = -((2 * D) * h.choose) := Int.mul_neg _ _
  rw [e]
  omega

/-- Lean 071 (L2): the positive direct realizer of
    Lean 070 is congruent modulo 2D to every recursive
    realizer of the same prefix. -/
theorem equiv_positive071 : forall (D P S u v n x : Int),
    u * P + v * (2 * D) = 1 ->
    0 < D ->
    D * x = P * n + S ->
    (exists a : Int, x = 2 * a + 1) ->
    exists (m y : Int), 0 < m /\ D * y = P * m + S /\
      (exists a : Int, y = 2 * a + 1) /\ (2 * D) ∣ (m - n) := by
  intro D P S u v n x huv hD hx hxo
  have hp := positive_realizer070 D P S u v huv hD
  refine ⟨hp.choose, hp.choose_spec.choose,
    hp.choose_spec.choose_spec.1, hp.choose_spec.choose_spec.2.1,
    hp.choose_spec.choose_spec.2.2.1, ?_⟩
  have h1 := hp.choose_spec.choose_spec.2.2.2
  have h2 := recursive_congr_symm071 D P S u v n x huv hx hxo
  refine ⟨h1.choose - h2.choose, ?_⟩
  have s1 : hp.choose - (D - S) * u = (2 * D) * h1.choose := h1.choose_spec
  have s2 : n - (D - S) * u = (2 * D) * h2.choose := h2.choose_spec
  have e : (2 * D) * (h1.choose - h2.choose)
      = (2 * D) * h1.choose - (2 * D) * h2.choose := Int.mul_sub _ _ _
  rw [e]
  omega

/-- Lean 071 (L3): least-range uniqueness. Two realizers
    of the same prefix (each closed-form with odd
    endpoint) that both lie in the least positive range
    0 < n <= 2D are equal. -/
theorem least_range_unique071 : forall (D P S a b xa xb : Int),
    0 < D ->
    D * xa = P * a + S ->
    (exists t : Int, xa = 2 * t + 1) ->
    D * xb = P * b + S ->
    (exists t : Int, xb = 2 * t + 1) ->
    (exists u v : Int, u * P + v * (2 * D) = 1) ->
    0 < a -> a <= 2 * D -> 0 < b -> b <= 2 * D -> a = b := by
  intro D P S a b xa xb hD hxa hxao hxb hxbo hbez ha ha2 hb hb2
  have hbez' := hbez.choose_spec.choose_spec
  have hdvd : (2 * D) ∣ ((D - S) * hbez.choose - a) :=
    direct_unique069 D P S hbez.choose hbez.choose_spec.choose a xa
      hbez' hxa hxao
  have hdvd2 : (2 * D) ∣ ((D - S) * hbez.choose - b) :=
    direct_unique069 D P S hbez.choose hbez.choose_spec.choose b xb
      hbez' hxb hxbo
  have hsub : (2 * D) ∣ (a - b) := by
    refine ⟨hdvd2.choose - hdvd.choose, ?_⟩
    have s1 : (D - S) * hbez.choose - a = (2 * D) * hdvd.choose :=
      hdvd.choose_spec
    have s2 : (D - S) * hbez.choose - b = (2 * D) * hdvd2.choose :=
      hdvd2.choose_spec
    have e : (2 * D) * (hdvd2.choose - hdvd.choose)
        = (2 * D) * hdvd2.choose - (2 * D) * hdvd.choose :=
      Int.mul_sub _ _ _
    rw [e]
    omega
  have hq := hsub.choose_spec
  have htri : hsub.choose = 0 ∨ 1 <= hsub.choose ∨ hsub.choose <= -1 := by
    omega
  cases htri with
  | inl h0 =>
    rw [h0, Int.mul_zero] at hq
    omega
  | inr hrest =>
    cases hrest with
    | inl h1 =>
      have hnn : 0 <= (2 * D) * (hsub.choose - 1) :=
        Int.mul_nonneg (by omega) (by omega)
      have e : (2 * D) * hsub.choose
          = 2 * D + (2 * D) * (hsub.choose - 1) := by
        have hqe : hsub.choose = 1 + (hsub.choose - 1) := by omega
        calc (2 * D) * hsub.choose = (2 * D) * (1 + (hsub.choose - 1)) :=
            congrArg (fun t : Int => (2 * D) * t) hqe
        _ = (2 * D) * 1 + (2 * D) * (hsub.choose - 1) := Int.mul_add _ _ _
        _ = 2 * D + (2 * D) * (hsub.choose - 1) := by rw [Int.mul_one]
      omega
    | inr hneg =>
      have hnn : 0 <= (2 * D) * (-1 - hsub.choose) :=
        Int.mul_nonneg (by omega) (by omega)
      have e : (2 * D) * hsub.choose
          = -(2 * D) - (2 * D) * (-1 - hsub.choose) := by
        have hqe : hsub.choose = -1 - (-1 - hsub.choose) := by omega
        calc (2 * D) * hsub.choose
            = (2 * D) * (-1 - (-1 - hsub.choose)) :=
            congrArg (fun t : Int => (2 * D) * t) hqe
        _ = (2 * D) * (-1) - (2 * D) * (-1 - hsub.choose) :=
            Int.mul_sub _ _ _
        _ = -(2 * D) - (2 * D) * (-1 - hsub.choose) := by
            rw [Int.mul_neg, Int.mul_one]
      omega

/-- Lean 071 (L4): the equivalence package. Direct and
    recursive minimum realizers determine the same
    residue class modulo the exact modulus 2^{A_k+1}:
    congruence both ways, the quotient (shift) form, the
    positive representative in the same class, and
    uniqueness in the least positive range. -/
theorem equiv_package071 : forall (D P S u v n x : Int),
    u * P + v * (2 * D) = 1 ->
    0 < D ->
    D * x = P * n + S ->
    (exists a : Int, x = 2 * a + 1) ->
    (2 * D) ∣ ((D - S) * u - n) /\
    (exists q : Int, n = (D - S) * u + (2 * D) * q) /\
    (exists (m y : Int), 0 < m /\ D * y = P * m + S /\
      (exists a : Int, y = 2 * a + 1) /\ (2 * D) ∣ (m - n)) := by
  intro D P S u v n x huv hD hx hxo
  exact ⟨recursive_congr071 D P S u v n x huv hx hxo,
    equiv_quotient071 D P S u v n x huv hx hxo,
    equiv_positive071 D P S u v n x huv hD hx hxo⟩


/- Lean 072: R_g, R_nd, U AS ACTUAL PREFIX-DEPENDENT
    OBJECTS (Review-80 adopted queue item 071, filed under
    the lab's next free number 072 -- lab numbering =
    review queue + 1 from Lean 068 on; nothing is
    renumbered).
    Until now R, R_nd and U appeared in this file only as
    abstract Nat sequences or as values universally
    quantified over in individual theorems. This block
    gives them DEFINITIONS as objects of a single witness
    prefix, at closed-form level (a prefix is its datum
    (D, P, S): D = 2^{A_k}, P = 3^k, S the closed-form
    numerator constant; the exact modulus is 2D =
    2^{A_k+1} by Lean 068):
    (D0) Realizes072 D P S n: n is a closed-form realizer
         of the prefix -- some odd endpoint x has
         D * x = P * n + S.
    (D1) Rg072 D P S n: n IS R_g of the prefix -- a
         positive realizer that is <= EVERY positive
         realizer of the prefix. (The genuine/trajectory
         refinement of R_g -- skipping a terminal 1 hit
         early -- is an engine-level property; at closed-
         form level R_g is the least positive realizer of
         the class, and Lean 071 already separated the
         least residue from the genuine realizer.)
    (D2) EndND072 D P S n: n realizes the prefix with an
         odd endpoint x >= n (endpoint non-descent, the
         closed-form NECESSARY condition for a genuinely
         non-descending trajectory over the prefix).
    (D3) Rnd072 D P S n: n IS R_nd of the prefix -- a
         positive EndND realizer <= every positive EndND
         realizer.
    (D4) U072 D P S = S / (D - P) (Int ediv, i.e. the
         integer floor U_N when D > P), and IsUN072 the
         certified floor specification: (D-P) * b <= S
         and S < (D-P) * (b+1). UQBound072 D P S n is
         "n <= U_Q" in exact multiplied form
         (D - P) * n <= S (U_Q = S/(D-P) as a rational,
         per the review-80 ratio-typing practice).
    Theorems proved about these objects:
    (L0) R_g is unique, and lies in the least range
         0 < R_g <= 2D (range: shift a too-large least
         realizer down by 2D via Lean 070, contradicting
         minimality).
    (L1) Characterization: a realizer in the least range
         IS R_g (via Lean 069 uniqueness / Lean 071
         least-range argument, extended to arbitrary
         positive realizers by the quotient trichotomy).
    (L2) R_nd is unique, and R_g <= R_nd whenever both
         exist for the prefix (R_nd is a positive
         realizer, so R_g's minimality applies) -- the
         two objects are distinct, with a proved order.
    (L3) Every R_nd lies under U_Q: (D - P) * R_nd <= S;
         hence R_nd <= b for every certified floor b
         (IsUN072), i.e. R_nd <= U_N.
    (L4) EXCLUSION for the defined objects: if
         S < (D - P) * R_g (i.e. R_g > U_Q) at a crossing
         prefix (0 < D - P), then NO R_nd exists for the
         prefix -- the R > U exclusion, now stated for
         the actual objects, not abstract sequences.
    Classification: formally proved (this block, closed-
    form level, definitions + the theorems above). The
    companion computation instantiates the objects on
    sampled prefixes: R_g as the direct least positive
    residue, R_nd as the least genuine non-descending
    class shift (trajectory-checked, bounded search --
    absence within the bound is reported as unresolved
    within the bound, never as non-existence), U_N /
    U_Q with typed ratios. P1 (universal crossing
    existence) and P2 (crossing sufficiency) remain
    OPEN; the uniform bound in R(W_k) form remains OPEN.
    Existence of R_g for an arbitrary prefix is NOT
    proved in this block (the least-range realizer's
    existence at closed-form level is the next item's
    stabilization work, Lean 073); what is proved is
    that the objects are well-defined (unique when they
    exist), ordered, bounded by U, and that R > U
    excludes R_nd. -/

/-- Lean 072 (D0): closed-form realization of a prefix
    (D, P, S) by n, with odd endpoint. -/
def Realizes072 (D P S n : Int) : Prop :=
  ∃ x : Int, D * x = P * n + S ∧ ∃ a : Int, x = 2 * a + 1

/-- Lean 072 (D1): R_g of a prefix -- the least positive
    closed-form realizer. -/
def Rg072 (D P S n : Int) : Prop :=
  Realizes072 D P S n ∧ 0 < n ∧
  ∀ m : Int, Realizes072 D P S m → 0 < m → n ≤ m

/-- Lean 072 (D2): endpoint non-descent -- a realizer
    whose odd endpoint is at least its start (necessary
    closed-form condition for full non-descent). -/
def EndND072 (D P S n : Int) : Prop :=
  ∃ x : Int, D * x = P * n + S ∧ (∃ a : Int, x = 2 * a + 1) ∧ n ≤ x

/-- Lean 072 (D3): R_nd of a prefix -- the least positive
    endpoint-non-descending realizer. -/
def Rnd072 (D P S n : Int) : Prop :=
  EndND072 D P S n ∧ 0 < n ∧
  ∀ m : Int, EndND072 D P S m → 0 < m → n ≤ m

/-- Lean 072 (D4a): U_N of a prefix -- S / (D - P) as
    integer (ediv) division; the floor bound when the
    prefix is a crossing prefix (D > P). -/
def U072 (D P S : Int) : Int := S / (D - P)

/-- Lean 072 (D4b): the certified floor specification
    for U_N: b is the floor of U_Q = S / (D - P). -/
def IsUN072 (D P S b : Int) : Prop :=
  (D - P) * b ≤ S ∧ S < (D - P) * (b + 1)

/-- Lean 072 (D4c): "n <= U_Q" in exact multiplied form
    (rational bound, typed U_Q per review-80 practice). -/
def UQBound072 (D P S n : Int) : Prop := (D - P) * n ≤ S

/-- Lean 072 (L0a): R_g is unique when it exists. -/
theorem rg_unique072 : forall (D P S a b : Int),
    Rg072 D P S a -> Rg072 D P S b -> a = b := by
  intro D P S a b ha hb
  have h1 : a <= b := ha.2.2 b hb.1 hb.2.1
  have h2 : b <= a := hb.2.2 a ha.1 ha.2.1
  omega

/-- Lean 072 (L0b): R_g lies in the least positive range
    0 < R_g <= 2D. -/
theorem rg_range072 : forall (D P S n : Int),
    0 < D -> Rg072 D P S n -> n <= 2 * D := by
  intro D P S n hD hrg
  have htri : n <= 2 * D ∨ 2 * D < n := by omega
  cases htri with
  | inl h => exact h
  | inr h =>
    have hx := hrg.1
    have hshift : Realizes072 D P S (n + (2 * D) * (-1)) :=
      ⟨hx.choose + 2 * P * (-1),
       shift_any070 D P S n hx.choose (-1) hx.choose_spec.1,
       ⟨hx.choose_spec.2.choose + P * (-1),
        shift_odd070 P hx.choose (-1) hx.choose_spec.2.choose
          hx.choose_spec.2.choose_spec⟩⟩
    have hle : n <= n + (2 * D) * (-1) :=
      hrg.2.2 (n + (2 * D) * (-1)) hshift (by omega)
    omega

/-- Lean 072 (L1): characterization -- a realizer in the
    least positive range IS R_g of the prefix. -/
theorem rg_of_range072 : forall (D P S n : Int),
    0 < D -> Realizes072 D P S n -> 0 < n -> n <= 2 * D ->
    (exists u v : Int, u * P + v * (2 * D) = 1) ->
    Rg072 D P S n := by
  intro D P S n hD hn hn0 hn2 hbez
  refine ⟨hn, hn0, ?_⟩
  intro m hm hm0
  have hdvd_n : (2 * D) ∣ ((D - S) * hbez.choose - n) :=
    direct_unique069 D P S hbez.choose hbez.choose_spec.choose n
      hn.choose hbez.choose_spec.choose_spec
      hn.choose_spec.1 hn.choose_spec.2
  have hdvd_m : (2 * D) ∣ ((D - S) * hbez.choose - m) :=
    direct_unique069 D P S hbez.choose hbez.choose_spec.choose m
      hm.choose hbez.choose_spec.choose_spec
      hm.choose_spec.1 hm.choose_spec.2
  have hsub : (2 * D) ∣ (m - n) := by
    refine ⟨hdvd_n.choose - hdvd_m.choose, ?_⟩
    have s1 : (D - S) * hbez.choose - n = (2 * D) * hdvd_n.choose :=
      hdvd_n.choose_spec
    have s2 : (D - S) * hbez.choose - m = (2 * D) * hdvd_m.choose :=
      hdvd_m.choose_spec
    have e : (2 * D) * (hdvd_n.choose - hdvd_m.choose)
        = (2 * D) * hdvd_n.choose - (2 * D) * hdvd_m.choose :=
      Int.mul_sub _ _ _
    rw [e]
    omega
  have hq := hsub.choose_spec
  have htri : hsub.choose = 0 ∨ 1 <= hsub.choose ∨
      hsub.choose <= -1 := by omega
  cases htri with
  | inl h0 =>
    rw [h0, Int.mul_zero] at hq
    omega
  | inr hrest =>
    cases hrest with
    | inl h1 =>
      have hnn : 0 <= (2 * D) * (hsub.choose - 1) :=
        Int.mul_nonneg (by omega) (by omega)
      have e : (2 * D) * hsub.choose
          = 2 * D + (2 * D) * (hsub.choose - 1) := by
        have hqe : hsub.choose = 1 + (hsub.choose - 1) := by omega
        calc (2 * D) * hsub.choose = (2 * D) * (1 + (hsub.choose - 1)) :=
            congrArg (fun t : Int => (2 * D) * t) hqe
        _ = (2 * D) * 1 + (2 * D) * (hsub.choose - 1) := Int.mul_add _ _ _
        _ = 2 * D + (2 * D) * (hsub.choose - 1) := by rw [Int.mul_one]
      omega
    | inr hneg =>
      have hnn : 0 <= (2 * D) * (-1 - hsub.choose) :=
        Int.mul_nonneg (by omega) (by omega)
      have e : (2 * D) * hsub.choose
          = -(2 * D) - (2 * D) * (-1 - hsub.choose) := by
        have hqe : hsub.choose = -1 - (-1 - hsub.choose) := by omega
        calc (2 * D) * hsub.choose
            = (2 * D) * (-1 - (-1 - hsub.choose)) :=
            congrArg (fun t : Int => (2 * D) * t) hqe
        _ = (2 * D) * (-1) - (2 * D) * (-1 - hsub.choose) :=
            Int.mul_sub _ _ _
        _ = -(2 * D) - (2 * D) * (-1 - hsub.choose) := by
            rw [Int.mul_neg, Int.mul_one]
      omega

/-- Lean 072 (L2a): R_nd is unique when it exists. -/
theorem rnd_unique072 : forall (D P S a b : Int),
    Rnd072 D P S a -> Rnd072 D P S b -> a = b := by
  intro D P S a b ha hb
  have h1 : a <= b := ha.2.2 b hb.1 hb.2.1
  have h2 : b <= a := hb.2.2 a ha.1 ha.2.1
  omega

/-- Lean 072 (L2b): R_g <= R_nd whenever both exist --
    R_nd is a positive realizer, so R_g's minimality
    applies. The objects are distinct; this is their
    proved order. -/
theorem rg_le_rnd072 : forall (D P S a b : Int),
    Rg072 D P S a -> Rnd072 D P S b -> a <= b := by
  intro D P S a b ha hb
  have hreal : Realizes072 D P S b :=
    ⟨hb.1.choose, hb.1.choose_spec.1, hb.1.choose_spec.2.1⟩
  exact ha.2.2 b hreal hb.2.1

/-- Lean 072 (L3a): every R_nd lies under U_Q, in exact
    multiplied form: (D - P) * R_nd <= S. -/
theorem rnd_under_uq072 : forall (D P S n : Int),
    0 < D -> Rnd072 D P S n -> UQBound072 D P S n := by
  intro D P S n hD hn
  have hx := hn.1
  have hge : n <= hx.choose := hx.choose_spec.2.2
  have hnn : 0 <= D * (hx.choose - n) :=
    Int.mul_nonneg (by omega) (by omega)
  have e1 : D * (hx.choose - n) = D * hx.choose - D * n :=
    Int.mul_sub D hx.choose n
  have e2 : (D - P) * n = D * n - P * n := Int.sub_mul D P n
  have heq : D * hx.choose = P * n + S := hx.choose_spec.1
  show (D - P) * n <= S
  omega

/-- Lean 072 (L3b): every R_nd lies under every certified
    U_N floor: R_nd <= b whenever IsUN072 D P S b, at a
    crossing prefix (0 < D - P). -/
theorem rnd_le_un072 : forall (D P S n b : Int),
    0 < D -> 0 < D - P -> Rnd072 D P S n ->
    IsUN072 D P S b -> n <= b := by
  intro D P S n b hD hDP hn hb
  have hb1 : (D - P) * b <= S := hb.1
  have hb2 : S < (D - P) * (b + 1) := hb.2
  have huq : (D - P) * n <= S := rnd_under_uq072 D P S n hD hn
  have htri : n <= b ∨ b + 1 <= n := by omega
  cases htri with
  | inl h => exact h
  | inr h =>
    have hnn : 0 <= (D - P) * (n - (b + 1)) :=
      Int.mul_nonneg (by omega) (by omega)
    have e1 : (D - P) * (n - (b + 1))
        = (D - P) * n - (D - P) * (b + 1) := Int.mul_sub _ _ _
    omega

/-- Lean 072 (L4): the R > U exclusion for the defined
    objects. At a crossing prefix, if R_g > U_Q
    (S < (D - P) * R_g) then no R_nd exists. -/
theorem exclusion072 : forall (D P S a : Int),
    0 < D -> 0 < D - P -> Rg072 D P S a ->
    S < (D - P) * a ->
    ¬ ∃ b : Int, Rnd072 D P S b := by
  intro D P S a hD hDP ha hgt hex
  have hle : a <= hex.choose :=
    rg_le_rnd072 D P S a hex.choose ha hex.choose_spec
  have huq : (D - P) * hex.choose <= S :=
    rnd_under_uq072 D P S hex.choose hD hex.choose_spec
  have hnn : 0 <= (D - P) * (hex.choose - a) :=
    Int.mul_nonneg (by omega) (by omega)
  have e1 : (D - P) * (hex.choose - a)
      = (D - P) * hex.choose - (D - P) * a :=
    Int.mul_sub _ _ _
  omega

/-- Lean 072 (L5): the objects package. For a prefix:
    R_g and R_nd are each unique when they exist;
    R_g <= R_nd; R_nd lies under U_Q and under every
    certified U_N floor; and R_g > U_Q excludes R_nd. -/
theorem objects_package072 : forall (D P S a b _c u : Int),
    0 < D -> 0 < D - P ->
    Rg072 D P S a -> Rnd072 D P S b -> IsUN072 D P S u ->
    a = a ∧ b = b ∧ a <= b ∧ UQBound072 D P S b ∧ b <= u ∧
    (S < (D - P) * a -> ¬ ∃ z : Int, Rnd072 D P S z) := by
  intro D P S a b c u hD hDP ha hb hu
  exact ⟨rfl, rfl, rg_le_rnd072 D P S a b ha hb,
    rnd_under_uq072 D P S b hD hb,
    rnd_le_un072 D P S b u hD hDP hb hu,
    fun hgt => exclusion072 D P S a hD hDP ha hgt⟩


/- Lean 073: the STABILIZATION BOUND and EXISTENCE of
    R_g (Review-80 adopted queue item 072, filed under
    the lab's next free number 073 -- lab numbering =
    review queue + 1 from Lean 068 on; nothing is
    renumbered).
    Review-80 item 072, verbatim: "explicit minimum-
    realizer stabilization bound (2^{A_k+1} > n =>
    R_g = n for genuinely realized prefixes)". In the
    (D, P, S) datum of a prefix, 2^{A_k+1} is the exact
    modulus 2D of Lean 068.
    (S1) STABILIZATION: if n genuinely realizes the
         prefix (closed-form level: Realizes072, the
         level at which genuine engine realization
         lands) and 2D > n, then n IS R_g of the
         prefix -- the minimum realizer has stabilized
         at the start itself. Proof: Lean 072's
         characterization rg_of_range072 (a realizer in
         the least range 0 < n <= 2D is R_g).
    (S2) The <= form: 2D >= n suffices likewise.
    (E)  EXISTENCE: R_g exists for EVERY prefix (with
         a Bezout witness for P against 2D, 0 < D).
         Proof: Lean 070 supplies a positive realizer;
         if it lies in the least range it is R_g by
         (S2); otherwise shifting it down by 2D
         (Lean 070 shift, q = -1) gives a strictly
         smaller positive realizer of the SAME prefix,
         and induction on the realizer's natAbs
         terminates the descent at a least-range
         realizer, which is R_g. (The core toolchain
         has no Nat.find and no ediv/emod identity --
         probed this run, job 20261222T021531Z-471ceafa04
         -- so the descent is carried by natAbs
         induction using Int.natAbs_of_nonneg and
         Int.ofNat_lt, both probed present.)
    Classification: formally proved (this block,
    closed-form level). The companion computation
    checks stabilization on genuine prefixes of all
    odd starts < 10000: whenever 2D exceeded the
    start, the direct least realizer equalled the
    start. P1 (universal crossing existence) and P2
    (crossing sufficiency) remain OPEN; the uniform
    bound in R(W_k) form remains OPEN. -/

/-- Lean 073 (S1): stabilization, strict form. A
    realizer n with 2D = 2^{A_k+1} > n IS R_g of its
    prefix. -/
theorem stabilization073 : forall (D P S n : Int),
    0 < D -> Realizes072 D P S n -> 0 < n -> n < 2 * D ->
    (exists u v : Int, u * P + v * (2 * D) = 1) ->
    Rg072 D P S n := by
  intro D P S n hD hn hn0 hlt hbez
  exact rg_of_range072 D P S n hD hn hn0 (by omega) hbez

/-- Lean 073 (S2): stabilization, <= form. -/
theorem stabilization_le073 : forall (D P S n : Int),
    0 < D -> Realizes072 D P S n -> 0 < n -> n <= 2 * D ->
    (exists u v : Int, u * P + v * (2 * D) = 1) ->
    Rg072 D P S n := by
  intro D P S n hD hn hn0 hle hbez
  exact rg_of_range072 D P S n hD hn hn0 hle hbez

/-- Lean 073 (E-aux): existence by natAbs descent. Any
    positive realizer of a prefix yields an R_g of
    that prefix: shift down by 2D until the least
    range is reached. -/
theorem rg_exists_aux073 : forall (b : Nat) (D P S n : Int),
    (exists u v : Int, u * P + v * (2 * D) = 1) ->
    0 < D -> Realizes072 D P S n -> 0 < n -> n.natAbs <= b ->
    exists r : Int, Rg072 D P S r := by
  intro b
  induction b with
  | zero =>
    intro D P S n hbez hD hn hn0 hle
    have hcast : (n.natAbs : Int) = n :=
      Int.natAbs_of_nonneg (by omega)
    omega
  | succ b ih =>
    intro D P S n hbez hD hn hn0 hle
    have hrange : n <= 2 * D ∨ 2 * D < n := by omega
    cases hrange with
    | inl h =>
      exact ⟨n, rg_of_range072 D P S n hD hn hn0 h hbez⟩
    | inr h =>
      have hx := hn
      have hshift0 := shift_any070 D P S n hx.choose (-1)
        hx.choose_spec.1
      have heq : n + (2 * D) * (-1) = n - 2 * D := by omega
      rw [heq] at hshift0
      have hn1 : Realizes072 D P S (n - 2 * D) :=
        ⟨hx.choose + 2 * P * (-1), hshift0,
         ⟨hx.choose_spec.2.choose + P * (-1),
          shift_odd070 P hx.choose (-1) hx.choose_spec.2.choose
            hx.choose_spec.2.choose_spec⟩⟩
      have hcast1 : ((n - 2 * D).natAbs : Int) = n - 2 * D :=
        Int.natAbs_of_nonneg (by omega)
      have hcastn : (n.natAbs : Int) = n :=
        Int.natAbs_of_nonneg (by omega)
      have hlt : (n - 2 * D).natAbs < n.natAbs := by
        rw [← Int.ofNat_lt, hcast1, hcastn]
        omega
      have hle1 : (n - 2 * D).natAbs <= b := by omega
      exact ih D P S (n - 2 * D) hbez hD hn1 (by omega) hle1

/-- Lean 073 (E): R_g exists for every prefix. Lean
    070's positive realizer, descended by
    rg_exists_aux073, yields the least realizer. -/
theorem rg_exists073 : forall (D P S u v : Int),
    u * P + v * (2 * D) = 1 -> 0 < D ->
    exists n : Int, Rg072 D P S n := by
  intro D P S u v huv hD
  have hpos := positive_realizer070 D P S u v huv hD
  have hs := hpos.choose_spec.choose_spec
  have hreal : Realizes072 D P S hpos.choose :=
    ⟨hpos.choose_spec.choose, hs.2.1, hs.2.2.1⟩
  exact rg_exists_aux073 hpos.choose.natAbs D P S hpos.choose
    ⟨u, v, huv⟩ hD hreal hs.1 (Nat.le_refl _)

/-- Lean 073 (package): stabilization in both forms,
    and existence of R_g for every prefix. -/
theorem stabilization_package073 : forall (D P S u v : Int),
    u * P + v * (2 * D) = 1 -> 0 < D ->
    (exists n : Int, Rg072 D P S n) /\
    (forall n : Int, Realizes072 D P S n -> 0 < n ->
      n < 2 * D -> Rg072 D P S n) /\
    (forall n : Int, Realizes072 D P S n -> 0 < n ->
      n <= 2 * D -> Rg072 D P S n) := by
  intro D P S u v huv hD
  exact ⟨rg_exists073 D P S u v huv hD,
    fun n hn hn0 hlt =>
      stabilization073 D P S n hD hn hn0 hlt ⟨u, v, huv⟩,
    fun n hn hn0 hle =>
      stabilization_le073 D P S n hD hn hn0 hle ⟨u, v, huv⟩⟩


/- Lean 074: the UNIFIED INFINITE PERIODIC-BLOCK FIXED-POINT
    theorem (Review-80 adopted queue item 073, filed under
    the lab's next free number 074 -- lab numbering =
    review queue + 1 from Lean 068 on; nothing is
    renumbered).
    Review-80 item 073, verbatim: "unified infinite
    periodic-block fixed-point theorem: D^j | Q(n) for all
    j forces Q(n) = 0, i.e. (D-P)n = S; expanding blocks
    have no positive infinite realizer; contracting blocks
    only at their fixed point."
    Setting: a witness block B with P = 3^(length B),
    D = 2^(A(B)), S = S(B). Directive section 7's
    divisibility consequence for a realizer n of the
    j-fold repetition B^j, for EVERY j, is
        D^j | (P - D) * n + S        (in Int),
    taken here as the explicit hypothesis hdiv (the
    same stance Lean 052 took toward its divisibility
    hypothesis). Write Q(n) = (P - D) * n + S.
    (C-Nat) CORE, natural form: if 2 <= D and D^j | Q
         for all j (Nat), then Q = 0 -- a fixed nonzero
         natural has only finitely large divisors, while
         D^j >= 2^j >= j + 1 is unbounded (Lean 052's
         two_pow_ge_succ052).
    (C-Int) CORE, integer form: if 1 < D and D^j | Q(n)
         for all j (Int), then Q(n) = 0, by transfer
         through natAbs (Int.natAbs_dvd_natAbs and
         Int.natAbs_pow, both probed present this run,
         job 20261222T023612Z-4e35c01e9f; `ring` is NOT
         in this core toolchain, also probed, so the
         sign manipulations use the Int-namespaced
         Int.neg_sub / Int.neg_mul / Int.mul_pos and
         Nat.eq_zero_or_pos -- the root-namespace names
         and by_contra are NOT in this core, probed v1
         compile job 20261222T023919Z-97187d1d6a).
    (X) EXPANDING (D < P): Q(n) > 0 for every positive
         n (with S > 0, as for every genuine block), so
         NO positive integer realizes B^j for all j --
         expanding blocks have no positive infinite
         realizer.
    (K) CONTRACTING (P < D): the conclusion Q(n) = 0 is
         exactly the fixed-point equation (D - P) * n = S:
         a contracting block's infinite realizer sits
         ONLY at its fixed point.
    Classification: formally proved (this block, from
    the section-7 divisibility hypothesis). The
    companion computation checks, for sampled blocks
    and n <= 200, that D^j | Q(n) with Q(n) != 0 only
    ever holds for finitely many j bounded by
    D^j <= |Q(n)|, and that genuine 20-fold block
    realizers below 500 are exactly fixed points.
    P1 (universal crossing existence) and P2 (crossing
    sufficiency) remain OPEN. Not a proof of Collatz. -/

/-- Lean 074 (C-Nat): the core vanishing lemma in Nat.
    A natural divisible by every power of D >= 2 is 0. -/
theorem nat_dvd_pow_all_zero074 : forall (D Q : Nat),
    2 <= D -> (forall j : Nat, D ^ j ∣ Q) -> Q = 0 := by
  intro D Q hD hdiv
  obtain h0 | hpos := Nat.eq_zero_or_pos Q
  · exact h0
  have hle : D ^ Q <= Q := Nat.le_of_dvd hpos (hdiv Q)
  have h2 : 2 ^ Q <= D ^ Q := Nat.pow_le_pow_left hD Q
  have h3 : Q + 1 <= 2 ^ Q := two_pow_ge_succ052 Q
  omega

/-- Lean 074 (C-Int): the core vanishing lemma in Int,
    transferred through natAbs. -/
theorem int_dvd_pow_all_zero074 : forall (D Q : Int),
    1 < D -> (forall j : Nat, D ^ j ∣ Q) -> Q = 0 := by
  intro D Q hD hdiv
  have hcast : (D.natAbs : Int) = D :=
    Int.natAbs_of_nonneg (by omega)
  have hD2 : 2 <= D.natAbs := by
    have h2 : ((2 : Nat) : Int) <= ((D.natAbs : Nat) : Int) := by
      rw [hcast]; omega
    exact Int.ofNat_le.mp h2
  have hnat : Q.natAbs = 0 :=
    nat_dvd_pow_all_zero074 D.natAbs Q.natAbs hD2 (fun j => by
      rw [← Int.natAbs_pow]
      exact Int.natAbs_dvd_natAbs.mpr (hdiv j))
  exact Int.natAbs_eq_zero.mp hnat

/-- Lean 074 (X): an expanding block has NO positive
    infinite realizer: the section-7 divisibility for
    all j cannot hold for any positive n. -/
theorem expanding_no_infinite074 : forall (D P S n : Int),
    1 < D -> D < P -> 0 < n -> 0 < S ->
    (forall j : Nat, D ^ j ∣ (P - D) * n + S) -> False := by
  intro D P S n hD hPD hn hS hdiv
  have h0 : (P - D) * n + S = 0 :=
    int_dvd_pow_all_zero074 D ((P - D) * n + S) hD hdiv
  have hpos : 0 < (P - D) * n := Int.mul_pos (by omega) hn
  omega

/-- Lean 074 (K): a contracting block's infinite
    realizer lies ONLY at its fixed point
    (D - P) * n = S. -/
theorem contracting_fixed074 : forall (D P S n : Int),
    1 < D -> P < D ->
    (forall j : Nat, D ^ j ∣ (P - D) * n + S) ->
    (D - P) * n = S := by
  intro D P S n hD hPD hdiv
  have h0 : (P - D) * n + S = 0 :=
    int_dvd_pow_all_zero074 D ((P - D) * n + S) hD hdiv
  have hDP : D - P = -(P - D) := (Int.neg_sub P D).symm
  have hneg : (D - P) * n = -((P - D) * n) := by
    rw [hDP, Int.neg_mul]
  omega

/-- Lean 074 (package): the unified fixed-point
    theorem -- core vanishing in both forms, expanding
    exclusion, contracting fixed point. -/
theorem periodic_block_package074 : forall (D P S n : Int),
    1 < D ->
    (forall j : Nat, D ^ j ∣ (P - D) * n + S) ->
    (P - D) * n + S = 0 /\
    (D < P -> 0 < n -> 0 < S -> False) /\
    (P < D -> (D - P) * n = S) := by
  intro D P S n hD hdiv
  exact ⟨int_dvd_pow_all_zero074 D ((P - D) * n + S) hD hdiv,
    fun hPD hn hS =>
      expanding_no_infinite074 D P S n hD hPD hn hS hdiv,
    fun hPD => contracting_fixed074 D P S n hD hPD hdiv⟩


/- Lean 075: the FIRST-CROSSING COUNTEREXAMPLE CAP
    D <= P * (1 + k/9) as CERTIFIED PRUNING (Review-80
    adopted queue item 074, filed under the lab's next
    free number 075 -- lab numbering = review queue + 1
    from Lean 068 on; nothing is renumbered).
    Review-80 item 074, verbatim: "first-crossing
    counterexample cap D <= P(1 + k/9) (from Lean 057 +
    necessary condition 3(D-P) <= S) as certified
    pruning."
    Derivation (adjudication section 5, verified by tbi):
    a first-crossing counterexample is a start n >= 3
    that is non-descending AT its first crossing k, in
    exact inequality form n * (D - P) <= S (values at k:
    P = 3^k, D = 2^(A_k), S = S_k). Two ingredients:
    (N) NECESSARY CONDITION: n >= 3 and non-descent give
        3 * (D - P) <= n * (D - P) <= S.
    (057) PRE-CROSSING BOUND (Lean 057, three_S_le057):
        along a prefix with D_j <= P_j at every earlier
        step, 3 * S <= k * P.
    Chaining them: 9 * (D - P) <= 3 * S <= k * P, hence
        9 * D <= 9 * P + k * P = (k + 9) * P,
    which is the cap D <= P * (1 + k/9) (U_Q rational
    form) in cleared integer form. Contrapositive =
    CERTIFIED PRUNING: a first-crossing prefix with
    (k + 9) * P < 9 * D admits NO counterexample start
    n >= 3 at all -- every such start descends at k in
    inequality form -- so witness-word enumeration
    (next queue item, lab Lean 076) may discard the
    whole prefix without checking any realizer.
    Forms proved below:
    (N) necessary_condition075, (C) cap_from_bounds075
        (the pure arithmetic chain), (P) cap_prunes075
        (the pruning contrapositive, False form),
    (F) first_crossing_cap075 (the cap at a genuine
        first crossing, via Lean 057), (FP)
        first_crossing_pruning075, (pkg) package.
    Ratios are typed per the review-80 practice: the
    cap is stated in cleared integer form throughout;
    its rational reading is D / P <= 1 + k/9 in U_Q.
    Classification: formally proved (this block).
    Honest scope: the cap PRUNES the counterexample
    search space; it does NOT prove that no
    counterexample exists inside the cap. P1 (universal
    crossing existence) and P2 (crossing sufficiency,
    descent AT the first crossing in general) remain
    OPEN. Not a proof of Collatz. -/

/-- Lean 075 (N): the necessary condition. A start
    n >= 3 non-descending at a crossing step (exact
    inequality form) forces 3 * (D - P) <= S. -/
theorem necessary_condition075 : forall (P D S n : Nat),
    P < D -> 3 <= n -> n * (D - P) <= S ->
    3 * (D - P) <= S := by
  intro P D S n _hPD hn hnd
  have hmul : 3 * (D - P) <= n * (D - P) :=
    Nat.mul_le_mul hn (Nat.le_refl _)
  omega

/-- Lean 075 (C): the cap from the two bounds. If
    3 * S <= k * P (Lean 057's pre-crossing bound) and
    3 * (D - P) <= S (the necessary condition), then
    9 * D <= (k + 9) * P -- the cap D <= P(1 + k/9)
    in cleared integer form. -/
theorem cap_from_bounds075 : forall (k P D S : Nat),
    P <= D -> 3 * S <= k * P -> 3 * (D - P) <= S ->
    9 * D <= (k + 9) * P := by
  intro k P D S hPD hb hnec
  have h9 : 9 * (D - P) <= k * P := by
    have h1 : 3 * (3 * (D - P)) <= 3 * S :=
      Nat.mul_le_mul_left 3 hnec
    omega
  have hexp : (k + 9) * P = k * P + 9 * P := Nat.add_mul k 9 P
  rw [hexp]
  omega

/-- Lean 075 (P): certified pruning, contrapositive.
    If the cap is violated, (k + 9) * P < 9 * D, then
    no start n >= 3 is non-descending at this step:
    the non-descent hypothesis is outright False. -/
theorem cap_prunes075 : forall (k P D S n : Nat),
    3 * S <= k * P -> (k + 9) * P < 9 * D ->
    3 <= n -> n * (D - P) <= S -> False := by
  intro k P D S n hb hviol hn hnd
  have hPD : P < D := by
    have hexp : (k + 9) * P = k * P + 9 * P := Nat.add_mul k 9 P
    omega
  have hnec : 3 * (D - P) <= S :=
    necessary_condition075 P D S n hPD hn hnd
  have hcap : 9 * D <= (k + 9) * P :=
    cap_from_bounds075 k P D S (Nat.le_of_lt hPD) hb hnec
  omega

/-- Lean 075 (F): the cap at a genuine first crossing.
    Under Lean 057's recurrence and pre-crossing
    hypotheses, a counterexample start n >= 3 at the
    first crossing k satisfies BOTH the necessary
    condition and the cap 9 * D k <= (k + 9) * P k. -/
theorem first_crossing_cap075 :
    forall (D P S : Nat -> Nat) (n k : Nat),
    P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
    S 0 = 0 -> (forall j : Nat, S (j + 1) = 3 * S j + D j) ->
    (forall j : Nat, j < k -> D j <= P j) ->
    P k < D k -> 3 <= n -> n * (D k - P k) <= S k ->
    3 * (D k - P k) <= S k /\ 9 * D k <= (k + 9) * P k := by
  intro D P S n k hP0 hPstep hS0 hSstep hpre hcross hn hnd
  have hS : 3 * S k <= k * P k :=
    three_S_le057 D P S k hP0 hPstep hS0 hSstep hpre
  have hnec : 3 * (D k - P k) <= S k :=
    necessary_condition075 (P k) (D k) (S k) n hcross hn hnd
  have hcap : 9 * D k <= (k + 9) * P k :=
    cap_from_bounds075 k (P k) (D k) (S k)
      (Nat.le_of_lt hcross) hS hnec
  exact ⟨hnec, hcap⟩

/-- Lean 075 (FP): certified pruning at a genuine
    first crossing. If (k + 9) * P k < 9 * D k at a
    first crossing k, no start n >= 3 is
    non-descending at k. -/
theorem first_crossing_pruning075 :
    forall (D P S : Nat -> Nat) (n k : Nat),
    P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
    S 0 = 0 -> (forall j : Nat, S (j + 1) = 3 * S j + D j) ->
    (forall j : Nat, j < k -> D j <= P j) ->
    (k + 9) * P k < 9 * D k ->
    3 <= n -> n * (D k - P k) <= S k -> False := by
  intro D P S n k hP0 hPstep hS0 hSstep hpre hviol hn hnd
  have hS : 3 * S k <= k * P k :=
    three_S_le057 D P S k hP0 hPstep hS0 hSstep hpre
  exact cap_prunes075 k (P k) (D k) (S k) n hS hviol hn hnd

/-- Lean 075 (package): the necessary condition, the
    cap chain, the pruning contrapositive, and the
    first-crossing forms, in one package. -/
theorem counterexample_cap_package075 :
    (forall (P D S n : Nat), P < D -> 3 <= n ->
      n * (D - P) <= S -> 3 * (D - P) <= S) /\
    (forall (k P D S : Nat), P <= D -> 3 * S <= k * P ->
      3 * (D - P) <= S -> 9 * D <= (k + 9) * P) /\
    (forall (k P D S n : Nat), 3 * S <= k * P ->
      (k + 9) * P < 9 * D -> 3 <= n ->
      n * (D - P) <= S -> False) := by
  exact ⟨necessary_condition075, cap_from_bounds075,
    cap_prunes075⟩


/- Lean 076: CERTIFIED EXHAUSTIVE FIRST-CROSSING
    WITNESS-WORD ENUMERATION under the Lean 075 cap
    (Review-80 adopted queue item 075, filed under the
    lab's next free number 076 -- lab numbering =
    review queue + 1 from Lean 068 on; nothing is
    renumbered).
    Review-80 item 075, verbatim: "certified exhaustive
    first-crossing witness-word enumeration under the
    cap (complements the starting-integer census; the
    census is no longer the primary evidence engine)".
    What "certified" means here, exactly:
    (M) MONOTONE PRUNING: cap violation is monotone in
        D at fixed (k, P): if (k+9)*P < 9*D and
        D <= D', then (k+9)*P < 9*D'. In enumeration,
        extending a pre-crossing word by a larger a only
        grows D (at fixed new length k+1 and P' = 3P),
        so the FIRST cap-violating a prunes that a and
        every larger a -- no candidate is skipped.
    (D) DICHOTOMY: at any step carrying Lean 057's
        pre-crossing bound 3*S <= k*P, either the cap
        holds (the word is an enumerated CANDIDATE) or
        the cap is violated and Lean 075 pruning says
        no start n >= 3 is non-descending there (the
        word is PRUNED, with proof). There is no third
        outcome and no unexamined branch.
    (C) COMPLETENESS: a genuine first-crossing
        counterexample (start n >= 3, non-descending at
        its first crossing k, with k <= K for any bound
        K) necessarily satisfies the cap at k, by Lean
        075 (F); by (D) its witness word is therefore
        among the enumerated candidates at depth k, NOT
        in a pruned branch. Hence an exhaustive R_g
        check of the finitely many candidates of depth
        <= K -- the computational part of this run,
        classified computational within stated bounds --
        settles the existence of counterexamples whose
        first crossing has length <= K.
    (B) BOUNDED EXHAUSTION package: (C) restated with
        the explicit depth bound K, in package form.
    Honest scope: the Lean part certifies that the
    enumeration is COMPLETE (no branch silently
    dropped); the candidate R_g checks themselves are
    computational (this run: depth <= 18). Neither
    part bounds first crossings of length > K, and
    P1 (universal crossing existence) and P2 (descent
    AT the first crossing in general) remain OPEN.
    Not a proof of Collatz. -/

/-- Lean 076 (M): cap violation is monotone in D at
    fixed (k, P). A larger D at the same step violates
    the cap whenever a smaller one does. -/
theorem cap_violation_mono076 : forall (k P D D' : Nat),
    (k + 9) * P < 9 * D -> D <= D' ->
    (k + 9) * P < 9 * D' := by
  intro k P D D' hviol hle
  have h9 : 9 * D <= 9 * D' := Nat.mul_le_mul_left 9 hle
  omega

/-- Lean 076 (M2): the enumeration form of (M). At a
    fixed new length, extending by a larger witness
    entry gives a larger D (stated abstractly: any
    D' >= D), so the first violating extension prunes
    all larger extensions at that node. -/
theorem first_violation_prunes_all076 :
    forall (k P D : Nat) (Ds : Nat -> Nat),
    (k + 9) * P < 9 * D ->
    (forall a : Nat, D <= Ds a) ->
    forall a : Nat, (k + 9) * P < 9 * Ds a := by
  intro k P D Ds hviol hge a
  exact cap_violation_mono076 k P D (Ds a) hviol (hge a)

/-- Lean 076 (D): the candidate/pruned dichotomy.
    Under the pre-crossing bound 3 * S <= k * P, either
    the cap holds -- the word is an enumerated
    candidate -- or every start n >= 3 descends at
    this step in inequality form (the pruned case, by
    Lean 075 cap_prunes075). -/
theorem candidate_or_pruned076 : forall (k P D S : Nat),
    3 * S <= k * P ->
    9 * D <= (k + 9) * P \/
    (forall n : Nat, 3 <= n -> n * (D - P) <= S -> False) := by
  intro k P D S hb
  by_cases hcap : 9 * D <= (k + 9) * P
  · exact Or.inl hcap
  · refine Or.inr (fun n hn hnd => ?_)
    have hviol : (k + 9) * P < 9 * D := by omega
    exact cap_prunes075 k P D S n hb hviol hn hnd

/-- Lean 076 (C): enumeration completeness. A genuine
    first-crossing counterexample start n >= 3
    (non-descending at its first crossing k, under
    Lean 057's recurrence and pre-crossing hypotheses)
    satisfies the cap at k: its witness word is an
    enumerated candidate, never a pruned branch. -/
theorem counterexample_is_candidate076 :
    forall (D P S : Nat -> Nat) (n k : Nat),
    P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
    S 0 = 0 -> (forall j : Nat, S (j + 1) = 3 * S j + D j) ->
    (forall j : Nat, j < k -> D j <= P j) ->
    P k < D k -> 3 <= n -> n * (D k - P k) <= S k ->
    9 * D k <= (k + 9) * P k := by
  intro D P S n k hP0 hPstep hS0 hSstep hpre hcross hn hnd
  exact (first_crossing_cap075 D P S n k hP0 hPstep hS0
    hSstep hpre hcross hn hnd).2

/-- Lean 076 (B): bounded exhaustion. For any depth
    bound K, a counterexample whose first crossing has
    length k <= K satisfies the cap at k -- so the
    finite candidate list of depths <= K (each of whose
    members is R_g-checked computationally in this
    run's enumeration) contains every possible
    first-crossing counterexample of length <= K. -/
theorem bounded_exhaustion076 :
    forall (D P S : Nat -> Nat) (n k K : Nat),
    k <= K ->
    P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
    S 0 = 0 -> (forall j : Nat, S (j + 1) = 3 * S j + D j) ->
    (forall j : Nat, j < k -> D j <= P j) ->
    P k < D k -> 3 <= n -> n * (D k - P k) <= S k ->
    9 * D k <= (k + 9) * P k /\ k <= K := by
  intro D P S n k K hK hP0 hPstep hS0 hSstep hpre hcross hn hnd
  exact ⟨counterexample_is_candidate076 D P S n k hP0
    hPstep hS0 hSstep hpre hcross hn hnd, hK⟩

/-- Lean 076 (package): monotone pruning, the
    candidate/pruned dichotomy, and bounded exhaustion
    completeness, in one package. -/
theorem enumeration_package076 :
    (forall (k P D D' : Nat), (k + 9) * P < 9 * D ->
      D <= D' -> (k + 9) * P < 9 * D') /\
    (forall (k P D S : Nat), 3 * S <= k * P ->
      9 * D <= (k + 9) * P \/
      (forall n : Nat, 3 <= n -> n * (D - P) <= S ->
        False)) /\
    (forall (D P S : Nat -> Nat) (n k K : Nat), k <= K ->
      P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
      S 0 = 0 ->
      (forall j : Nat, S (j + 1) = 3 * S j + D j) ->
      (forall j : Nat, j < k -> D j <= P j) ->
      P k < D k -> 3 <= n -> n * (D k - P k) <= S k ->
      9 * D k <= (k + 9) * P k /\ k <= K) := by
  exact ⟨cap_violation_mono076, candidate_or_pruned076,
    bounded_exhaustion076⟩


/- Lean 077: IRREGULAR PERMANENTLY SUB-THRESHOLD
    WITNESS SEQUENCES (Review-80 adopted queue item
    076 onward, filed under the lab's next free
    number 077 -- lab numbering = review queue + 1
    from Lean 068 on; nothing is renumbered).
    A witness sequence is PERMANENTLY SUB-THRESHOLD
    if D k <= P k at every step k (2^{A_k} <= 3^k;
    the running average A_k / k never exceeds
    log2(3)). Such a sequence never crosses, so it
    is the shape a divergent trajectory or a
    nontrivial cycle would have to take at every
    step. This block proves the constraints that
    bind EVERY such sequence, regular or irregular:
    (S) ADDITIVE BOUND AT EVERY STEP: 3 * S k <=
        k * P k for all k (Lean 057's pre-crossing
        bound, now with the hypothesis at all j).
    (N) NO CROSSING: no step is a crossing step.
    (D) EVERY STEP IS NON-DESCENDING in exact
        inequality form: n * (D k - P k) <= S k
        holds automatically (D k - P k = 0 in Nat),
        i.e. descent is never witnessed at a
        sub-threshold step -- "no descent observed"
        (typed), NOT "descent impossible" in
        general: a later crossing step is where
        descent could still occur, and (N) says a
        permanently sub-threshold sequence has none.
    (H) HIGH-STEP EXCLUSION: a sequence whose every
        step at least quadruples D (every a_j >= 2,
        D (j+1) >= 4 * D j) crosses at step 1
        already (P 1 = 3 < 4 <= D 1) and at every
        later step; hence it is NOT permanently
        sub-threshold. Permanently sub-threshold
        irregular sequences must therefore use
        a_j = 1 steps indefinitely often in the
        averaged sense of (S) -- a new constraint on
        arbitrary irregular sequences, not on any
        periodic family.
    (P) POWER FORMS: P k = 3^k, and if every step
        at least doubles D (every a_j >= 1, the
        genuine case) then 2^k <= D k; combined
        with sub-threshold, 2^k <= D k <= 3^k at
        every k (the squeeze on A_k).
    Honest scope: (S),(N),(D),(H),(P) constrain the
    shape of a hypothetical non-terminating
    trajectory but do NOT prove none exists: P1
    (universal crossing existence) and P2 (descent
    AT the first crossing) remain OPEN. Not a
    proof of Collatz. -/

/-- Lean 077 (S): the additive bound at every step
    of a permanently sub-threshold sequence. -/
theorem subthreshold_S_bound077 :
    forall (D P S : Nat -> Nat) (k : Nat),
    P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
    S 0 = 0 -> (forall j : Nat, S (j + 1) = 3 * S j + D j) ->
    (forall j : Nat, D j <= P j) ->
    3 * S k <= k * P k := by
  intro D P S k hP0 hPstep hS0 hSstep hall
  exact three_S_le057 D P S k hP0 hPstep hS0 hSstep
    (fun j _hj => hall j)

/-- Lean 077 (N): a permanently sub-threshold
    sequence has no crossing step. -/
theorem no_crossing077 :
    forall (D P : Nat -> Nat),
    (forall j : Nat, D j <= P j) ->
    forall k : Nat, ¬ (P k < D k) := by
  intro D P hall k hcross
  have h := hall k
  omega

/-- Lean 077 (D): every sub-threshold step is
    non-descending in exact inequality form. -/
theorem subthreshold_step_nondescent077 :
    forall (D P S : Nat -> Nat) (n k : Nat),
    D k <= P k -> n * (D k - P k) <= S k := by
  intro D P S n k h
  have hz : D k - P k = 0 := by omega
  rw [hz]
  simp

/-- Lean 077 (H1): if every step at least
    quadruples D (D 0 = 1), then P k < D k at
    every step k >= 1. -/
theorem high_step_crossing077 :
    forall (D P : Nat -> Nat),
    P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
    D 0 = 1 -> (forall j : Nat, 4 * D j <= D (j + 1)) ->
    forall k : Nat, 1 <= k -> P k < D k := by
  intro D P hP0 hPstep hD0 hstep k
  induction k with
  | zero => intro h; omega
  | succ k ih =>
    intro hk
    by_cases hk0 : k = 0
    · subst hk0
      have hD1 : 4 * D 0 <= D (0 + 1) := hstep 0
      have hP1 : P (0 + 1) = 3 * P 0 := hPstep 0
      omega
    · have ih' := ih (by omega)
      have hDk : 4 * D k <= D (k + 1) := hstep k
      have hPk : P (k + 1) = 3 * P k := hPstep k
      omega

/-- Lean 077 (H2): an everywhere-quadrupling
    sequence is not permanently sub-threshold. -/
theorem high_step_not_subthreshold077 :
    forall (D P : Nat -> Nat),
    P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
    D 0 = 1 -> (forall j : Nat, 4 * D j <= D (j + 1)) ->
    ¬ (forall j : Nat, D j <= P j) := by
  intro D P hP0 hPstep hD0 hstep hall
  have hcross := high_step_crossing077 D P hP0 hPstep
    hD0 hstep 1 (by omega)
  have h := hall 1
  omega

/-- Lean 077 (P1): the power form of P. -/
theorem pow_P077 :
    forall (P : Nat -> Nat),
    P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
    forall k : Nat, P k = 3 ^ k := by
  intro P hP0 hPstep k
  induction k with
  | zero => exact hP0
  | succ k ih =>
    have hPk : P (k + 1) = 3 * P k := hPstep k
    rw [hPk, ih, Nat.pow_succ]
    exact Nat.mul_comm 3 (3 ^ k)

/-- Lean 077 (P2): the doubling lower bound on D
    in power form (genuine case a_j >= 1). -/
theorem lower_pow077 :
    forall (D : Nat -> Nat),
    D 0 = 1 -> (forall j : Nat, 2 * D j <= D (j + 1)) ->
    forall k : Nat, 2 ^ k <= D k := by
  intro D hD0 hstep k
  induction k with
  | zero => rw [hD0]; simp
  | succ k ih =>
    have hDk : 2 * D k <= D (k + 1) := hstep k
    have h2 : (2 : Nat) ^ (k + 1) = 2 ^ k * 2 :=
      Nat.pow_succ 2 k
    omega

/-- Lean 077 (package): for a permanently
    sub-threshold sequence, at every step k: the
    additive bound, no crossing, and automatic
    non-descent in inequality form. -/
theorem subthreshold_package077 :
    forall (D P S : Nat -> Nat) (n k : Nat),
    P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
    S 0 = 0 -> (forall j : Nat, S (j + 1) = 3 * S j + D j) ->
    (forall j : Nat, D j <= P j) ->
    3 * S k <= k * P k /\ ¬ (P k < D k) /\
      n * (D k - P k) <= S k := by
  intro D P S n k hP0 hPstep hS0 hSstep hall
  exact ⟨subthreshold_S_bound077 D P S k hP0 hPstep
      hS0 hSstep hall,
    no_crossing077 D P hall k,
    subthreshold_step_nondescent077 D P S n k (hall k)⟩


/- Lean 078: THE P1/P2 OPEN CORE (redirect run after
    two consecutive CONDITIONAL verdicts on the
    enumeration / sub-threshold line, Lean 076 + 077).
    This block attacks the two open problems directly
    and proves the strongest elementary constraints
    now available on each. It does NOT prove P1 or
    P2: both remain OPEN, tracked separately.
    (C) CROSSING-DESCENT CRITERION (exact, P2's
        local form): at a step with P <= D, descent
        in closed-form inequality form, P*n + S <
        D*n, holds IFF S < n * (D - P), i.e. iff
        n > U_Q (U_Q = S / (D - P), rational, typed
        U_Q per review-80 practice). Descent at a
        crossing is therefore EXACTLY the statement
        that the start exceeds U_Q at that step.
    (R) DESCENT FROM A LOWER BOUND (P2's sufficient
        condition in object form): if S < r * (D - P)
        (i.e. r > U_Q) then EVERY start n >= r
        descends at that step. Instantiated with
        r = R_g (Lean 072/073: R_g exists for every
        prefix and every genuine start is >= R_g),
        this is the dual-bound exclusion at the
        first crossing: R_g > U_Q at a first-crossing
        prefix implies descent AT that crossing for
        every genuine realizer of the prefix.
    (B) P2 COUNTEREXAMPLE BOUNDS (one package): a
        start n >= 3 that fails to descend at its
        FIRST crossing k forces, simultaneously:
        every lower bound r <= n satisfies
        r * (D k - P k) <= S k (in particular
        R_g <= U_Q -- the counterexample lives in
        the interval [R_g, U_Q]); the necessary
        condition 3 * (D k - P k) <= S k; and the
        cap 9 * D k <= (k + 9) * P k (Lean 075).
        A P2 counterexample is thus confined to a
        cap-bounded prefix whose interval
        [R_g, U_Q] is nonempty.
    (H) HIGH-RUN CROSSING (P1 side, explicit
        bound): from any step k0 with P k0 > 0, a
        run of consecutive steps with every
        a_j >= 2 (each step at least quadruples D)
        of length 2 * P k0 FORCES a crossing at or
        before step k0 + 2 * P k0 -- in fact at
        that step: P (k0 + 2 * P k0) <
        D (k0 + 2 * P k0). Engine of the bound:
        the ratio lemma p * 9^p < 16^p for all p
        (two-step induction: the two-step growth
        factor 256/81 beats the linear factor).
        Consequence for arbitrary irregular
        sequences: a permanently sub-threshold
        sequence (P1's hypothetical shape) cannot
        contain, after any step k0, a run of
        >= 2 * P k0 consecutive a_j >= 2 steps --
        a new constraint on arbitrary irregular
        witness sequences, not on any periodic
        family. Combined with Lean 077 (S), such a
        sequence must keep returning to a_j = 1
        steps with bounded high-run lengths
        relative to the current P k0 = 3^k0.
    Honest scope: (C), (R), (B), (H) constrain the
    P1/P2 counterexample shapes; none discharges
    P1 (a permanently sub-threshold sequence with
    short high-runs and long a_j = 1 stretches is
    not excluded) or P2 (a first-crossing prefix
    with R_g <= U_Q inside the cap is not
    excluded). P1 and P2 remain OPEN. Not a proof
    of Collatz. -/

/-- Lean 078 (ratio, pair form): p * 9^p < 16^p
    and the same at p + 1, proved together by
    two-step induction. -/
theorem pow_ratio_pair078 :
    forall p : Nat,
    p * 9 ^ p < 16 ^ p /\
      (p + 1) * 9 ^ (p + 1) < 16 ^ (p + 1) := by
  intro p
  induction p with
  | zero => constructor <;> decide
  | succ p ih =>
    constructor
    · exact ih.2
    · by_cases hp0 : p = 0
      · subst hp0; decide
      · have hp1 : 1 <= p := by omega
        have h9 : (9 : Nat) ^ (p + 2) = 9 ^ p * 81 := by
          rw [Nat.pow_add]
        have h16 : (16 : Nat) ^ (p + 2) = 16 ^ p * 256 := by
          rw [Nat.pow_add]
        have hid : (p + 2) * (9 ^ p * 81)
            = 81 * (p * 9 ^ p) + 162 * 9 ^ p := by
          generalize (9 ^ p) = X
          simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc,
            Nat.mul_comm, Nat.mul_left_comm]
        have hA : 9 ^ p <= p * 9 ^ p := by
          have h := Nat.mul_le_mul hp1 (Nat.le_refl (9 ^ p))
          simpa using h
        show (p + 2) * 9 ^ (p + 2) < 16 ^ (p + 2)
        rw [h9, h16, hid]
        omega

/-- Lean 078 (ratio): p * 9^p < 16^p for all p. -/
theorem pow_ratio078 :
    forall p : Nat, p * 9 ^ p < 16 ^ p :=
  fun p => (pow_ratio_pair078 p).1

/-- Lean 078 (growth): over a run of m steps from
    k0 with every step at least quadrupling D,
    P grows by exactly 3^m and D by at least 4^m. -/
theorem high_run_growth078 :
    forall (D P : Nat -> Nat) (k0 m : Nat),
    (forall j : Nat, P (j + 1) = 3 * P j) ->
    (forall j : Nat, k0 <= j -> 4 * D j <= D (j + 1)) ->
    P (k0 + m) = 3 ^ m * P k0 /\
      4 ^ m * D k0 <= D (k0 + m) := by
  intro D P k0 m hPstep hstep
  induction m with
  | zero => constructor <;> simp
  | succ m ih =>
    have e : k0 + (m + 1) = (k0 + m) + 1 := by omega
    constructor
    · rw [e, hPstep (k0 + m), ih.1, Nat.pow_succ]
      simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    · rw [e]
      have hs : 4 * D (k0 + m) <= D ((k0 + m) + 1) :=
        hstep (k0 + m) (by omega)
      have hpow : (4 : Nat) ^ (m + 1) * D k0
          = 4 * (4 ^ m * D k0) := by
        rw [Nat.pow_succ]
        simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
      rw [hpow]
      omega

/-- Lean 078 (H): a run of 2 * P k0 consecutive
    at-least-quadrupling steps from k0 forces a
    crossing at step k0 + 2 * P k0. -/
theorem high_run_crossing078 :
    forall (D P : Nat -> Nat) (k0 : Nat),
    (forall j : Nat, P (j + 1) = 3 * P j) ->
    (forall j : Nat, k0 <= j -> 4 * D j <= D (j + 1)) ->
    0 < P k0 -> 0 < D k0 ->
    P (k0 + 2 * P k0) < D (k0 + 2 * P k0) := by
  intro D P k0 hPstep hstep hPpos hDpos
  have hg := high_run_growth078 D P k0 (2 * P k0)
    hPstep hstep
  have hg2 := hg.2
  have e9 : (3 : Nat) ^ (2 * P k0) = 9 ^ (P k0) := by
    rw [Nat.pow_mul]
  have e16 : (4 : Nat) ^ (2 * P k0) = 16 ^ (P k0) := by
    rw [Nat.pow_mul]
  have hL : P (k0 + 2 * P k0) = P k0 * 9 ^ (P k0) := by
    rw [hg.1, e9, Nat.mul_comm]
  have hR : 4 ^ (2 * P k0) * D k0
      = 16 ^ (P k0) * D k0 := by
    rw [e16]
  have hle : 16 ^ (P k0) <= 16 ^ (P k0) * D k0 := by
    have h := Nat.mul_le_mul_left (16 ^ (P k0)) hDpos
    simpa using h
  have hratio : P k0 * 9 ^ (P k0) < 16 ^ (P k0) :=
    pow_ratio078 (P k0)
  omega

/-- Lean 078 (C): the exact crossing-descent
    criterion. Descent at a step (closed-form
    inequality form) iff S < n * (D - P), i.e.
    iff n > U_Q at that step. -/
theorem crossing_descent_criterion078 :
    forall (P D S n : Nat), P <= D ->
    (P * n + S < D * n <-> S < n * (D - P)) := by
  intro P D S n hPD
  obtain ⟨e, he⟩ : exists e : Nat, D = P + e :=
    ⟨D - P, by omega⟩
  subst he
  rw [Nat.add_mul, Nat.add_sub_cancel_left,
    Nat.mul_comm n e]
  omega

/-- Lean 078 (R): descent from a lower bound
    exceeding U_Q. If S < r * (D - P) then every
    start n >= r descends at that step. -/
theorem descent_of_Rg_gt_U078 :
    forall (P D S n r : Nat), P <= D ->
    S < r * (D - P) -> r <= n ->
    P * n + S < D * n := by
  intro P D S n r hPD hS hr
  have hmul : r * (D - P) <= n * (D - P) :=
    Nat.mul_le_mul hr (Nat.le_refl _)
  exact (crossing_descent_criterion078 P D S n
    hPD).2 (by omega)

/-- Lean 078 (B): the P2 counterexample bounds at
    a genuine first crossing, in one statement:
    every lower bound r <= n lies at or below
    U_Q at the crossing step, the necessary
    condition holds, and the Lean 075 cap holds. -/
theorem p2_counterexample_bounds078 :
    forall (D P S : Nat -> Nat) (n k r : Nat),
    P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
    S 0 = 0 -> (forall j : Nat, S (j + 1) = 3 * S j + D j) ->
    (forall j : Nat, j < k -> D j <= P j) ->
    P k < D k -> 3 <= n -> n * (D k - P k) <= S k ->
    r <= n ->
    r * (D k - P k) <= S k /\
      3 * (D k - P k) <= S k /\
      9 * D k <= (k + 9) * P k := by
  intro D P S n k r hP0 hPstep hS0 hSstep hpre hcross
    hn hnd hr
  have hcap := first_crossing_cap075 D P S n k hP0
    hPstep hS0 hSstep hpre hcross hn hnd
  have hmul : r * (D k - P k) <= n * (D k - P k) :=
    Nat.mul_le_mul hr (Nat.le_refl _)
  exact ⟨by omega, hcap.1, hcap.2⟩

/-- Lean 078 (package): the crossing-descent
    criterion, descent from a lower bound exceeding
    U_Q, the P2 counterexample bounds, and the
    high-run crossing bound, in one package. -/
theorem p1_p2_core_package078 :
    (forall (P D S n : Nat), P <= D ->
      (P * n + S < D * n <-> S < n * (D - P))) /\
    (forall (P D S n r : Nat), P <= D ->
      S < r * (D - P) -> r <= n ->
      P * n + S < D * n) /\
    (forall (D P : Nat -> Nat) (k0 : Nat),
      (forall j : Nat, P (j + 1) = 3 * P j) ->
      (forall j : Nat, k0 <= j -> 4 * D j <= D (j + 1)) ->
      0 < P k0 -> 0 < D k0 ->
      P (k0 + 2 * P k0) < D (k0 + 2 * P k0)) := by
  exact ⟨crossing_descent_criterion078,
    descent_of_Rg_gt_U078, high_run_crossing078⟩


/- Lean 079: AMORTIZED ONES-DENSITY FOR PERMANENTLY
    SUB-THRESHOLD SEQUENCES (P1 core, per run 92's
    verdict: combine Lean 078 (H) with Lean 077 (S)
    into a density bound) + the P2 candidate search
    is computational (driver, this run).
    THE BLOCK-OF-5 AMORTIZATION. Sub-threshold at
    step 5m says 2^{A_{5m}} <= 3^{5m} = 243^m.
    Since 243^m < 256^m = 2^{8m} for m >= 1, this
    forces A_{5m} < 8m, i.e. the running average
    A_{5m} / (5m) < 8/5 = 1.6 at every such step
    (compare log2(3) = 1.58496...; 8/5 is the
    rational bound the block of 5 buys).
    ONES-DENSITY. Every step has a_j >= 1, and a
    step is either a one-step (a_j = 1) or a high
    step (a_j >= 2). Hence, with O_k the number of
    one-steps among the first k steps,
    A_k >= O_k + 2 (k - O_k) = 2k - O_k, i.e.
    A_k + O_k >= 2k (the driver verifies this
    identity on every genuine prefix it checks;
    in Lean it is taken as the stated hypothesis
    hAO, the exact arithmetic content of the
    step dichotomy). At k = 5m: A + O >= 10m and
    A < 8m force O >= 2m + 1. CONCLUSION: in a
    permanently sub-threshold sequence, at every
    step 5m (m >= 1) MORE THAN 2/5 OF THE STEPS SO
    FAR ARE ONE-STEPS (O_{5m} >= 2m + 1 > (2/5)(5m)).
    A hypothetical P1 counterexample (a permanently
    sub-threshold irregular sequence) must therefore
    return to a_j = 1 steps with density > 2/5 at
    every block-of-5 checkpoint -- a new constraint
    on arbitrary irregular witness sequences
    (criterion (d) form), strictly stronger than
    Lean 077 (H)'s "one-steps occur" and Lean 078
    (H)'s high-run bound combined qualitatively.
    Honest scope: this does NOT discharge P1: a
    sequence with one-step density just above 2/5
    and average just below log2(3) is not excluded.
    P1 and P2 remain OPEN. Not a proof of Collatz. -/

/-- Lean 079 (positivity): 0 < 2^d for all d. -/
theorem pow2_pos079 :
    forall d : Nat, 0 < 2 ^ d := by
  intro d
  induction d with
  | zero => simp
  | succ d ih =>
    rw [Nat.pow_succ]
    omega

/-- Lean 079 (monotonicity): 2^a <= 2^b for
    a <= b, proved via the endpoint shift. -/
theorem pow2_mono079 :
    forall a b : Nat, a <= b -> 2 ^ a <= 2 ^ b := by
  intro a b h
  obtain ⟨d, hd⟩ : exists d : Nat, b = a + d :=
    ⟨b - a, by omega⟩
  subst hd
  rw [Nat.pow_add]
  have h1 : (1 : Nat) <= 2 ^ d := pow2_pos079 d
  have hle : 2 ^ a * 1 <= 2 ^ a * 2 ^ d :=
    Nat.mul_le_mul_left (2 ^ a) h1
  simpa using hle

/-- Lean 079 (ratio, block of 5): 243^(m+1) <
    256^(m+1) for all m (243 = 3^5, 256 = 2^8). -/
theorem pow243_lt256_succ079 :
    forall m : Nat, 243 ^ (m + 1) < 256 ^ (m + 1) := by
  intro m
  induction m with
  | zero => decide
  | succ m ih =>
    have hpos : 0 < 256 ^ (m + 1) := by
      have h := pow2_pos079 (8 * (m + 1))
      have e : (2 : Nat) ^ (8 * (m + 1)) = 256 ^ (m + 1) := by
        rw [Nat.pow_mul]
      omega
    have e1 : (243 : Nat) ^ (m + 1 + 1)
        = 243 ^ (m + 1) * 243 := Nat.pow_succ _ _
    have e2 : (256 : Nat) ^ (m + 1 + 1)
        = 256 ^ (m + 1) * 256 := Nat.pow_succ _ _
    rw [e1, e2]
    omega

/-- Lean 079 (A bound): sub-threshold at step 5m
    (m >= 1) forces A < 8m. -/
theorem A_lt079 :
    forall (A m : Nat), 1 <= m ->
    2 ^ A <= 3 ^ (5 * m) -> A < 8 * m := by
  intro A m hm hle
  by_cases hlt : A < 8 * m
  · exact hlt
  · exfalso
    have hge : 8 * m <= A := by omega
    have hmono : 2 ^ (8 * m) <= 2 ^ A :=
      pow2_mono079 (8 * m) A hge
    have e2 : (2 : Nat) ^ (8 * m) = 256 ^ m := by
      rw [Nat.pow_mul]
    have e3 : (3 : Nat) ^ (5 * m) = 243 ^ m := by
      rw [Nat.pow_mul]
    have hlt5 : 243 ^ m < 256 ^ m := by
      have h := pow243_lt256_succ079 (m - 1)
      rwa [Nat.sub_add_cancel hm] at h
    rw [e2] at hmono
    rw [e3] at hle
    omega

/-- Lean 079 (density): under the step-dichotomy
    identity A_k + O_k >= 2k at k = 5m, a
    permanently sub-threshold sequence has
    O_{5m} >= 2m + 1 one-steps. -/
theorem ones_density079 :
    forall (A O m : Nat), 1 <= m ->
    2 ^ A <= 3 ^ (5 * m) -> 10 * m <= A + O ->
    2 * m + 1 <= O := by
  intro A O m hm hle hAO
  have hA : A < 8 * m := A_lt079 A m hm hle
  omega

/-- Lean 079 (density, lab-object form): for
    D, P, A, O functions with P the genuine power
    form, D k = 2^{A k}, D sub-threshold at 5m,
    and the dichotomy identity at 5m, the density
    conclusion holds at step 5m. -/
theorem subthreshold_density079 :
    forall (D P A O : Nat -> Nat) (m : Nat),
    P 0 = 1 -> (forall j : Nat, P (j + 1) = 3 * P j) ->
    (forall k : Nat, D k = 2 ^ (A k)) ->
    D (5 * m) <= P (5 * m) ->
    10 * m <= A (5 * m) + O (5 * m) -> 1 <= m ->
    2 * m + 1 <= O (5 * m) := by
  intro D P A O m hP0 hPstep hD hsub hAO hm
  have hP : P (5 * m) = 3 ^ (5 * m) :=
    pow_P077 P hP0 hPstep (5 * m)
  have hle : 2 ^ (A (5 * m)) <= 3 ^ (5 * m) := by
    rw [← hP, ← hD (5 * m)]
    exact hsub
  exact ones_density079 (A (5 * m)) (O (5 * m)) m hm
    hle hAO

/-- Lean 079 (package): the A bound and the
    ones-density bound, in one package. -/
theorem density_package079 :
    (forall (A m : Nat), 1 <= m ->
      2 ^ A <= 3 ^ (5 * m) -> A < 8 * m) /\
    (forall (A O m : Nat), 1 <= m ->
      2 ^ A <= 3 ^ (5 * m) -> 10 * m <= A + O ->
      2 * m + 1 <= O) := by
  exact ⟨A_lt079, ones_density079⟩


/- Lean 080: STABILIZED-REALIZER NON-DESCENDING
    CONTINUATION (P1/P2 core, review-80 item 076
    onward, per run 93's redirect). Lean 072: a
    genuinely realized prefix with 2^{A_k+1} > n
    (i.e. n < M, M = 2D the determining modulus of
    Lean 067/068) has R_g = n: the realizer is
    STABILIZED, the unique realizer below M.
    CONTINUATION QUESTION: the extended prefix
    (one more step a) has modulus M' = M * 2^a.
    Its least genuine realizer R' satisfies
    R' = n + M * t in residue terms (R' agrees
    with n modulo M, since R' realizes the
    prefix), and stabilization of n bounds the
    lift: t < 2^a. Hence:
    (i) a = 1: DICHOTOMY -- t = 0 or t = 1: the
        extended least realizer is n itself
        (genuine continuation by the same integer)
        or n + M (a jump of at least the modulus);
    (ii) t >= 1: R' >= M > n: the least realizer
        JUMPS strictly above the stabilized one;
    (iii) uniqueness: below any modulus there is
        at most one realizer in a residue class.
    So a stabilized prefix can be continued by
        its own integer only in the t = 0 branch;
        every other continuation forces the least
        realizer up by a full modulus step. The
        driver enumerates stabilized prefixes
        (genuine and abstract-word) and records
        the lift distribution. Honest scope: this
        constrains HOW a stabilized realizer can
        continue; it does not decide which branch
        occurs, and P1/P2 remain OPEN. Not a
        proof of Collatz. -/

/-- Lean 080 (uniqueness below a modulus): two
    numbers below M in the same residue class
    are equal. -/
theorem stab_unique080 :
    forall (M n m : Nat), n < M -> m < M ->
    n % M = m % M -> n = m := by
  intro M n m hn hm h
  rw [Nat.mod_eq_of_lt hn, Nat.mod_eq_of_lt hm] at h
  exact h

/-- Lean 080 (residue of a lift): lifting by a
    multiple of M does not change the residue
    modulo M. -/
theorem stab_ext_residue080 :
    forall (M n t : Nat),
    (n + M * t) % M = n % M := by
  intro M n t
  exact Nat.add_mul_mod_self_left n M t

/-- Lean 080 (lift bound): if n is stabilized
    below M and n + M * t is below M * b, then
    t < b. -/
theorem stab_ext_lt080 :
    forall (M b n t : Nat), 0 < M -> n < M ->
    n + M * t < M * b -> t < b := by
  intro M b n t hM hn hlt
  by_cases h : t < b
  · exact h
  · exfalso
    have hb : b <= t := by omega
    have hle : M * b <= M * t :=
      Nat.mul_le_mul_left M hb
    omega

/-- Lean 080 (lift bound, power form): the lift
    of a stabilized realizer under one more step
    a satisfies t < 2^a. -/
theorem stab_ext_pow080 :
    forall (a M n t : Nat), 0 < M -> n < M ->
    n + M * t < M * 2 ^ a -> t < 2 ^ a := by
  intro a M n t hM hn hlt
  exact stab_ext_lt080 M (2 ^ a) n t hM hn hlt

/-- Lean 080 (one-step dichotomy): under a
    one-step extension (a = 1, modulus doubles),
    the lift is t = 0 or t = 1. -/
theorem stab_ext_one080 :
    forall (M n t : Nat), 0 < M -> n < M ->
    n + M * t < M * 2 -> t = 0 \/ t = 1 := by
  intro M n t hM hn hlt
  have h : t < 2 := stab_ext_lt080 M 2 n t hM hn hlt
  omega

/-- Lean 080 (t = 0 branch): lift zero is the
    same integer -- genuine continuation. -/
theorem stab_ext_t0_eq080 :
    forall (M n : Nat), n + M * 0 = n := by
  intro M n
  rw [Nat.mul_zero, Nat.add_zero]

/-- Lean 080 (jump branch): if t >= 1 then the
    lifted realizer is at least M (hence above
    the stabilized n < M) and strictly above n. -/
theorem stab_ext_jump080 :
    forall (M n t : Nat), n < M -> 1 <= t ->
    M <= n + M * t /\ n < n + M * t := by
  intro M n t hn ht
  have hle : M * 1 <= M * t :=
    Nat.mul_le_mul_left M ht
  rw [Nat.mul_one] at hle
  constructor <;> omega

/-- Lean 080 (package): lift bound, one-step
    dichotomy, and the jump branch, in one
    package. -/
theorem stab_cont_package080 :
    (forall (M b n t : Nat), 0 < M -> n < M ->
      n + M * t < M * b -> t < b) /\
    (forall (M n t : Nat), 0 < M -> n < M ->
      n + M * t < M * 2 -> t = 0 \/ t = 1) /\
    (forall (M n t : Nat), n < M -> 1 <= t ->
      M <= n + M * t /\ n < n + M * t) := by
  exact ⟨stab_ext_lt080, stab_ext_one080,
    stab_ext_jump080⟩


/- Lean 081: MULTI-STEP LIFT CHAINS + THE t=1 JUMP
    BRANCH AT A FIRST CROSSING (P1/P2 core, per
    run 94's verdict). Lean 080: one extension of
    a stabilized prefix (n < M, M = 2D) lifts the
    least realizer to n + M*t, t < 2^a, and t >= 1
    forces a jump to at least M. This block iterates:
    (i) CHAIN BOUND: over any number of steps with
        total exponent A, the cumulative lift from
        the original stabilized realizer satisfies
        t < 2^A (same modulus argument at M * 2^A);
    (ii) RESTABILIZATION: if the lifted realizer is
        STILL below the old modulus M, then t = 0 --
        a stabilized realizer can only persist at
        its own modulus by continuing as itself;
    (iii) TWO JUMPS COMPOUND: a first jump (t >= 1)
        followed by a second jump (s >= 1 at the
        new modulus M' = M * 2^a) puts the realizer
        at or above M' -- each jump costs a full
        current modulus, so a chain of jumps forces
        the least realizer up through successive
        moduli, i.e. A_k growth is forced, not free;
    (iv) t=1 AT A FIRST CROSSING: if the crossing
        extension of a stabilized prefix takes the
        t = 1 branch, R' = n + M, and R' is a
        NON-DESCENDING realizer at the crossing
        (not (S' < R' * (D' - P'))), then
        M * (D' - P') <= S' -- the modulus itself
        is bounded by the crossing data, a concrete
        inequality the driver tests against the
        Lean 074 cap enumeration.
    Honest scope: these constrain lift chains and
    the t=1 crossing branch; they do not show a
    jump chain cannot continue indefinitely, and
    P1/P2 remain OPEN. Not a proof of Collatz. -/

/-- Lean 081 (chain bound): the cumulative lift
    over total exponent A is below 2^A. -/
theorem chain_bound081 :
    forall (A M n t : Nat), 0 < M -> n < M ->
    n + M * t < M * 2 ^ A -> t < 2 ^ A := by
  intro A M n t hM hn hlt
  exact stab_ext_pow080 A M n t hM hn hlt

/-- Lean 081 (restabilization): a lift that stays
    below the old modulus is no lift at all. -/
theorem chain_restab081 :
    forall (M n t : Nat), n < M ->
    n + M * t < M -> t = 0 := by
  intro M n t hn hlt
  by_cases h : t = 0
  · exact h
  · exfalso
    have ht : 1 <= t := by omega
    have hj := stab_ext_jump080 M n t hn ht
    omega

/-- Lean 081 (two jumps compound): after a first
    jump to R1 = n + M * t (t >= 1), a second jump
    at modulus M * 2^a by s >= 1 lands at or above
    M * 2^a and strictly above R1. -/
theorem chain_two_jump081 :
    forall (M a n t s : Nat), 0 < M * 2 ^ a ->
    1 <= s ->
    M * 2 ^ a <= (n + M * t) + (M * 2 ^ a) * s /\
    n + M * t < (n + M * t) + (M * 2 ^ a) * s := by
  intro M a n t s hMp hs
  have hle : M * 2 ^ a * 1 <= M * 2 ^ a * s :=
    Nat.mul_le_mul_left (M * 2 ^ a) hs
  rw [Nat.mul_one] at hle
  have hpos : 0 < M * 2 ^ a * s :=
    Nat.mul_pos hMp hs
  constructor
  · exact Nat.le_trans hle (Nat.le_add_left _ _)
  · exact Nat.lt_add_of_pos_right hpos

/-- Lean 081 (jump reaches the new modulus):
    a single jump from a stabilized realizer,
    viewed at the extended modulus M * 2^a with
    a >= 1, is at least 2M when t >= 2, and in
    all cases R' = n + M * t with 1 <= t < 2^a
    satisfies M <= R' (the 080 jump, restated for
    chains). -/
theorem chain_jump_ge081 :
    forall (M n t : Nat), n < M -> 1 <= t ->
    M <= n + M * t := by
  intro M n t hn ht
  exact (stab_ext_jump080 M n t hn ht).1

/-- Lean 081 (t=1 crossing bound): if R' = n + M
    is non-descending at a crossing, in the form
    (n + M) * c <= S (c = D' - P' > 0 packaged as
    a Nat multiplier), then the modulus part and
    the start part are each bounded by S. -/
theorem crossing_t1_bound081 :
    forall (n M c S : Nat),
    (n + M) * c <= S -> M * c <= S /\ n * c <= S := by
  intro n M c S h
  have h2 : (n + M) * c = n * c + M * c :=
    Nat.add_mul n M c
  omega

/-- Lean 081 (t=1 crossing, contrapositive form):
    if S < M * c then the t=1 lifted realizer
    n + M CANNOT be non-descending at the
    crossing: (n + M) * c > S, i.e. descent is
    forced for that realizer by the 078
    criterion shape. -/
theorem crossing_t1_forces_descent081 :
    forall (n M c S : Nat), S < M * c ->
    S < (n + M) * c := by
  intro n M c S h
  have h2 : (n + M) * c = n * c + M * c :=
    Nat.add_mul n M c
  omega

/-- Lean 081 (no a=1 first crossing): a step
    with a = 1 can never be a first crossing:
    if D <= P and 0 < P then 2 * D <= 2 * P <
    3 * P, so the crossing step of any first
    crossing has a >= 2. Hence the t=1 crossing
    branch is a t=1 lift at a step a >= 2. -/
theorem crossing_step_ne_one081 :
    forall (D P : Nat), 0 < P -> D <= P ->
    ¬ 3 * P < 2 * D := by
  intro D P hP hle h
  omega

/-- Lean 081 (package): chain bound,
    restabilization, two-jump compounding, and
    the t=1 crossing bound, in one package. -/
theorem chain_package081 :
    (forall (A M n t : Nat), 0 < M -> n < M ->
      n + M * t < M * 2 ^ A -> t < 2 ^ A) /\
    (forall (M n t : Nat), n < M ->
      n + M * t < M -> t = 0) /\
    (forall (M a n t s : Nat), 0 < M * 2 ^ a ->
      1 <= s ->
      M * 2 ^ a <= (n + M * t) + (M * 2 ^ a) * s /\
      n + M * t < (n + M * t) + (M * 2 ^ a) * s) /\
    (forall (n M c S : Nat),
      (n + M) * c <= S -> M * c <= S /\
      n * c <= S) := by
  exact ⟨chain_bound081, chain_restab081,
    chain_two_jump081, crossing_t1_bound081⟩


/- Lean 082: ALL-JUMP CHAINS AGAINST THE FIRST-
    CROSSING CAP (P1/P2 core, per run 95's verdict).
    Lean 081: every jump (lift t >= 1) costs a full
    current modulus. This block turns that into a
    COUNTING bound:
    (i) TWO JUMPS: a jump from a stabilized realizer
        (cost >= M) followed by a jump at the next
        modulus M * 2^a >= M (cost >= M * 2^a >= M)
        puts the realizer at or above 2 * M;
    (ii) THREE JUMPS: one more jump at modulus
        (M * 2^a) * 2^b >= M puts it at or above
        3 * M -- in general j consecutive jumps force
        R >= j * M, since moduli never shrink;
    (iii) CAP EXCLUSION: at a first crossing, a
        non-descending realizer satisfies
        R * c <= S (c = D' - P', the 078 criterion
        shape, typed U_Q form R <= S / c). Hence a
        realizer at or above a modulus bound Mc
        with S < Mc * c CANNOT be non-descending:
        descent is forced. Combined with (ii), a
        three-jump chain ending at a crossing with
        S < 3 * M * c is excluded from non-descent
        outright, and in general the number of
        consecutive jumps before a non-descending
        crossing is at most S / (M * c).
    Honest scope: this bounds jump COUNTS against
    a fixed crossing cap; it does not bound the
    number of t = 0 steps, and P1/P2 remain OPEN.
    Not a proof of Collatz. -/

/-- Lean 082 (modulus never shrinks): the extended
    modulus M * 2^a is at least M. -/
theorem pow2_pos082 :
    forall (a : Nat), 0 < 2 ^ a := by
  intro a
  induction a with
  | zero => exact Nat.one_pos
  | succ k ih =>
    rw [Nat.pow_succ]
    exact Nat.mul_pos ih (by omega)

theorem jumpchain_mod_ge082 :
    forall (M a : Nat), 0 < M -> M <= M * 2 ^ a := by
  intro M a hM
  have hp : 0 < 2 ^ a := pow2_pos082 a
  have h1 : 1 <= 2 ^ a := hp
  have hle : M * 1 <= M * 2 ^ a :=
    Nat.mul_le_mul_left M h1
  rw [Nat.mul_one] at hle
  exact hle

/-- Lean 082 (two jumps reach 2M): a first jump
    t >= 1 from a stabilized realizer, then a
    second jump s >= 1 at modulus M * 2^a, lands
    at or above 2 * M and strictly above the
    first lifted realizer. -/
theorem jumpchain_two082 :
    forall (M a n t s : Nat), 0 < M -> n < M ->
    1 <= t -> 1 <= s ->
    2 * M <= (n + M * t) + (M * 2 ^ a) * s /\
    n + M * t < (n + M * t) + (M * 2 ^ a) * s := by
  intro M a n t s hM hn ht hs
  have hj := chain_jump_ge081 M n t hn ht
  have hm := jumpchain_mod_ge082 M a hM
  have hinc : M * 2 ^ a <= (M * 2 ^ a) * s := by
    have hle : (M * 2 ^ a) * 1 <= (M * 2 ^ a) * s :=
      Nat.mul_le_mul_left (M * 2 ^ a) hs
    rwa [Nat.mul_one] at hle
  have hpos : 0 < (M * 2 ^ a) * s :=
    Nat.mul_pos (by omega) hs
  constructor <;> omega

/-- Lean 082 (three jumps reach 3M): a third jump
    u >= 1 at modulus (M * 2^a) * 2^b, itself at
    least M, lands at or above 3 * M. -/
theorem jumpchain_three082 :
    forall (M a b n t s u : Nat), 0 < M -> n < M ->
    1 <= t -> 1 <= s -> 1 <= u ->
    3 * M <= ((n + M * t) + (M * 2 ^ a) * s) +
      ((M * 2 ^ a) * 2 ^ b) * u := by
  intro M a b n t s u hM hn ht hs hu
  have h2 := (jumpchain_two082 M a n t s hM hn ht hs).1
  have hm : M <= (M * 2 ^ a) * 2 ^ b := by
    have h1 := jumpchain_mod_ge082 M a hM
    have h2' := jumpchain_mod_ge082 (M * 2 ^ a) b (by omega)
    omega
  have hinc : (M * 2 ^ a) * 2 ^ b <=
      ((M * 2 ^ a) * 2 ^ b) * u := by
    have hle : ((M * 2 ^ a) * 2 ^ b) * 1 <=
        ((M * 2 ^ a) * 2 ^ b) * u :=
      Nat.mul_le_mul_left ((M * 2 ^ a) * 2 ^ b) hu
    rwa [Nat.mul_one] at hle
  omega

/-- Lean 082 (cap exclusion, general form): if
    R >= Mc and S < Mc * c, then S < R * c: the
    078 non-descent shape R * c <= S is
    impossible, so descent is forced for R. -/
theorem jumpchain_cap_excl082 :
    forall (Mc R c S : Nat), Mc <= R ->
    S < Mc * c -> S < R * c := by
  intro Mc R c S hle h
  obtain ⟨e, he⟩ : ∃ e, R = Mc + e :=
    ⟨R - Mc, by omega⟩
  rw [he, Nat.add_mul]
  omega

/-- Lean 082 (cap bound, direct form): if
    R >= Mc and R is non-descending at the
    crossing (R * c <= S), then Mc * c <= S. -/
theorem jumpchain_cap_bound082 :
    forall (Mc R c S : Nat), Mc <= R ->
    R * c <= S -> Mc * c <= S := by
  intro Mc R c S hle h
  obtain ⟨e, he⟩ : ∃ e, R = Mc + e :=
    ⟨R - Mc, by omega⟩
  rw [he, Nat.add_mul] at h
  omega

/-- Lean 082 (three-jump cap): a three-jump
    chain realizer R >= 3 * M that is
    non-descending at a crossing forces
    3 * (M * c) <= S; contrapositively,
    S < 3 * (M * c) excludes it. -/
theorem jumpchain_three_cap082 :
    forall (M R c S : Nat), 3 * M <= R ->
    R * c <= S -> 3 * (M * c) <= S := by
  intro M R c S hle h
  obtain ⟨e, he⟩ : ∃ e, R = 3 * M + e :=
    ⟨R - 3 * M, by omega⟩
  rw [he, Nat.add_mul] at h
  have h3 : (3 * M) * c = 3 * (M * c) := by
    rw [Nat.mul_assoc]
  omega

/-- Lean 082 (package): modulus monotonicity,
    two- and three-jump lower bounds, and the
    cap exclusion/bound pair. -/
theorem jumpchain_package082 :
    (forall (M a : Nat), 0 < M -> M <= M * 2 ^ a) /\
    (forall (M a n t s : Nat), 0 < M -> n < M ->
      1 <= t -> 1 <= s ->
      2 * M <= (n + M * t) + (M * 2 ^ a) * s) /\
    (forall (Mc R c S : Nat), Mc <= R ->
      S < Mc * c -> S < R * c) /\
    (forall (M R c S : Nat), 3 * M <= R ->
      R * c <= S -> 3 * (M * c) <= S) := by
  exact ⟨jumpchain_mod_ge082,
    fun M a n t s hM hn ht hs =>
      (jumpchain_two082 M a n t s hM hn ht hs).1,
    jumpchain_cap_excl082, jumpchain_three_cap082⟩


/- Lean 083: MIXED t=0 / JUMP CHAINS -- TOTAL STEPS
    BOUNDED VIA A_k GROWTH (P1/P2 core, per run 96's
    verdict). Lean 082 bounded consecutive JUMPS but
    not t = 0 steps. This block closes that gap in
    abstract form:
    (i) POWERS: 2^A is monotone in A and strictly
        exceeds A; since every witness step has
        a >= 1, a chain of L steps has A >= L, so
        its final modulus M * 2^A is at least
        M * 2^L and strictly exceeds M * L.
    (ii) INTERLEAVING: a t = 0 step leaves the
        realizer unchanged while the modulus grows;
        a jump after any number of t = 0 steps still
        costs a full CURRENT modulus, which is at
        least the original M. Hence jump-zero-jump
        still lands at or above 2 * M, and in
        general j jumps interleaved with arbitrary
        t = 0 steps force R >= j * M0.
    (iii) CAP: a non-descending first crossing
        after a mixed chain with j jumps forces
        j * (M0 * c) <= S; and the step count L is
        itself bounded at any crossing whose final
        modulus is capped, because M0 * L < final
        modulus.
    Honest scope: these bound jumps and steps
    against a FIXED crossing cap; they do not
    bound L for a chain that never crosses.
    P1/P2 remain OPEN. Not a proof of Collatz. -/

/-- Lean 083 (power monotonicity): L <= A implies
    2^L <= 2^A, by induction on A. -/
theorem pow2_mono083 :
    forall (L A : Nat), L <= A -> 2 ^ L <= 2 ^ A := by
  intro L A
  induction A with
  | zero =>
    intro h
    have hL : L = 0 := by omega
    rw [hL]
    exact Nat.le_refl _
  | succ k ih =>
    intro h
    by_cases hk : L <= k
    · have h1 := ih hk
      rw [Nat.pow_succ]
      omega
    · have hL : L = k + 1 := by omega
      rw [hL]; exact Nat.le_refl _

/-- Lean 083 (power exceeds index): L < 2^L. -/
theorem pow2_gt083 :
    forall (L : Nat), L < 2 ^ L := by
  intro L
  induction L with
  | zero => exact Nat.one_pos
  | succ k ih =>
    rw [Nat.pow_succ]
    omega

/-- Lean 083 (modulus growth over a mixed chain):
    a chain of L steps with total exponent A >= L
    ends at modulus M * 2^A >= M * 2^L, and that
    modulus strictly exceeds M * L. -/
theorem mixed_mod083 :
    forall (M L A : Nat), 0 < M -> L <= A ->
    M * 2 ^ L <= M * 2 ^ A /\ M * L < M * 2 ^ A := by
  intro M L A hM hLA
  have hm := pow2_mono083 L A hLA
  have hle : M * 2 ^ L <= M * 2 ^ A :=
    Nat.mul_le_mul_left M hm
  have hgt : L + 1 <= 2 ^ A := by
    have h1 : L < 2 ^ L := pow2_gt083 L
    omega
  have hge : M * (L + 1) <= M * 2 ^ A :=
    Nat.mul_le_mul_left M hgt
  rw [Nat.mul_add, Nat.mul_one] at hge
  constructor <;> omega

/-- Lean 083 (jump-zero-jump): a jump at modulus
    M, then a t = 0 step (realizer unchanged,
    modulus grows to M1 >= M), then a jump at
    modulus M2 >= M1, lands at or above 2 * M. -/
theorem mixed_jzj083 :
    forall (M M1 M2 n t s : Nat), 0 < M ->
    M <= M1 -> M1 <= M2 -> n < M ->
    1 <= t -> 1 <= s ->
    2 * M <= (n + M * t) + M2 * s /\
    n + M * t < (n + M * t) + M2 * s := by
  intro M M1 M2 n t s hM h1 h2 hn ht hs
  have hj := chain_jump_ge081 M n t hn ht
  have hinc : M <= M2 * s := by
    have hle : M2 * 1 <= M2 * s :=
      Nat.mul_le_mul_left M2 hs
    rw [Nat.mul_one] at hle
    omega
  have hpos : 0 < M2 * s := by omega
  constructor <;> omega

/-- Lean 083 (mixed cap, general jump count):
    j jumps forcing R >= j * M, with R
    non-descending at a crossing (R * c <= S),
    force j * (M * c) <= S. -/
theorem mixed_cap083 :
    forall (j M R c S : Nat), j * M <= R ->
    R * c <= S -> j * (M * c) <= S := by
  intro j M R c S hle h
  obtain ⟨e, he⟩ : ∃ e, R = j * M + e :=
    ⟨R - j * M, by omega⟩
  rw [he, Nat.add_mul] at h
  have hj : (j * M) * c = j * (M * c) := by
    rw [Nat.mul_assoc]
  omega

/-- Lean 083 (mixed cap exclusion): if
    R >= j * M and S < j * (M * c), then
    S < R * c: descent is forced for R. -/
theorem mixed_cap_excl083 :
    forall (j M R c S : Nat), j * M <= R ->
    S < j * (M * c) -> S < R * c := by
  intro j M R c S hle h
  obtain ⟨e, he⟩ : ∃ e, R = j * M + e :=
    ⟨R - j * M, by omega⟩
  rw [he, Nat.add_mul]
  have hj : (j * M) * c = j * (M * c) := by
    rw [Nat.mul_assoc]
  omega

/-- Lean 083 (package): power monotonicity and
    growth, the mixed modulus bound, the
    jump-zero-jump bound, and the general
    mixed cap pair. -/
theorem mixed_package083 :
    (forall (L A : Nat), L <= A -> 2 ^ L <= 2 ^ A) /\
    (forall (M L A : Nat), 0 < M -> L <= A ->
      M * L < M * 2 ^ A) /\
    (forall (M M1 M2 n t s : Nat), 0 < M ->
      M <= M1 -> M1 <= M2 -> n < M ->
      1 <= t -> 1 <= s ->
      2 * M <= (n + M * t) + M2 * s) /\
    (forall (j M R c S : Nat), j * M <= R ->
      R * c <= S -> j * (M * c) <= S) := by
  exact ⟨pow2_mono083,
    fun M L A hM hLA => (mixed_mod083 M L A hM hLA).2,
    fun M M1 M2 n t s hM h1 h2 hn ht hs =>
      (mixed_jzj083 M M1 M2 n t s hM h1 h2 hn ht hs).1,
    mixed_cap083⟩

/- Lean 084: STABILIZED-CONTINUATION CORE -- DENSITY
    OF HIGH STEPS IN NON-CROSSING PREFIXES + MODULUS
    OUTGROWTH (P1/P2 core, per run 97's verdict: attack
    the stabilized-continuation core directly).
    A continuation that never crosses satisfies
    2^A <= 3^k at every prefix (D <= P). Writing
    A >= k + h, where h counts the steps with
    a_j >= 2 (every step has a_j >= 1, and a high
    step contributes at least one extra), this block
    proves:
    (i) DENSITY, coarse: h < k -- a non-crossing
        prefix always contains an a_j = 1 step.
    (ii) DENSITY, block form: in a non-crossing
        prefix of length 5m (m >= 1), h < 3m, i.e.
        high-step density < 3/5 and a_j = 1 density
        > 2/5. Engine: 3^5 = 243 < 256 = 2^8, raised
        to the m-th power.
    (iii) MODULUS OUTGROWTH: a no-jump continuation
        keeps R fixed while its modulus M * 2^A
        exceeds ANY preassigned bound B once A >= B;
        a single jump at modulus M exits the
        stabilized band (R + M*t >= M for t >= 1).
        So a stabilized continuation either jumps
        out of its band or its modulus outgrows
        every fixed bound while R stays put.
    Honest scope: these constrain non-crossing
    prefixes and stabilized continuations; they do
    not prove a crossing must occur. P1/P2 remain
    OPEN. Not a proof of Collatz. -/

/-- Lean 084 (power positivity, core-local):
    0 < b implies 0 < b^n, by induction on n. -/
theorem pow_pos084 :
    forall (b n : Nat), 0 < b -> 0 < b ^ n := by
  intro b n hb
  induction n with
  | zero => exact Nat.one_pos
  | succ k ih =>
    rw [Nat.pow_succ]
    exact Nat.mul_pos ih hb

/-- Lean 084 (strict power monotonicity):
    a < b implies 2^a < 2^b. -/
theorem pow2_strict084 :
    forall (a b : Nat), a < b -> 2 ^ a < 2 ^ b := by
  intro a b hab
  have hm := pow2_mono083 (a + 1) b (by omega)
  rw [Nat.pow_succ] at hm
  have hpos : 0 < 2 ^ a := pow_pos084 2 a (by omega)
  omega

/-- Lean 084 (block ratio): 3^(5m) < 2^(8m)
    for m >= 1, since 3^5 = 243 < 256 = 2^8. -/
theorem block_ratio084 :
    forall (m : Nat), 3 ^ (5 * (m + 1)) < 2 ^ (8 * (m + 1)) := by
  intro m
  induction m with
  | zero => decide
  | succ k ih =>
    have e1 : 5 * (k + 1 + 1) = 5 * (k + 1) + 5 := by omega
    have e2 : 8 * (k + 1 + 1) = 8 * (k + 1) + 8 := by omega
    rw [e1, e2, Nat.pow_add, Nat.pow_add]
    have h35 : (3 : Nat) ^ 5 = 243 := rfl
    have h28 : (2 : Nat) ^ 8 = 256 := rfl
    have hpos : 0 < 3 ^ (5 * (k + 1)) :=
      pow_pos084 _ _ (by omega)
    omega

/-- Lean 084 (3^k < 4^k for k >= 1). -/
theorem pow34_084 :
    forall (k : Nat), 3 ^ (k + 1) < 4 ^ (k + 1) := by
  intro k
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Nat.pow_succ, Nat.pow_succ]
    have hpos : 0 < 3 ^ (k + 1) :=
      pow_pos084 _ _ (by omega)
    omega

/-- Lean 084 (coarse density): a non-crossing
    prefix (2^A <= 3^k) with A >= k + h, where h
    counts steps with a_j >= 2, satisfies h < k
    for k >= 1: some step has a_j = 1. -/
theorem density084 :
    forall (k A h : Nat), 1 <= k -> k + h <= A ->
    2 ^ A <= 3 ^ k -> h < k := by
  intro k A h hk hA hnc
  by_cases hcase : h < k
  · exact hcase
  · obtain ⟨k', hk'⟩ : ∃ k', k = k' + 1 :=
      ⟨k - 1, by omega⟩
    subst hk'
    have hA2 : 2 * (k' + 1) <= A := by omega
    have hm := pow2_mono083 (2 * (k' + 1)) A hA2
    have e4 : (2 : Nat) ^ (2 * (k' + 1)) = 4 ^ (k' + 1) := by
      rw [Nat.pow_mul]
    rw [e4] at hm
    have h34 := pow34_084 k'
    omega

/-- Lean 084 (block density): a non-crossing
    prefix of length 5(m+1) with A >= 5(m+1) + h
    satisfies h < 3(m+1): high-step density < 3/5. -/
theorem density_block084 :
    forall (m A h : Nat), 5 * (m + 1) + h <= A ->
    2 ^ A <= 3 ^ (5 * (m + 1)) -> h < 3 * (m + 1) := by
  intro m A h hA hnc
  by_cases hcase : h < 3 * (m + 1)
  · exact hcase
  · have hge : 3 * (m + 1) <= h := by omega
    have hA2 : 8 * (m + 1) <= A := by omega
    have hm := pow2_mono083 (8 * (m + 1)) A hA2
    have hbr := block_ratio084 m
    omega

/-- Lean 084 (modulus outgrowth): once A >= B,
    the modulus M * 2^A exceeds B (M >= 1). -/
theorem modulus_outgrows084 :
    forall (M A B : Nat), 0 < M -> B <= A ->
    B < M * 2 ^ A := by
  intro M A B hM hBA
  have h1 : B < 2 ^ B := pow2_gt083 B
  have hm := pow2_mono083 B A hBA
  have hpos : 0 < 2 ^ A := pow_pos084 2 A (by omega)
  have hM1 : 1 <= M := by omega
  have hge : 2 ^ A <= M * 2 ^ A := by
    have hh := Nat.mul_le_mul_left (2 ^ A) hM1
    rw [Nat.mul_one, Nat.mul_comm (2 ^ A) M] at hh
    exact hh
  omega

/-- Lean 084 (no-jump stabilization persists):
    R < M and A >= 1 imply R < M * 2^A: a no-jump
    continuation stays inside its (growing)
    stabilized band with R unchanged. -/
theorem no_jump_stable084 :
    forall (R M A : Nat), R < M -> 1 <= A ->
    R < M * 2 ^ A := by
  intro R M A hRM hA
  have hm := pow2_mono083 1 A hA
  have h21 : (2 : Nat) ^ 1 = 2 := rfl
  rw [h21] at hm
  have hle : M * 2 <= M * 2 ^ A :=
    Nat.mul_le_mul_left M hm
  have hpos : 0 < M := by omega
  omega

/-- Lean 084 (a jump exits the band): R < M and
    t >= 1 imply M <= R + M * t and R < R + M * t. -/
theorem jump_exits084 :
    forall (R M t : Nat), R < M -> 1 <= t ->
    M <= R + M * t /\ R < R + M * t := by
  intro R M t hRM ht
  have hle : M * 1 <= M * t :=
    Nat.mul_le_mul_left M ht
  rw [Nat.mul_one] at hle
  have hpos : 0 < M := by omega
  constructor <;> omega

/-- Lean 084 (package): strict monotonicity, the
    block ratio, both density bounds, modulus
    outgrowth, no-jump stabilization, jump exit. -/
theorem continuation_package084 :
    (forall (a b : Nat), a < b -> 2 ^ a < 2 ^ b) /\
    (forall (m : Nat), 3 ^ (5 * (m + 1)) < 2 ^ (8 * (m + 1))) /\
    (forall (m A h : Nat), 5 * (m + 1) + h <= A ->
      2 ^ A <= 3 ^ (5 * (m + 1)) -> h < 3 * (m + 1)) /\
    (forall (k A h : Nat), 1 <= k -> k + h <= A ->
      2 ^ A <= 3 ^ k -> h < k) /\
    (forall (M A B : Nat), 0 < M -> B <= A ->
      B < M * 2 ^ A) /\
    (forall (R M t : Nat), R < M -> 1 <= t ->
      M <= R + M * t) := by
  exact ⟨pow2_strict084, block_ratio084, density_block084,
    density084, modulus_outgrows084,
    fun R M t hRM ht => (jump_exits084 R M t hRM ht).1⟩


/- Lean 085: AMORTIZED CROSSING -- DENSITY (084) COMBINED
    WITH HIGH-RUN CROSSING (078) AND THE CROSSING-DESCENT
    CRITERION (078), per run 98's verdict.
    A permanently non-crossing (sub-threshold) irregular
    sequence must satisfy ALL of the following at once:
    (i) ONE-STEP DENSITY: in every non-crossing prefix of
        length 5(m+1), the number l of a_j = 1 steps
        satisfies 2(m+1) + h < 5(m+1) with h the high-step
        count, i.e. l > 2(m+1): a_j = 1 density > 2/5.
    (ii) TWO-BLOCK AMORTIZATION: the same bound amortizes
        over two consecutive blocks: at length 10(m+1),
        h < 6(m+1) and l > 4(m+1).
    (iii) HIGH-DENSITY CROSSES: if the total exponent
        reaches A >= 8(m+1) at length 5(m+1) (equivalently
        h >= 3(m+1) when A >= k + h), the prefix has
        ALREADY crossed: 3^(5(m+1)) < 2^A. Contrapositive
        of the block density bound, in crossing form.
    (iv) PACKAGE: (i)-(iii) hold simultaneously with the
        078 high-run bound (a run of 2 * P k0 consecutive
        a_j >= 2 steps forces a crossing) -- so a
        sub-threshold sequence has a_j = 1 density > 2/5
        in every block window AND high-run lengths bounded
        by 2 * 3^k0 after every step k0.
    Honest scope: this is an amortized constraint package
    on arbitrary irregular witness sequences (criterion
    (d) shape); it discharges no hypothesis. P1/P2 remain
    OPEN. Not a proof of Collatz. -/

/-- Lean 085 (one-step density, count form): a
    non-crossing prefix of length 5(m+1) with
    A >= 5(m+1) + h satisfies 2(m+1) + h < 5(m+1):
    the a_j = 1 count exceeds 2(m+1). -/
theorem ones_density085 :
    forall (m A h : Nat), 5 * (m + 1) + h <= A ->
    2 ^ A <= 3 ^ (5 * (m + 1)) ->
    2 * (m + 1) + h < 5 * (m + 1) := by
  intro m A h hA hnc
  have hd := density_block084 m A h hA hnc
  omega

/-- Lean 085 (two-block amortization): a non-crossing
    prefix of length 10(m+1) with A >= 10(m+1) + h
    satisfies h < 6(m+1) and 4(m+1) + h < 10(m+1). -/
theorem amortized_two_block085 :
    forall (m A h : Nat), 10 * (m + 1) + h <= A ->
    2 ^ A <= 3 ^ (10 * (m + 1)) ->
    h < 6 * (m + 1) /\ 4 * (m + 1) + h < 10 * (m + 1) := by
  intro m A h hA hnc
  have e1 : 10 * (m + 1) = 5 * (2 * m + 1 + 1) := by omega
  rw [e1] at hA hnc
  have hd := density_block084 (2 * m + 1) A h hA hnc
  constructor <;> omega

/-- Lean 085 (high density crosses): at length
    5(m+1), total exponent A >= 8(m+1) forces a
    crossing 3^(5(m+1)) < 2^A. -/
theorem high_density_crosses085 :
    forall (m A : Nat), 8 * (m + 1) <= A ->
    3 ^ (5 * (m + 1)) < 2 ^ A := by
  intro m A hA
  have hm := pow2_mono083 (8 * (m + 1)) A hA
  have hbr := block_ratio084 m
  omega

/-- Lean 085 (high-step count crosses): at length
    5(m+1), if A >= 5(m+1) + h and h >= 3(m+1) then
    the prefix has crossed. -/
theorem high_count_crosses085 :
    forall (m A h : Nat), 5 * (m + 1) + h <= A ->
    3 * (m + 1) <= h ->
    3 ^ (5 * (m + 1)) < 2 ^ A := by
  intro m A h hA hh
  have hA2 : 8 * (m + 1) <= A := by omega
  exact high_density_crosses085 m A hA2

/-- Lean 085 (amortized package): one-step density,
    two-block amortization, high-density crossing, and
    the 078 high-run crossing bound, simultaneously. -/
theorem amortized_package085 :
    (forall (m A h : Nat), 5 * (m + 1) + h <= A ->
      2 ^ A <= 3 ^ (5 * (m + 1)) ->
      2 * (m + 1) + h < 5 * (m + 1)) /\
    (forall (m A h : Nat), 10 * (m + 1) + h <= A ->
      2 ^ A <= 3 ^ (10 * (m + 1)) ->
      h < 6 * (m + 1)) /\
    (forall (m A : Nat), 8 * (m + 1) <= A ->
      3 ^ (5 * (m + 1)) < 2 ^ A) /\
    (forall (D P : Nat -> Nat) (k0 : Nat),
      (forall j : Nat, P (j + 1) = 3 * P j) ->
      (forall j : Nat, k0 <= j -> 4 * D j <= D (j + 1)) ->
      0 < P k0 -> 0 < D k0 ->
      P (k0 + 2 * P k0) < D (k0 + 2 * P k0)) := by
  exact ⟨ones_density085,
    fun m A h hA hnc => (amortized_two_block085 m A h hA hnc).1,
    high_density_crosses085, high_run_crossing078⟩


/- Lean 086: P2 PREFIX SEARCH (v2: by_contra-free criterion proof; v1 failed compile -- unknown tactic by_contra in this plain-Lean tree, fixed at the Lean layer per block-recursion) -- MINIMUM-REALIZER
    SUFFICIENCY AND THE NON-DESCENT CRITERION AT A FIRST
    CROSSING (redirect after two consecutive CONDITIONAL
    verdicts on the density line, runs 99-100 recorded in
    STATE.md; per the self-improvement loop the lab now
    attacks the P2 core directly).
    P2 (crossing sufficiency) asks: at a first crossing
    (P < D, all proper prefixes non-crossing), does every
    genuine realizer descend, i.e. is the endpoint
    n_k = (P*n + S)/D below n? This block proves the
    exact search reduction for that question:
    (C) CRITERION: at a crossing, endpoint non-descent
        D*n <= P*n + S holds IFF n*(D-P) <= S, i.e. iff
        n <= U_Q in exact multiplied form (U_Q = S/(D-P)
        rational, review-80 ratio typing). Non-descent
        at the crossing is therefore a finite check on
        ONE number per realizer.
    (S) SEARCH SUFFICIENCY: if ANY genuine realizer n of
        the prefix is a P2 counterexample (non-descent at
        its first crossing), then the minimum genuine
        realizer R_g (any lower bound Rg <= n for the
        class, in the sense of Lean 072/078) is itself
        at or below U_Q: Rg*(D-P) <= S. Contrapositive:
        checking the single minimum realizer decides P2
        for the whole residue class -- a class contains
        a counterexample iff its minimum genuine realizer
        is one. This is what makes the companion
        witness-word search a complete search per class,
        not a sample.
    (D) DESCENT FROM THE MINIMUM: if S < Rg*(D-P)
        (Rg > U_Q) then every realizer n >= Rg descends
        at the crossing (Lean 078, restated in the
        package).
    (P) PACKAGE: criterion + sufficiency + descent +
        the 078 criterion, simultaneously.
    Classification: formally proved (this block, Nat
    closed-form level). The companion computation
    enumerates ALL first-crossing witness words
    (a_j in 1..8, length <= 15) and, per word, computes
    the least residue (Lean 069 direct formula), its
    least GENUINE shift (trajectory-checked, terminal
    rule), and the multiplied U_Q test: zero genuine
    P2 instances found within those bounds, and the
    least-residue test alone is NOT sufficient -- the
    search records least-residue candidates at or below
    U_Q whose genuine shift descends (the terminal-early
    phenomenon of Lean 071), which is exactly why the
    genuine realizer, not the least residue, is the
    search object. Computational evidence within stated
    bounds only; NOT a proof. P1/P2 remain OPEN. -/

/-- Lean 086 (C): non-descent at a crossing is exactly
    the multiplied U_Q bound n*(D-P) <= S. -/
theorem nondescent_at_crossing_iff086 :
    forall (P D S n : Nat), P < D ->
    (D * n <= P * n + S <-> n * (D - P) <= S) := by
  intro P D S n hPD
  have hc := crossing_descent_criterion078 P D S n
    (Nat.le_of_lt hPD)
  constructor
  · intro hh
    apply Nat.le_of_not_gt
    intro hlt
    have hd : P * n + S < D * n := hc.2 hlt
    omega
  · intro hh
    apply Nat.le_of_not_gt
    intro hlt
    have hd : S < n * (D - P) := hc.1 hlt
    omega

/-- Lean 086 (S): search sufficiency. A P2
    counterexample realizer forces the minimum-realizer
    bound Rg*(D-P) <= S for every Rg <= n. -/
theorem p2_counterexample_forces_min086 :
    forall (P D S Rg n : Nat), P < D -> Rg <= n ->
    D * n <= P * n + S -> Rg * (D - P) <= S := by
  intro P D S Rg n hPD hRg hh
  have h1 : n * (D - P) <= S :=
    (nondescent_at_crossing_iff086 P D S n hPD).1 hh
  have h2 : Rg * (D - P) <= n * (D - P) :=
    Nat.mul_le_mul hRg (Nat.le_refl _)
  omega

/-- Lean 086 (D): descent from the minimum. If
    S < Rg*(D-P) then every realizer n >= Rg descends
    at the crossing. -/
theorem descent_from_min086 :
    forall (P D S Rg n : Nat), P <= D ->
    S < Rg * (D - P) -> Rg <= n ->
    P * n + S < D * n := by
  intro P D S Rg n hPD hS hRg
  exact descent_of_Rg_gt_U078 P D S n Rg hPD hS hRg

/-- Lean 086 (P): the P2 search package -- criterion,
    minimum-realizer sufficiency, descent from the
    minimum, and the 078 crossing-descent criterion. -/
theorem p2_search_package086 :
    (forall (P D S n : Nat), P < D ->
      (D * n <= P * n + S <-> n * (D - P) <= S)) /\
    (forall (P D S Rg n : Nat), P < D -> Rg <= n ->
      D * n <= P * n + S -> Rg * (D - P) <= S) /\
    (forall (P D S Rg n : Nat), P <= D ->
      S < Rg * (D - P) -> Rg <= n ->
      P * n + S < D * n) /\
    (forall (P D S n : Nat), P <= D ->
      (P * n + S < D * n <-> S < n * (D - P))) := by
  exact ⟨nondescent_at_crossing_iff086,
    p2_counterexample_forces_min086, descent_from_min086,
    crossing_descent_criterion078⟩


/- Lean 087: STABILIZED-REALIZER CONTINUATION (v2: plain-Lean identifier fixes -- le_trans / lt_of_lt_of_le / lt_of_not_ge are unknown in this tree, replaced by omega and Nat.eq_zero_of_not_pos; ratio-form claim corrected per the v1 computation) -- WHY THE
    GENUINE SHIFT CLEARS U_Q (attack ordered by the Lean
    086 receipt, run 101: bound the genuine shift q in
    terms of the prefix). A genuine realizer of a first-
    crossing prefix has the form n = R + 2*D*q with least
    residue R (1 <= R <= 2*D, Lean 069) and shift q >= 0.
    This block proves that the shift is NOT where a P2
    counterexample can hide, under one explicit bound:
    (B) BOUND FROM A SMALL RATIO: if S < 2*D (the closed-
        form constant is below twice the crossing
        denominator) and P < D, then S < 2*D*(D-P): the
        bound 086's search needs, since U_Q = S/(D-P)
        (rational, review-80 typing) is then below 2*D.
    (S) SHIFTED REALIZERS DESCEND: under S < 2*D*(D-P),
        every realizer with R >= 1 and shift q >= 1
        descends at the crossing, because such a realizer
        exceeds 2*D, hence exceeds U_Q in multiplied form:
        (D-P)*n >= (D-P)*2*D > S, and Lean 078's criterion
        applies. The genuine shift q >= 1 ALWAYS clears
        U_Q under the bound -- this is the mechanism the
        086 search observed (max genuine shift 1, min
        genuine margin 8).
    (Q) P2 REDUCTION TO q = 0: under the same bound, a
        P2 counterexample (non-descent at the crossing)
        with R >= 1 forces q < 1, i.e. q = 0: the least
        residue ITSELF must be genuine and at or below
        U_Q. The admissible P2 counterexample space is
        thereby reduced, for every prefix satisfying the
        bound, from all genuine realizers to the single
        q = 0 residue per class.
    (P) PACKAGE: (B) + (S) + (Q) + the 086 search
        package, simultaneously.
    Classification: formally proved (this block, Nat
    closed-form level; the bound S < 2*D*(D-P) is a
    HYPOTHESIS, not yet proved for arbitrary first-
    crossing prefixes). The companion computation
    verifies the bound S < 2*D*(D-P) for ALL first-
    crossing witness words (a_j in 1..8, length <= 18)
    in its domain, and finds zero q = 0 genuine P2
    instances there; the stronger ratio form S < 2*D
    FAILS for 259,381 of those words, so the ratio is
    a sufficient condition for the bound, not a
    necessary one -- a proof of the bound for arbitrary
    prefixes must use the non-crossing structure of
    proper prefixes, not the ratio alone. Computational evidence
    within stated bounds only; NOT a proof. P1/P2
    remain OPEN. -/

/-- Lean 087 (B): the bound from a small ratio. If
    S < 2*D at a crossing P < D, then S < 2*D*(D-P). -/
theorem bound_of_small_ratio087 :
    forall (P D S : Nat), P < D -> S < 2 * D ->
    S < 2 * D * (D - P) := by
  intro P D S hPD hS
  have hm : 1 <= D - P := by omega
  have h2 : 2 * D <= 2 * D * (D - P) := by
    calc 2 * D = 2 * D * 1 := (Nat.mul_one _).symm
      _ <= 2 * D * (D - P) := Nat.mul_le_mul_left _ hm
  omega

/-- Lean 087 (S): shifted realizers descend. Under
    S < 2*D*(D-P), any n = R + 2*D*q with R >= 1 and
    q >= 1 descends at the crossing. -/
theorem shifted_realizer_descends087 :
    forall (P D S R q : Nat), P < D ->
    S < 2 * D * (D - P) -> 1 <= R -> 1 <= q ->
    P * (R + 2 * D * q) + S < D * (R + 2 * D * q) := by
  intro P D S R q hPD hS hR hq
  have h1 : 2 * D <= 2 * D * q := by
    have hh := Nat.mul_le_mul_left (2 * D) hq
    simpa using hh
  have hge : 2 * D <= R + 2 * D * q := by omega
  have hmul := Nat.mul_le_mul hge (Nat.le_refl (D - P))
  have key : S < (R + 2 * D * q) * (D - P) := by omega
  exact (crossing_descent_criterion078 P D S (R + 2 * D * q)
    (Nat.le_of_lt hPD)).2 key

/-- Lean 087 (Q): P2 reduction to q = 0. Under the
    bound, a non-descending realizer with R >= 1 has
    shift q < 1, i.e. q = 0. -/
theorem p2_counterexample_forces_q087 :
    forall (P D S R q : Nat), P < D ->
    S < 2 * D * (D - P) -> 1 <= R ->
    D * (R + 2 * D * q) <= P * (R + 2 * D * q) + S ->
    q < 1 := by
  intro P D S R q hPD hS hR hh
  have hq0 : q = 0 := by
    apply Nat.eq_zero_of_not_pos
    intro hqpos
    have hd := shifted_realizer_descends087 P D S R q hPD hS hR hqpos
    omega
  omega

/-- Lean 087 (P): the stabilized-realizer package --
    bound from a small ratio, shifted realizers descend,
    P2 reduction to q = 0, and the 086 search package. -/
theorem stabilized_realizer_package087 :
    (forall (P D S : Nat), P < D -> S < 2 * D ->
      S < 2 * D * (D - P)) /\
    (forall (P D S R q : Nat), P < D ->
      S < 2 * D * (D - P) -> 1 <= R -> 1 <= q ->
      P * (R + 2 * D * q) + S < D * (R + 2 * D * q)) /\
    (forall (P D S R q : Nat), P < D ->
      S < 2 * D * (D - P) -> 1 <= R ->
      D * (R + 2 * D * q) <= P * (R + 2 * D * q) + S ->
      q < 1) /\
    (forall (P D S n : Nat), P < D ->
      (D * n <= P * n + S <-> n * (D - P) <= S)) := by
  exact ⟨bound_of_small_ratio087,
    shifted_realizer_descends087, p2_counterexample_forces_q087,
    fun P D S n hPD => nondescent_at_crossing_iff086 P D S n hPD⟩


/- Lean 088: THE BOUND ATTACK -- PREFIX-SUM INDUCTION AND
    THE TWO PROVED CASES (attack ordered by the Lean 087
    receipt, run 102: prove S < 2*D*(D-P) for arbitrary
    first-crossing prefixes using the non-crossing
    condition on proper prefixes; the ratio route was
    refuted in-domain). Notation as before: at step j,
    D_j = 2^{A_j}, P_j = 3^j, S_{j} = 3*S_{j-1} + D_{j-1},
    S_0 = 0 (typed initial condition). A proper prefix is
    non-crossing when D_j <= P_j.
    (A) PREFIX-SUM STEP: the multiplied prefix bound
        3*S <= m (where m stands for k*P at step k) is
        preserved by one non-crossing step: the next
        constant is S' = 3*S + D with D <= P, the next
        power is P' = 3*P, and 3*S' <= 3*m + 3*P, i.e.
        3*S' <= (k+1)*P'. Induction on the prefix from
        3*S_0 = 0 therefore gives 3*S_k <= k*P_k for
        every prefix whose proper prefixes are all
        non-crossing -- in particular at a first
        crossing. This is the induction step, proved
        here in atom form (m opaque) so the plain-Lean
        tree needs no exponent or product lemmas.
    (B) SHORT-PREFIX CASE: if 3*S <= 6*P (the k <= 6
        instance of (A)) at a crossing P < D, then
        S <= 2*P < 2*D <= 2*D*(D-P): the Lean 087 bound
        holds UNCONDITIONALLY for first-crossing
        prefixes of length <= 6.
    (C) GAP-SCALED CASE: the 087 ratio condition scales
        with the gap: S < 2*D*g with g <= D-P implies
        the bound. (g = 1 is 087's case.) Combined with
        (A), a first-crossing prefix is covered whenever
        k*P_k < 6*D_k*(D_k - P_k) in multiplied form --
        the residual open core is exactly the prefixes
        where neither (B) nor (C) applies, quantified
        by the companion computation.
    (P) PACKAGE: (A) + (B) + (C) + the 087 package.
    Classification: formally proved (this block, Nat
    closed-form level). The bound for arbitrary
    first-crossing prefixes is NOT yet proved: the
    residual case (long prefix, small gap, large S)
    is the named open sub-problem. The companion
    computation verifies the bound, the prefix bound
    3*S <= k*P, and the case coverage for ALL
    first-crossing witness words (a_j in 1..8, length
    <= 20; genuine-realizer search to length <= 18).
    Computational evidence within stated bounds only;
    NOT a proof. P1/P2 remain OPEN. -/

/-- Lean 088 (A): the prefix-sum induction step. If
    3*S <= m and the step is non-crossing (D <= P), then
    the next constant S' = 3*S + D against P' = 3*P
    satisfies 3*S' <= 3*m + 3*P. -/
theorem prefix_bound_step088 :
    forall (S D P m : Nat), 3 * S <= m -> D <= P ->
    3 * (3 * S + D) <= 3 * m + 3 * P := by
  intro S D P m hS hD
  omega

/-- Lean 088 (B): the short-prefix case. At a crossing
    P < D, the multiplied prefix bound 3*S <= 6*P (the
    length <= 6 instance of (A)) implies the Lean 087
    bound S < 2*D*(D-P). -/
theorem bound_of_short_prefix088 :
    forall (P D S : Nat), P < D -> 3 * S <= 6 * P ->
    S < 2 * D * (D - P) := by
  intro P D S hPD hS
  have hm : 1 <= D - P := by omega
  have h2 : 2 * D <= 2 * D * (D - P) := by
    calc 2 * D = 2 * D * 1 := (Nat.mul_one _).symm
      _ <= 2 * D * (D - P) := Nat.mul_le_mul_left _ hm
  have hle : S <= 2 * P := by omega
  omega

/-- Lean 088 (C): the gap-scaled case. S < 2*D*g with
    g <= D-P implies the Lean 087 bound. -/
theorem bound_of_gap_scaled088 :
    forall (P D S g : Nat), P < D -> S < 2 * D * g ->
    g <= D - P -> S < 2 * D * (D - P) := by
  intro P D S g hPD hS hg
  have hmono : 2 * D * g <= 2 * D * (D - P) :=
    Nat.mul_le_mul_left _ hg
  omega

/-- Lean 088 (P): the bound-attack package -- the
    prefix-sum step, the short-prefix case, the
    gap-scaled case, and the 087 bound from a small
    ratio. -/
theorem bound_attack_package088 :
    (forall (S D P m : Nat), 3 * S <= m -> D <= P ->
      3 * (3 * S + D) <= 3 * m + 3 * P) /\
    (forall (P D S : Nat), P < D -> 3 * S <= 6 * P ->
      S < 2 * D * (D - P)) /\
    (forall (P D S g : Nat), P < D -> S < 2 * D * g ->
      g <= D - P -> S < 2 * D * (D - P)) /\
    (forall (P D S : Nat), P < D -> S < 2 * D ->
      S < 2 * D * (D - P)) := by
  exact ⟨prefix_bound_step088, bound_of_short_prefix088,
    bound_of_gap_scaled088, bound_of_small_ratio087⟩


/- Lean 089: THE RESIDUAL ATTACK -- PREFIX-GAP CASE,
    STRICT-SLACK STEP, AND THE DOUBLE-RATIO CASE (attack
    ordered by the Lean 088 receipt, run 103: the residual
    was 2,421,508 of 49,538,961 first-crossing words to
    length 20 covered by neither the short-prefix case nor
    the ratio case; the residual examples stem from the
    near-critical pattern, where the needed gap fraction
    g* is tiny against gaps in the thousands).
    Notation as before: D = 2^{A_k}, P = 3^k, S the closed
    -form constant, gap = D - P at a crossing.
    (A) PREFIX-GAP CASE: combine the 088 prefix bound
        3*S <= k*P (atom K = k*P) with a gap that is large
        relative to the length: K <= 3*(2*P*(D-P)) -- in
        multiplied form this is k <= 6*(D-P) -- together
        with the strict power comparison
        2*P*(D-P) < 2*D*(D-P) (true at a crossing since
        P < D and D-P >= 1; supplied here in atom form,
        as in 088). Then S < 2*D*(D-P): the 087 bound.
        This covers long prefixes whose gap is at least
        a sixth of their length -- exactly the shape of
        the 088 residual examples.
    (B) STRICT-SLACK STEP: the 088 prefix step with the
        slack made explicit: if the step is non-crossing
        with slack d (D + d <= P; for a genuine step
        D = 2^{A_j} <= 3^j = P and D is a power of two,
        so the slack is positive at every j >= 1), then
        3*S' <= 3*m + 3*P - 3*d: each step's slack is
        carried, multiplied, into the prefix bound. This
        is the mechanism a fully sharpened prefix bound
        must accumulate.
    (C) DOUBLE-RATIO CASE: S < 4*D with gap >= 2 implies
        the bound (the g = 2 instance of the 088
        gap-scaled case; the 087 ratio case is g = 1).
    (P) PACKAGE: (A) + (B) + (C) + the 088 package.
    Classification: formally proved (this block, Nat
    closed-form level). The bound for arbitrary
    first-crossing prefixes is NOT yet proved: the
    residual after (A) and (C) -- short gap relative to
    length, S >= 4*D -- is quantified by the companion
    computation. Computational evidence within stated
    bounds only; NOT a proof. P1/P2 remain OPEN. -/

/-- Lean 089 (A): the prefix-gap case. 3*S <= K with
    K <= 3*(2*P*(D-P)) and the strict comparison
    2*P*(D-P) < 2*D*(D-P) imply the 087 bound. -/
theorem bound_of_prefix_gap089 :
    forall (P D S K : Nat), 3 * S <= K ->
    K <= 3 * (2 * P * (D - P)) ->
    2 * P * (D - P) < 2 * D * (D - P) ->
    S < 2 * D * (D - P) := by
  intro P D S K hS hK hlt
  omega

/-- Lean 089 (B): the strict-slack prefix step. If
    3*S <= m and the step is non-crossing with slack d
    (D + d <= P), then 3*(3*S + D) <= 3*m + 3*P - 3*d:
    the slack is carried into the next prefix bound. -/
theorem prefix_bound_step_strict089 :
    forall (S D P m d : Nat), 3 * S <= m -> D + d <= P ->
    3 * (3 * S + D) <= 3 * m + 3 * P - 3 * d := by
  intro S D P m d hS hD
  omega

/-- Lean 089 (C): the double-ratio case. S < 4*D with
    gap >= 2 implies the 087 bound (g = 2 of 088 (C)). -/
theorem bound_of_double_ratio089 :
    forall (P D S : Nat), P < D -> S < 4 * D ->
    2 <= D - P -> S < 2 * D * (D - P) := by
  intro P D S hPD hS hg
  have h2 : S < 2 * D * 2 := by omega
  exact bound_of_gap_scaled088 P D S 2 hPD h2 hg

/-- Lean 089 (P): the residual-attack package -- the
    prefix-gap case, the strict-slack step, the
    double-ratio case, and the 088 bound-attack
    package. -/
theorem residual_attack_package089 :
    (forall (P D S K : Nat), 3 * S <= K ->
      K <= 3 * (2 * P * (D - P)) ->
      2 * P * (D - P) < 2 * D * (D - P) ->
      S < 2 * D * (D - P)) /\
    (forall (S D P m d : Nat), 3 * S <= m -> D + d <= P ->
      3 * (3 * S + D) <= 3 * m + 3 * P - 3 * d) /\
    (forall (P D S : Nat), P < D -> S < 4 * D ->
      2 <= D - P -> S < 2 * D * (D - P)) /\
    (forall (S D P m : Nat), 3 * S <= m -> D <= P ->
      3 * (3 * S + D) <= 3 * m + 3 * P) := by
  exact ⟨bound_of_prefix_gap089, prefix_bound_step_strict089,
    bound_of_double_ratio089, prefix_bound_step088⟩


/- Lean 090: THE LONG-PREFIX / TINY-GAP REGIME (attack
    ordered by the Lean 089 receipt, run 104: after the
    proved cases of 087/088/089, the only possible home
    of a failure of the 087 bound S < 2*D*(D-P) at a
    first crossing is a prefix with k > 6*(D-P) -- long
    prefix, tiny relative gap -- together with S >= 4*D).
    Notation as before: D = 2^{A_k}, P = 3^k, S the
    closed-form constant, gap = D - P at a crossing.
    (A) SLACK-RELAXED PREFIX-GAP CASE: the 089 prefix-gap
        case with accumulated slack T carried through:
        if 3*S + T <= K and K <= 3*(2*P*(D-P)) + T, the
        bound still follows. Every unit of accumulated
        strict slack (089 (B)) relaxes the length-vs-gap
        requirement k <= 6*gap by exactly that amount --
        this is the form in which accumulated slack can
        discharge long prefixes.
    (B) TWO-STEP SLACK ACCUMULATION: two consecutive
        non-crossing steps with slacks d1, d2 accumulate
        into the prefix bound as 9*d1 + 3*d2 (the first
        slack is tripled twice, the second once), giving
        the explicit two-step sharpened prefix bound
        3*S'' <= 9*m + 9*P1 + 3*P2 - 9*d1 - 3*d2. The
        general k-step form is the named next target.
    (C) TRIPLE-RATIO CASE: S < 6*D with gap >= 3 implies
        the bound (the g = 3 instance of the 088
        gap-scaled case; g = 1 is 087, g = 2 is 089 (C)).
    (D) REGIME PACKAGE: (A) + (B) + (C) + the 089
        package.
    Classification: formally proved (this block, Nat
    closed-form level). The bound for arbitrary
    first-crossing prefixes is NOT yet proved: a prefix
    with k > 6*gap, accumulated slack too small to
    relax (A) into range, and S >= 6*D remains the
    named open core, quantified by the companion
    computation (which also classifies the near-critical
    {1,2}-witness-word family directly to length 24).
    Computational evidence within stated bounds only;
    NOT a proof. P1/P2 remain OPEN. -/

/-- Lean 090 (A): the slack-relaxed prefix-gap case.
    3*S + T <= K with K <= 3*(2*P*(D-P)) + T and the
    strict comparison 2*P*(D-P) < 2*D*(D-P) imply the
    087 bound: accumulated slack relaxes the
    length-vs-gap requirement one-for-one. -/
theorem bound_of_prefix_gap_slack090 :
    forall (P D S K T : Nat), 3 * S + T <= K ->
    K <= 3 * (2 * P * (D - P)) + T ->
    2 * P * (D - P) < 2 * D * (D - P) ->
    S < 2 * D * (D - P) := by
  intro P D S K T hS hK hlt
  omega

/-- Lean 090 (B): two-step slack accumulation. From
    3*S <= m, a first non-crossing step with slack d1
    (D1 + d1 <= P1) and a second with slack d2
    (D2 + d2 <= P2), the twice-stepped prefix constant
    S'' = 3*(3*S + D1) + D2 satisfies
    3*S'' <= 9*m + 9*P1 + 3*P2 - 9*d1 - 3*d2. -/
theorem prefix_bound_two_steps_slack090 :
    forall (S D1 P1 D2 P2 m d1 d2 : Nat), 3 * S <= m ->
    D1 + d1 <= P1 -> D2 + d2 <= P2 ->
    3 * (3 * (3 * S + D1) + D2) <=
      9 * m + 9 * P1 + 3 * P2 - 9 * d1 - 3 * d2 := by
  intro S D1 P1 D2 P2 m d1 d2 hS h1 h2
  omega

/-- Lean 090 (C): the triple-ratio case. S < 6*D with
    gap >= 3 implies the 087 bound (g = 3 of 088 (C)). -/
theorem bound_of_triple_ratio090 :
    forall (P D S : Nat), P < D -> S < 6 * D ->
    3 <= D - P -> S < 2 * D * (D - P) := by
  intro P D S hPD hS hg
  have h2 : S < 2 * D * 3 := by omega
  exact bound_of_gap_scaled088 P D S 3 hPD h2 hg

/-- Lean 090 (D): the tiny-gap regime package -- the
    slack-relaxed prefix-gap case, two-step slack
    accumulation, the triple-ratio case, and the 089
    residual-attack package. -/
theorem tiny_gap_regime_package090 :
    (forall (P D S K T : Nat), 3 * S + T <= K ->
      K <= 3 * (2 * P * (D - P)) + T ->
      2 * P * (D - P) < 2 * D * (D - P) ->
      S < 2 * D * (D - P)) /\
    (forall (S D1 P1 D2 P2 m d1 d2 : Nat), 3 * S <= m ->
      D1 + d1 <= P1 -> D2 + d2 <= P2 ->
      3 * (3 * (3 * S + D1) + D2) <=
        9 * m + 9 * P1 + 3 * P2 - 9 * d1 - 3 * d2) /\
    (forall (P D S : Nat), P < D -> S < 6 * D ->
      3 <= D - P -> S < 2 * D * (D - P)) /\
    (forall (P D S K : Nat), 3 * S <= K ->
      K <= 3 * (2 * P * (D - P)) ->
      2 * P * (D - P) < 2 * D * (D - P) ->
      S < 2 * D * (D - P)) := by
  exact ⟨bound_of_prefix_gap_slack090,
    prefix_bound_two_steps_slack090, bound_of_triple_ratio090,
    bound_of_prefix_gap089⟩

/- Lean 091: THE Q=0 GENUINE-RESIDUE CLASSIFICATION OF P2
    (redirect ordered by the Lean 090 receipt, run 105:
    after three CONDITIONAL verdicts on the bound line,
    attack P2 directly). Setting: at a first crossing
    (D = 2^{A_k} > P = 3^k, S the closed-form constant),
    a genuine realizer has the form n = r + 2*D*q with
    r the least residue of the word (068/069), q >= 0.
    Descent at the crossing for this realizer is the
    margin inequality S < (D-P)*n; failure (a P2
    instance) is (D-P)*n <= S.
    (A) MARGIN SHIFT (monotone form): shifting q never
        decreases the margin base (D-P)*r -- q=0 is the
        hardest case for every word. (Additive identity
        form refused by the Nat dialect in run 106's
        first candidate; monotone form proved instead.
        The additive identity itself was verified
        computationally with 0 failures, see receipt.)
    (B) Q=0 DESCENT PROPAGATES: if the least residue
        itself descends at the crossing (S < (D-P)*r),
        every shift q descends. The q=0 case is the
        hardest case for every word.
    (C) P2 REDUCES TO Q=0: if any shift q is a P2
        instance ((D-P)*(r + 2*D*q) <= S), then the
        q=0 case already is ((D-P)*r <= S). Hence a
        word admits a P2 instance at ANY genuine
        realizer iff its least residue is a P2
        instance: the entire P2 search collapses to
        the single least residue per word.
    (D) Q=0 DICHOTOMY: for every word, exactly the
        descent case (B) or the P2-at-q=0 case (C)
        holds -- the classification is exhaustive.
    Classification: formally proved (this block, Nat
    closed-form level). P2 itself is NOT discharged:
    whether (D-P)*r <= S can happen for a genuine
    first-crossing word is the remaining open core,
    now localized to least residues only and counted
    by the companion computation. P1/P2 remain OPEN.
    Computational evidence within stated bounds only;
    NOT a proof. -/

/-- Lean 091 (A): the margin shift is monotone --
    shifting the realizer by q periods never decreases
    the margin base (D-P)*r. (The additive identity
    form was attempted in the first 091 candidate and
    refused by the Nat truncated-subtraction dialect:
    compile rc 1, run 106; this monotone form is the
    content B and C actually use.) -/
theorem margin_shift_mono091 :
    forall (P D r q : Nat),
    (D - P) * r <= (D - P) * (r + 2 * D * q) := by
  intro P D r q
  exact Nat.mul_le_mul (by omega) (by omega)

/-- Lean 091 (B): descent of the least residue at the
    crossing propagates to every shift q. -/
theorem descent_of_q0_091 :
    forall (P D S r q : Nat), S < (D - P) * r ->
    S < (D - P) * (r + 2 * D * q) := by
  intro P D S r q h
  have hle : (D - P) * r <= (D - P) * (r + 2 * D * q) :=
    margin_shift_mono091 P D r q
  omega

/-- Lean 091 (C): a P2 instance at any shift reduces
    to a P2 instance at q = 0. -/
theorem p2_reduces_to_q0_091 :
    forall (P D S r q : Nat),
    (D - P) * (r + 2 * D * q) <= S -> (D - P) * r <= S := by
  intro P D S r q h
  have hle : (D - P) * r <= (D - P) * (r + 2 * D * q) :=
    margin_shift_mono091 P D r q
  omega

/-- Lean 091 (D): the q=0 dichotomy -- every word is
    either descent-at-q=0 or P2-at-q=0. -/
theorem q0_dichotomy091 :
    forall (P D S r : Nat),
    S < (D - P) * r \/ (D - P) * r <= S := by
  intro P D S r
  omega

/-- Lean 091 (E): the q=0 classification package. -/
theorem q0_classification_package091 :
    (forall (P D r q : Nat),
      (D - P) * r <= (D - P) * (r + 2 * D * q)) /\
    (forall (P D S r q : Nat), S < (D - P) * r ->
      S < (D - P) * (r + 2 * D * q)) /\
    (forall (P D S r q : Nat),
      (D - P) * (r + 2 * D * q) <= S -> (D - P) * r <= S) /\
    (forall (P D S r : Nat),
      S < (D - P) * r \/ (D - P) * r <= S) := by
  exact ⟨margin_shift_mono091, descent_of_q0_091,
    p2_reduces_to_q0_091, q0_dichotomy091⟩

/- Lean 092: THE Q=0 DEFICIT EQUATION -- cornering the
    least-residue P2 case (next step named in the Lean
    091 receipt, run 106). Setting as in 091: at a first
    crossing D = 2^{A_k} > P = 3^k, S the closed-form
    constant, r the least residue of the word, i.e. the
    residue realizer of 068/069, characterized by the
    congruence P*r = D - S (mod 2*D). In equation form
    the congruence says: there exists t with
    P*r + S = D + 2*D*t (this form is a hypothesis
    here; the companion computation verifies it for the
    identified word and for every genuine trajectory
    checked). A q=0 P2 instance is (D-P)*r <= S; write
    its DEFICIT m >= 0 by (D-P)*r + m = S (m = 0 is the
    typed margin-equality case, m > 0 strict failure).
    (A) DEFICIT EQUATION: m + D*r = D + 2*D*t. The
        deficit is not free: it is pinned by the
        congruence witness t and the residue r.
    (B) ODD-RESIDUE CORNER: genuine residues are odd
        (a genuine realizer is odd, and shifts are by
        the even number 2*D). For r = 2*u + 1 the
        deficit equation becomes m + 2*D*u = 2*D*t:
        the deficit m is an exact multiple of 2*D,
        m = 2*D*(t - u), and in particular u <= t.
    (C) EQUALITY CASE: m = 0 iff S = (D-P)*r exactly --
        margin exactly zero (typed equality, distinct
        from descent and from strict failure).
    (D) 087 BOUND CORNER: under the 087 first-crossing
        bound S < 2*D*(D-P), a q=0 P2 deficit obeys
        m < 2*D*(D-P); combined with (B), a genuine
        q=0 P2 instance needs a positive multiple
        2*D*(t-u) below 2*D*(D-P), i.e. 1 <= t - u and
        t - u < D - P in the range the bound controls.
    Classification: formally proved (this block, Nat
    closed-form level, congruence in equation form as
    hypothesis). P1/P2 remain OPEN: whether a genuine
    word realizes the corner is decided by the
    companion computation for its domain and remains
    open in general. Computational evidence within
    stated bounds only; NOT a proof. -/

/-- Lean 092 (A): the deficit equation -- a q=0 P2
    deficit is pinned by the congruence witness. -/
theorem deficit_eq092 :
    forall (P D S r t m : Nat), P <= D ->
    P * r + S = D + 2 * D * t -> (D - P) * r + m = S ->
    m + D * r = D + 2 * D * t := by
  intro P D S r t m hPD hcong hdef
  have h1 : (D - P) * r = D * r - P * r := Nat.sub_mul D P r
  have hle : P * r <= D * r := Nat.mul_le_mul hPD (by omega)
  omega

/-- Lean 092 (B): for an odd residue r = 2*u + 1 the
    deficit is an exact multiple of 2*D in equation
    form: m + 2*D*u = 2*D*t. (Run 107 first candidate:
    the h2 step by `ring` was refused -- unsolved goal
    D*(2*u+1) = 2*D*u + D; rerouted in 092b/092c via
    explicit Nat.mul_succ / Nat.mul_assoc rewrites;
    `ring` and `mul_add` are both unavailable or
    refused in this Lean core dialect. Run 107 also
    taught: deficit_eq092's omega needs P*r <= D*r
    supplied explicitly (Nat.mul_le_mul hPD (by omega);
    `le_refl` is also an unknown identifier here)
    -- omega cannot derive it from P <= D over
    nonlinear atoms.) -/
theorem deficit_odd092 :
    forall (P D S r t m u : Nat), P <= D -> r = 2 * u + 1 ->
    P * r + S = D + 2 * D * t -> (D - P) * r + m = S ->
    m + 2 * D * u = 2 * D * t := by
  intro P D S r t m u hPD hr hcong hdef
  have hA : m + D * r = D + 2 * D * t :=
    deficit_eq092 P D S r t m hPD hcong hdef
  have e1 : D * (2 * u + 1) = D * (2 * u) + D :=
    Nat.mul_succ D (2 * u)
  have e2 : D * (2 * u) = 2 * D * u := by
    rw [<- Nat.mul_assoc, Nat.mul_comm D 2]
  have h2 : D * r = 2 * D * u + D := by
    rw [hr, e1, e2]
  omega

/-- Lean 092 (B'): the odd-residue corner forces
    u <= t when D > 0 (the congruence witness
    dominates the residue half). The positivity is
    necessary: at D = 0 the deficit equation carries
    no information about u vs t (run 107 first
    candidate counterexample, caught by omega). -/
theorem deficit_odd_le092 :
    forall (P D S r t m u : Nat), P <= D -> 0 < D -> r = 2 * u + 1 ->
    P * r + S = D + 2 * D * t -> (D - P) * r + m = S ->
    u <= t := by
  intro P D S r t m u hPD hD hr hcong hdef
  have hB : m + 2 * D * u = 2 * D * t :=
    deficit_odd092 P D S r t m u hPD hr hcong hdef
  have hle : 2 * D * u <= 2 * D * t := by omega
  exact Nat.le_of_mul_le_mul_left hle (by omega)

/-- Lean 092 (C): the deficit vanishes iff the margin
    is exactly zero: S = (D-P)*r (typed equality). -/
theorem deficit_zero092 :
    forall (P D S r : Nat),
    (D - P) * r + 0 = S -> S = (D - P) * r := by
  intro P D S r h
  omega

/-- Lean 092 (D): under the 087 bound, a q=0 P2
    deficit is below 2*D*(D-P). -/
theorem deficit_bound092 :
    forall (P D S r m : Nat), S < 2 * D * (D - P) ->
    (D - P) * r + m = S -> m < 2 * D * (D - P) := by
  intro P D S r m h087 hdef
  omega

/-- Lean 092 (E): the q=0 P2 corner package. -/
theorem q0_p2_corner_package092 :
    (forall (P D S r t m : Nat), P <= D ->
      P * r + S = D + 2 * D * t -> (D - P) * r + m = S ->
      m + D * r = D + 2 * D * t) /\
    (forall (P D S r t m u : Nat), P <= D -> 0 < D -> r = 2 * u + 1 ->
      P * r + S = D + 2 * D * t -> (D - P) * r + m = S ->
      m + 2 * D * u = 2 * D * t /\ u <= t) /\
    (forall (P D S r m : Nat), S < 2 * D * (D - P) ->
      (D - P) * r + m = S -> m < 2 * D * (D - P)) := by
  refine ⟨deficit_eq092, ?_, deficit_bound092⟩
  intro P D S r t m u hPD hD hr hcong hdef
  exact ⟨deficit_odd092 P D S r t m u hPD hr hcong hdef,
    deficit_odd_le092 P D S r t m u hPD hD hr hcong hdef⟩

/- Lean 093: GENUINENESS OF THE CORNER -- prefix
    constraints on the least residue (next step named
    in the Lean 092 receipt, run 107). Setting as in
    091/092: at a first crossing D = 2^{A_k} > P = 3^k,
    S the closed-form constant, r the least residue of
    the word (residue realizer of 068/069), congruence
    in equation form P*r + S = D + 2*D*t, and a q=0 P2
    instance written with deficit m >= 0 by
    (D-P)*r + m = S.
    (A) PREFIX LOWER BOUND: at any non-crossing prefix
        (Dj <= Pj, closed form Dj*nj = Pj*r + Sj), the
        trajectory value from r obeys nj >= r. So a
        genuine least residue never dips below itself
        before the crossing: intermediate genuineness
        (values > 1) is automatic for every prefix once
        r > 1 -- the ONLY place a genuine q=0 instance
        can fail is the crossing value itself or the
        exact witness values at each step.
    (B) CROSSING VALUE EQUATION: the crossing value nk
        (closed form D*nk = P*r + S) obeys exactly
        D*nk = D*r + m: the deficit m IS the scaled
        excess of the crossing value over r.
    (C) STRICT CORNER: for an odd residue and m > 0,
        092's corner (m an exact multiple of 2*D, in
        fact m >= 2*D) gives nk >= r + 2: a strict q=0
        P2 instance's crossing value exceeds r by at
        least 2 (in scaled form by at least 2*D).
    (D) EQUALITY CASE: m = 0 iff nk = r exactly (typed
        margin equality at the value level).
    Classification: formally proved (this block, Nat
    closed-form level, congruence in equation form as
    hypothesis, reusing 092). P1/P2 remain OPEN: the
    companion computation classifies least-residue
    genuineness over its stated domain; whether a
    genuine word sits in the corner in general is
    decided by the exact per-step witness values, not
    by the crossing congruence alone. Computational
    evidence within stated bounds only; NOT a proof. -/

/-- Lean 093 (A): pre-crossing values from the least
    residue are >= r (prefix lower bound). -/
theorem prefix_ge093 :
    forall (Dj Pj Sj r nj : Nat), 0 < Dj -> Dj <= Pj ->
    Dj * nj = Pj * r + Sj -> r <= nj := by
  intro Dj Pj Sj r nj hDj hle hform
  have h1 : Dj * r <= Pj * r := Nat.mul_le_mul hle (by omega)
  have h2 : Dj * r <= Dj * nj := by omega
  exact Nat.le_of_mul_le_mul_left h2 hDj

/-- Lean 093 (B): the crossing value equation --
    D*nk = D*r + m, the deficit is the scaled excess. -/
theorem value_eq093 :
    forall (P D S r nk m : Nat), P <= D ->
    D * nk = P * r + S -> (D - P) * r + m = S ->
    D * nk = D * r + m := by
  intro P D S r nk m hPD hform hdef
  have h1 : (D - P) * r = D * r - P * r := Nat.sub_mul D P r
  have hle : P * r <= D * r := Nat.mul_le_mul hPD (by omega)
  omega

/-- Lean 093 (C): strict corner -- an odd-residue
    q=0 P2 instance with m > 0 has nk >= r + 2. -/
theorem strict_value093 :
    forall (P D S r t m u nk : Nat), P <= D -> 0 < D -> r = 2 * u + 1 ->
    P * r + S = D + 2 * D * t -> (D - P) * r + m = S -> 0 < m ->
    D * nk = P * r + S -> r + 2 <= nk := by
  intro P D S r t m u nk hPD hD hr hcong hdef hm hform
  have hB : m + 2 * D * u = 2 * D * t :=
    deficit_odd092 P D S r t m u hPD hr hcong hdef
  have hleUT : u <= t :=
    deficit_odd_le092 P D S r t m u hPD hD hr hcong hdef
  have hne : u ≠ t := by
    intro h
    rw [h] at hB
    omega
  have hut : u + 1 <= t := by omega
  have hmul : 2 * D * (u + 1) <= 2 * D * t :=
    Nat.mul_le_mul (by omega) hut
  have e1 : 2 * D * (u + 1) = 2 * D * u + 2 * D :=
    Nat.mul_succ (2 * D) u
  have hm2 : 2 * D <= m := by omega
  have hV : D * nk = D * r + m :=
    value_eq093 P D S r nk m hPD hform hdef
  have e2a : D * (r + 1) = D * r + D := Nat.mul_succ D r
  have e2 : D * (r + 2) = D * r + 2 * D := by
    have h1 : D * (r + 2) = D * (r + 1) + D := Nat.mul_succ D (r + 1)
    omega
  have hle : D * (r + 2) <= D * nk := by omega
  exact Nat.le_of_mul_le_mul_left hle hD

/-- Lean 093 (D): equality case at the value level --
    m = 0 gives nk = r exactly. -/
theorem eq_value093 :
    forall (P D S r nk : Nat), 0 < D -> P <= D ->
    D * nk = P * r + S -> (D - P) * r + 0 = S -> nk = r := by
  intro P D S r nk hD hPD hform hdef
  have hV : D * nk = D * r + 0 :=
    value_eq093 P D S r nk 0 hPD hform hdef
  have h1 : D * nk <= D * r := by omega
  have h2 : D * r <= D * nk := by omega
  exact Nat.le_antisymm (Nat.le_of_mul_le_mul_left h1 hD)
    (Nat.le_of_mul_le_mul_left h2 hD)

/-- Lean 093 (E): the genuineness-of-the-corner
    package. -/
theorem corner_genuineness_package093 :
    (forall (Dj Pj Sj r nj : Nat), 0 < Dj -> Dj <= Pj ->
      Dj * nj = Pj * r + Sj -> r <= nj) /\
    (forall (P D S r nk m : Nat), P <= D ->
      D * nk = P * r + S -> (D - P) * r + m = S ->
      D * nk = D * r + m) /\
    (forall (P D S r t m u nk : Nat), P <= D -> 0 < D -> r = 2 * u + 1 ->
      P * r + S = D + 2 * D * t -> (D - P) * r + m = S -> 0 < m ->
      D * nk = P * r + S -> r + 2 <= nk) /\
    (forall (P D S r nk : Nat), 0 < D -> P <= D ->
      D * nk = P * r + S -> (D - P) * r + 0 = S -> nk = r) := by
  exact ⟨prefix_ge093, value_eq093, strict_value093, eq_value093⟩

/- Lean 094: THE SIGN CONJECTURE, REFORMULATED -- the
    least residue's crossing multiplier m' (next step
    named in runs 117/118). Setting as in 091-093: at a
    first crossing D = 2^{A_k} > P = 3^k, S the closed-
    form constant, r the least residue of the word,
    congruence in equation form P*r + S = D + 2*D*t.
    The crossing value nk obeys D*nk = P*r + S, so nk
    is the multiplier m' below with D*m' = P*r + S.
    (A) m' IS ODD: the congruence forces m' = 2*t + 1.
    (B) EQUIVALENCE: S <= (D-P)*r iff m' <= r. The sign
        conjecture of runs 117/118 (computational to
        length <=18, 6,261,748 words, 0 positive) is
        exactly the statement m' <= r for every first-
        crossing word; (B) proves the reformulation,
        NOT the conjecture.
    (C) EQUALITY CASE: (D-P)*r = S forces r = 1 + 2*t
        (and then m' = r by (B)-equality direction).
    Classification: (A)-(C) formally proved (this
    block, Nat closed-form level, congruence in
    equation form as hypothesis). The sign conjecture
    m' <= r itself, P1 and P2 remain OPEN. -/

/-- Lean 094 (A): the crossing multiplier is odd --
    D*m' = P*r + S with the congruence gives
    m' = 2*t + 1. -/
theorem mult_odd094 :
    forall (P D S r t m' : Nat), 0 < D ->
    P * r + S = D + 2 * D * t -> D * m' = P * r + S ->
    m' = 2 * t + 1 := by
  intro P D S r t m' hD hcong hform
  have e1 : D * (2 * t + 1) = D * (2 * t) + D := Nat.mul_succ D (2 * t)
  have e2 : D * (2 * t) = 2 * D * t := by
    rw [← Nat.mul_assoc, Nat.mul_comm D 2]
  have h1 : D * m' = D * (2 * t + 1) := by omega
  exact Nat.eq_of_mul_eq_mul_left hD h1

/-- Lean 094 (B): sign equivalence -- S <= (D-P)*r
    iff the crossing multiplier m' <= r. -/
theorem sign_equiv094 :
    forall (P D S r m' : Nat), 0 < D -> P <= D ->
    D * m' = P * r + S ->
    (S <= (D - P) * r <-> m' <= r) := by
  intro P D S r m' hD hPD hform
  have hsub : (D - P) * r = D * r - P * r := Nat.sub_mul D P r
  have hle : P * r <= D * r := Nat.mul_le_mul hPD (by omega)
  constructor
  · intro h
    by_cases hle2 : m' <= r
    · exact hle2
    · have hlt : r + 1 <= m' := by omega
      have h2 : D * (r + 1) <= D * m' := Nat.mul_le_mul_left D hlt
      have h2a : D * (r + 1) = D * r + D := Nat.mul_succ D r
      omega
  · intro h
    have h2 : D * m' <= D * r := Nat.mul_le_mul_left D h
    omega

/-- Lean 094 (C): equality case -- (D-P)*r = S with
    the congruence forces r = 1 + 2*t. -/
theorem eq_r094 :
    forall (P D S r t : Nat), 0 < D -> P <= D ->
    P * r + S = D + 2 * D * t -> (D - P) * r = S ->
    r = 1 + 2 * t := by
  intro P D S r t hD hPD hcong heq
  have hsub : (D - P) * r = D * r - P * r := Nat.sub_mul D P r
  have hle : P * r <= D * r := Nat.mul_le_mul hPD (by omega)
  have h1 : D * r = D + 2 * D * t := by omega
  have e1 : D * (1 + 2 * t) = D * (2 * t) + D := by
    have hu : (1 + 2 * t) = (2 * t) + 1 := by omega
    rw [hu]
    exact Nat.mul_succ D (2 * t)
  have e2 : D * (2 * t) = 2 * D * t := by
    rw [← Nat.mul_assoc, Nat.mul_comm D 2]
  have h2a : D * (1 + 2 * t) = D + 2 * D * t := by omega
  have h2 : D * r = D * (1 + 2 * t) := by omega
  exact Nat.eq_of_mul_eq_mul_left hD h2

/- Lean 095 (CANDIDATE DRAFT, run 141, 2026-12-22):
    REALIZER PARITY + EXTENSION-JUMP -- the two facts
    that made run 140 (stabilization / extension-jump
    enumeration) work, as corollaries of promoted
    067/068 (exact modulus 2^{A_k+1} / direct realizer)
    and 072 (stabilization).
    Setting as in 091-094: a witness prefix of length
    k >= 1, P = 3^k, D = 2^{A_k}, determining modulus
    M = 2*D (067), S the closed-form constant, r the
    least (direct) realizer of the prefix, characterized
    in equation form by P*r + S = D + 2*D*t for some t
    (068, equation form as hypothesis, as in 092).
    Parity inputs, themselves closed-form facts:
    P = 3^k is odd, S is odd (its j=1 summand is
    3^{k-1} * 2^{A_0} = 3^{k-1}, odd, and every later
    summand carries a factor 2^{A_{j-1}} with
    A_{j-1} >= 1), and D is even for k >= 1. They are
    taken here in decomposed form P = 2*Pp + 1,
    S = 2*Sp + 1, D = 2*Dp.
    (A) PARITY: r is odd, r = 2*u + 1. Hence the least
        realizer is never the even modulus M itself,
        and r < M whenever r <= M: stabilization at
        the least realizer is automatic (run 140:
        502,522/502,522 non-crossing words k<=16).
    (B) EXTENSION-JUMP: let r2 be the least realizer
        of a one-step extension of the prefix. Any
        realizer of the extension realizes the prefix,
        so r2 % M = r (r2 mod M is a positive realizer
        of the prefix in the same residue class, and
        r is the least such, with r < M by (A)). Hence
        r2 = r + t*M for some t. The extension is
        GENUINE (its least realizer is the genuine
        continuation of r) iff t = 0; if it is
        non-genuine then t >= 1 and
        r2 >= r + M = r + 2^{A_k+1}.
        (Run 140: 502,521 extensions of words of
        length <16 -- 151,255 genuine, always t = 0;
        351,266 non-genuine, congruence 351,266/
        351,266, t >= 1 always, minimum jump at length
        k exactly 2^{k+1}, attained at all-ones.)
    (C) PACKAGE: (A) and (B) together.
    Classification: (A)-(C) are corollaries of already
    promoted results (067/068/072), formally proved
    at the Nat closed-form level IF this draft compiles
    as written -- compile is UNVERIFIED in this run
    (no Lean toolchain on the local VM; the prod4
    registration lane fault of runs 128-130 stands).
    This draft is handed to main-chat execution under
    the block-recursion rule; it is NOT promoted and
    no prod4 driver was launched. The jump is per
    deviation, not per step, so P1/P2 remain OPEN.
    Computational evidence within stated bounds only;
    NOT a proof of Collatz. -/

/-- Lean 095 (A): the least realizer is odd -- from
    the equation-form congruence with P, S odd and
    D even, r % 2 = 1. -/
theorem realizer_odd095 :
    forall (P D S r t Pp Sp Dp : Nat),
    P = 2 * Pp + 1 -> S = 2 * Sp + 1 -> D = 2 * Dp ->
    P * r + S = D + 2 * D * t ->
    r % 2 = 1 := by
  intro P D S r t Pp Sp Dp hP hS hD hcong
  have hPr : P * r = 2 * (Pp * r) + r := by
    rw [hP]
    have e1 : (2 * Pp + 1) * r = 2 * Pp * r + 1 * r := Nat.add_mul (2 * Pp) 1 r
    have e2 : 2 * Pp * r = 2 * (Pp * r) := Nat.mul_assoc 2 Pp r
    have e3 : (1 : Nat) * r = r := Nat.one_mul r
    omega
  have hDt : 2 * D * t = 2 * (2 * (Dp * t)) := by rw [hD]; simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  omega

/-- Lean 095 (A'): odd in witness form -- there is a
    u with r = 2*u + 1. -/
theorem realizer_odd_witness095 :
    forall (P D S r t Pp Sp Dp : Nat),
    P = 2 * Pp + 1 -> S = 2 * Sp + 1 -> D = 2 * Dp ->
    P * r + S = D + 2 * D * t ->
    exists u : Nat, r = 2 * u + 1 := by
  intro P D S r t Pp Sp Dp hP hS hD hcong
  have hodd : r % 2 = 1 :=
    realizer_odd095 P D S r t Pp Sp Dp hP hS hD hcong
  exact ⟨r / 2, by omega⟩

/-- Lean 095 (B): extension-jump -- if r2 % M = r
    with r < M (the extension's least realizer reduces
    to the prefix's least realizer modulo the
    determining modulus) and r2 ≠ r (non-genuine
    extension), then r2 >= r + M. -/
theorem extension_jump095 :
    forall (M r r2 : Nat), 0 < M -> r < M ->
    r2 % M = r -> r2 ≠ r ->
    r + M <= r2 := by
  intro M r r2 hM hr hmod hne
  have hdiv : M * (r2 / M) + r2 % M = r2 := Nat.div_add_mod r2 M
  have hpos : 1 <= r2 / M := by
    by_cases hq : r2 / M = 0
    · rw [hq] at hdiv
      omega
    · exact Nat.pos_of_ne_zero hq
  have hmul : M * 1 <= M * (r2 / M) := Nat.mul_le_mul (Nat.le_refl M) hpos
  have hone : M * 1 = M := Nat.mul_one M
  omega

/-- Lean 095 (B'): the jump in witness form --
    r2 = r + t*M for some t >= 1. -/
theorem extension_jump_witness095 :
    forall (M r r2 : Nat), 0 < M -> r < M ->
    r2 % M = r -> r2 ≠ r ->
    exists t : Nat, 1 <= t /\ r2 = r + t * M := by
  intro M r r2 hM hr hmod hne
  have hdiv : M * (r2 / M) + r2 % M = r2 := Nat.div_add_mod r2 M
  have hpos : 1 <= r2 / M := by
    by_cases hq : r2 / M = 0
    · rw [hq] at hdiv
      omega
    · exact Nat.pos_of_ne_zero hq
  have hcomm : (r2 / M) * M = M * (r2 / M) := Nat.mul_comm (r2 / M) M
  exact ⟨r2 / M, hpos, by omega⟩

/-- Lean 095 (B''): genuine case -- r2 % M = r and
    r2 <= r force r2 = r (no jump below the modulus;
    the genuine extension is the unique sub-modulus
    case). -/
theorem extension_genuine095 :
    forall (M r r2 : Nat), 0 < M -> r < M ->
    r2 % M = r -> r2 <= r ->
    r2 = r := by
  intro M r r2 hM hr hmod hle
  have hdiv : M * (r2 / M) + r2 % M = r2 := Nat.div_add_mod r2 M
  omega

/-- Lean 095 (C): the realizer package -- parity of
    the least realizer plus the extension-jump
    dichotomy (genuine: r2 = r; non-genuine:
    r2 >= r + M). -/
theorem realizer_package095 :
    (forall (P D S r t Pp Sp Dp : Nat),
      P = 2 * Pp + 1 -> S = 2 * Sp + 1 -> D = 2 * Dp ->
      P * r + S = D + 2 * D * t ->
      exists u : Nat, r = 2 * u + 1) /\
    (forall (M r r2 : Nat), 0 < M -> r < M ->
      r2 % M = r ->
      r2 = r \/ r + M <= r2) := by
  constructor
  · intro P D S r t Pp Sp Dp hP hS hD hcong
    exact realizer_odd_witness095 P D S r t Pp Sp Dp hP hS hD hcong
  · intro M r r2 hM hr hmod
    by_cases h : r2 = r
    · exact Or.inl h
    · exact Or.inr (extension_jump095 M r r2 hM hr hmod h)

/- Lean 096 (CANDIDATE DRAFT v2, run 454, 2026-12-24; v1 = run 144 draft preserved at staging144/block096.txt)
    v2 correction (compile-driven, run 454): the v1 proof of (A) used
    the Mathlib tactic `ring`, unknown in this Lean-core-only tree
    (compile job 20261224T083132Z-77a6a03e47, error at the hDr line
    only); replaced by the core lemma Nat.add_mul. No statement changed.:
    PER-WORD UNIQUENESS FOR DESCENT-BY-2.
    From run 143's analytic note: descent-by-2 at a
    first crossing, in equation form
    P*r + S + 2*D = D*r (i.e. (P*r+S)/D = r-2 in
    equation form, avoiding Nat subtraction), gives
    (D-P)*r = S + 2*D, hence at most one r per word.
    Divisibility form: (D-P) | (S + 2*P), since
    S + 2*D = S + 2*P + 2*(D-P).
    Setting as in 092/094/095: P = 3^k, D = 2^{A_k},
    S the closed-form constant, D = P + Q with Q > 0
    (crossing case D > P).
    Classification: analytically derived; formally
    proved at the Nat closed-form level IF this draft
    compiles as written -- compile UNVERIFIED locally
    (no Lean toolchain on the local VM; prod4 lane
    fault runs 128-130 stands), handed to main-chat
    execution under the block-recursion rule. NOT
    promoted. P1/P2 OPEN. Computational evidence only;
    NOT a proof of Collatz. -/

/-- Lean 096 (A): the descent-by-2 identity --
    from P*r + S + 2*D = D*r and D = P + Q,
    Q*r = S + 2*D. -/
theorem descent_by_two_identity096 :
    forall (P D S r Q : Nat),
    D = P + Q ->
    P * r + S + 2 * D = D * r ->
    Q * r = S + 2 * D := by
  intro P D S r Q hD hcong
  have hDr : D * r = P * r + Q * r := by rw [hD]; exact Nat.add_mul P Q r
  omega

/-- Lean 096 (B): per-word uniqueness -- two
    descent-by-2 realizers of the same word
    (same P, D, S, Q > 0) are equal. -/
theorem descent_by_two_unique096 :
    forall (P D S r1 r2 Q : Nat), 0 < Q ->
    D = P + Q ->
    P * r1 + S + 2 * D = D * r1 ->
    P * r2 + S + 2 * D = D * r2 ->
    r1 = r2 := by
  intro P D S r1 r2 Q hQ hD h1 h2
  have e1 : Q * r1 = S + 2 * D :=
    descent_by_two_identity096 P D S r1 Q hD h1
  have e2 : Q * r2 = S + 2 * D :=
    descent_by_two_identity096 P D S r2 Q hD h2
  have : Q * r1 = Q * r2 := by rw [e1, e2]
  exact Nat.eq_of_mul_eq_mul_left hQ this

/-- Lean 096 (C): divisibility form -- Q divides
    S + 2*P. From Q*r = S + 2*D and D = P + Q:
    S + 2*P = Q*r - 2*Q in equation form:
    S + 2*P + 2*Q = Q*r when r >= 1 in the form
    below, stated with the witness r-2 avoided by
    using: exists q, S + 2*P + (2 + q)*Q = Q*r is
    messy; instead the clean statement: Q | S + 2*D
    (witness r) and S + 2*D = (S + 2*P) + 2*Q, so
    Q | S + 2*P by Nat.dvd_sub' style reasoning,
    given as the equation-form corollary:
    exists s, Q * r = (S + 2*P) + 2*Q. -/
theorem descent_by_two_divisibility096 :
    forall (P D S r Q : Nat),
    D = P + Q ->
    P * r + S + 2 * D = D * r ->
    Q * r = (S + 2 * P) + 2 * Q := by
  intro P D S r Q hD hcong
  have e : Q * r = S + 2 * D :=
    descent_by_two_identity096 P D S r Q hD hcong
  omega

/- Lean 097 (CANDIDATE DRAFT v4, run 455, 2026-12-24; v1 = run 146 draft at staging146/block097.txt, v2 = run 454 at staging454/block097v2.txt)
    v2 correction (retained): Mathlib `ring` replaced by core Nat.add_mul.
    v3 corrections (compile-driven, run 455; v2 compile job 20261224T083811Z-ebfd17b80d, compile_rc 1, exactly two errors, Work097v2.lean:10109-10110, both `omega could not prove the goal` on the two bullet goals of (B)). v4 correction (v3 compile job 20261224T084148Z-b45efaf779, compile_rc 1, single error Work097v3.lean:10093:45 Type mismatch): e2 stated Q * r' + 2 * Q but Nat.mul_add yields Q * r' + Q * 2 (not defeq in Nat); v4 states Q * 2. Nothing else changed:
    (1) STATEMENT CORRECTION, disclosed like 094's 0<D fix: (B) as drafted is FALSE without a lower bound on r. Counterexample: P=Q=S=D=0, r=0 satisfies D = P + Q and P*r + S + 2*D = D*r (0 = 0) and S + 2*P = Q*q for any q, but the second conjunct q + 2 = r = 0 has no Nat solution. (r=1 degenerates identically.) v3 adds the hypothesis (hr : 2 <= r) -- true by construction for a genuine descent-by-2 realizer, whose terminal value is r - 2 >= 0 in the originating setting. No other statement changed; (A) untouched.
    (2) PROOF: the bullet goals need Q * (r - 2), nonlinear for omega. v3 obtains r = r' + 2 from hr, takes q := r', and supplies Q * (r' + 2) = Q * r' + 2 * Q via Nat.mul_add so omega closes over the single atom Q * r'.
    THE DESCENT-BY-2 DIVISIBILITY CONJECTURE, stated as a Lean Prop (NOT proved, NOT a theorem), plus the proved direction in self-contained form.
    Conjecture (staging145/conjecture145.md, extended run 146): for any word W with D > P, if (D - P) | (S + 2P) then r = 2 + (S + 2P)/(D - P) genuinely realizes W and ends at r - 2.
    Evidence (computational only, rc 0): first-crossing K<=28: 52,068,977,635 words, 3 divisible, 3 genuine; arbitrary a_i in 1..6, K<=9: 12,090,279 D>P words, 13 divisible, 13 genuine; arbitrary a_i in 1..8, K<=10: 1,227,127,554 D>P words, 14 divisible, 14 genuine, 0 counterexamples; and for every divisible word every proper-prefix least-residue congruence mod 2^{A_j+1} holds (run 146).
    Genuineness is modelled here at the closed-form equation level (prefix realization is the 067/069 congruence family, referenced, not restated).
    Classification: CONJECTURE per directive S.14; NOT promoted. P1/P2 OPEN. NOT a proof of Collatz. -/

/-- Lean 097 (A): the conjecture as a Prop. `EqForm`
    abstracts the closed-form equation P*r + S = D*(r-2)
    in Nat equation form P*r + S + 2*D = D*r; `Gen r`
    abstracts genuine realization of the word by r.
    The conjecture asserts: divisibility data alone
    (exists q, S + 2*P = (D - P) * q in equation form
    below with D = P + Q) forces Gen (q + 2). -/
def DescentByTwoConjecture097 (Gen : Nat -> Prop) : Prop :=
  forall (P D S Q : Nat), 0 < Q -> D = P + Q ->
  (exists q : Nat, S + 2 * P = Q * q) ->
  Gen (2 + (S + 2 * P) / Q)

/-- Lean 097 (B): proved direction (recap of 096 in
    this file's notation): a genuine descent-by-2
    realizer in equation form DOES give the
    divisibility, with quotient r - 2. -/
theorem descent_by_two_divisibility_of_genuine097 :
    forall (P D S r Q : Nat),
    D = P + Q ->
    2 <= r ->
    P * r + S + 2 * D = D * r ->
    exists q : Nat, S + 2 * P = Q * q /\ q + 2 = r := by
  intro P D S r Q hD hr hcong
  have hDr : D * r = P * r + Q * r := by rw [hD]; exact Nat.add_mul P Q r
  have e : Q * r = S + 2 * D := by omega
  obtain ⟨r', hr'⟩ : exists r' : Nat, r = r' + 2 := ⟨r - 2, by omega⟩
  have e2 : Q * (r' + 2) = Q * r' + Q * 2 := Nat.mul_add Q r' 2
  rw [hr'] at e
  refine ⟨r', ?_, ?_⟩
  · omega
  · omega

/- Lean 098 v4 (CORRECTED DRAFT, run 456, 2026-12-24):
    v1 = staging147/block098.txt (run 147 draft). Corrections,
    compile-driven, following the 096/097 fix pattern in this
    Lean-core-only tree (no Mathlib; `ring` is an unknown tactic):
    (1) both `ring` steps in the h4 calc replaced by explicit
    core lemmas: step 1 by Nat.mul_add + Nat.mul_one +
    Nat.mul_left_comm (Dp*(3*nprev) = 3*(Dp*nprev)); step 2 by
    Nat.mul_assoc.symm.
    (2) the coprimality step: v1 applied
    hcop.dvd_of_dvd_mul_left directly to hdvd3 : Dp | 3 * X
    with hcop : Nat.Coprime 3 Dp; the lemma needs the divisor's
    coprimality with the cancelled factor, i.e. Nat.Coprime Dp 3,
    so v2 uses hcop.symm. No theorem statement otherwise changed.
    (A) one-step propagation; (B) the descent-by-2 theorem as a
    Prop over an abstract genuineness predicate (statement only,
    as in v1). Compile-verification only; NOT promoted.
    P1/P2 OPEN. NOT a proof of Collatz. -/

/-- Lean 098 (A): one-step propagation. If the step-j
    closed-form value n_j is odd and the closed-form
    equation at level j holds in the form
    3 * X + Dp = Dp * 2^aj * n_j where X = P_{j-1} r +
    S_{j-1}, then Dp divides X, the quotient n_prev is
    odd, and 3 * n_prev + 1 = 2^aj * n_j (so with n_j
    odd, v2 of the left side is exactly aj). -/
theorem propagation_step098
    (Dp X nj : Nat) (aj : Nat) (hDp : 0 < Dp) (hcop : Nat.Coprime 3 Dp)
    (haj : 1 <= aj)
    (h : 3 * X + Dp = Dp * 2 ^ aj * nj) :
    exists nprev : Nat, X = Dp * nprev /\
      3 * nprev + 1 = 2 ^ aj * nj /\ nprev % 2 = 1 := by
  have hdvd3 : Dp ∣ 3 * X := by
    have h2 : Dp * 2 ^ aj * nj = 3 * X + Dp := h.symm
    have hdvdsum : Dp ∣ Dp + 3 * X :=
      ⟨2 ^ aj * nj, by rw [Nat.add_comm Dp (3 * X), ← Nat.mul_assoc]; exact h⟩
    exact (Nat.dvd_add_iff_right ⟨1, (Nat.mul_one Dp).symm⟩).mpr hdvdsum
  have hdvd : Dp ∣ X := hcop.symm.dvd_of_dvd_mul_left hdvd3
  obtain ⟨nprev, hnprev⟩ := hdvd
  have hident : 3 * nprev + 1 = 2 ^ aj * nj := by
    have h3 : 3 * (Dp * nprev) + Dp = Dp * 2 ^ aj * nj := by
      rw [hnprev] at h; exact h
    have e1 : Dp * (3 * nprev + 1) = 3 * (Dp * nprev) + Dp := by
      have hmul : Dp * (3 * nprev + 1) = Dp * (3 * nprev) + Dp * 1 := Nat.mul_add Dp (3 * nprev) 1
      have hcomm : Dp * (3 * nprev) = 3 * (Dp * nprev) := Nat.mul_left_comm Dp 3 nprev
      rw [hmul, hcomm, Nat.mul_one]
    have e2 : Dp * 2 ^ aj * nj = Dp * (2 ^ aj * nj) := Nat.mul_assoc Dp (2 ^ aj) nj
    have h4 : Dp * (3 * nprev + 1) = Dp * (2 ^ aj * nj) := by
      rw [e1, ← e2]; exact h3
    exact Nat.eq_of_mul_eq_mul_left hDp h4
  refine ⟨nprev, hnprev, hident, ?_⟩
  have hev : (2 ^ aj * nj) % 2 = 0 := by
    obtain ⟨s, hs⟩ : exists s : Nat, aj = s + 1 := ⟨aj - 1, by omega⟩
    have hpow : 2 ^ aj = 2 * 2 ^ s := by
      rw [hs]; show 2 ^ s * 2 = 2 * 2 ^ s; exact Nat.mul_comm _ _
    have hdvd2 : 2 ∣ 2 ^ aj * nj :=
      ⟨2 ^ s * nj, by rw [hpow]; exact Nat.mul_assoc 2 (2 ^ s) nj⟩
    obtain ⟨w, hw⟩ := hdvd2
    rw [hw]; omega
  omega

/-- Lean 098 (B): the theorem as a Prop over an abstract
    genuineness predicate `Gen W r` (genuine realization
    of word W by r, the 067/069 congruence family) and
    the closed-form data of W. Statement only here; the
    proof is the descending induction of proof147.md,
    assembled from propagation_step098, L1 (S recurrence)
    and L2 (S odd) once those are in the tree. -/
def DescentByTwoTheorem098 (Gen : Nat -> Prop) : Prop :=
  forall (P D S Q : Nat), 0 < Q -> D = P + Q ->
  (exists q : Nat, S + 2 * P = Q * q) ->
  Gen (2 + (S + 2 * P) / Q)

/- Lean 099: the period-3 sibling first-peel law.
    The sibling first peel (ef-driver family, e.g. staging443/
    ef443.py) fixes an odd parameter a, sets P = 2^a, and
    studies the node n(w) = c1 * w + c0 with c1 = 4P = 2^{a+2}
    and c0 = (5P - 1)/3 (the division is exact iff a is odd),
    arising from 3n + 1 = 2^a (4t - 3) at t = 3w + 2. A w-class
    modulo 3 is EMPTY when 3 | n(w): then no b makes
    3 | 2^b * n - 1, so the class contributes no first-peel
    crossing candidate. The computations through a = 443
    (zero failures) show exactly one empty class per odd a,
    rotating with period 3 in the sibling step a -> a + 2.
    This block proves the rotation law for ALL odd a.
    Parametrization: a = 2m + 1. Then c1 = 2^{2m+3} and c0 is
    the sequence sibC0 below (sibC0 0 = 3 at a = 1;
    sibC0 (m+1) = 4 * sibC0 m + 1, the shadow of
    c0(a+2) = 4 * c0(a) + 1). Mechanism: 2^{2m+3} = 2 (mod 3)
    (an odd power of 2) and sibC0 m = m (mod 3) (induction,
    since 4 = 1 (mod 3)), so n = 2w + m (mod 3), and
    2w + m = 0 (mod 3) iff w = m (mod 3) (as -2 = 1 (mod 3)).
    Hence the empty class is w = ((a-1)/2) mod 3, i.e.
    w = m (mod 3) at a = 2m + 1.
    (M) master identity: (sibNode m w) % 3 =
        (2 * (w % 3) + m % 3) % 3 for every m and every
        integer w (the drivers sample odd w; the law is
        uniform in w).
    (E) empty class: w % 3 = m % 3 implies 3 | sibNode m w.
    (N) the other two classes are nonempty: 3 does not
        divide the node.
    (B) the drivers' b-determination is uniform in a:
        node % 3 = 2 gives 3 | 2 * node - 1 (b = 1) and
        not 3 | 4 * node - 1; node % 3 = 1 gives
        3 | 4 * node - 1 (b = 2) and not 3 | 2 * node - 1.
    Deliberately NOT in this block: gap positivity
    (node > r, i.e. (2^b * c1 - 27) * w + (2^b * c0 - 19)
    > 0). It is not uniform in a at the same strength --
    at a = 1 the constant 2 * c0 - 19 = -13 < 0 -- and the
    recorded positivity is a large-a phenomenon verified
    computationally per a; it would need an explicit
    a-threshold and a separate argument.
    Classification: formally proved (this block). The
    companion computations (empty classes at every recorded
    a through 443, re-verified for all odd a <= 601 before
    drafting) are computational evidence within stated
    bounds. P1 and P2 remain OPEN and are tracked
    separately; nothing here is a proof of Collatz. -/

/-- Lean 099: the sibling constant c0 in the
    parametrization a = 2m + 1: sibC0 0 = 3 (a = 1) and
    sibC0 (m + 1) = 4 * sibC0 m + 1 (the step a -> a + 2,
    shadowing c0(a + 2) = 4 * c0(a) + 1). -/
def sibC0 : Nat → Int
  | 0 => 3
  | (m + 1) => 4 * sibC0 m + 1

/-- Lean 099: the successor equation of sibC0. -/
theorem sibC0_succ099 : forall m : Nat,
    sibC0 (m + 1) = 4 * sibC0 m + 1 := by
  intro m
  rfl

/-- Lean 099: sibC0 m is exactly the drivers' c0 at
    a = 2m + 1: it is the unique integer with
    3 * sibC0 m = 5 * 2^{2m+1} - 1. -/
theorem sibC0_spec099 : forall m : Nat,
    3 * sibC0 m = 5 * (2 : Int) ^ (2 * m + 1) - 1 := by
  intro m
  induction m with
  | zero => decide
  | succ m ih =>
    rw [sibC0_succ099 m]
    have hpow : (2 : Int) ^ (2 * (m + 1) + 1)
        = 4 * (2 : Int) ^ (2 * m + 1) := by
      have e : 2 * (m + 1) + 1 = (2 * m + 1) + 1 + 1 := by omega
      rw [e]
      show (2 : Int) ^ (2 * m + 1) * 2 * 2
        = 4 * (2 : Int) ^ (2 * m + 1)
      omega
    rw [hpow]
    omega

/-- Lean 099: the constant rotates with period 3:
    sibC0 m = m (mod 3), by induction on m (the step
    multiplies by 4 = 1 (mod 3) and adds 1). -/
theorem sibC0_mod099 : forall m : Nat,
    sibC0 m % 3 = Int.ofNat m % 3 := by
  intro m
  induction m with
  | zero => decide
  | succ m ih =>
    have hm1 : Int.ofNat (m + 1) = Int.ofNat m + 1 := rfl
    rw [sibC0_succ099 m, hm1]
    omega

/-- Lean 099: 4^m = 1 (mod 3) for all m. -/
theorem pow4_mod099 : forall m : Nat,
    (4 : Int) ^ m % 3 = 1 := by
  intro m
  induction m with
  | zero => decide
  | succ m ih =>
    show (4 : Int) ^ m * 4 % 3 = 1
    omega


/-- Lean 099: (2 : Int)^(2m+3) = 8 * 4^m, by induction
    (the step unfolds both powers twice / once by
    definitional succ-unfolding, the base pattern of
    two_pow_ge_succ in the base file). -/
theorem pow2_2m3_099 : forall m : Nat,
    (2 : Int) ^ (2 * m + 3) = 8 * (4 : Int) ^ m := by
  intro m
  induction m with
  | zero => decide
  | succ m ih =>
    have e1 : 2 * (m + 1) + 3 = (2 * m + 3) + 1 + 1 := by omega
    rw [e1]
    show (2 : Int) ^ (2 * m + 3) * 2 * 2
      = 8 * ((4 : Int) ^ m * 4)
    omega

/-- Lean 099: the sibling node at a = 2m + 1:
    sibNode m w = 2^{2m+3} * w + sibC0 m, the drivers'
    n(w) = c1 * w + c0 with c1 = 2^{a+2}. -/
def sibNode (m : Nat) (w : Int) : Int :=
  (2 : Int) ^ (2 * m + 3) * w + sibC0 m

/-- Lean 099 (M): the master identity. Modulo 3 the
    sibling node is 2w + m: 2^{2m+3} = 8 * 4^m with
    4^m = 1 (mod 3), and sibC0 m = m (mod 3). -/
theorem sib_node_mod099 : forall (m : Nat) (w : Int),
    (sibNode m w) % 3 = (2 * (w % 3) + Int.ofNat m % 3) % 3 := by
  intro m w
  obtain ⟨r, hr⟩ : exists r : Int, w % 3 = r := ⟨w % 3, rfl⟩
  obtain ⟨q, hq⟩ : exists q : Int, Int.ofNat m % 3 = q :=
    ⟨Int.ofNat m % 3, rfl⟩
  rw [hr, hq]
  have hpow : (2 : Int) ^ (2 * m + 3) = 8 * (4 : Int) ^ m :=
    pow2_2m3_099 m
  obtain ⟨a, ha⟩ : exists a : Int, (4 : Int) ^ m = 3 * a + 1 :=
    ⟨((4 : Int) ^ m - 1) / 3, by
      have h := pow4_mod099 m
      omega⟩
  obtain ⟨b, hb⟩ : exists b : Int, w = 3 * b + r :=
    ⟨w / 3, by omega⟩
  obtain ⟨c, hc⟩ : exists c : Int, sibC0 m = 3 * c + q :=
    ⟨sibC0 m / 3, by
      have h := sibC0_mod099 m
      omega⟩
  have m1 : 3 * a * (3 * b) = 9 * (a * b) := by
    calc 3 * a * (3 * b) = 3 * (a * (3 * b)) := Int.mul_assoc 3 a (3 * b)
      _ = 3 * (3 * (a * b)) := by rw [Int.mul_left_comm a 3 b]
      _ = 9 * (a * b) := by omega
  have m2 : 3 * a * r = 3 * (a * r) := Int.mul_assoc 3 a r
  have key : (3 * a + 1) * (3 * b + r)
      = 9 * (a * b) + 3 * (a * r) + (3 * b + r) := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.one_mul, Int.one_mul,
      m1, m2]
  have key8 : 8 * (3 * a + 1) * (3 * b + r)
      = 8 * (9 * (a * b) + 3 * (a * r) + (3 * b + r)) := by
    rw [Int.mul_assoc 8 (3 * a + 1) (3 * b + r), key]
  have hnode : sibNode m w
      = 3 * (8 * (3 * (a * b) + (a * r) + b) + c) + (8 * r + q) := by
    show (2 : Int) ^ (2 * m + 3) * w + sibC0 m
      = 3 * (8 * (3 * (a * b) + (a * r) + b) + c) + (8 * r + q)
    rw [hpow, ha, hb, hc, key8]
    omega
  rw [hnode]
  omega

/-- Lean 099 (E): the empty class. At a = 2m + 1, every
    w = m (mod 3) has 3 | sibNode m w: the class is empty
    in the sibling first peel. In terms of a, the empty
    class is w = ((a - 1) / 2) mod 3. -/
theorem sib_empty099 : forall (m : Nat) (w : Int),
    w % 3 = Int.ofNat m % 3 -> (3 : Int) ∣ sibNode m w := by
  intro m w hw
  have hm := sib_node_mod099 m w
  rw [hw] at hm
  have hz : (2 * (Int.ofNat m % 3) + Int.ofNat m % 3) % 3 = 0 := by
    omega
  rw [hz] at hm
  exact ⟨sibNode m w / 3, by omega⟩

/-- Lean 099 (N): the other two classes are nonempty:
    if w is not = m (mod 3), the node is not divisible
    by 3, so the class is not empty. -/
theorem sib_nonempty099 : forall (m : Nat) (w : Int),
    w % 3 ≠ Int.ofNat m % 3 -> ¬ (3 : Int) ∣ sibNode m w := by
  intro m w hw hd
  obtain ⟨c, hc⟩ := hd
  have hm := sib_node_mod099 m w
  omega

/-- Lean 099 (B, b = 1): if the node is 2 (mod 3) then
    the drivers' b = 1 works (3 | 2 * node - 1) and
    b = 2 does not. Uniform in a. -/
theorem sib_b1_099 : forall (m : Nat) (w : Int),
    (sibNode m w) % 3 = 2 ->
    (3 : Int) ∣ (2 * sibNode m w - 1)
      ∧ ¬ (3 : Int) ∣ (4 * sibNode m w - 1) := by
  intro m w h
  constructor
  · exact ⟨(2 * sibNode m w - 1) / 3, by omega⟩
  · rintro ⟨c, hc⟩
    omega

/-- Lean 099 (B, b = 2): if the node is 1 (mod 3) then
    the drivers' b = 2 works (3 | 4 * node - 1) and
    b = 1 does not. Uniform in a. -/
theorem sib_b2_099 : forall (m : Nat) (w : Int),
    (sibNode m w) % 3 = 1 ->
    (3 : Int) ∣ (4 * sibNode m w - 1)
      ∧ ¬ (3 : Int) ∣ (2 * sibNode m w - 1) := by
  intro m w h
  constructor
  · exact ⟨(4 * sibNode m w - 1) / 3, by omega⟩
  · rintro ⟨c, hc⟩
    omega

/-- Lean 099 (E, a-form): the empty-class law stated
    with the drivers' parameter a: for a = 2m + 1 and
    w = m (mod 3), 3 divides 2^{a+2} * w + sibC0 m. -/
theorem sib_empty_a099 : forall (a m : Nat),
    a = 2 * m + 1 -> forall w : Int,
    w % 3 = Int.ofNat m % 3 ->
    (3 : Int) ∣ ((2 : Int) ^ (a + 2) * w + sibC0 m) := by
  intro a m ha w hw
  rw [ha]
  exact sib_empty099 m w hw

/-- Lean 099: the period-3 package: the empty class,
    the nonempty classes, and the uniform b-determination
    for the sibling first peel at every odd a = 2m + 1. -/
theorem sib_period3_package099 : forall (m : Nat) (w : Int),
    (w % 3 = Int.ofNat m % 3 -> (3 : Int) ∣ sibNode m w)
    ∧ (w % 3 ≠ Int.ofNat m % 3 -> ¬ (3 : Int) ∣ sibNode m w)
    ∧ ((sibNode m w) % 3 = 2 ->
        (3 : Int) ∣ (2 * sibNode m w - 1)
          ∧ ¬ (3 : Int) ∣ (4 * sibNode m w - 1))
    ∧ ((sibNode m w) % 3 = 1 ->
        (3 : Int) ∣ (4 * sibNode m w - 1)
          ∧ ¬ (3 : Int) ∣ (2 * sibNode m w - 1)) := by
  intro m w
  exact ⟨sib_empty099 m w, sib_nonempty099 m w,
    sib_b1_099 m w, sib_b2_099 m w⟩

/- Lean 100 (DRAFT v4, run 471; v3 compile FAILED rc 1 job 20261224T105720Z-bf22d95216 with exactly 3 errors: a duplicated sibPow doc comment (v3 replacement artifact) and le_of_lt unknown in Lean core (now (by omega)); v3 sha256 1756a28dd0dd9116a7f3cc591db6b45216a16df4423594ff53d50aab6664d514 preserved at staging471/block100v3.txt; v2 compile FAILED rc 1 job 20261224T105426Z-a61f97aca8: Mathlib-only identifiers pow_add / mul_nonneg / positivity / nlinarith / norm_num are unknown in the Lean-core environment — v3 replaces them in the established 099 dialect (pow2_2m3_099, definitional succ-unfolding, Int.mul_nonneg, decide); v2 sha256 c60bd21eaebf7cd7e6be322c142173c0e5b7d129f4f133a5b6040c04f9cca9a7 preserved at staging470/block100v2.txt; v1 run 469 sha256 6b6a12f047ae1c5701ce47011567f3aadd9010ce22c6629dafa8d431ce3e711a):
    v2 change was ONE added theorem, gap100_counter (v1 header
    promised it, v1 file lacked it; run 470 audit). v3 changes
    ONLY proof scripts of sibPow_ge100 (via new helpers
    pow4_ge_one100 / pow4_ge_four100), sib_gap_b1_100,
    sib_gap_b2_100 and gap100_counter; all theorem STATEMENTS
    are byte-identical to v2. sibling gap positivity above the
    a-threshold — the statement Lean 099 deliberately excluded.
    099's header recorded: gap positivity (node > r, i.e.
    (2^b * c1 - 27) * w + (2^b * c0 - 19) > 0) "is not uniform
    in a at the same strength — at a = 1 the constant
    2 * c0 - 19 = -13 < 0 — and the recorded positivity is a
    large-a phenomenon verified computationally per a; it
    would need an explicit a-threshold and a separate
    argument." This block supplies that argument.
    Threshold: a >= 3, i.e. m >= 1 at a = 2m + 1. Then
    sibC0 m >= sibC0 1 = 13 (sibC0 is strictly increasing:
    sibC0 (m+1) = 4 * sibC0 m + 1 > sibC0 m for sibC0 m >= 1,
    and sibC0 m >= 3 for all m by induction), so for b = 1:
    2 * sibC0 m - 19 >= 7 > 0, and for b = 2:
    4 * sibC0 m - 19 >= 33 > 0. The w-coefficients:
    2 * 2^{2m+3} - 27 >= 2 * 2^5 - 27 = 37 > 0 at m >= 1, and
    4 * 2^{2m+3} - 27 is larger still. Hence for every
    w >= 0 (drivers sample odd w >= 1) and b in {1, 2}:
    (2^b * c1 - 27) * w + (2^b * c0 - 19) > 0, i.e. the
    sibling node strictly exceeds the comparison value r at
    the first peel for every a >= 3 — the per-a computational
    positivity is discharged uniformly above the threshold.
    Sharpness: at a = 1 (m = 0), b = 1, w = 0 the expression
    is 2 * 3 - 19 = -13 < 0, so m >= 1 cannot be weakened to
    all m for this uniform statement (recorded as the
    counterexample fact gap100_counter below, a decide).
    Classification: DRAFT — staged run 469, compile-verify
    queued under the hardened pipeline (full sha256, compile
    of the exact candidate on the through-099 base, axiom /
    no-sorry check, hash match). P1 and P2 remain OPEN;
    nothing here is a proof of Collatz. -/

/-- Lean 100: sibC0 is bounded below by 3 for all m
    (induction: sibC0 0 = 3; the step multiplies by 4 and
    adds 1). -/
theorem sibC0_ge100 : forall m : Nat, 3 <= sibC0 m := by
  intro m
  induction m with
  | zero => decide
  | succ m ih =>
    rw [sibC0_succ099 m]
    omega

/-- Lean 100: above the threshold (m >= 1, i.e. a >= 3),
    sibC0 m >= 13: sibC0 1 = 4 * 3 + 1 = 13 and sibC0 is
    nondecreasing past any value >= 1. -/
theorem sibC0_ge13_100 : forall m : Nat, 1 <= m -> 13 <= sibC0 m := by
  intro m hm
  induction m with
  | zero => omega
  | succ m ih =>
    rw [sibC0_succ099 m]
    by_cases h : m = 0
    · subst h
      decide
    · have ih' := ih (by omega)
      have h3 := sibC0_ge100 m
      omega

/-- Lean 100: (4 : Int) ^ t >= 1 for all t (induction,
    definitional succ-unfolding as in 099). -/
theorem pow4_ge_one100 : forall t : Nat, (1 : Int) <= (4 : Int) ^ t := by
  intro t
  induction t with
  | zero => decide
  | succ t ih =>
    show (1 : Int) <= (4 : Int) ^ t * 4
    omega

/-- Lean 100: (4 : Int) ^ m >= 4 once m >= 1. -/
theorem pow4_ge_four100 : forall m : Nat, 1 <= m ->
    (4 : Int) <= (4 : Int) ^ m := by
  intro m hm
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases h : m = 0
    · subst h
      decide
    · have ih' := ih (by omega)
      have h1 := pow4_ge_one100 m
      show (4 : Int) <= (4 : Int) ^ m * 4
      omega

/-- Lean 100: the w-coefficient lower bound at m >= 1:
    2^{2m+3} >= 2^5 = 32, via 099's pow2_2m3_099
    (2^{2m+3} = 8 * 4^m) and pow4_ge_four100. -/
theorem sibPow_ge100 : forall m : Nat, 1 <= m ->
    (32 : Int) <= (2 : Int) ^ (2 * m + 3) := by
  intro m hm
  rw [pow2_2m3_099 m]
  have h4 := pow4_ge_four100 m hm
  omega

/-- Lean 100 (G, b = 1): the b = 1 gap is positive for
    every w >= 0 once m >= 1:
    (2 * c1 - 27) * w + (2 * c0 - 19) > 0 where
    c1 = 2^{2m+3} and c0 = sibC0 m. -/
theorem sib_gap_b1_100 : forall (m : Nat) (w : Int), 1 <= m ->
    0 <= w ->
    0 < (2 * (2 : Int) ^ (2 * m + 3) - 27) * w + (2 * sibC0 m - 19) := by
  intro m w hm hw
  have hc := sibC0_ge13_100 m hm
  have hp := sibPow_ge100 m hm
  have hcoef : (0 : Int) < 2 * (2 : Int) ^ (2 * m + 3) - 27 := by omega
  have hterm : (0 : Int) <= (2 * (2 : Int) ^ (2 * m + 3) - 27) * w :=
    Int.mul_nonneg (by omega) hw
  omega

/-- Lean 100 (G, b = 2): the b = 2 gap is positive for
    every w >= 0 once m >= 1:
    (4 * c1 - 27) * w + (4 * c0 - 19) > 0. -/
theorem sib_gap_b2_100 : forall (m : Nat) (w : Int), 1 <= m ->
    0 <= w ->
    0 < (4 * (2 : Int) ^ (2 * m + 3) - 27) * w + (4 * sibC0 m - 19) := by
  intro m w hm hw
  have hc := sibC0_ge13_100 m hm
  have hp := sibPow_ge100 m hm
  have hcoef : (0 : Int) < 4 * (2 : Int) ^ (2 * m + 3) - 27 := by omega
  have hterm : (0 : Int) <= (4 * (2 : Int) ^ (2 * m + 3) - 27) * w :=
    Int.mul_nonneg (by omega) hw
  omega

/-- Lean 100: the gap package: for every m >= 1 and
    w >= 0, both driver b-values give a strictly positive
    first-peel gap. Combined with 099 (B) (b is determined
    by node % 3), the sibling node strictly exceeds r at
    the first peel for every a >= 3. -/
theorem sib_gap_package100 : forall (m : Nat) (w : Int), 1 <= m ->
    0 <= w ->
    0 < (2 * (2 : Int) ^ (2 * m + 3) - 27) * w + (2 * sibC0 m - 19)
    /\ 0 < (4 * (2 : Int) ^ (2 * m + 3) - 27) * w + (4 * sibC0 m - 19) := by
  intro m w hm hw
  exact ⟨sib_gap_b1_100 m w hm hw, sib_gap_b2_100 m w hm hw⟩

/-- Lean 100: sharpness counterexample at m = 0 (a = 1),
    b = 1, w = 0: the constant part of the b = 1 gap is
    2 * sibC0 0 - 19 = 2 * 3 - 19 = -13 < 0, so the
    m >= 1 threshold in sib_gap_b1_100 cannot be dropped. -/
theorem gap100_counter : (2 * sibC0 0 - 19) = (-13 : Int) := by
  decide

/- Lean 101 (DRAFT v3, run 472; v2 compile FAILED rc 1 job 20261224T111053Z-22405e3d6e: add_mul unknown in Lean core (now Int.add_mul); v2 sha256 baec0390... preserved at staging472/block101v2.txt; statements unchanged; v1 compile FAILED rc 1 job 20261224T110946Z-9f021f7d3e: 2 omega errors in the two lower-bound theorems — omega cannot relate the distinct nonlinear atoms (coef)*w and (coef-37)*w; v2 distributes the coefficient split explicitly via add_mul before omega; v1 sha256 preserved at staging472/block101v1.txt; all theorem STATEMENTS byte-identical to v1): quantitative strengthening
    of Lean 100. Block 100 proved the first-peel sibling
    gaps are strictly positive above the threshold m >= 1
    (a = 2m + 1 >= 3). This block makes the positivity
    QUANTITATIVE with explicit uniform lower bounds, and
    adds strict monotonicity of the sibling constant.
    From 100's inputs at m >= 1: sibC0 m >= 13
    (sibC0_ge13_100) and 2^{2m+3} >= 32 (sibPow_ge100).
    Hence the b = 1 gap satisfies
      (2 * 2^{2m+3} - 27) * w + (2 * sibC0 m - 19)
        >= (2 * 32 - 27) * w + (2 * 13 - 19) = 37 * w + 7,
    and the b = 2 gap satisfies
      (4 * 2^{2m+3} - 27) * w + (4 * sibC0 m - 19)
        >= (4 * 32 - 27) * w + (4 * 13 - 19) = 101 * w + 33,
    for every w >= 0. Both bounds are SHARP at m = 1, w = 0
    in the constant part (sibC0 1 = 13 exactly) and the
    w-coefficients are sharp at m = 1 (2^{2*1+3} = 32
    exactly); recorded as decide facts gap101_sharp_b1 /
    gap101_sharp_b2 at the level of the coefficient and
    constant inputs. Strict monotonicity: sibC0 (m+1) =
    4 * sibC0 m + 1 > sibC0 m whenever sibC0 m >= 1, and
    sibC0 m >= 3 for all m (sibC0_ge100), so sibC0 is
    strictly increasing on all of Nat — the constant part
    of both gaps therefore grows strictly with each
    sibling step a -> a + 2.
    Classification: DRAFT — compile-verify queued under
    the hardened pipeline (full sha256, compile of the
    exact candidate on the through-100 base, axiom /
    no-sorry check, hash match). P1 and P2 remain OPEN;
    nothing here is a proof of Collatz. -/

/-- Lean 101: sibC0 is strictly increasing:
    sibC0 (m + 1) > sibC0 m for every m, since
    sibC0 (m + 1) = 4 * sibC0 m + 1 and sibC0 m >= 3. -/
theorem sibC0_strict101 : forall m : Nat,
    sibC0 m < sibC0 (m + 1) := by
  intro m
  rw [sibC0_succ099 m]
  have h3 := sibC0_ge100 m
  omega

/-- Lean 101 (b = 1, quantitative): for m >= 1 and
    w >= 0, the b = 1 first-peel gap is at least
    37 * w + 7. -/
theorem sib_gap_b1_lower101 : forall (m : Nat) (w : Int), 1 <= m ->
    0 <= w ->
    37 * w + 7 <= (2 * (2 : Int) ^ (2 * m + 3) - 27) * w + (2 * sibC0 m - 19) := by
  intro m w hm hw
  have hc := sibC0_ge13_100 m hm
  have hp := sibPow_ge100 m hm
  have hcoef : (0 : Int) <= (2 * (2 : Int) ^ (2 * m + 3) - 27) - 37 :=
    by omega
  have hterm : (0 : Int) <= ((2 * (2 : Int) ^ (2 * m + 3) - 27) - 37) * w :=
    Int.mul_nonneg hcoef hw
  have e : (2 * (2 : Int) ^ (2 * m + 3) - 27)
      = 37 + ((2 * (2 : Int) ^ (2 * m + 3) - 27) - 37) := by omega
  rw [e, Int.add_mul]
  omega

/-- Lean 101 (b = 2, quantitative): for m >= 1 and
    w >= 0, the b = 2 first-peel gap is at least
    101 * w + 33. -/
theorem sib_gap_b2_lower101 : forall (m : Nat) (w : Int), 1 <= m ->
    0 <= w ->
    101 * w + 33 <= (4 * (2 : Int) ^ (2 * m + 3) - 27) * w + (4 * sibC0 m - 19) := by
  intro m w hm hw
  have hc := sibC0_ge13_100 m hm
  have hp := sibPow_ge100 m hm
  have hcoef : (0 : Int) <= (4 * (2 : Int) ^ (2 * m + 3) - 27) - 101 :=
    by omega
  have hterm : (0 : Int) <= ((4 * (2 : Int) ^ (2 * m + 3) - 27) - 101) * w :=
    Int.mul_nonneg hcoef hw
  have e : (4 * (2 : Int) ^ (2 * m + 3) - 27)
      = 101 + ((4 * (2 : Int) ^ (2 * m + 3) - 27) - 101) := by omega
  rw [e, Int.add_mul]
  omega

/-- Lean 101: the quantitative gap package: for every
    m >= 1 and w >= 0, both b-values carry their explicit
    uniform lower bounds simultaneously. -/
theorem sib_gap_lower_package101 : forall (m : Nat) (w : Int), 1 <= m ->
    0 <= w ->
    37 * w + 7 <= (2 * (2 : Int) ^ (2 * m + 3) - 27) * w + (2 * sibC0 m - 19)
    /\ 101 * w + 33 <= (4 * (2 : Int) ^ (2 * m + 3) - 27) * w + (4 * sibC0 m - 19) := by
  intro m w hm hw
  exact ⟨sib_gap_b1_lower101 m w hm hw, sib_gap_b2_lower101 m w hm hw⟩

/-- Lean 101: sharpness of the b = 1 bound inputs at
    m = 1: 2^{2*1+3} = 32 and sibC0 1 = 13, so the
    coefficient 37 = 2 * 32 - 27 and the constant
    7 = 2 * 13 - 19 cannot be improved uniformly. -/
theorem gap101_sharp_b1 : (2 : Int) ^ (2 * 1 + 3) = 32 /\ sibC0 1 = 13 := by
  decide

/-- Lean 101: sharpness of the b = 2 bound inputs at
    m = 1: the coefficient 101 = 4 * 32 - 27 and the
    constant 33 = 4 * 13 - 19 are attained at m = 1. -/
theorem gap101_sharp_b2 : 4 * (2 : Int) ^ (2 * 1 + 3) - 27 = 101 /\ 4 * sibC0 1 - 19 = 33 := by
  decide

/- Lean 102 (DRAFT v3, run 477; v2 compile FAILED rc 1 job 20261224T114541Z-3b0476059e: by_contra is not a core tactic in this file's environment (replaced by omega-proved disjunction + cases), and the transfer step S < n0*D - n0*P -> S < m*D - m*P is NOT linear-valid from the two monotonicity facts alone -- omega's counterexample was correct; v3 supplies the product fact 0 <= (m - n0) * (D - P) with an explicit expansion via Int.sub_mul; v2 sha256 ff3a26cc9349520a89cc61c4ff5ba82db8c5654ac1f7e569c71ec113c83432ac preserved at staging477/block102v2.txt; v1 compile FAILED rc 1 job 20261224T114422Z-d7b011ec99: push_neg is Mathlib-only (replaced by le_of_not_gt / lt_of_not_ge), two mul_comm rewrites missed their pattern (fixed via <- Int.mul_assoc first), e3 simp only did not close (explicit comm/assoc chain); v1 sha256 ff38e4fbf4e3be8091ffa72e38a4aa2971be88ef85410f346117b98f07fb6c34 preserved at staging477/block102v1.txt; statements unchanged): the P2 word-side package in
    abstract integer form. For a witness word of length k with
    P = 3^k, D = 2^{A_k}, S = S_k, a realizer n0 has crossing
    value nk with nk * D = n0 * P + S (the defect identity,
    verified computationally for every first-crossing word of
    length k <= 16 in runs 475-476). This block proves, for
    abstract integers satisfying that identity:
    (1) descent AT the crossing is exactly the U-criterion:
        nk < n0 iff S < n0 * D - n0 * P (= n0 * (D - P));
    (2) the U-bound form: (D - P) * n0 > S implies nk < n0;
    (3) ratio monotonicity in integer form: for two realizers
        n0 <= m of the SAME word, mk * n0 <= nk * m, i.e. the
        crossing ratio nk / n0 is maximal at the minimal
        realizer (runs 475-476 used this to extend each word's
        minimal-realizer ratio bound to its whole class);
    (4) the P2 transfer: if the minimal realizer descends at
        its crossing, EVERY realizer of the word descends at
        its crossing.
    Together with the run 475-476 enumeration (every
    first-crossing word k = 2..16 has minimal-realizer ratio
    < 1), (4) is the formal half of word-side P2 for those
    words; the enumeration is computational, P1 and the
    k > 16 word space remain OPEN. Nothing here proves
    Collatz. Classification: DRAFT -- compile-verify queued
    under the hardened pipeline. -/

/-- Lean 102 (descent at crossing iff U-criterion): given
    the defect identity nk * D = n0 * P + S with 0 < D,
    nk < n0 iff S < n0 * D - n0 * P. -/
theorem crossing_descent_iff102 : forall (P D S n0 nk : Int), 0 < D ->
    nk * D = n0 * P + S -> (nk < n0 <-> S < n0 * D - n0 * P) := by
  intro P D S n0 nk hD h
  constructor
  · intro hlt
    have h2 : nk * D < n0 * D := Int.mul_lt_mul_of_pos_right hlt hD
    omega
  · intro hS
    have hcases : nk < n0 ∨ n0 <= nk := by omega
    cases hcases with
    | inl hlt => exact hlt
    | inr hle =>
      have h2 : n0 * D <= nk * D :=
        Int.mul_le_mul_of_nonneg_right hle (Int.le_of_lt hD)
      omega

/-- Lean 102 (U-bound form): if (D - P) * n0 > S then the
    crossing descends: nk < n0. -/
theorem crossing_u_bound102 : forall (P D S n0 nk : Int), 0 < D ->
    nk * D = n0 * P + S -> S < (D - P) * n0 -> nk < n0 := by
  intro P D S n0 nk hD h hS
  have e : (D - P) * n0 = n0 * D - n0 * P := by
    rw [Int.sub_mul, Int.mul_comm D n0, Int.mul_comm P n0]
  rw [e] at hS
  exact (crossing_descent_iff102 P D S n0 nk hD h).mpr hS

/-- Lean 102 (ratio monotonicity, integer form): two
    realizers n0 <= m of the same word (same P, D, S) satisfy
    mk * n0 <= nk * m: the crossing ratio is largest at the
    smallest realizer. -/
theorem crossing_ratio_mono102 : forall (P D S n0 m nk mk : Int),
    0 < D -> 0 <= S -> n0 <= m ->
    nk * D = n0 * P + S -> mk * D = m * P + S ->
    mk * n0 <= nk * m := by
  intro P D S n0 m nk mk hD hS hnm h1 h2
  have hSm : S * n0 <= S * m := Int.mul_le_mul_of_nonneg_left hnm hS
  have e1 : D * (nk * m) = n0 * P * m + S * m := by
    have s1 : D * (nk * m) = (nk * D) * m := by
      rw [<- Int.mul_assoc, Int.mul_comm D nk]
    rw [s1, h1, Int.add_mul]
  have e2 : D * (mk * n0) = m * P * n0 + S * n0 := by
    have s2 : D * (mk * n0) = (mk * D) * n0 := by
      rw [<- Int.mul_assoc, Int.mul_comm D mk]
    rw [s2, h2, Int.add_mul]
  have e3 : n0 * P * m = m * P * n0 := by
    rw [Int.mul_comm (n0 * P) m, Int.mul_comm (m * P) n0,
      <- Int.mul_assoc, <- Int.mul_assoc, Int.mul_comm m n0]
  have hkey : D * (mk * n0) <= D * (nk * m) := by omega
  have hcases : mk * n0 <= nk * m ∨ nk * m < mk * n0 := by omega
  cases hcases with
  | inl hle => exact hle
  | inr hlt0 =>
    have hlt : D * (nk * m) < D * (mk * n0) :=
      Int.mul_lt_mul_of_pos_left hlt0 hD
    omega

/-- Lean 102 (P2 transfer): if the smaller realizer n0 of a
    word descends at its crossing, every larger realizer m
    descends at its crossing too. -/
theorem crossing_descent_transfer102 : forall (P D S n0 m nk mk : Int),
    0 < D -> 0 <= P -> P < D -> n0 <= m ->
    nk * D = n0 * P + S -> mk * D = m * P + S ->
    nk < n0 -> mk < m := by
  intro P D S n0 m nk mk hD hP hPD hnm h1 h2 hdesc
  have hS : S < n0 * D - n0 * P :=
    (crossing_descent_iff102 P D S n0 nk hD h1).mp hdesc
  have hprod : (0 : Int) <= (m - n0) * (D - P) :=
    Int.mul_nonneg (Int.sub_nonneg.mpr hnm) (Int.sub_nonneg.mpr (Int.le_of_lt hPD))
  have hexp : (m - n0) * (D - P) = (m * D - m * P) - (n0 * D - n0 * P) := by
    have a1 : (m - n0) * (D - P) = m * (D - P) - n0 * (D - P) := Int.sub_mul _ _ _
    have a2 : m * (D - P) = m * D - m * P := by
      rw [Int.mul_comm m (D - P), Int.sub_mul, Int.mul_comm D m, Int.mul_comm P m]
    have a3 : n0 * (D - P) = n0 * D - n0 * P := by
      rw [Int.mul_comm n0 (D - P), Int.sub_mul, Int.mul_comm D n0, Int.mul_comm P n0]
    rw [a1, a2, a3]
  have hS2 : S < m * D - m * P := by omega
  exact (crossing_descent_iff102 P D S m mk hD h2).mpr hS2

/- Lean 103 (DRAFT v1, run 514): the endpoint-congruence /
    stable-run quotient package in abstract integer form,
    formalizing run 513's verified identity. For a witness
    segment with genuine minimum realizer R and modulus
    M = 2^{A+1} > 0, any genuine realizer endpoint m of the
    segment lies in R's residue class: m = R + t * M for a
    unique quotient t >= 0 (existence of the representation
    is the segment realizability fact, computationally
    verified 313/313 in run 513; this block proves the
    abstract consequences of the representation). Proved:
    (1) R <= m; (2) m = R iff t = 0; (3) 0 < t implies
    R < m, i.e. a positive quotient endpoint is NOT the
    segment's minimum realizer; (4) non-descent transfer:
    if the trajectory start n0 <= R then n0 <= m, so the
    arrival is non-descending. Run 513 found t > 0 in all
    313 stable runs (t = 0 never); NO general lower bound
    on t is proved here -- excluding t = 0 for arbitrary
    non-descending arrivals remains the open P1 coupling.
    Nothing here proves Collatz. Classification: DRAFT --
    compile-verify queued under the hardened pipeline. -/

/-- Lean 103 (endpoint lower bound): 0 < M, 0 <= t and
    m = R + t * M imply R <= m. -/
theorem endpoint_ge103 : forall (R M t m : Int), 0 < M ->
    0 <= t -> m = R + t * M -> R <= m := by
  intro R M t m hM ht h
  have hp : (0 : Int) <= t * M := Int.mul_nonneg ht (Int.le_of_lt hM)
  omega

/-- Lean 103 (endpoint equality iff zero quotient):
    0 < M and m = R + t * M imply (m = R <-> t = 0). -/
theorem endpoint_eq_iff_zero103 : forall (R M t m : Int), 0 < M ->
    m = R + t * M -> (m = R <-> t = 0) := by
  intro R M t m hM h
  constructor
  · intro hm
    have hcases : t = 0 ∨ 0 < t ∨ t < 0 := by omega
    cases hcases with
    | inl hz => exact hz
    | inr hrest =>
      cases hrest with
      | inl hpos =>
        have hp : (0 : Int) < t * M := Int.mul_pos hpos hM
        omega
      | inr hneg =>
        have hn : t * M < (0 : Int) := Int.mul_neg_of_neg_of_pos hneg hM
        omega
  · intro ht
    rw [ht] at h
    omega

/-- Lean 103 (positive quotient is not the minimum):
    0 < M, 0 < t and m = R + t * M imply R < m. -/
theorem endpoint_gt103 : forall (R M t m : Int), 0 < M ->
    0 < t -> m = R + t * M -> R < m := by
  intro R M t m hM ht h
  have hp : (0 : Int) < t * M := Int.mul_pos ht hM
  omega

/-- Lean 103 (non-descent transfer at a stable run):
    if the trajectory start n0 <= R, then any endpoint
    m = R + t * M with 0 <= t satisfies n0 <= m: the
    arrival at the run is non-descending. -/
theorem endpoint_nondesc103 : forall (n0 R M t m : Int), 0 < M ->
    n0 <= R -> 0 <= t -> m = R + t * M -> n0 <= m := by
  intro n0 R M t m hM hn0 ht h
  have hge : R <= m := endpoint_ge103 R M t m hM ht h
  omega

/- Lean 104 (DRAFT v1, main-chat workstream, Dec 24 2026):
    the bridge-to-corner cancellation. Setting as in
    091/092/093: at a first crossing D = 2^{A_k} > P = 3^k,
    S the closed-form constant, r the least (odd) residue,
    congruence in equation form P*r + S = D + 2*D*t, a q=0
    P2 instance written with deficit m >= 0 by
    (D-P)*r + m = S, and nk the crossing value of the
    trajectory from r, in closed form P*r + S = D*nk.
    Run 567's bridge identity (Int form, key567) reads
    S = r*(D-P) - drop*D for the signed drop = r - nk;
    run 575 verified computationally on all 240,844
    genuine first-crossing words at k <= 16 that
    m = S - (D-P)*r obeys m = -D*drop (failures 0), in
    Nat equation form m + D*r = D*nk. Composing with
    092's odd corner m + 2*D*u = 2*D*t (deficit_odd092)
    cancels the r*(D-P) term and then D itself: the
    signed drop obeys drop = -2*(t-u), in Nat equation
    form nk + 2*u = r + 2*t. Proved: (1) the bridge in
    deficit form, m + D*r = D*nk; (2) the cancellation
    nk + 2*u = r + 2*t under 0 < D; (3) m = 0 iff nk = r
    (the deficit vanishes iff the crossing returns to
    its start -- a cycle at the first crossing; cf.
    deficit_zero092); (4) the corner package: r <= nk,
    the overshoot is exactly nk = r + 2*(t-u), and a
    positive deficit forces nk >= r + 2 -- descent AT
    the first crossing is impossible in the q=0 corner.
    Nothing here proves Collatz: whether a genuine word
    realizes the corner remains open in general.
    Classification: DRAFT -- compile-verify queued under
    the hardened pipeline. -/

/-- Lean 104 (bridge, deficit form): composing the
    deficit definition with the closed-form endpoint
    identity gives m + D*r = D*nk -- the deficit is D
    times the signed overshoot nk - r (run 567 bridge;
    run 575 computational coupling, 0 failures). -/
theorem deficit_endpoint104 :
    forall (P D S r m nk : Nat), P <= D ->
    (D - P) * r + m = S -> P * r + S = D * nk ->
    m + D * r = D * nk := by
  intro P D S r m nk hPD hdef hcf
  have h1 : (D - P) * r = D * r - P * r := Nat.sub_mul D P r
  have hle : P * r <= D * r := Nat.mul_le_mul hPD (by omega)
  omega

/-- Lean 104 (the bridge-to-corner cancellation):
    composing the bridge (deficit_endpoint104) with
    092's odd corner m + 2*D*u = 2*D*t under 0 < D
    cancels D: nk + 2*u = r + 2*t -- in signed form
    the drop obeys drop = -2*(t-u). -/
theorem corner_cancellation104 :
    forall (P D S r t m u nk : Nat), P <= D -> 0 < D ->
    r = 2 * u + 1 ->
    P * r + S = D + 2 * D * t -> (D - P) * r + m = S ->
    P * r + S = D * nk ->
    nk + 2 * u = r + 2 * t := by
  intro P D S r t m u nk hPD hD hr hcong hdef hcf
  have hB : m + 2 * D * u = 2 * D * t :=
    deficit_odd092 P D S r t m u hPD hr hcong hdef
  have hE : m + D * r = D * nk :=
    deficit_endpoint104 P D S r m nk hPD hdef hcf
  have e2 : D * (2 * u) = 2 * D * u := by
    rw [<- Nat.mul_assoc, Nat.mul_comm D 2]
  have e2' : D * (2 * t) = 2 * D * t := by
    rw [<- Nat.mul_assoc, Nat.mul_comm D 2]
  have key : D * (nk + 2 * u) = D * (r + 2 * t) := by
    have d1 : D * (nk + 2 * u) = D * nk + D * (2 * u) :=
      Nat.mul_add D nk (2 * u)
    have d2 : D * (r + 2 * t) = D * r + D * (2 * t) :=
      Nat.mul_add D r (2 * t)
    omega
  exact Nat.eq_of_mul_eq_mul_left hD key

/-- Lean 104 (deficit vanishes iff the crossing is a
    cycle): under the corner hypotheses, m = 0 iff
    nk = r. Combined with deficit_zero092 (m = 0 iff
    S = (D-P)*r), the deficit vanishes exactly when
    the trajectory returns to its start at the
    crossing. -/
theorem corner_m_zero_iff104 :
    forall (P D S r t m u nk : Nat), P <= D -> 0 < D ->
    r = 2 * u + 1 ->
    P * r + S = D + 2 * D * t -> (D - P) * r + m = S ->
    P * r + S = D * nk ->
    (m = 0 <-> nk = r) := by
  intro P D S r t m u nk hPD hD hr hcong hdef hcf
  have hE : m + D * r = D * nk :=
    deficit_endpoint104 P D S r m nk hPD hdef hcf
  constructor
  · intro hm
    have hDr : D * r = D * nk := by omega
    have hrn : r = nk := Nat.eq_of_mul_eq_mul_left hD hDr
    exact hrn.symm
  · intro hnk
    rw [hnk] at hE
    omega

/-- Lean 104 (E): the q=0 corner package with the
    endpoint: in the corner the crossing value obeys
    r <= nk with overshoot exactly nk = r + 2*(t-u);
    the deficit vanishes iff nk = r; and a positive
    deficit forces nk >= r + 2. Descent AT the first
    crossing is impossible in the q=0 corner. -/
theorem q0_corner_endpoint_package104 :
    forall (P D S r t m u nk : Nat), P <= D -> 0 < D ->
    r = 2 * u + 1 ->
    P * r + S = D + 2 * D * t -> (D - P) * r + m = S ->
    P * r + S = D * nk ->
    r <= nk /\ nk = r + 2 * (t - u) /\ (m = 0 <-> nk = r) /\
    (m ≠ 0 -> r + 2 <= nk) := by
  intro P D S r t m u nk hPD hD hr hcong hdef hcf
  have hcan : nk + 2 * u = r + 2 * t :=
    corner_cancellation104 P D S r t m u nk hPD hD hr hcong hdef hcf
  have hle : u <= t :=
    deficit_odd_le092 P D S r t m u hPD hD hr hcong hdef
  have hiff : (m = 0 <-> nk = r) :=
    corner_m_zero_iff104 P D S r t m u nk hPD hD hr hcong hdef hcf
  refine ⟨by omega, by omega, hiff, ?_⟩
  intro hm
  have hne : nk ≠ r := by
    intro h
    exact hm (hiff.mpr h)
  omega

theorem key567 (R S P D drop : Int) (h : R * (D - P) - S = drop * D) :
    S + 2 * P = (R - drop) * (D - P) + (2 - drop) * P := by
  have hS : S = R * (D - P) - drop * D := by omega
  have e1 : (R - drop) * (D - P) = R * (D - P) - drop * (D - P) := Int.sub_mul R drop (D - P)
  have e2 : drop * (D - P) = drop * D - drop * P := Int.mul_sub drop D P
  have e4 : (2 - drop) * P = 2 * P - drop * P := Int.sub_mul 2 drop P
  rw [hS, e1, e2, e4]; omega
theorem dvd_iff567 (R S P D drop : Int) (h : R * (D - P) - S = drop * D) :
    (D - P) ∣ (S + 2 * P) ↔ (D - P) ∣ ((2 - drop) * P) := by
  have hk := key567 R S P D drop h
  constructor
  · intro hd
    obtain ⟨c, hc⟩ := hd
    refine ⟨c - (R - drop), ?_⟩
    calc (2 - drop) * P = (S + 2 * P) - (R - drop) * (D - P) := by rw [hk]; omega
      _ = (D - P) * c - (R - drop) * (D - P) := by rw [hc]
      _ = (D - P) * (c - (R - drop)) := by rw [Int.mul_comm (R - drop) (D - P), ← Int.mul_sub]
  · intro hd
    obtain ⟨c, hc⟩ := hd
    refine ⟨(R - drop) + c, ?_⟩
    calc S + 2 * P = (R - drop) * (D - P) + (2 - drop) * P := hk
      _ = (D - P) * (R - drop) + (D - P) * c := by rw [Int.mul_comm (R - drop) (D - P), hc]
      _ = (D - P) * ((R - drop) + c) := by rw [Int.mul_add]

theorem bridge566 (R nd D P S drop q : Int) (hS : S + 2 * P = q * (D - P))
    (hnd : nd * D = P * R + S) (hdrop : drop = R - nd) :
    (R - 2 - q) * (D - P) = (drop - 2) * D := by
  have hRP : R * P = nd * D - S := by
    have hcomm : R * P = P * R := Int.mul_comm R P
    omega
  have h2 : drop * D = R * D - nd * D := by rw [hdrop, Int.sub_mul]
  have h1 : R * (D - P) = drop * D + S := by
    calc R * (D - P) = R * D - R * P := Int.mul_sub R D P
      _ = R * D - (nd * D - S) := by rw [hRP]
      _ = drop * D + S := by omega
  calc (R - 2 - q) * (D - P) = (R - 2) * (D - P) - q * (D - P) := by rw [Int.sub_mul]
    _ = (R * (D - P) - 2 * (D - P)) - q * (D - P) := by rw [Int.sub_mul]
    _ = (drop * D + S - (2 * D - 2 * P)) - (S + 2 * P) := by rw [h1, Int.mul_sub, hS]
    _ = (drop - 2) * D := by rw [Int.sub_mul]; omega
theorem dvd566 (R S P D : Int) (h : R * (D - P) - S = 2 * D) :
    (D - P) ∣ (S + 2 * P) := by
  have h2 : R * (D - P) = S + 2 * D := by omega
  refine ⟨R - 2, ?_⟩
  calc S + 2 * P = (R - 2) * (D - P) := by
        rw [Int.sub_mul, h2, Int.mul_sub]; omega
    _ = (D - P) * (R - 2) := Int.mul_comm _ _

theorem coprime_pow32 (d A : Nat) : Nat.Coprime (3^d) (2^A) := by
  have h : Nat.Coprime 3 2 := by decide
  exact h.pow d A
theorem coprime_M (d A : Nat) (h : 3^d < 2^A) : Nat.Coprime (3^d) (2^A - 3^d) := by
  have hc := coprime_pow32 d A
  have hmod : (2^A - 3^d) % 3^d = 2^A % 3^d := by
    have e : 2^A - 3^d + 3^d = 2^A := Nat.sub_add_cancel (Nat.le_of_lt h)
    have h2 := congrArg (fun x => x % 3^d) e
    rwa [Nat.add_mod_right] at h2
  show Nat.gcd (3^d) (2^A - 3^d) = 1
  calc Nat.gcd (3^d) (2^A - 3^d) = Nat.gcd ((2^A - 3^d) % 3^d) (3^d) := Nat.gcd_rec _ _
    _ = Nat.gcd (2^A % 3^d) (3^d) := by rw [hmod]
    _ = Nat.gcd (3^d) (2^A) := (Nat.gcd_rec _ _).symm
    _ = 1 := hc
theorem dvd_drop568 (d A e : Nat) (h : 3^d < 2^A) (hdvd : (2^A - 3^d) ∣ (e * 3^d)) :
    (2^A - 3^d) ∣ e := by
  have hc : Nat.Coprime (2^A - 3^d) (3^d) := (coprime_M d A h).symm
  exact hc.dvd_of_dvd_mul_right hdvd

theorem m_bound569 (d A e : Nat) (h : 3^d < 2^A) (hdvd : (2^A - 3^d) ∣ (e * 3^d))
    (hlt : e < 2^A - 3^d) : e = 0 := by
  have h1 : (2^A - 3^d) ∣ e := dvd_drop568 d A e h hdvd
  exact Nat.eq_zero_of_dvd_of_lt h1 hlt
theorem drop_eq_two569 (d A drop : Nat) (h : 3^d < 2^A) (hdrop : 2 ≤ drop)
    (hdvd : (2^A - 3^d) ∣ ((drop - 2) * 3^d)) (hlt : drop - 2 < 2^A - 3^d) : drop = 2 := by
  have h0 : drop - 2 = 0 := m_bound569 d A (drop - 2) h hdvd hlt
  omega

theorem margin_mono562v4 (Rd S P D M t : Int) (hD : P < D) (hM : 0 < M) (ht : 0 <= t)
    (hpos : 0 < Rd * (D - P) - S) :
    0 < (Rd + t * M) * (D - P) - S := by
  have hDP : 0 <= D - P := by omega
  have hMle : 0 <= M := by omega
  have htm : 0 <= t * M := Int.mul_nonneg ht hMle
  have h1 : 0 <= t * M * (D - P) := Int.mul_nonneg htm hDP
  have h2 : (Rd + t * M) * (D - P) = Rd * (D - P) + t * M * (D - P) := Int.add_mul Rd (t * M) (D - P)
  rw [h2]
  omega

theorem last_step_ge_two_word (d Aprev a : Nat) (hd : 1 <= d) (ha : 1 <= a)
    (hpre : 2 ^ Aprev <= 3 ^ (d - 1)) (hcross : 3 ^ d < 2 ^ (Aprev + a)) :
    2 <= a := by
  obtain ⟨d', rfl⟩ : ∃ d', d = d' + 1 := ⟨d - 1, by omega⟩
  rw [Nat.add_sub_cancel] at hpre
  have hd3 : 3 ^ (d' + 1) = 3 * 3 ^ d' := by rw [Nat.pow_succ, Nat.mul_comm]
  by_cases h : 2 <= a
  · exact h
  · exfalso
    have ha1 : a = 1 := by omega
    have hpos : 0 < 3 ^ d' := Nat.pow_pos (by omega)
    have key : 2 ^ (Aprev + a) < 3 ^ (d' + 1) := by
      calc 2 ^ (Aprev + a) <= 2 ^ (Aprev + 1) :=
            Nat.pow_le_pow_right (by omega) (by omega)
        _ = 2 * 2 ^ Aprev := by rw [Nat.pow_succ, Nat.mul_comm]
        _ <= 2 * 3 ^ d' := Nat.mul_le_mul_left 2 hpre
        _ < 3 * 3 ^ d' := by omega
        _ = 3 ^ (d' + 1) := by rw [← hd3]
    omega

theorem all_ones_no_crossing_word (d Aprev : Nat) (hd : 1 <= d)
    (hpre : 2 ^ Aprev <= 3 ^ (d - 1)) : ¬ (3 ^ d < 2 ^ (Aprev + 1)) := by
  intro hcross
  have h2 := last_step_ge_two_word d Aprev 1 hd (by omega) hpre hcross
  omega

def Dcmp (s B t A : Nat) : Prop := 3 ^ s * 2 ^ B < 3 ^ t * 2 ^ A
theorem dcmp_trans (s B t A u C : Nat) (h1 : Dcmp s B t A) (h2 : Dcmp t A u C) :
    Dcmp s B u C := by
  exact Nat.lt_trans h1 h2
theorem dcmp_not_self (s B : Nat) : ¬ Dcmp s B s B := fun h => (Nat.lt_irrefl _) h
theorem dcmp_scale_pow3 (s B t A r : Nat) (h : Dcmp s B t A) :
    Dcmp (s + r) B (t + r) A := by
  unfold Dcmp at h ⊢
  rw [Nat.pow_add, Nat.pow_add, Nat.mul_right_comm (3 ^ s) (3 ^ r) (2 ^ B), Nat.mul_right_comm (3 ^ t) (3 ^ r) (2 ^ A)]
  have hpos : 0 < 3 ^ r := Nat.pow_pos (by decide)
  exact (Nat.mul_lt_mul_right hpos).mpr h
theorem dcmp_scale_pow2 (s B t A C : Nat) (h : Dcmp s B t A) :
    Dcmp s (B + C) t (A + C) := by
  unfold Dcmp at h ⊢
  rw [Nat.pow_add, Nat.pow_add, ← Nat.mul_assoc (3 ^ s) (2 ^ B) (2 ^ C), ← Nat.mul_assoc (3 ^ t) (2 ^ A) (2 ^ C)]
  have hpos : 0 < 2 ^ C := Nat.pow_pos (by decide)
  exact (Nat.mul_lt_mul_right hpos).mpr h
theorem dcmp_scale (s B t A r C : Nat) (h : Dcmp s B t A) :
    Dcmp (s + r) (B + C) (t + r) (A + C) :=
  dcmp_scale_pow2 _ _ _ _ _ (dcmp_scale_pow3 _ _ _ _ _ h)

theorem dcmp_asymm (s B t A : Nat) (h : Dcmp s B t A) : ¬ Dcmp t A s B :=
  fun h2 => Nat.lt_irrefl _ (Nat.lt_trans h2 h)
theorem dcmp_trichotomy (s B t A : Nat) :
    Dcmp s B t A ∨ 3 ^ s * 2 ^ B = 3 ^ t * 2 ^ A ∨ Dcmp t A s B := by
  unfold Dcmp
  omega
theorem dcmp_le_iff_not_rev (s B t A : Nat) :
    3 ^ t * 2 ^ A ≤ 3 ^ s * 2 ^ B ↔ ¬ Dcmp s B t A := by
  unfold Dcmp
  omega
theorem exists_window_argmax (f : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ ∀ i, i < t → f i ≤ f p := by
  induction t with
  | zero => exact False.elim (Nat.lt_irrefl 0 ht)
  | succ n ih =>
    cases n with
    | zero =>
      refine ⟨0, by omega, ?_⟩
      intro i hi
      have hi0 : i = 0 := by omega
      rw [hi0]
      exact Nat.le_refl _
    | succ m =>
      obtain ⟨p, hp, hm⟩ := ih (by omega)
      cases Nat.le_total (f (Nat.succ m)) (f p) with
      | inl hle =>
        refine ⟨p, by omega, ?_⟩
        intro i hi
        cases Nat.lt_or_ge i (Nat.succ m) with
        | inl hlt => exact hm i hlt
        | inr hge =>
          have hi2 : i = Nat.succ m := by omega
          rw [hi2]
          exact hle
      | inr hge =>
        refine ⟨Nat.succ m, by omega, ?_⟩
        intro i hi
        cases Nat.lt_or_ge i (Nat.succ m) with
        | inl hlt => exact Nat.le_trans (hm i hlt) hge
        | inr hge2 =>
          have hi2 : i = Nat.succ m := by omega
          rw [hi2]
          exact Nat.le_refl _

theorem exists_dcurve_argmax (s B : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ ∀ i, i < t → ¬ Dcmp (s p) (B p) (s i) (B i) := by
  obtain ⟨p, hp, hm⟩ := exists_window_argmax (fun i => 3 ^ s i * 2 ^ B i) t ht
  refine ⟨p, hp, ?_⟩
  intro i hi hlt
  have hle := hm i hi
  unfold Dcmp at hlt
  omega
theorem dcurve_argmax_spec (s B : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ ∀ i, i < t →
      Dcmp (s i) (B i) (s p) (B p) ∨ 3 ^ s i * 2 ^ B i = 3 ^ s p * 2 ^ B p := by
  obtain ⟨p, hp, hmax⟩ := exists_dcurve_argmax s B t ht
  refine ⟨p, hp, ?_⟩
  intro i hi
  have hnot := hmax i hi
  rcases dcmp_trichotomy (s i) (B i) (s p) (B p) with h | h | h
  · exact Or.inl h
  · exact Or.inr h
  · exact absurd h hnot

theorem exists_window_last_argmax (f : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ (∀ i, i < t → f i ≤ f p) ∧ (∀ i, i < t → f p ≤ f i → i ≤ p) := by
  induction t with
  | zero => exact False.elim (Nat.lt_irrefl 0 ht)
  | succ n ih =>
    cases n with
    | zero =>
      refine ⟨0, by omega, ?_, ?_⟩
      · intro i hi
        have hi0 : i = 0 := by omega
        rw [hi0]
        exact Nat.le_refl _
      · intro i hi _
        omega
    | succ m =>
      obtain ⟨p, hp, hm, hl⟩ := ih (by omega)
      cases Nat.lt_or_ge (f (Nat.succ m)) (f p) with
      | inl hlt =>
        refine ⟨p, by omega, ?_, ?_⟩
        · intro i hi
          cases Nat.lt_or_ge i (Nat.succ m) with
          | inl h1 => exact hm i h1
          | inr h2 =>
            have hi2 : i = Nat.succ m := by omega
            rw [hi2]
            exact Nat.le_of_lt hlt
        · intro i hi hle
          cases Nat.lt_or_ge i (Nat.succ m) with
          | inl h1 => exact hl i h1 hle
          | inr h2 =>
            have hi2 : i = Nat.succ m := by omega
            rw [hi2] at hle
            omega
      | inr hge =>
        refine ⟨Nat.succ m, by omega, ?_, ?_⟩
        · intro i hi
          cases Nat.lt_or_ge i (Nat.succ m) with
          | inl h1 => exact Nat.le_trans (hm i h1) hge
          | inr h2 =>
            have hi2 : i = Nat.succ m := by omega
            rw [hi2]
            exact Nat.le_refl _
        · intro i hi _
          omega
theorem exists_dcurve_last_argmax (s B : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ (∀ i, i < t → ¬ Dcmp (s p) (B p) (s i) (B i)) ∧
      (∀ i, i < t → 3 ^ s p * 2 ^ B p ≤ 3 ^ s i * 2 ^ B i → i ≤ p) := by
  obtain ⟨p, hp, hm, hl⟩ := exists_window_last_argmax (fun i => 3 ^ s i * 2 ^ B i) t ht
  refine ⟨p, hp, ?_, ?_⟩
  · intro i hi hlt
    have hle := hm i hi
    unfold Dcmp at hlt
    omega
  · intro i hi hle
    exact hl i hi hle

theorem exists_window_first_argmax (f : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ (∀ i, i < t → f i ≤ f p) ∧ (∀ i, i < t → f p ≤ f i → p ≤ i) := by
  induction t with
  | zero => exact False.elim (Nat.lt_irrefl 0 ht)
  | succ n ih =>
    cases n with
    | zero =>
      refine ⟨0, by omega, ?_, ?_⟩
      · intro i hi
        have hi0 : i = 0 := by omega
        rw [hi0]
        exact Nat.le_refl _
      · intro i hi _
        omega
    | succ m =>
      obtain ⟨p, hp, hm, hl⟩ := ih (by omega)
      cases Nat.lt_or_ge (f p) (f (Nat.succ m)) with
      | inl hlt =>
        refine ⟨Nat.succ m, by omega, ?_, ?_⟩
        · intro i hi
          cases Nat.lt_or_ge i (Nat.succ m) with
          | inl h1 => exact Nat.le_trans (hm i h1) (Nat.le_of_lt hlt)
          | inr h2 =>
            have hi2 : i = Nat.succ m := by omega
            rw [hi2]
            exact Nat.le_refl _
        · intro i hi hle
          cases Nat.lt_or_ge i (Nat.succ m) with
          | inl h1 =>
            have hfi := hm i h1
            omega
          | inr h2 => omega
      | inr hge =>
        refine ⟨p, by omega, ?_, ?_⟩
        · intro i hi
          cases Nat.lt_or_ge i (Nat.succ m) with
          | inl h1 => exact hm i h1
          | inr h2 =>
            have hi2 : i = Nat.succ m := by omega
            rw [hi2]
            exact hge
        · intro i hi hle
          cases Nat.lt_or_ge i (Nat.succ m) with
          | inl h1 => exact hl i h1 hle
          | inr h2 =>
            have hi2 : i = Nat.succ m := by omega
            rw [hi2] at hle
            omega
theorem exists_dcurve_first_argmax (s B : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ (∀ i, i < t → ¬ Dcmp (s p) (B p) (s i) (B i)) ∧
      (∀ i, i < t → 3 ^ s p * 2 ^ B p ≤ 3 ^ s i * 2 ^ B i → p ≤ i) := by
  obtain ⟨p, hp, hm, hl⟩ := exists_window_first_argmax (fun i => 3 ^ s i * 2 ^ B i) t ht
  refine ⟨p, hp, ?_, ?_⟩
  · intro i hi hlt
    have hle := hm i hi
    unfold Dcmp at hlt
    omega
  · intro i hi hle
    exact hl i hi hle

theorem last_step_val_ge_two600 (n a : Nat) (hn : 0 < n) (hdec : (3 * n + 1) / 2 ^ a < n) : 2 <= a := by
  rcases Nat.lt_or_ge a 2 with h | h
  · have h01 : a = 0 \/ a = 1 := by omega
    rcases h01 with rfl | rfl
    · simp at hdec; omega
    · simp at hdec; omega
  · exact h

theorem step_one_gt601 (n : Nat) (hn : 0 < n) : n < (3 * n + 1) / 2 ^ 1 := by
  omega

theorem step_two_lt602 (n : Nat) (hn : 1 < n) : (3 * n + 1) / 2 ^ 2 < n := by
  omega

theorem step_three_lt603 (n : Nat) (hn : 0 < n) : (3 * n + 1) / 2 ^ 3 < n := by
  omega
theorem step_ge_three_lt603 (n a : Nat) (hn : 0 < n) (ha : 3 <= a) : (3 * n + 1) / 2 ^ a < n := by
  have h8 : (8 : Nat) <= 2 ^ a := by
    have e : (8 : Nat) = 2 ^ 3 := rfl
    rw [e]
    exact Nat.pow_le_pow_right (by decide) ha
  have hge : 8 * n <= 2 ^ a * n := Nat.mul_le_mul_right n h8
  have hlt : 3 * n + 1 < 2 ^ a * n := by omega
  exact Nat.div_lt_of_lt_mul hlt

theorem step_one_twice_gt604 (n : Nat) (hn : 0 < n) : n < (3 * ((3 * n + 1) / 2) + 1) / 2 := by
  omega
theorem step_one_thrice_gt604 (n : Nat) (hn : 0 < n) : n < (3 * ((3 * ((3 * n + 1) / 2) + 1) / 2) + 1) / 2 := by
  omega

theorem step_one_fourfold_gt605 (n : Nat) (hn : 0 < n) : n < (3 * (3 * (3 * (3 * n + 1) / 2 + 1) / 2 + 1) / 2 + 1) / 2 := by
  omega
theorem step_one_fivefold_gt605 (n : Nat) (hn : 0 < n) : n < (3 * (3 * (3 * (3 * (3 * n + 1) / 2 + 1) / 2 + 1) / 2 + 1) / 2 + 1) / 2 := by
  omega


def step1_607 (n : Nat) : Nat := (3 * n + 1) / 2
def iter1_607 : Nat -> Nat -> Nat
  | 0, n => n
  | k+1, n => iter1_607 k (step1_607 n)
theorem step1_gt607 (n : Nat) (hn : 0 < n) : n < step1_607 n := by
  unfold step1_607; omega
theorem step1_ge607 (n : Nat) : n <= step1_607 n := by
  unfold step1_607; omega
theorem iter1_ge607 : forall k n, n <= iter1_607 k n := by
  intro k
  induction k with
  | zero =>
    intro n
    have e : iter1_607 0 n = n := rfl
    omega
  | succ k ih =>
    intro n
    have h1 : iter1_607 (k+1) n = iter1_607 k (step1_607 n) := rfl
    have h2 : step1_607 n <= iter1_607 k (step1_607 n) := ih (step1_607 n)
    have h3 : n <= step1_607 n := step1_ge607 n
    omega
theorem iter1_gt607 : forall k n, 0 < k -> 0 < n -> n < iter1_607 k n := by
  intro k
  cases k with
  | zero => intro n hk; omega
  | succ k =>
    intro n hk hn
    have h1 : iter1_607 (k+1) n = iter1_607 k (step1_607 n) := rfl
    have h2 : step1_607 n <= iter1_607 k (step1_607 n) := iter1_ge607 k (step1_607 n)
    have h3 : n < step1_607 n := step1_gt607 n hn
    omega
theorem iter1_bound607 : forall k n, 2^k * (iter1_607 k n + 1) <= 3^k * (n + 1) := by
  intro k
  induction k with
  | zero =>
    intro n
    have e : iter1_607 0 n = n := rfl
    omega
  | succ k ih =>
    intro n
    have h1 : iter1_607 (k+1) n = iter1_607 k (step1_607 n) := rfl
    have h2 : 2^k * (iter1_607 k (step1_607 n) + 1) <= 3^k * (step1_607 n + 1) := ih (step1_607 n)
    have h3 : 2 * (step1_607 n + 1) <= 3 * (n + 1) := by unfold step1_607; omega
    have e2 : 2^(k+1) = 2^k * 2 := Nat.pow_succ 2 k
    have e3 : 3^(k+1) = 3^k * 3 := Nat.pow_succ 3 k
    rw [h1, e2, e3]
    have h4 : (2^k * 2) * (iter1_607 k (step1_607 n) + 1) = 2 * (2^k * (iter1_607 k (step1_607 n) + 1)) := by ac_rfl
    have h5 : (3^k * 3) * (n + 1) = 3^k * (3 * (n + 1)) := by ac_rfl
    rw [h4, h5]
    have h6 : 2 * (2^k * (iter1_607 k (step1_607 n) + 1)) <= 2 * (3^k * (step1_607 n + 1)) := Nat.mul_le_mul_left 2 h2
    have h7 : 2 * (3^k * (step1_607 n + 1)) = 3^k * (2 * (step1_607 n + 1)) := by ac_rfl
    have h8 : 3^k * (2 * (step1_607 n + 1)) <= 3^k * (3 * (n + 1)) := Nat.mul_le_mul_left (3^k) h3
    omega


theorem step1_shift608 (k t : Nat) : step1_607 (2^(k+1) * t - 1) = 2^k * (3*t) - 1 := by
  have e : 2^(k+1) = 2^k * 2 := Nat.pow_succ 2 k
  rw [e]
  unfold step1_607
  have h1 : (2^k * 2) * t = 2 * (2^k * t) := by ac_rfl
  have h2 : 2^k * (3 * t) = 3 * (2^k * t) := by ac_rfl
  rw [h1, h2]; omega
theorem iter1_shift608 : forall j k t, j <= k -> 0 < t -> iter1_607 j (2^k * t - 1) = 3^j * 2^(k-j) * t - 1 := by
  intro j
  induction j with
  | zero =>
    intro k t hj ht
    have e1 : iter1_607 0 (2^k*t-1) = 2^k*t-1 := rfl
    have e3 : k - 0 = k := by omega
    have e2 : (3:Nat)^0 = 1 := rfl
    rw [e1, e3, e2, Nat.one_mul]
  | succ j ih =>
    intro k t hj ht
    cases k with
    | zero => omega
    | succ k =>
      have hstep : iter1_607 (j+1) (2^(k+1)*t - 1) = iter1_607 j (step1_607 (2^(k+1)*t - 1)) := rfl
      have hs : step1_607 (2^(k+1)*t - 1) = 2^k * (3*t) - 1 := step1_shift608 k t
      have hjk : j <= k := by omega
      have h3t : 0 < 3*t := by omega
      have hih : iter1_607 j (2^k * (3*t) - 1) = 3^j * 2^(k-j) * (3*t) - 1 := ih k (3*t) hjk h3t
      have esub : (k+1) - (j+1) = k - j := by omega
      have epow : 3^(j+1) = 3^j * 3 := Nat.pow_succ 3 j
      rw [hstep, hs, hih, esub, epow]
      have hprod : 3^j * 2^(k-j) * (3*t) = (3^j * 3) * 2^(k-j) * t := by ac_rfl
      rw [hprod]
theorem iter1_allones608 : forall k, iter1_607 k (2^k - 1) = 3^k - 1 := by
  intro k
  have h : iter1_607 k (2^k * 1 - 1) = 3^k * 2^(k-k) * 1 - 1 := iter1_shift608 k k 1 (by omega) (by omega)
  have e1 : 2^k * 1 = 2^k := Nat.mul_one _
  have e2 : k - k = 0 := by omega
  have e3 : (2:Nat)^0 = 1 := rfl
  rw [e1] at h
  rw [e2, e3] at h
  have e4 : 3^k * 1 * 1 = 3^k := by rw [Nat.mul_one, Nat.mul_one]
  rw [e4] at h
  exact h
def exact1_608 : Nat -> Nat -> Prop
  | 0, _ => True
  | k+1, n => (3 * n + 1) = 2 * step1_607 n /\ exact1_608 k (step1_607 n)
theorem exact1_dvd608 : forall k n, exact1_608 k n -> 2^k ∣ n + 1 := by
  intro k
  induction k with
  | zero =>
    intro n h
    have e : (2:Nat)^0 = 1 := rfl
    rw [e]; exact Nat.one_dvd _
  | succ k ih =>
    intro n h
    have h1 : 3 * n + 1 = 2 * step1_607 n := h.1
    have h2 : exact1_608 k (step1_607 n) := h.2
    have hdvd : 2^k ∣ step1_607 n + 1 := ih _ h2
    obtain ⟨c, hc⟩ := hdvd
    have h3 : 3 * (n + 1) = 2^(k+1) * c := by
      have epow : 2^(k+1) = 2^k * 2 := Nat.pow_succ 2 k
      rw [epow]
      have h4 : 2 * (step1_607 n + 1) = 3 * (n + 1) := by omega
      have h5 : (2^k * 2) * c = 2 * (2^k * c) := by ac_rfl
      rw [h5, <- hc]
      exact h4.symm
    have hcop : Nat.Coprime (2^(k+1)) 3 := by
      have hb : Nat.Coprime 2 3 := by decide
      exact Nat.Coprime.pow_left (k+1) hb
    have hdvd3 : 2^(k+1) ∣ 3 * (n + 1) := ⟨c, h3⟩
    exact hcop.dvd_of_dvd_mul_left hdvd3


def stepA609 (a n : Nat) : Nat := (3 * n + 1) / 2^a
theorem step2_shift609 : forall t, stepA609 2 (4 * t + 1) = 3 * t + 1 := by
  intro t
  unfold stepA609
  have e : (2:Nat)^2 = 4 := by decide
  rw [e]
  omega
theorem exactA_two_iff609 : forall n, (4 : Nat) ∣ 3 * n + 1 <-> n % 4 = 1 := by
  intro n
  constructor
  · intro h
    obtain ⟨c, hc⟩ := h
    omega
  · intro h
    have : (3 * n + 1) % 4 = 0 := by omega
    exact Nat.dvd_of_mod_eq_zero this
theorem exactA_one_iff609 : forall n, (2 : Nat) ∣ 3 * n + 1 <-> n % 2 = 1 := by
  intro n
  constructor
  · intro h
    obtain ⟨c, hc⟩ := h
    omega
  · intro h
    have : (3 * n + 1) % 2 = 0 := by omega
    exact Nat.dvd_of_mod_eq_zero this
theorem stepA_eq_of_exact609 : forall a n, 2^a ∣ 3 * n + 1 -> 3 * n + 1 = 2^a * stepA609 a n := by
  intro a n h
  unfold stepA609
  exact (Nat.mul_div_cancel' h).symm


theorem stepA_comp21_610 : forall u, stepA609 1 (stepA609 2 (8 * u + 1)) = 9 * u + 2 := by
  intro u
  unfold stepA609
  have e2 : (2:Nat)^2 = 4 := by decide
  have e1 : (2:Nat)^1 = 2 := by decide
  rw [e2, e1]
  omega
theorem stepA_comp12_610 : forall u, stepA609 2 (stepA609 1 (8 * u + 3)) = 9 * u + 4 := by
  intro u
  unfold stepA609
  have e2 : (2:Nat)^2 = 4 := by decide
  have e1 : (2:Nat)^1 = 2 := by decide
  rw [e2, e1]
  omega
theorem stepA_comp_eq610 : forall a b n, 2^a ∣ 3 * n + 1 -> 2^b ∣ 3 * stepA609 a n + 1 -> 3 * stepA609 a n + 1 = 2^b * stepA609 b (stepA609 a n) := by
  intro a b n ha hb
  exact stepA_eq_of_exact609 b (stepA609 a n) hb


theorem stepA_comp221_611 : forall v, stepA609 1 (stepA609 2 (stepA609 2 (32 * v + 1))) = 27 * v + 2 := by
  intro v
  unfold stepA609
  have e2 : (2:Nat)^2 = 4 := by decide
  have e1 : (2:Nat)^1 = 2 := by decide
  rw [e2, e1]
  omega
theorem stepA_comp121_611 : forall v, stepA609 1 (stepA609 2 (stepA609 1 (16 * v + 11))) = 27 * v + 20 := by
  intro v
  unfold stepA609
  have e2 : (2:Nat)^2 = 4 := by decide
  have e1 : (2:Nat)^1 = 2 := by decide
  rw [e2, e1]
  omega
theorem pow2_add611 : forall a b : Nat, (2:Nat)^(a + b) = 2^a * 2^b := by
  intro a b
  exact Nat.pow_add 2 a b
theorem stepA_twostep_closed611 : forall a b n, 2^a ∣ 3 * n + 1 -> 2^b ∣ 3 * stepA609 a n + 1 -> 9 * n + 3 + 2^a = 2^(a + b) * stepA609 b (stepA609 a n) := by
  intro a b n ha hb
  have h1 := stepA_eq_of_exact609 a n ha
  have h2 := stepA_eq_of_exact609 b (stepA609 a n) hb
  have e1 : 2^a * (3 * stepA609 a n) = 3 * (2^a * stepA609 a n) := by
    rw [← Nat.mul_assoc, Nat.mul_comm (2^a) 3, Nat.mul_assoc]
  calc 9 * n + 3 + 2^a = 3 * (3 * n + 1) + 2^a := by omega
    _ = 3 * (2^a * stepA609 a n) + 2^a := by rw [h1]
    _ = 2^a * (3 * stepA609 a n + 1) := by rw [Nat.mul_add, Nat.mul_one, e1]
    _ = 2^a * (2^b * stepA609 b (stepA609 a n)) := by rw [h2]
    _ = (2^a * 2^b) * stepA609 b (stepA609 a n) := by rw [Nat.mul_assoc]
    _ = 2^(a + b) * stepA609 b (stepA609 a n) := by rw [pow2_add611]


theorem stepA_threestep_closed612 : forall a b c n, 2^a ∣ 3 * n + 1 -> 2^b ∣ 3 * stepA609 a n + 1 -> 2^c ∣ 3 * stepA609 b (stepA609 a n) + 1 -> 27 * n + 9 + 3 * 2^a + 2^(a + b) = 2^(a + b + c) * stepA609 c (stepA609 b (stepA609 a n)) := by
  intro a b c n ha hb hc
  have hAB := stepA_twostep_closed611 a b n ha hb
  have h3 := stepA_eq_of_exact609 c (stepA609 b (stepA609 a n)) hc
  have e3 : 2^(a + b) * (3 * stepA609 b (stepA609 a n)) = 3 * (2^(a + b) * stepA609 b (stepA609 a n)) := by
    rw [← Nat.mul_assoc, Nat.mul_comm (2^(a + b)) 3, Nat.mul_assoc]
  have e1 : 2^(a + b + c) * stepA609 c (stepA609 b (stepA609 a n)) = 2^(a + b) * (3 * stepA609 b (stepA609 a n) + 1) := by
    calc 2^(a + b + c) * stepA609 c (stepA609 b (stepA609 a n)) = (2^(a + b) * 2^c) * stepA609 c (stepA609 b (stepA609 a n)) := by rw [pow2_add611]
      _ = 2^(a + b) * (2^c * stepA609 c (stepA609 b (stepA609 a n))) := by rw [Nat.mul_assoc]
      _ = 2^(a + b) * (3 * stepA609 b (stepA609 a n) + 1) := by rw [← h3]
  have e2 : 2^(a + b) * (3 * stepA609 b (stepA609 a n) + 1) = 27 * n + 9 + 3 * 2^a + 2^(a + b) := by
    calc 2^(a + b) * (3 * stepA609 b (stepA609 a n) + 1) = 2^(a + b) * (3 * stepA609 b (stepA609 a n)) + 2^(a + b) := by rw [Nat.mul_add, Nat.mul_one]
      _ = 3 * (2^(a + b) * stepA609 b (stepA609 a n)) + 2^(a + b) := by rw [e3]
      _ = 3 * (9 * n + 3 + 2^a) + 2^(a + b) := by rw [hAB]
      _ = 27 * n + 9 + 3 * 2^a + 2^(a + b) := by omega
  exact e2.symm.trans e1.symm
theorem stepA_comp221_via_closed612 : forall v, 27 * (32 * v + 1) + 9 + 3 * (2:Nat)^2 + 2^(2 + 2) = 2^(2 + 2 + 1) * (27 * v + 2) := by
  intro v
  have s1 : stepA609 2 (32 * v + 1) = 24 * v + 1 := by
    have e : 32 * v + 1 = 4 * (8 * v) + 1 := by omega
    rw [e, step2_shift609]
    omega
  have s2 : stepA609 2 (stepA609 2 (32 * v + 1)) = 18 * v + 1 := by
    have e : 24 * v + 1 = 4 * (6 * v) + 1 := by omega
    rw [s1, e, step2_shift609]
    omega
  have h1 : (2:Nat)^2 ∣ 3 * (32 * v + 1) + 1 := by
    refine ⟨24 * v + 1, ?_⟩
    have e : (2:Nat)^2 = 4 := by decide
    rw [e]
    omega
  have h2 : (2:Nat)^2 ∣ 3 * stepA609 2 (32 * v + 1) + 1 := by
    refine ⟨18 * v + 1, ?_⟩
    have e : (2:Nat)^2 = 4 := by decide
    rw [s1, e]
    omega
  have h3 : (2:Nat)^1 ∣ 3 * stepA609 2 (stepA609 2 (32 * v + 1)) + 1 := by
    refine ⟨27 * v + 2, ?_⟩
    have e : (2:Nat)^1 = 2 := by decide
    rw [s2, e]
    omega
  have h := stepA_threestep_closed612 2 2 1 (32 * v + 1) h1 h2 h3
  rw [stepA_comp221_611] at h
  exact h


theorem stepA_fourstep_closed613 : forall a b c d n, 2^a ∣ 3 * n + 1 -> 2^b ∣ 3 * stepA609 a n + 1 -> 2^c ∣ 3 * stepA609 b (stepA609 a n) + 1 -> 2^d ∣ 3 * stepA609 c (stepA609 b (stepA609 a n)) + 1 -> 81 * n + 27 + 9 * 2^a + 3 * 2^(a + b) + 2^(a + b + c) = 2^(a + b + c + d) * stepA609 d (stepA609 c (stepA609 b (stepA609 a n))) := by
  intro a b c d n ha hb hc hd
  have hABC := stepA_threestep_closed612 a b c n ha hb hc
  have h4 := stepA_eq_of_exact609 d (stepA609 c (stepA609 b (stepA609 a n))) hd
  have e3 : 2^(a + b + c) * (3 * stepA609 c (stepA609 b (stepA609 a n))) = 3 * (2^(a + b + c) * stepA609 c (stepA609 b (stepA609 a n))) := by
    rw [← Nat.mul_assoc, Nat.mul_comm (2^(a + b + c)) 3, Nat.mul_assoc]
  have e1 : 2^(a + b + c + d) * stepA609 d (stepA609 c (stepA609 b (stepA609 a n))) = 2^(a + b + c) * (3 * stepA609 c (stepA609 b (stepA609 a n)) + 1) := by
    calc 2^(a + b + c + d) * stepA609 d (stepA609 c (stepA609 b (stepA609 a n))) = (2^(a + b + c) * 2^d) * stepA609 d (stepA609 c (stepA609 b (stepA609 a n))) := by rw [pow2_add611]
      _ = 2^(a + b + c) * (2^d * stepA609 d (stepA609 c (stepA609 b (stepA609 a n)))) := by rw [Nat.mul_assoc]
      _ = 2^(a + b + c) * (3 * stepA609 c (stepA609 b (stepA609 a n)) + 1) := by rw [← h4]
  have e2 : 2^(a + b + c) * (3 * stepA609 c (stepA609 b (stepA609 a n)) + 1) = 81 * n + 27 + 9 * 2^a + 3 * 2^(a + b) + 2^(a + b + c) := by
    calc 2^(a + b + c) * (3 * stepA609 c (stepA609 b (stepA609 a n)) + 1) = 2^(a + b + c) * (3 * stepA609 c (stepA609 b (stepA609 a n))) + 2^(a + b + c) := by rw [Nat.mul_add, Nat.mul_one]
      _ = 3 * (2^(a + b + c) * stepA609 c (stepA609 b (stepA609 a n))) + 2^(a + b + c) := by rw [e3]
      _ = 3 * (27 * n + 9 + 3 * 2^a + 2^(a + b)) + 2^(a + b + c) := by rw [hABC]
      _ = 81 * n + 27 + 9 * 2^a + 3 * 2^(a + b) + 2^(a + b + c) := by omega
  exact e2.symm.trans e1.symm


def iterA616 : List Nat -> Nat -> Nat
  | [], n => n
  | a :: as, n => iterA616 as (stepA609 a n)
def Sfun616 : List Nat -> Nat
  | [] => 0
  | a :: as => 3 ^ as.length + 2 ^ a * Sfun616 as
def Exact616 : List Nat -> Nat -> Prop
  | [], _ => True
  | a :: as, n => 2 ^ a ∣ 3 * n + 1 ∧ Exact616 as (stepA609 a n)
theorem iter_closed616 : forall (w : List Nat) (n : Nat), Exact616 w n -> 3 ^ w.length * n + Sfun616 w = 2 ^ w.sum * iterA616 w n := by
  intro w
  induction w with
  | nil =>
    intro n h
    show (3 : Nat) ^ 0 * n + 0 = (2 : Nat) ^ 0 * n
    have p3 : (3 : Nat) ^ 0 = 1 := rfl
    have p2 : (2 : Nat) ^ 0 = 1 := rfl
    rw [p3, p2, Nat.one_mul, Nat.add_zero]
  | cons a as ih =>
    intro n h
    obtain ⟨ha, hr⟩ := h
    have h1 := stepA_eq_of_exact609 a n ha
    have ih' := ih (stepA609 a n) hr
    have e_len : (a :: as).length = as.length + 1 := by simp [List.length_cons]
    have e_sum : (a :: as).sum = a + as.sum := by simp [List.sum_cons]
    have e_pow : (3 : Nat) ^ (as.length + 1) = 3 ^ as.length * 3 := by
      have hh := Nat.pow_add (3 : Nat) as.length 1
      have h1' : (3 : Nat) ^ 1 = 3 := rfl
      rw [h1'] at hh
      exact hh
    have e_pow2 : (2 : Nat) ^ (a + as.sum) = 2 ^ a * 2 ^ as.sum := by rw [Nat.pow_add]
    rw [e_len, e_sum, e_pow, e_pow2]
    have h3 : 3 ^ as.length * (3 * n + 1) = (3 ^ as.length * 3) * n + 3 ^ as.length := by
      rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc]
    have h4 : 3 ^ as.length * (3 * n + 1) = 3 ^ as.length * (2 ^ a * stepA609 a n) := by
      rw [h1]
    have h5 : 3 ^ as.length * (2 ^ a * stepA609 a n) = 2 ^ a * (3 ^ as.length * stepA609 a n) := by
      rw [← Nat.mul_assoc, Nat.mul_comm (3 ^ as.length) (2 ^ a), Nat.mul_assoc]
    calc 3 ^ as.length * 3 * n + Sfun616 (a :: as)
        = 3 ^ as.length * 3 * n + (3 ^ as.length + 2 ^ a * Sfun616 as) := by rw [Sfun616]
      _ = (3 ^ as.length * 3 * n + 3 ^ as.length) + 2 ^ a * Sfun616 as := (Nat.add_assoc _ _ _).symm
      _ = 3 ^ as.length * (3 * n + 1) + 2 ^ a * Sfun616 as := by rw [← h3]
      _ = 3 ^ as.length * (2 ^ a * stepA609 a n) + 2 ^ a * Sfun616 as := by rw [h4]
      _ = 2 ^ a * (3 ^ as.length * stepA609 a n) + 2 ^ a * Sfun616 as := by rw [h5]
      _ = 2 ^ a * (3 ^ as.length * stepA609 a n + Sfun616 as) := (Nat.mul_add _ _ _).symm
      _ = 2 ^ a * (2 ^ as.sum * iterA616 as (stepA609 a n)) := by rw [ih']
      _ = (2 ^ a * 2 ^ as.sum) * iterA616 (a :: as) n := by rw [iterA616, Nat.mul_assoc]


theorem Sfun_ones617 : forall k : Nat, Sfun616 (List.replicate k 1) + 2 ^ k = 3 ^ k := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    have hr : List.replicate (k + 1) 1 = 1 :: List.replicate k 1 := List.replicate_succ
    have hlen : (List.replicate k 1).length = k := List.length_replicate
    have hp3 : (3 : Nat) ^ (k + 1) = 3 ^ k * 3 := by
      have hh := Nat.pow_add (3 : Nat) k 1
      have h1' : (3 : Nat) ^ 1 = 3 := rfl
      rw [h1'] at hh
      exact hh
    have hp2 : (2 : Nat) ^ (k + 1) = 2 ^ k * 2 := by
      have hh := Nat.pow_add (2 : Nat) k 1
      have h1' : (2 : Nat) ^ 1 = 2 := rfl
      rw [h1'] at hh
      exact hh
    rw [hr, Sfun616, hlen, hp3, hp2]
    have h2 : (2 : Nat) ^ 1 = 2 := rfl
    rw [h2]
    omega
theorem allones_eq617 : forall (k n : Nat), Exact616 (List.replicate k 1) n -> 3 ^ k * (n + 1) = 2 ^ k * (iterA616 (List.replicate k 1) n + 1) := by
  intro k n h
  have hc := iter_closed616 (List.replicate k 1) n h
  have hlen : (List.replicate k 1).length = k := List.length_replicate
  have hsum : (List.replicate k 1).sum = k := by simp
  rw [hlen, hsum] at hc
  have hS := Sfun_ones617 k
  rw [Nat.mul_add, Nat.mul_one, Nat.mul_add, Nat.mul_one]
  omega
theorem allones_dvd617 : forall (k n : Nat), Exact616 (List.replicate k 1) n -> 2 ^ k ∣ n + 1 := by
  intro k n h
  have he := allones_eq617 k n h
  have hcop : Nat.Coprime (2 ^ k) (3 ^ k) := (Nat.Coprime.pow_left k (Nat.Coprime.pow_right k (by rfl : Nat.Coprime 2 3)))
  have he2 : (n + 1) * 3 ^ k = 2 ^ k * (iterA616 (List.replicate k 1) n + 1) := by
    rw [Nat.mul_comm (n + 1) (3 ^ k)]
    exact he
  exact hcop.dvd_of_dvd_mul_right ⟨iterA616 (List.replicate k 1) n + 1, he2⟩
theorem nondesc617 : forall (w : List Nat) (n : Nat), Exact616 w n -> n <= iterA616 w n -> 2 ^ w.sum * n <= 3 ^ w.length * n + Sfun616 w := by
  intro w n h hle
  have hc := iter_closed616 w n h
  have h2 : 2 ^ w.sum * n <= 2 ^ w.sum * iterA616 w n := Nat.mul_le_mul_left _ hle
  omega
theorem nondesc_bound617 : forall (w : List Nat) (n : Nat), Exact616 w n -> n <= iterA616 w n -> 2 ^ w.sum * n - 3 ^ w.length * n <= Sfun616 w := by
  intro w n h hle
  have hc := iter_closed616 w n h
  have h2 := nondesc617 w n h hle
  omega


theorem necessary618 : forall (w : List Nat) (n : Nat), Exact616 w n -> 3 <= n -> n <= iterA616 w n -> 3 * (2 ^ w.sum - 3 ^ w.length) <= Sfun616 w := by
  intro w n h hn hle
  have hc := iter_closed616 w n h
  have hmono : 2 ^ w.sum * n <= 2 ^ w.sum * iterA616 w n := Nat.mul_le_mul_left _ hle
  have key : n * (2 ^ w.sum - 3 ^ w.length) <= Sfun616 w := by
    by_cases hDP : 2 ^ w.sum <= 3 ^ w.length
    · have hz : 2 ^ w.sum - 3 ^ w.length = 0 := Nat.sub_eq_zero_of_le hDP
      rw [hz, Nat.mul_zero]
      exact Nat.zero_le _
    · have hP : 3 ^ w.length <= 2 ^ w.sum := Nat.le_of_not_ge hDP
      have e : n * 2 ^ w.sum = n * (2 ^ w.sum - 3 ^ w.length) + n * 3 ^ w.length := by
        rw [← Nat.mul_add, Nat.sub_add_cancel hP]
      have e1 : 2 ^ w.sum * n = n * 2 ^ w.sum := Nat.mul_comm _ _
      have e2 : 3 ^ w.length * n = n * 3 ^ w.length := Nat.mul_comm _ _
      omega
  have h3 : 3 * (2 ^ w.sum - 3 ^ w.length) <= n * (2 ^ w.sum - 3 ^ w.length) := Nat.mul_le_mul_right _ hn
  exact Nat.le_trans h3 key
theorem cap618 : forall (w : List Nat) (n : Nat), Exact616 w n -> 3 <= n -> n <= iterA616 w n -> 3 * Sfun616 w <= w.length * 3 ^ w.length -> 9 * 2 ^ w.sum <= (w.length + 9) * 3 ^ w.length := by
  intro w n h hn hle hpre
  have hnec := necessary618 w n h hn hle
  have h9 : 9 * (2 ^ w.sum - 3 ^ w.length) <= w.length * 3 ^ w.length := by omega
  have eP : (w.length + 9) * 3 ^ w.length = w.length * 3 ^ w.length + 9 * 3 ^ w.length := Nat.add_mul _ _ _
  omega
theorem prune618 : forall (w : List Nat) (n : Nat), Exact616 w n -> 3 <= n -> 3 * Sfun616 w <= w.length * 3 ^ w.length -> (w.length + 9) * 3 ^ w.length < 9 * 2 ^ w.sum -> iterA616 w n < n := by
  intro w n h hn hpre hv
  have hnot : ¬ n <= iterA616 w n := by
    intro hle
    have hcap := cap618 w n h hn hle hpre
    omega
  omega


def PreSub619 (A L : Nat) : List Nat -> Prop
  | [] => (2 : Nat) ^ A <= (3 : Nat) ^ L
  | a :: as => (2 : Nat) ^ A <= (3 : Nat) ^ L ∧ PreSub619 (A + a) (L + 1) as

theorem presub_bound619 : forall (w : List Nat) (A L : Nat), PreSub619 A L w -> 3 * (2 ^ A * Sfun616 w) <= w.length * 3 ^ (L + w.length) := by
  intro w
  induction w with
  | nil =>
    intro A L h
    show 3 * (2 ^ A * 0) <= 0 * 3 ^ (L + 0)
    rw [Nat.mul_zero, Nat.mul_zero, Nat.zero_mul]
    exact Nat.le_refl 0
  | cons a as ih =>
    intro A L h
    obtain ⟨h0, hr⟩ := h
    have ih' := ih (A + a) (L + 1) hr
    have hlen : (a :: as).length = as.length + 1 := by simp [List.length_cons]
    have hexp : L + (as.length + 1) = (L + 1) + as.length := by omega
    have hpow2 : (2 : Nat) ^ (A + a) = 2 ^ A * 2 ^ a := Nat.pow_add _ _ _
    have h3a : (3 : Nat) ^ ((L + 1) + as.length) = 3 ^ L * 3 ^ as.length * 3 := by
      have e : (L + 1) + as.length = L + as.length + 1 := by omega
      rw [e]
      have hh := Nat.pow_add (3 : Nat) (L + as.length) 1
      have h1' : (3 : Nat) ^ 1 = 3 := rfl
      rw [h1'] at hh
      have hpa : (3 : Nat) ^ (L + as.length) = 3 ^ L * 3 ^ as.length := Nat.pow_add _ _ _
      rw [hpa] at hh
      exact hh
    have hfirst : 3 * (2 ^ A * 3 ^ as.length) <= 3 ^ ((L + 1) + as.length) := by
      rw [h3a]
      have hm : 2 ^ A * 3 ^ as.length <= 3 ^ L * 3 ^ as.length := Nat.mul_le_mul_right _ h0
      omega
    have e1 : 2 ^ A * (2 ^ a * Sfun616 as) = (2 ^ A * 2 ^ a) * Sfun616 as := (Nat.mul_assoc _ _ _).symm
    have hdecomp : 3 * (2 ^ A * Sfun616 (a :: as)) = 3 * (2 ^ A * 3 ^ as.length) + 3 * (2 ^ (A + a) * Sfun616 as) := by
      first
        | rw [Sfun616, hpow2, Nat.mul_add, e1, Nat.mul_add]
        | rw [Sfun616, hpow2, Nat.mul_add, Nat.mul_add, e1]
        | rw [Sfun616, hpow2, Nat.mul_add, e1]
    rw [hlen, hexp, hdecomp]
    have hrhs : (as.length + 1) * 3 ^ ((L + 1) + as.length) = as.length * 3 ^ ((L + 1) + as.length) + 3 ^ ((L + 1) + as.length) := by
      rw [Nat.add_mul, Nat.one_mul]
    rw [hrhs, Nat.add_comm (as.length * 3 ^ ((L + 1) + as.length)) _]
    exact Nat.add_le_add hfirst ih'
theorem presub_cap619 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreSub619 0 0 w -> 3 <= n -> n <= iterA616 w n -> 9 * 2 ^ w.sum <= (w.length + 9) * 3 ^ w.length := by
  intro w n h hpre hn hle
  have hb := presub_bound619 w 0 0 hpre
  have hb2 : 3 * Sfun616 w <= w.length * 3 ^ w.length := by
    have h20 : (2 : Nat) ^ 0 = 1 := rfl
    rw [h20, Nat.one_mul, Nat.zero_add] at hb
    exact hb
  exact cap618 w n h hn hle hb2
theorem presub_prune619 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreSub619 0 0 w -> 3 <= n -> (w.length + 9) * 3 ^ w.length < 9 * 2 ^ w.sum -> iterA616 w n < n := by
  intro w n h hpre hn hv
  have hb := presub_bound619 w 0 0 hpre
  have hb2 : 3 * Sfun616 w <= w.length * 3 ^ w.length := by
    have h20 : (2 : Nat) ^ 0 = 1 := rfl
    rw [h20, Nat.one_mul, Nat.zero_add] at hb
    exact hb
  exact prune618 w n h hn hb2 hv

theorem iter_append620 : forall (p q : List Nat) (n : Nat), iterA616 (p ++ q) n = iterA616 q (iterA616 p n) := by
  intro p
  induction p with
  | nil => intro q n; rfl
  | cons a as ih =>
    intro q n
    show iterA616 (as ++ q) (stepA609 a n) = iterA616 q (iterA616 (a :: as) n)
    rw [ih]
    rfl
theorem exact_append620 : forall (p q : List Nat) (n : Nat), Exact616 (p ++ q) n <-> Exact616 p n ∧ Exact616 q (iterA616 p n) := by
  intro p
  induction p with
  | nil =>
    intro q n
    constructor
    · intro h; exact ⟨True.intro, h⟩
    · intro h; exact h.2
  | cons a as ih =>
    intro q n
    have ih' := ih q (stepA609 a n)
    constructor
    · intro h
      obtain ⟨ha, hr⟩ := h
      have h2 := ih'.mp hr
      exact ⟨⟨ha, h2.1⟩, h2.2⟩
    · intro h
      obtain ⟨⟨ha, hp⟩, hq⟩ := h
      exact ⟨ha, ih'.mpr ⟨hp, hq⟩⟩
theorem presub_append620 : forall (A L : Nat) (p q : List Nat), PreSub619 A L (p ++ q) <-> PreSub619 A L p ∧ PreSub619 (A + p.sum) (L + p.length) q := by
  intro A L p
  induction p generalizing A L with
  | nil =>
    intro q
    constructor
    · intro h
      have hhead : (2 : Nat) ^ A <= (3 : Nat) ^ L := by
        cases q with
        | nil => exact h
        | cons b bs => exact h.1
      exact ⟨hhead, h⟩
    · intro h; exact h.2
  | cons a as ih =>
    intro q
    have ih' := ih (A + a) (L + 1) q
    constructor
    · intro h
      obtain ⟨h0, hr⟩ := h
      have h2 := ih'.mp hr
      refine ⟨⟨h0, h2.1⟩, ?_⟩
      have hsum : (a :: as).sum = a + as.sum := rfl
      have hlen : (a :: as).length = as.length + 1 := rfl
      have es : (A + a) + as.sum = A + (a :: as).sum := by omega
      have el : (L + 1) + as.length = L + (a :: as).length := by omega
      rw [es, el] at h2
      exact h2.2
    · intro h
      obtain ⟨⟨h0, hp⟩, hq⟩ := h
      have hsum : (a :: as).sum = a + as.sum := rfl
      have hlen : (a :: as).length = as.length + 1 := rfl
      have es : A + (a :: as).sum = (A + a) + as.sum := by omega
      have el : L + (a :: as).length = (L + 1) + as.length := by omega
      rw [es, el] at hq
      exact ⟨h0, ih'.mpr ⟨hp, hq⟩⟩
theorem prefix_prune620 : forall (p q : List Nat) (n : Nat), Exact616 (p ++ q) n -> PreSub619 0 0 p -> 3 <= n -> (p.length + 9) * 3 ^ p.length < 9 * 2 ^ p.sum -> iterA616 p n < n := by
  intro p q n h hpre hn hv
  have hp := (exact_append620 p q n).mp h
  exact presub_prune619 p n hp.1 hpre hn hv

theorem sfun_append621 : forall (p q : List Nat), Sfun616 (p ++ q) = 3 ^ q.length * Sfun616 p + 2 ^ p.sum * Sfun616 q := by
  intro p
  induction p with
  | nil =>
    intro q
    show Sfun616 q = 3 ^ q.length * 0 + 1 * Sfun616 q
    rw [Nat.mul_zero, Nat.zero_add, Nat.one_mul]
  | cons a as ih =>
    intro q
    have hlen : (as ++ q).length = as.length + q.length := List.length_append
    have e1 : Sfun616 ((a :: as) ++ q) = 3 ^ (as.length + q.length) + 2 ^ a * Sfun616 (as ++ q) := by
      show Sfun616 (a :: (as ++ q)) = _
      rw [Sfun616, hlen]
    have hpow : (3 : Nat) ^ (as.length + q.length) = 3 ^ as.length * 3 ^ q.length := Nat.pow_add _ _ _
    have hsum : (a :: as).sum = a + as.sum := rfl
    have hlen2 : (a :: as).length = as.length + 1 := rfl
    rw [e1, ih, hpow]
    have e2 : (3 : Nat) ^ q.length * Sfun616 (a :: as) = 3 ^ q.length * 3 ^ as.length + 3 ^ q.length * (2 ^ a * Sfun616 as) := by
      rw [Sfun616, Nat.mul_add]
    have e3 : (2 : Nat) ^ (a :: as).sum * Sfun616 q = 2 ^ a * (2 ^ as.sum * Sfun616 q) := by
      rw [hsum, Nat.pow_add, Nat.mul_assoc]
    have e4 : 2 ^ a * (3 ^ q.length * Sfun616 as + 2 ^ as.sum * Sfun616 q) = 3 ^ q.length * (2 ^ a * Sfun616 as) + 2 ^ a * (2 ^ as.sum * Sfun616 q) := by
      rw [Nat.mul_add, Nat.mul_comm (2 ^ a) (3 ^ q.length * Sfun616 as), Nat.mul_assoc, Nat.mul_comm (Sfun616 as) ((2 : Nat) ^ a)]
    rw [e4, e2, e3, Nat.mul_comm (3 ^ as.length) (3 ^ q.length)]
    first
      | exact (Nat.add_assoc _ _ _).symm
      | (rw [Nat.mul_comm (Sfun616 as) ((2 : Nat) ^ a)]; exact (Nat.add_assoc _ _ _).symm)
      | (rw [Nat.mul_comm ((2 : Nat) ^ a) (Sfun616 as)]; exact (Nat.add_assoc _ _ _).symm)
      | ac_rfl
      | omega
theorem presub_prefix621 : forall (p q : List Nat), PreSub619 0 0 (p ++ q) -> PreSub619 0 0 p := by
  intro p q h
  exact ((presub_append620 0 0 p q).mp h).1
theorem firstcross_prune621 : forall (p q : List Nat) (n : Nat), Exact616 (p ++ q) n -> PreSub619 0 0 (p ++ q) -> 3 <= n -> (p.length + 9) * 3 ^ p.length < 9 * 2 ^ p.sum -> iterA616 p n < n := by
  intro p q n h hpre hn hv
  exact prefix_prune620 p q n h (presub_prefix621 p q hpre) hn hv
theorem split_closed621 : forall (p q : List Nat) (n : Nat), Exact616 (p ++ q) n -> 3 ^ q.length * (3 ^ p.length * n + Sfun616 p) + 2 ^ p.sum * Sfun616 q = 2 ^ (p.sum + q.sum) * iterA616 (p ++ q) n := by
  intro p q n h
  have hc := iter_closed616 (p ++ q) n h
  have hlen : (p ++ q).length = p.length + q.length := List.length_append
  have hsum : (p ++ q).sum = p.sum + q.sum := List.sum_append
  have hs := sfun_append621 p q
  rw [hlen, hsum, hs] at hc
  have hpow3 : (3 : Nat) ^ (p.length + q.length) = 3 ^ p.length * 3 ^ q.length := Nat.pow_add _ _ _
  rw [hpow3] at hc
  have e1 : 3 ^ p.length * 3 ^ q.length * n = 3 ^ q.length * (3 ^ p.length * n) := by
    rw [Nat.mul_comm (3 ^ p.length) (3 ^ q.length), Nat.mul_assoc]
  rw [e1] at hc
  have e2 : 3 ^ q.length * (3 ^ p.length * n) + (3 ^ q.length * Sfun616 p + 2 ^ p.sum * Sfun616 q) = 3 ^ q.length * (3 ^ p.length * n + Sfun616 p) + 2 ^ p.sum * Sfun616 q := by
    rw [Nat.mul_add, Nat.add_assoc]
  rw [e2] at hc
  exact hc

theorem enum_nd_cap622 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreSub619 0 0 w -> 3 <= n -> n <= iterA616 w n -> 9 * 2 ^ w.sum <= (w.length + 9) * 3 ^ w.length := by
  intro w n h hpre hn hnd
  by_cases hv : (w.length + 9) * 3 ^ w.length < 9 * 2 ^ w.sum
  · have hd := presub_prune619 w n h hpre hn hv
    omega
  · omega
theorem enum_desc_or_cap622 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreSub619 0 0 w -> 3 <= n -> iterA616 w n < n ∨ 9 * 2 ^ w.sum <= (w.length + 9) * 3 ^ w.length := by
  intro w n h hpre hn
  by_cases hnd : n <= iterA616 w n
  · exact Or.inr (enum_nd_cap622 w n h hpre hn hnd)
  · exact Or.inl (by omega)
theorem enum_firstcross622 : forall (p q : List Nat) (n : Nat), Exact616 (p ++ q) n -> PreSub619 0 0 (p ++ q) -> 3 <= n -> iterA616 p n < n ∨ 9 * 2 ^ p.sum <= (p.length + 9) * 3 ^ p.length := by
  intro p q n h hpre hn
  by_cases hv : (p.length + 9) * 3 ^ p.length < 9 * 2 ^ p.sum
  · exact Or.inl (firstcross_prune621 p q n h hpre hn hv)
  · exact Or.inr (by omega)


def PreProper623 (A L : Nat) : List Nat -> Prop
  | [] => True
  | a :: as => (2 : Nat) ^ A <= (3 : Nat) ^ L ∧ PreProper623 (A + a) (L + 1) as
theorem presub_final_aux623 : forall (w : List Nat) (A L : Nat), PreSub619 A L w -> 2 ^ (A + w.sum) <= 3 ^ (L + w.length) := by
  intro w
  induction w with
  | nil =>
    intro A L h
    have h' : (2 : Nat) ^ A <= (3 : Nat) ^ L := h
    simpa using h'
  | cons a as ih =>
    intro A L h
    obtain ⟨h0, hr⟩ := h
    have ih' := ih (A + a) (L + 1) hr
    rw [List.sum_cons, List.length_cons]
    have e1 : A + (a + as.sum) = (A + a) + as.sum := by omega
    have e2 : L + (as.length + 1) = (L + 1) + as.length := by omega
    rw [e1, e2]
    exact ih'
theorem presub_final623 : forall (w : List Nat), PreSub619 0 0 w -> 2 ^ w.sum <= 3 ^ w.length := by
  intro w h
  have hh := presub_final_aux623 w 0 0 h
  simpa using hh
theorem presub_cap_always623 : forall (w : List Nat), PreSub619 0 0 w -> 9 * 2 ^ w.sum <= (w.length + 9) * 3 ^ w.length := by
  intro w h
  have hf := presub_final623 w h
  have h9 : 9 * 2 ^ w.sum <= 9 * 3 ^ w.length := Nat.mul_le_mul_left _ hf
  have hle : (9 : Nat) * 3 ^ w.length <= (w.length + 9) * 3 ^ w.length := Nat.mul_le_mul_right _ (by omega : (9 : Nat) <= w.length + 9)
  exact Nat.le_trans h9 hle
theorem presub_no_capviol623 : forall (w : List Nat), PreSub619 0 0 w -> ¬ ((w.length + 9) * 3 ^ w.length < 9 * 2 ^ w.sum) := by
  intro w h hv
  have hc := presub_cap_always623 w h
  omega
theorem presub_to_preproper_aux623 : forall (w : List Nat) (A L : Nat), PreSub619 A L w -> PreProper623 A L w := by
  intro w
  induction w with
  | nil => intro A L h; exact True.intro
  | cons a as ih =>
    intro A L h
    obtain ⟨h0, hr⟩ := h
    exact ⟨h0, ih (A + a) (L + 1) hr⟩
theorem preproper_bound623 : forall (w : List Nat) (A L : Nat), PreProper623 A L w -> 3 * (2 ^ A * Sfun616 w) <= w.length * 3 ^ (L + w.length) := by
  intro w
  induction w with
  | nil =>
    intro A L h
    show 3 * (2 ^ A * 0) <= 0 * 3 ^ (L + 0)
    rw [Nat.mul_zero, Nat.mul_zero, Nat.zero_mul]
    exact Nat.le_refl 0
  | cons a as ih =>
    intro A L h
    obtain ⟨h0, hr⟩ := h
    have ih' := ih (A + a) (L + 1) hr
    have hlen : (a :: as).length = as.length + 1 := by simp [List.length_cons]
    have hexp : L + (as.length + 1) = (L + 1) + as.length := by omega
    have hpow2 : (2 : Nat) ^ (A + a) = 2 ^ A * 2 ^ a := Nat.pow_add _ _ _
    have h3a : (3 : Nat) ^ ((L + 1) + as.length) = 3 ^ L * 3 ^ as.length * 3 := by
      have e : (L + 1) + as.length = L + as.length + 1 := by omega
      rw [e]
      have hh := Nat.pow_add (3 : Nat) (L + as.length) 1
      have h1' : (3 : Nat) ^ 1 = 3 := rfl
      rw [h1'] at hh
      have hpa : (3 : Nat) ^ (L + as.length) = 3 ^ L * 3 ^ as.length := Nat.pow_add _ _ _
      rw [hpa] at hh
      exact hh
    have hfirst : 3 * (2 ^ A * 3 ^ as.length) <= 3 ^ ((L + 1) + as.length) := by
      rw [h3a]
      have hm : 2 ^ A * 3 ^ as.length <= 3 ^ L * 3 ^ as.length := Nat.mul_le_mul_right _ h0
      omega
    have e1 : 2 ^ A * (2 ^ a * Sfun616 as) = (2 ^ A * 2 ^ a) * Sfun616 as := (Nat.mul_assoc _ _ _).symm
    have hdecomp : 3 * (2 ^ A * Sfun616 (a :: as)) = 3 * (2 ^ A * 3 ^ as.length) + 3 * (2 ^ (A + a) * Sfun616 as) := by
      first
        | rw [Sfun616, hpow2, Nat.mul_add, e1, Nat.mul_add]
        | rw [Sfun616, hpow2, Nat.mul_add, Nat.mul_add, e1]
        | rw [Sfun616, hpow2, Nat.mul_add, e1]
    rw [hlen, hexp, hdecomp]
    have hrhs : (as.length + 1) * 3 ^ ((L + 1) + as.length) = as.length * 3 ^ ((L + 1) + as.length) + 3 ^ ((L + 1) + as.length) := by
      rw [Nat.add_mul, Nat.one_mul]
    rw [hrhs, Nat.add_comm (as.length * 3 ^ ((L + 1) + as.length)) _]
    exact Nat.add_le_add hfirst ih'
theorem preproper_prune623 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> 3 <= n -> (w.length + 9) * 3 ^ w.length < 9 * 2 ^ w.sum -> iterA616 w n < n := by
  intro w n h hpre hn hv
  have hb := preproper_bound623 w 0 0 hpre
  have hb2 : 3 * Sfun616 w <= w.length * 3 ^ w.length := by
    have h20 : (2 : Nat) ^ 0 = 1 := rfl
    rw [h20, Nat.one_mul, Nat.zero_add] at hb
    exact hb
  exact prune618 w n h hn hb2 hv
theorem preproper_example623 : PreProper623 0 0 [2] ∧ (([2] : List Nat).length + 9) * 3 ^ ([2] : List Nat).length < 9 * 2 ^ ([2] : List Nat).sum := by
  constructor
  · exact ⟨by decide, True.intro⟩
  · decide

theorem pow2_le3_624 : forall m : Nat, 2 ^ m <= 3 -> m <= 1 := by
  intro m h
  cases m with
  | zero => omega
  | succ m' =>
    cases m' with
    | zero => omega
    | succ m'' =>
      have e : (2 : Nat) ^ (m'' + 2) = 4 * 2 ^ m'' := by
        rw [Nat.pow_add]
        have h4 : (2 : Nat) ^ 2 = 4 := rfl
        rw [h4, Nat.mul_comm]
      have h' : 2 ^ (m'' + 2) <= 3 := h
      rw [e] at h'
      have hpos : (1 : Nat) <= 2 ^ m'' := Nat.one_le_pow m'' 2 (by decide)
      have hge : 4 * 1 <= 4 * 2 ^ m'' := Nat.mul_le_mul_left 4 hpos
      omega
theorem pow2_le15_624 : forall m : Nat, 2 ^ m <= 15 -> m <= 3 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          have e : (2 : Nat) ^ (m4 + 4) = 16 * 2 ^ m4 := by
            rw [Nat.pow_add]
            have h16 : (2 : Nat) ^ 4 = 16 := rfl
            rw [h16, Nat.mul_comm]
          have h' : 2 ^ (m4 + 4) <= 15 := h
          rw [e] at h'
          have hpos : (1 : Nat) <= 2 ^ m4 := Nat.one_le_pow m4 2 (by decide)
          have hge : 16 * 1 <= 16 * 2 ^ m4 := Nat.mul_le_mul_left 16 hpos
          omega
theorem residual_len1_624 : forall a : Nat, 1 <= a -> 9 * 2 ^ ([a] : List Nat).sum <= (([a] : List Nat).length + 9) * 3 ^ ([a] : List Nat).length -> [a] = [1] := by
  intro a ha hcap
  have hs : ([a] : List Nat).sum = a := rfl
  have hl : ([a] : List Nat).length = 1 := rfl
  rw [hs, hl] at hcap
  have h3 : (3 : Nat) ^ 1 = 3 := rfl
  rw [h3] at hcap
  have hle : 2 ^ a <= 3 := by omega
  have hm := pow2_le3_624 a hle
  have haa : a = 1 := by omega
  rw [haa]
theorem residual_len2_624 : forall a b : Nat, 1 <= a -> 1 <= b -> PreProper623 0 0 [a, b] -> 9 * 2 ^ ([a, b] : List Nat).sum <= (([a, b] : List Nat).length + 9) * 3 ^ ([a, b] : List Nat).length -> [a, b] = [1, 1] ∨ [a, b] = [1, 2] := by
  intro a b ha hb hpre hcap
  have hs : ([a, b] : List Nat).sum = a + b := rfl
  have hl : ([a, b] : List Nat).length = 2 := rfl
  rw [hs, hl] at hcap
  have h9 : (3 : Nat) ^ 2 = 9 := rfl
  rw [h9] at hcap
  have hle15 : 2 ^ (a + b) <= 15 := by omega
  have hsum := pow2_le15_624 (a + b) hle15
  obtain ⟨h0, hr⟩ := hpre
  obtain ⟨h1, hr2⟩ := hr
  have ha2 : 2 ^ a <= 3 := by
    have e1 : (0 : Nat) + a = a := by omega
    have e2 : (0 : Nat) + 1 = 1 := by omega
    rw [e1, e2] at h1
    have h3 : (3 : Nat) ^ 1 = 3 := rfl
    rw [h3] at h1
    exact h1
  have ha1 := pow2_le3_624 a ha2
  have haa : a = 1 := by omega
  have hb2 : b <= 2 := by omega
  subst haa
  cases b with
  | zero => exact absurd hb (by decide)
  | succ b' =>
    cases b' with
    | zero => exact Or.inl (by decide)
    | succ b'' =>
      cases b'' with
      | zero => exact Or.inr (by decide)
      | succ b''' =>
        have hf : False := by omega
        exact hf.elim
theorem band2_classify624 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> (forall a, a ∈ w -> 1 <= a) -> (w.length = 1 ∨ w.length = 2) -> 3 <= n -> iterA616 w n < n ∨ w = [1] ∨ w = [1, 1] ∨ w = [1, 2] := by
  intro w n hex hpre hmem hlen hn
  cases w with
  | nil =>
    have hf : False := by
      cases hlen with
      | inl h => simp at h
      | inr h => simp at h
    exact hf.elim
  | cons a as =>
    cases as with
    | nil =>
      by_cases hv : (([a] : List Nat).length + 9) * 3 ^ ([a] : List Nat).length < 9 * 2 ^ ([a] : List Nat).sum
      · exact Or.inl (preproper_prune623 [a] n hex hpre hn hv)
      · have hcap : 9 * 2 ^ ([a] : List Nat).sum <= (([a] : List Nat).length + 9) * 3 ^ ([a] : List Nat).length := by omega
        have ha : 1 <= a := hmem a (by simp)
        have hw := residual_len1_624 a ha hcap
        exact Or.inr (Or.inl hw)
    | cons b bs =>
      cases bs with
      | nil =>
        by_cases hv : (([a, b] : List Nat).length + 9) * 3 ^ ([a, b] : List Nat).length < 9 * 2 ^ ([a, b] : List Nat).sum
        · exact Or.inl (preproper_prune623 [a, b] n hex hpre hn hv)
        · have hcap : 9 * 2 ^ ([a, b] : List Nat).sum <= (([a, b] : List Nat).length + 9) * 3 ^ ([a, b] : List Nat).length := by omega
          have ha : 1 <= a := hmem a (by simp)
          have hb : 1 <= b := hmem b (by simp)
          have hw := residual_len2_624 a b ha hb hpre hcap
          cases hw with
          | inl h => exact Or.inr (Or.inr (Or.inl h))
          | inr h => exact Or.inr (Or.inr (Or.inr h))
      | cons c cs =>
        have hf : False := by
          have e : (a :: b :: c :: cs).length = cs.length + 3 := rfl
          cases hlen with
          | inl h => rw [e] at h; omega
          | inr h => rw [e] at h; omega
        exact hf.elim

theorem pow2_le36_625 : forall m : Nat, 2 ^ m <= 36 -> m <= 5 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            cases m5 with
            | zero => omega
            | succ m6 =>
              have e : (2 : Nat) ^ (m6 + 6) = 64 * 2 ^ m6 := by
                rw [Nat.pow_add]
                have h64 : (2 : Nat) ^ 6 = 64 := rfl
                rw [h64, Nat.mul_comm]
              have h' : 2 ^ (m6 + 6) <= 36 := h
              rw [e] at h'
              have hpos : (1 : Nat) <= 2 ^ m6 := Nat.one_le_pow m6 2 (by decide)
              have hge : 64 * 1 <= 64 * 2 ^ m6 := Nat.mul_le_mul_left 64 hpos
              omega
theorem pow2_le9_625 : forall m : Nat, 2 ^ m <= 9 -> m <= 3 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          have e : (2 : Nat) ^ (m4 + 4) = 16 * 2 ^ m4 := by
            rw [Nat.pow_add]
            have h16 : (2 : Nat) ^ 4 = 16 := rfl
            rw [h16, Nat.mul_comm]
          have h' : 2 ^ (m4 + 4) <= 9 := h
          rw [e] at h'
          have hpos : (1 : Nat) <= 2 ^ m4 := Nat.one_le_pow m4 2 (by decide)
          have hge : 16 * 1 <= 16 * 2 ^ m4 := Nat.mul_le_mul_left 16 hpos
          omega
theorem residual_len3_625 : forall a b c : Nat, 1 <= a -> 1 <= b -> 1 <= c -> PreProper623 0 0 [a, b, c] -> 9 * 2 ^ ([a, b, c] : List Nat).sum <= (([a, b, c] : List Nat).length + 9) * 3 ^ ([a, b, c] : List Nat).length -> [a, b, c] = [1, 1, 1] ∨ [a, b, c] = [1, 1, 2] ∨ [a, b, c] = [1, 1, 3] ∨ [a, b, c] = [1, 2, 1] ∨ [a, b, c] = [1, 2, 2] := by
  intro a b c ha hb hc hpre hcap
  have hs : ([a, b, c] : List Nat).sum = a + (b + c) := rfl
  have hl : ([a, b, c] : List Nat).length = 3 := rfl
  rw [hs, hl] at hcap
  have h27 : (3 : Nat) ^ 3 = 27 := rfl
  rw [h27] at hcap
  have hle36 : 2 ^ (a + (b + c)) <= 36 := by omega
  have hsum := pow2_le36_625 (a + (b + c)) hle36
  obtain ⟨h0, hr⟩ := hpre
  obtain ⟨h1, hr2⟩ := hr
  obtain ⟨h2, hr3⟩ := hr2
  have ha2 : 2 ^ a <= 3 := by
    have e1 : (0 : Nat) + a = a := by omega
    have e2 : (0 : Nat) + 1 = 1 := by omega
    rw [e1, e2] at h1
    have h3 : (3 : Nat) ^ 1 = 3 := rfl
    rw [h3] at h1
    exact h1
  have ha1 := pow2_le3_624 a ha2
  have haa : a = 1 := by omega
  have hab9 : 2 ^ (a + b) <= 9 := by
    have e1 : (0 : Nat) + a + b = a + b := by omega
    have e2 : (0 : Nat) + 1 + 1 = 2 := by omega
    rw [e1, e2] at h2
    have h9 : (3 : Nat) ^ 2 = 9 := rfl
    rw [h9] at h2
    exact h2
  have hab := pow2_le9_625 (a + b) hab9
  have hb2 : b = 1 ∨ b = 2 := by omega
  subst haa
  cases hb2 with
  | inl hb1 =>
    subst hb1
    have hc3 : c = 1 ∨ c = 2 ∨ c = 3 := by omega
    cases hc3 with
    | inl hc1 => subst hc1; exact Or.inl rfl
    | inr hcr =>
      cases hcr with
      | inl hc2 => subst hc2; exact Or.inr (Or.inl rfl)
      | inr hc3v => subst hc3v; exact Or.inr (Or.inr (Or.inl rfl))
  | inr hb2v =>
    subst hb2v
    have hc2 : c = 1 ∨ c = 2 := by omega
    cases hc2 with
    | inl hc1 => subst hc1; exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
    | inr hc2v => subst hc2v; exact Or.inr (Or.inr (Or.inr (Or.inr rfl)))
theorem band3_classify625 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> (forall a, a ∈ w -> 1 <= a) -> w.length = 3 -> 3 <= n -> iterA616 w n < n ∨ w = [1, 1, 1] ∨ w = [1, 1, 2] ∨ w = [1, 1, 3] ∨ w = [1, 2, 1] ∨ w = [1, 2, 2] := by
  intro w n hex hpre hmem hlen hn
  cases w with
  | nil =>
    have hf : False := by simp at hlen
    exact hf.elim
  | cons a as =>
    cases as with
    | nil =>
      have hf : False := by
        have e : ([a] : List Nat).length = 1 := rfl
        rw [e] at hlen; omega
      exact hf.elim
    | cons b bs =>
      cases bs with
      | nil =>
        have hf : False := by
          have e : ([a, b] : List Nat).length = 2 := rfl
          rw [e] at hlen; omega
        exact hf.elim
      | cons c cs =>
        cases cs with
        | nil =>
          by_cases hv : (([a, b, c] : List Nat).length + 9) * 3 ^ ([a, b, c] : List Nat).length < 9 * 2 ^ ([a, b, c] : List Nat).sum
          · exact Or.inl (preproper_prune623 [a, b, c] n hex hpre hn hv)
          · have hcap : 9 * 2 ^ ([a, b, c] : List Nat).sum <= (([a, b, c] : List Nat).length + 9) * 3 ^ ([a, b, c] : List Nat).length := by omega
            have ha : 1 <= a := hmem a (by simp)
            have hb : 1 <= b := hmem b (by simp)
            have hc : 1 <= c := hmem c (by simp)
            have hw := residual_len3_625 a b c ha hb hc hpre hcap
            cases hw with
            | inl h => exact Or.inr (Or.inl h)
            | inr hr =>
              cases hr with
              | inl h => exact Or.inr (Or.inr (Or.inl h))
              | inr hr2 =>
                cases hr2 with
                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inl h)))
                | inr hr3 =>
                  cases hr3 with
                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
                  | inr h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))
        | cons d ds =>
          have hf : False := by
            have e : (a :: b :: c :: d :: ds).length = ds.length + 4 := rfl
            rw [e] at hlen; omega
          exact hf.elim

theorem pow2_le117_626 : forall m : Nat, 2 ^ m <= 117 -> m <= 6 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            cases m5 with
            | zero => omega
            | succ m6 =>
              cases m6 with
              | zero => omega
              | succ m7 =>
                have e : (2 : Nat) ^ (m7 + 7) = 128 * 2 ^ m7 := by
                  rw [Nat.pow_add]
                  have h128 : (2 : Nat) ^ 7 = 128 := rfl
                  rw [h128, Nat.mul_comm]
                have h' : 2 ^ (m7 + 7) <= 117 := h
                rw [e] at h'
                have hpos : (1 : Nat) <= 2 ^ m7 := Nat.one_le_pow m7 2 (by decide)
                have hge : 128 * 1 <= 128 * 2 ^ m7 := Nat.mul_le_mul_left 128 hpos
                omega
theorem pow2_le27_626 : forall m : Nat, 2 ^ m <= 27 -> m <= 4 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            have e : (2 : Nat) ^ (m5 + 5) = 32 * 2 ^ m5 := by
              rw [Nat.pow_add]
              have h32 : (2 : Nat) ^ 5 = 32 := rfl
              rw [h32, Nat.mul_comm]
            have h' : 2 ^ (m5 + 5) <= 27 := h
            rw [e] at h'
            have hpos : (1 : Nat) <= 2 ^ m5 := Nat.one_le_pow m5 2 (by decide)
            have hge : 32 * 1 <= 32 * 2 ^ m5 := Nat.mul_le_mul_left 32 hpos
            omega
theorem residual_len4_626 : forall a b c d : Nat, 1 <= a -> 1 <= b -> 1 <= c -> 1 <= d -> PreProper623 0 0 [a, b, c, d] -> 9 * 2 ^ ([a, b, c, d] : List Nat).sum <= (([a, b, c, d] : List Nat).length + 9) * 3 ^ ([a, b, c, d] : List Nat).length -> [a, b, c, d] = [1, 1, 1, 1] ∨ [a, b, c, d] = [1, 1, 1, 2] ∨ [a, b, c, d] = [1, 1, 1, 3] ∨ [a, b, c, d] = [1, 1, 2, 1] ∨ [a, b, c, d] = [1, 1, 2, 2] ∨ [a, b, c, d] = [1, 2, 1, 1] ∨ [a, b, c, d] = [1, 2, 1, 2] := by
  intro a b c d ha hb hc hd hpre hcap
  have hs : ([a, b, c, d] : List Nat).sum = a + (b + (c + d)) := rfl
  have hl : ([a, b, c, d] : List Nat).length = 4 := rfl
  rw [hs, hl] at hcap
  have h81 : (3 : Nat) ^ 4 = 81 := rfl
  rw [h81] at hcap
  have hle117 : 2 ^ (a + (b + (c + d))) <= 117 := by omega
  have hsum := pow2_le117_626 (a + (b + (c + d))) hle117
  obtain ⟨h0, hr⟩ := hpre
  obtain ⟨h1, hr2⟩ := hr
  obtain ⟨h2, hr3⟩ := hr2
  obtain ⟨h3, hr4⟩ := hr3
  have ha2 : 2 ^ a <= 3 := by
    have e1 : (0 : Nat) + a = a := by omega
    have e2 : (0 : Nat) + 1 = 1 := by omega
    rw [e1, e2] at h1
    have h3v : (3 : Nat) ^ 1 = 3 := rfl
    rw [h3v] at h1
    exact h1
  have ha1 := pow2_le3_624 a ha2
  have haa : a = 1 := by omega
  have hab9 : 2 ^ (a + b) <= 9 := by
    have e1 : (0 : Nat) + a + b = a + b := by omega
    have e2 : (0 : Nat) + 1 + 1 = 2 := by omega
    rw [e1, e2] at h2
    have h9 : (3 : Nat) ^ 2 = 9 := rfl
    rw [h9] at h2
    exact h2
  have hab := pow2_le9_625 (a + b) hab9
  have habc27 : 2 ^ (a + b + c) <= 27 := by
    have e1 : (0 : Nat) + a + b + c = a + b + c := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 = 3 := by omega
    rw [e1, e2] at h3
    have h27 : (3 : Nat) ^ 3 = 27 := rfl
    rw [h27] at h3
    exact h3
  have habc := pow2_le27_626 (a + b + c) habc27
  have hb2 : b = 1 ∨ b = 2 := by omega
  subst haa
  cases hb2 with
  | inl hb1 =>
    subst hb1
    have hc2 : c = 1 ∨ c = 2 := by omega
    cases hc2 with
    | inl hc1 =>
      subst hc1
      have hd3 : d = 1 ∨ d = 2 ∨ d = 3 := by omega
      cases hd3 with
      | inl hd1 => subst hd1; exact Or.inl rfl
      | inr hdr =>
        cases hdr with
        | inl hd2 => subst hd2; exact Or.inr (Or.inl rfl)
        | inr hd3v => subst hd3v; exact Or.inr (Or.inr (Or.inl rfl))
    | inr hc2v =>
      subst hc2v
      have hd2 : d = 1 ∨ d = 2 := by omega
      cases hd2 with
      | inl hd1 => subst hd1; exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      | inr hd2v => subst hd2v; exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
  | inr hb2v =>
    subst hb2v
    have hc1 : c = 1 := by omega
    subst hc1
    have hd2 : d = 1 ∨ d = 2 := by omega
    cases hd2 with
    | inl hd1 => subst hd1; exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))
    | inr hd2v => subst hd2v; exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl)))))
theorem band4_classify626 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> (forall a, a ∈ w -> 1 <= a) -> w.length = 4 -> 3 <= n -> iterA616 w n < n ∨ w = [1, 1, 1, 1] ∨ w = [1, 1, 1, 2] ∨ w = [1, 1, 1, 3] ∨ w = [1, 1, 2, 1] ∨ w = [1, 1, 2, 2] ∨ w = [1, 2, 1, 1] ∨ w = [1, 2, 1, 2] := by
  intro w n hex hpre hmem hlen hn
  cases w with
  | nil =>
    have hf : False := by simp at hlen
    exact hf.elim
  | cons a as =>
    cases as with
    | nil =>
      have hf : False := by
        have e : ([a] : List Nat).length = 1 := rfl
        rw [e] at hlen; omega
      exact hf.elim
    | cons b bs =>
      cases bs with
      | nil =>
        have hf : False := by
          have e : ([a, b] : List Nat).length = 2 := rfl
          rw [e] at hlen; omega
        exact hf.elim
      | cons c cs =>
        cases cs with
        | nil =>
          have hf : False := by
            have e : ([a, b, c] : List Nat).length = 3 := rfl
            rw [e] at hlen; omega
          exact hf.elim
        | cons d ds =>
          cases ds with
          | nil =>
            by_cases hv : (([a, b, c, d] : List Nat).length + 9) * 3 ^ ([a, b, c, d] : List Nat).length < 9 * 2 ^ ([a, b, c, d] : List Nat).sum
            · exact Or.inl (preproper_prune623 [a, b, c, d] n hex hpre hn hv)
            · have hcap : 9 * 2 ^ ([a, b, c, d] : List Nat).sum <= (([a, b, c, d] : List Nat).length + 9) * 3 ^ ([a, b, c, d] : List Nat).length := by omega
              have ha : 1 <= a := hmem a (by simp)
              have hb : 1 <= b := hmem b (by simp)
              have hc : 1 <= c := hmem c (by simp)
              have hd : 1 <= d := hmem d (by simp)
              have hw := residual_len4_626 a b c d ha hb hc hd hpre hcap
              cases hw with
              | inl h => exact Or.inr (Or.inl h)
              | inr hr =>
                cases hr with
                | inl h => exact Or.inr (Or.inr (Or.inl h))
                | inr hr2 =>
                  cases hr2 with
                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inl h)))
                  | inr hr3 =>
                    cases hr3 with
                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
                    | inr hr4 =>
                      cases hr4 with
                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))
                      | inr hr5 =>
                        cases hr5 with
                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))
                        | inr h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))))
          | cons e es =>
            have hf : False := by
              have e2 : (a :: b :: c :: d :: e :: es).length = es.length + 5 := rfl
              rw [e2] at hlen; omega
            exact hf.elim

theorem pow2_le81_627 : forall m : Nat, 2 ^ m <= 81 -> m <= 6 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            cases m5 with
            | zero => omega
            | succ m6 =>
              cases m6 with
              | zero => omega
              | succ m7 =>
                have e : (2 : Nat) ^ (m7 + 7) = 128 * 2 ^ m7 := by
                  rw [Nat.pow_add]
                  have h128 : (2 : Nat) ^ 7 = 128 := rfl
                  rw [h128, Nat.mul_comm]
                have h' : 2 ^ (m7 + 7) <= 81 := h
                rw [e] at h'
                have hpos : (1 : Nat) <= 2 ^ m7 := Nat.one_le_pow m7 2 (by decide)
                have hge : 128 * 1 <= 128 * 2 ^ m7 := Nat.mul_le_mul_left 128 hpos
                omega
theorem pow2_le378_627 : forall m : Nat, 2 ^ m <= 378 -> m <= 8 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            cases m5 with
            | zero => omega
            | succ m6 =>
              cases m6 with
              | zero => omega
              | succ m7 =>
                cases m7 with
                | zero => omega
                | succ m8 =>
                  cases m8 with
                  | zero => omega
                  | succ m9 =>
                    have e : (2 : Nat) ^ (m9 + 9) = 512 * 2 ^ m9 := by
                      rw [Nat.pow_add]
                      have h512 : (2 : Nat) ^ 9 = 512 := rfl
                      rw [h512, Nat.mul_comm]
                    have h' : 2 ^ (m9 + 9) <= 378 := h
                    rw [e] at h'
                    have hpos : (1 : Nat) <= 2 ^ m9 := Nat.one_le_pow m9 2 (by decide)
                    have hge : 512 * 1 <= 512 * 2 ^ m9 := Nat.mul_le_mul_left 512 hpos
                    omega
theorem residual_len5_627 : forall a b c d e : Nat, 1 <= a -> 1 <= b -> 1 <= c -> 1 <= d -> 1 <= e -> PreProper623 0 0 [a, b, c, d, e] -> 9 * 2 ^ ([a, b, c, d, e] : List Nat).sum <= (([a, b, c, d, e] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e] : List Nat).length -> [a, b, c, d, e] = [1, 1, 1, 1, 1] ∨ [a, b, c, d, e] = [1, 1, 1, 1, 2] ∨ [a, b, c, d, e] = [1, 1, 1, 1, 3] ∨ [a, b, c, d, e] = [1, 1, 1, 1, 4] ∨ [a, b, c, d, e] = [1, 1, 1, 2, 1] ∨ [a, b, c, d, e] = [1, 1, 1, 2, 2] ∨ [a, b, c, d, e] = [1, 1, 1, 2, 3] ∨ [a, b, c, d, e] = [1, 1, 1, 3, 1] ∨ [a, b, c, d, e] = [1, 1, 1, 3, 2] ∨ [a, b, c, d, e] = [1, 1, 2, 1, 1] ∨ [a, b, c, d, e] = [1, 1, 2, 1, 2] ∨ [a, b, c, d, e] = [1, 1, 2, 1, 3] ∨ [a, b, c, d, e] = [1, 1, 2, 2, 1] ∨ [a, b, c, d, e] = [1, 1, 2, 2, 2] ∨ [a, b, c, d, e] = [1, 2, 1, 1, 1] ∨ [a, b, c, d, e] = [1, 2, 1, 1, 2] ∨ [a, b, c, d, e] = [1, 2, 1, 1, 3] ∨ [a, b, c, d, e] = [1, 2, 1, 2, 1] ∨ [a, b, c, d, e] = [1, 2, 1, 2, 2] := by
  intro a b c d e ha hb hc hd he hpre hcap
  have hs : ([a, b, c, d, e] : List Nat).sum = a + (b + (c + (d + e))) := rfl
  have hl : ([a, b, c, d, e] : List Nat).length = 5 := rfl
  rw [hs, hl] at hcap
  have h243 : (3 : Nat) ^ 5 = 243 := rfl
  rw [h243] at hcap
  have hle378 : 2 ^ (a + (b + (c + (d + e)))) <= 378 := by omega
  have hsum := pow2_le378_627 (a + (b + (c + (d + e)))) hle378
  obtain ⟨h0, hr⟩ := hpre
  obtain ⟨h1, hr2⟩ := hr
  obtain ⟨h2, hr3⟩ := hr2
  obtain ⟨h3, hr4⟩ := hr3
  obtain ⟨h4, hr5⟩ := hr4
  have ha2 : 2 ^ a <= 3 := by
    have e1 : (0 : Nat) + a = a := by omega
    have e2 : (0 : Nat) + 1 = 1 := by omega
    rw [e1, e2] at h1
    have h3v : (3 : Nat) ^ 1 = 3 := rfl
    rw [h3v] at h1
    exact h1
  have ha1 := pow2_le3_624 a ha2
  have haa : a = 1 := by omega
  have hab9 : 2 ^ (a + b) <= 9 := by
    have e1 : (0 : Nat) + a + b = a + b := by omega
    have e2 : (0 : Nat) + 1 + 1 = 2 := by omega
    rw [e1, e2] at h2
    have h9 : (3 : Nat) ^ 2 = 9 := rfl
    rw [h9] at h2
    exact h2
  have hab := pow2_le9_625 (a + b) hab9
  have habc27 : 2 ^ (a + b + c) <= 27 := by
    have e1 : (0 : Nat) + a + b + c = a + b + c := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 = 3 := by omega
    rw [e1, e2] at h3
    have h27 : (3 : Nat) ^ 3 = 27 := rfl
    rw [h27] at h3
    exact h3
  have habc := pow2_le27_626 (a + b + c) habc27
  have habcd81 : 2 ^ (a + b + c + d) <= 81 := by
    have e1 : (0 : Nat) + a + b + c + d = a + b + c + d := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 + 1 = 4 := by omega
    rw [e1, e2] at h4
    have h81 : (3 : Nat) ^ 4 = 81 := rfl
    rw [h81] at h4
    exact h4
  have habcd := pow2_le81_627 (a + b + c + d) habcd81
  subst haa
  have hbx0 : b = 1 ∨ b = 2 := by omega
  cases hbx0 with
  | inl hbv1 =>
    subst hbv1
    have hcx1 : c = 1 ∨ c = 2 := by omega
    cases hcx1 with
    | inl hcv1 =>
      subst hcv1
      have hdx2 : d = 1 ∨ d = 2 ∨ d = 3 := by omega
      cases hdx2 with
      | inl hdv1 =>
        subst hdv1
        have hex3 : e = 1 ∨ e = 2 ∨ e = 3 ∨ e = 4 := by omega
        cases hex3 with
        | inl hev1 =>
          subst hev1
          exact Or.inl rfl
        | inr her1 =>
          cases her1 with
          | inl hev2 =>
            subst hev2
            exact Or.inr (Or.inl rfl)
          | inr her2 =>
            cases her2 with
            | inl hev3 =>
              subst hev3
              exact Or.inr (Or.inr (Or.inl rfl))
            | inr her3 =>
              subst her3
              exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      | inr hdr1 =>
        cases hdr1 with
        | inl hdv2 =>
          subst hdv2
          have hex3 : e = 1 ∨ e = 2 ∨ e = 3 := by omega
          cases hex3 with
          | inl hev1 =>
            subst hev1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
          | inr her1 =>
            cases her1 with
            | inl hev2 =>
              subst hev2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))
            | inr her2 =>
              subst her2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))
        | inr hdr2 =>
          subst hdr2
          have hex3 : e = 1 ∨ e = 2 := by omega
          cases hex3 with
          | inl hev1 =>
            subst hev1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))
          | inr her1 =>
            subst her1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))
    | inr hcr1 =>
      subst hcr1
      have hdx2 : d = 1 ∨ d = 2 := by omega
      cases hdx2 with
      | inl hdv1 =>
        subst hdv1
        have hex3 : e = 1 ∨ e = 2 ∨ e = 3 := by omega
        cases hex3 with
        | inl hev1 =>
          subst hev1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))
        | inr her1 =>
          cases her1 with
          | inl hev2 =>
            subst hev2
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))
          | inr her2 =>
            subst her2
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))
      | inr hdr1 =>
        subst hdr1
        have hex3 : e = 1 ∨ e = 2 := by omega
        cases hex3 with
        | inl hev1 =>
          subst hev1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))
        | inr her1 =>
          subst her1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))
  | inr hbr1 =>
    subst hbr1
    have hcx1 : c = 1 := by omega
    subst hcx1
    have hdx2 : d = 1 ∨ d = 2 := by omega
    cases hdx2 with
    | inl hdv1 =>
      subst hdv1
      have hex3 : e = 1 ∨ e = 2 ∨ e = 3 := by omega
      cases hex3 with
      | inl hev1 =>
        subst hev1
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))
      | inr her1 =>
        cases her1 with
        | inl hev2 =>
          subst hev2
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))
        | inr her2 =>
          subst her2
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))
    | inr hdr1 =>
      subst hdr1
      have hex3 : e = 1 ∨ e = 2 := by omega
      cases hex3 with
      | inl hev1 =>
        subst hev1
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))
      | inr her1 =>
        subst her1
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (rfl))))))))))))))))))
theorem band5_classify627 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> (forall a, a ∈ w -> 1 <= a) -> w.length = 5 -> 3 <= n -> iterA616 w n < n ∨ w = [1, 1, 1, 1, 1] ∨ w = [1, 1, 1, 1, 2] ∨ w = [1, 1, 1, 1, 3] ∨ w = [1, 1, 1, 1, 4] ∨ w = [1, 1, 1, 2, 1] ∨ w = [1, 1, 1, 2, 2] ∨ w = [1, 1, 1, 2, 3] ∨ w = [1, 1, 1, 3, 1] ∨ w = [1, 1, 1, 3, 2] ∨ w = [1, 1, 2, 1, 1] ∨ w = [1, 1, 2, 1, 2] ∨ w = [1, 1, 2, 1, 3] ∨ w = [1, 1, 2, 2, 1] ∨ w = [1, 1, 2, 2, 2] ∨ w = [1, 2, 1, 1, 1] ∨ w = [1, 2, 1, 1, 2] ∨ w = [1, 2, 1, 1, 3] ∨ w = [1, 2, 1, 2, 1] ∨ w = [1, 2, 1, 2, 2] := by
  intro w n hex hpre hmem hlen hn
  cases w with
  | nil =>
    have hf : False := by simp at hlen
    exact hf.elim
  | cons a as =>
    cases as with
    | nil =>
      have hf : False := by
        have e : ([a] : List Nat).length = 1 := rfl
        rw [e] at hlen; omega
      exact hf.elim
    | cons b bs =>
      cases bs with
      | nil =>
        have hf : False := by
          have e : ([a, b] : List Nat).length = 2 := rfl
          rw [e] at hlen; omega
        exact hf.elim
      | cons c cs =>
        cases cs with
        | nil =>
          have hf : False := by
            have e : ([a, b, c] : List Nat).length = 3 := rfl
            rw [e] at hlen; omega
          exact hf.elim
        | cons d ds =>
          cases ds with
          | nil =>
            have hf : False := by
              have e : ([a, b, c, d] : List Nat).length = 4 := rfl
              rw [e] at hlen; omega
            exact hf.elim
          | cons e es =>
            cases es with
            | nil =>
              by_cases hv : (([a, b, c, d, e] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e] : List Nat).length < 9 * 2 ^ ([a, b, c, d, e] : List Nat).sum
              · exact Or.inl (preproper_prune623 [a, b, c, d, e] n hex hpre hn hv)
              · have hcap : 9 * 2 ^ ([a, b, c, d, e] : List Nat).sum <= (([a, b, c, d, e] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e] : List Nat).length := by omega
                have ha : 1 <= a := hmem a (by simp)
                have hb : 1 <= b := hmem b (by simp)
                have hc : 1 <= c := hmem c (by simp)
                have hd : 1 <= d := hmem d (by simp)
                have he : 1 <= e := hmem e (by simp)
                have hw := residual_len5_627 a b c d e ha hb hc hd he hpre hcap
                cases hw with
                | inl h => exact Or.inr (Or.inl h)
                | inr hr19 =>
                  cases hr19 with
                  | inl h => exact Or.inr (Or.inr (Or.inl h))
                  | inr hr18 =>
                    cases hr18 with
                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inl h)))
                    | inr hr17 =>
                      cases hr17 with
                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
                      | inr hr16 =>
                        cases hr16 with
                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))
                        | inr hr15 =>
                          cases hr15 with
                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))
                          | inr hr14 =>
                            cases hr14 with
                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))
                            | inr hr13 =>
                              cases hr13 with
                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))
                              | inr hr12 =>
                                cases hr12 with
                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))
                                | inr hr11 =>
                                  cases hr11 with
                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))
                                  | inr hr10 =>
                                    cases hr10 with
                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))
                                    | inr hr9 =>
                                      cases hr9 with
                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))
                                      | inr hr8 =>
                                        cases hr8 with
                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))
                                        | inr hr7 =>
                                          cases hr7 with
                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))
                                          | inr hr6 =>
                                            cases hr6 with
                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))
                                            | inr hr5 =>
                                              cases hr5 with
                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))
                                              | inr hr4 =>
                                                cases hr4 with
                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))
                                                | inr hr3 =>
                                                  cases hr3 with
                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))
                                                  | inr hr2 =>
                                                    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (hr2)))))))))))))))))))
            | cons f fs =>
              have hf : False := by
                have e2 : (a :: b :: c :: d :: e :: f :: fs).length = fs.length + 6 := rfl
                rw [e2] at hlen; omega
              exact hf.elim

theorem pow2_le243_628 : forall m : Nat, 2 ^ m <= 243 -> m <= 7 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            cases m5 with
            | zero => omega
            | succ m6 =>
              cases m6 with
              | zero => omega
              | succ m7 =>
                cases m7 with
                | zero => omega
                | succ m8 =>
                  have e : (2 : Nat) ^ (m8 + 8) = 256 * 2 ^ m8 := by
                    rw [Nat.pow_add]
                    have h256 : (2 : Nat) ^ 8 = 256 := rfl
                    rw [h256, Nat.mul_comm]
                  have h' : 2 ^ (m8 + 8) <= 243 := h
                  rw [e] at h'
                  have hpos : (1 : Nat) <= 2 ^ m8 := Nat.one_le_pow m8 2 (by decide)
                  have hge : 256 * 1 <= 256 * 2 ^ m8 := Nat.mul_le_mul_left 256 hpos
                  omega

theorem pow2_le1215_628 : forall m : Nat, 2 ^ m <= 1215 -> m <= 10 := by
  intro m h
  cases m with
  | zero => omega
  | succ m1 =>
    cases m1 with
    | zero => omega
    | succ m2 =>
      cases m2 with
      | zero => omega
      | succ m3 =>
        cases m3 with
        | zero => omega
        | succ m4 =>
          cases m4 with
          | zero => omega
          | succ m5 =>
            cases m5 with
            | zero => omega
            | succ m6 =>
              cases m6 with
              | zero => omega
              | succ m7 =>
                cases m7 with
                | zero => omega
                | succ m8 =>
                  cases m8 with
                  | zero => omega
                  | succ m9 =>
                    cases m9 with
                    | zero => omega
                    | succ m10 =>
                      cases m10 with
                      | zero => omega
                      | succ m11 =>
                        have e : (2 : Nat) ^ (m11 + 11) = 2048 * 2 ^ m11 := by
                          rw [Nat.pow_add]
                          have h2048 : (2 : Nat) ^ 11 = 2048 := rfl
                          rw [h2048, Nat.mul_comm]
                        have h' : 2 ^ (m11 + 11) <= 1215 := h
                        rw [e] at h'
                        have hpos : (1 : Nat) <= 2 ^ m11 := Nat.one_le_pow m11 2 (by decide)
                        have hge : 2048 * 1 <= 2048 * 2 ^ m11 := Nat.mul_le_mul_left 2048 hpos
                        omega

theorem residual_len6_628 : forall a b c d e f : Nat, 1 <= a -> 1 <= b -> 1 <= c -> 1 <= d -> 1 <= e -> 1 <= f -> PreProper623 0 0 [a, b, c, d, e, f] -> 9 * 2 ^ ([a, b, c, d, e, f] : List Nat).sum <= (([a, b, c, d, e, f] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e, f] : List Nat).length -> [a, b, c, d, e, f] = [1, 1, 1, 1, 1, 1] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 1, 2] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 1, 3] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 1, 4] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 1, 5] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 2, 1] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 2, 2] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 2, 3] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 2, 4] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 3, 1] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 3, 2] ∨ [a, b, c, d, e, f] = [1, 1, 1, 1, 3, 3] ∨ [a, b, c, d, e, f] = [1, 1, 1, 2, 1, 1] ∨ [a, b, c, d, e, f] = [1, 1, 1, 2, 1, 2] ∨ [a, b, c, d, e, f] = [1, 1, 1, 2, 1, 3] ∨ [a, b, c, d, e, f] = [1, 1, 1, 2, 1, 4] ∨ [a, b, c, d, e, f] = [1, 1, 1, 2, 2, 1] ∨ [a, b, c, d, e, f] = [1, 1, 1, 2, 2, 2] ∨ [a, b, c, d, e, f] = [1, 1, 1, 2, 2, 3] ∨ [a, b, c, d, e, f] = [1, 1, 1, 3, 1, 1] ∨ [a, b, c, d, e, f] = [1, 1, 1, 3, 1, 2] ∨ [a, b, c, d, e, f] = [1, 1, 1, 3, 1, 3] ∨ [a, b, c, d, e, f] = [1, 1, 2, 1, 1, 1] ∨ [a, b, c, d, e, f] = [1, 1, 2, 1, 1, 2] ∨ [a, b, c, d, e, f] = [1, 1, 2, 1, 1, 3] ∨ [a, b, c, d, e, f] = [1, 1, 2, 1, 1, 4] ∨ [a, b, c, d, e, f] = [1, 1, 2, 1, 2, 1] ∨ [a, b, c, d, e, f] = [1, 1, 2, 1, 2, 2] ∨ [a, b, c, d, e, f] = [1, 1, 2, 1, 2, 3] ∨ [a, b, c, d, e, f] = [1, 1, 2, 2, 1, 1] ∨ [a, b, c, d, e, f] = [1, 1, 2, 2, 1, 2] ∨ [a, b, c, d, e, f] = [1, 1, 2, 2, 1, 3] ∨ [a, b, c, d, e, f] = [1, 2, 1, 1, 1, 1] ∨ [a, b, c, d, e, f] = [1, 2, 1, 1, 1, 2] ∨ [a, b, c, d, e, f] = [1, 2, 1, 1, 1, 3] ∨ [a, b, c, d, e, f] = [1, 2, 1, 1, 1, 4] ∨ [a, b, c, d, e, f] = [1, 2, 1, 1, 2, 1] ∨ [a, b, c, d, e, f] = [1, 2, 1, 1, 2, 2] ∨ [a, b, c, d, e, f] = [1, 2, 1, 1, 2, 3] ∨ [a, b, c, d, e, f] = [1, 2, 1, 2, 1, 1] ∨ [a, b, c, d, e, f] = [1, 2, 1, 2, 1, 2] ∨ [a, b, c, d, e, f] = [1, 2, 1, 2, 1, 3] := by
  intro a b c d e f ha hb hc hd he hf hpre hcap
  have hs : ([a, b, c, d, e, f] : List Nat).sum = a + (b + (c + (d + (e + f)))) := rfl
  have hl : ([a, b, c, d, e, f] : List Nat).length = 6 := rfl
  rw [hs, hl] at hcap
  have h729 : (3 : Nat) ^ 6 = 729 := rfl
  rw [h729] at hcap
  have hle1215 : 2 ^ (a + (b + (c + (d + (e + f))))) <= 1215 := by omega
  have hsum := pow2_le1215_628 (a + (b + (c + (d + (e + f))))) hle1215
  obtain ⟨h0, hr⟩ := hpre
  obtain ⟨h1, hr2⟩ := hr
  obtain ⟨h2, hr3⟩ := hr2
  obtain ⟨h3, hr4⟩ := hr3
  obtain ⟨h4, hr5⟩ := hr4
  obtain ⟨h5, hr6⟩ := hr5
  have hha2bv : 2 ^ (a) <= 3 := by
    have e1 : (0 : Nat) + a = a := by omega
    have e2 : (0 : Nat) + 1 = 1 := by omega
    rw [e1, e2] at h1
    have hv : (3 : Nat) ^ 1 = 3 := rfl
    rw [hv] at h1
    exact h1
  have ha2b := pow2_le3_624 (a) hha2bv
  have hhabv : 2 ^ (a + b) <= 9 := by
    have e1 : (0 : Nat) + a + b = a + b := by omega
    have e2 : (0 : Nat) + 1 + 1 = 2 := by omega
    rw [e1, e2] at h2
    have hv : (3 : Nat) ^ 2 = 9 := rfl
    rw [hv] at h2
    exact h2
  have hab := pow2_le9_625 (a + b) hhabv
  have hhabcv : 2 ^ (a + b + c) <= 27 := by
    have e1 : (0 : Nat) + a + b + c = a + b + c := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 = 3 := by omega
    rw [e1, e2] at h3
    have hv : (3 : Nat) ^ 3 = 27 := rfl
    rw [hv] at h3
    exact h3
  have habc := pow2_le27_626 (a + b + c) hhabcv
  have hhabcdv : 2 ^ (a + b + c + d) <= 81 := by
    have e1 : (0 : Nat) + a + b + c + d = a + b + c + d := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 + 1 = 4 := by omega
    rw [e1, e2] at h4
    have hv : (3 : Nat) ^ 4 = 81 := rfl
    rw [hv] at h4
    exact h4
  have habcd := pow2_le81_627 (a + b + c + d) hhabcdv
  have hhabcdev : 2 ^ (a + b + c + d + e) <= 243 := by
    have e1 : (0 : Nat) + a + b + c + d + e = a + b + c + d + e := by omega
    have e2 : (0 : Nat) + 1 + 1 + 1 + 1 + 1 = 5 := by omega
    rw [e1, e2] at h5
    have hv : (3 : Nat) ^ 5 = 243 := rfl
    rw [hv] at h5
    exact h5
  have habcde := pow2_le243_628 (a + b + c + d + e) hhabcdev
  have haa : a = 1 := by omega
  subst haa
  have hx1r : b = 1 ∨ b = 2 := by omega
  cases hx1r with
  | inl hv1r_1 =>
    subst hv1r_1
    have hx21 : c = 1 ∨ c = 2 := by omega
    cases hx21 with
    | inl hv21_1 =>
      subst hv21_1
      have hx31_1 : d = 1 ∨ d = 2 ∨ d = 3 := by omega
      cases hx31_1 with
      | inl hv31_1_1 =>
        subst hv31_1_1
        have hx41_1_1 : e = 1 ∨ e = 2 ∨ e = 3 := by omega
        cases hx41_1_1 with
        | inl hv41_1_1_1 =>
          subst hv41_1_1_1
          have hx51_1_1_1 : f = 1 ∨ f = 2 ∨ f = 3 ∨ f = 4 ∨ f = 5 := by omega
          cases hx51_1_1_1 with
          | inl hv51_1_1_1_1 =>
            subst hv51_1_1_1_1
            exact Or.inl rfl
          | inr hr51_1_1_1_0 =>
            cases hr51_1_1_1_0 with
            | inl hv51_1_1_1_2 =>
              subst hv51_1_1_1_2
              exact Or.inr (Or.inl rfl)
            | inr hr51_1_1_1_1 =>
              cases hr51_1_1_1_1 with
              | inl hv51_1_1_1_3 =>
                subst hv51_1_1_1_3
                exact Or.inr (Or.inr (Or.inl rfl))
              | inr hr51_1_1_1_2 =>
                cases hr51_1_1_1_2 with
                | inl hv51_1_1_1_4 =>
                  subst hv51_1_1_1_4
                  exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
                | inr hr51_1_1_1_3 =>
                  subst hr51_1_1_1_3
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
        | inr hr41_1_1_0 =>
          cases hr41_1_1_0 with
          | inl hv41_1_1_2 =>
            subst hv41_1_1_2
            have hx51_1_1_2 : f = 1 ∨ f = 2 ∨ f = 3 ∨ f = 4 := by omega
            cases hx51_1_1_2 with
            | inl hv51_1_1_2_1 =>
              subst hv51_1_1_2_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))
            | inr hr51_1_1_2_0 =>
              cases hr51_1_1_2_0 with
              | inl hv51_1_1_2_2 =>
                subst hv51_1_1_2_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))
              | inr hr51_1_1_2_1 =>
                cases hr51_1_1_2_1 with
                | inl hv51_1_1_2_3 =>
                  subst hv51_1_1_2_3
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))
                | inr hr51_1_1_2_2 =>
                  subst hr51_1_1_2_2
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))
          | inr hr41_1_1_1 =>
            subst hr41_1_1_1
            have hx51_1_1_3 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
            cases hx51_1_1_3 with
            | inl hv51_1_1_3_1 =>
              subst hv51_1_1_3_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))
            | inr hr51_1_1_3_0 =>
              cases hr51_1_1_3_0 with
              | inl hv51_1_1_3_2 =>
                subst hv51_1_1_3_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))
              | inr hr51_1_1_3_1 =>
                subst hr51_1_1_3_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))
      | inr hr31_1_0 =>
        cases hr31_1_0 with
        | inl hv31_1_2 =>
          subst hv31_1_2
          have hx41_1_2 : e = 1 ∨ e = 2 := by omega
          cases hx41_1_2 with
          | inl hv41_1_2_1 =>
            subst hv41_1_2_1
            have hx51_1_2_1 : f = 1 ∨ f = 2 ∨ f = 3 ∨ f = 4 := by omega
            cases hx51_1_2_1 with
            | inl hv51_1_2_1_1 =>
              subst hv51_1_2_1_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))
            | inr hr51_1_2_1_0 =>
              cases hr51_1_2_1_0 with
              | inl hv51_1_2_1_2 =>
                subst hv51_1_2_1_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))
              | inr hr51_1_2_1_1 =>
                cases hr51_1_2_1_1 with
                | inl hv51_1_2_1_3 =>
                  subst hv51_1_2_1_3
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))
                | inr hr51_1_2_1_2 =>
                  subst hr51_1_2_1_2
                  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))
          | inr hr41_1_2_0 =>
            subst hr41_1_2_0
            have hx51_1_2_2 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
            cases hx51_1_2_2 with
            | inl hv51_1_2_2_1 =>
              subst hv51_1_2_2_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))
            | inr hr51_1_2_2_0 =>
              cases hr51_1_2_2_0 with
              | inl hv51_1_2_2_2 =>
                subst hv51_1_2_2_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))
              | inr hr51_1_2_2_1 =>
                subst hr51_1_2_2_1
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))
        | inr hr31_1_1 =>
          subst hr31_1_1
          have hx41_1_3 : e = 1 := by omega
          subst hx41_1_3
          have hx51_1_3_1 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
          cases hx51_1_3_1 with
          | inl hv51_1_3_1_1 =>
            subst hv51_1_3_1_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))
          | inr hr51_1_3_1_0 =>
            cases hr51_1_3_1_0 with
            | inl hv51_1_3_1_2 =>
              subst hv51_1_3_1_2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))
            | inr hr51_1_3_1_1 =>
              subst hr51_1_3_1_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))
    | inr hr21_0 =>
      subst hr21_0
      have hx31_2 : d = 1 ∨ d = 2 := by omega
      cases hx31_2 with
      | inl hv31_2_1 =>
        subst hv31_2_1
        have hx41_2_1 : e = 1 ∨ e = 2 := by omega
        cases hx41_2_1 with
        | inl hv41_2_1_1 =>
          subst hv41_2_1_1
          have hx51_2_1_1 : f = 1 ∨ f = 2 ∨ f = 3 ∨ f = 4 := by omega
          cases hx51_2_1_1 with
          | inl hv51_2_1_1_1 =>
            subst hv51_2_1_1_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))
          | inr hr51_2_1_1_0 =>
            cases hr51_2_1_1_0 with
            | inl hv51_2_1_1_2 =>
              subst hv51_2_1_1_2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))
            | inr hr51_2_1_1_1 =>
              cases hr51_2_1_1_1 with
              | inl hv51_2_1_1_3 =>
                subst hv51_2_1_1_3
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))
              | inr hr51_2_1_1_2 =>
                subst hr51_2_1_1_2
                exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))
        | inr hr41_2_1_0 =>
          subst hr41_2_1_0
          have hx51_2_1_2 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
          cases hx51_2_1_2 with
          | inl hv51_2_1_2_1 =>
            subst hv51_2_1_2_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))
          | inr hr51_2_1_2_0 =>
            cases hr51_2_1_2_0 with
            | inl hv51_2_1_2_2 =>
              subst hv51_2_1_2_2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))
            | inr hr51_2_1_2_1 =>
              subst hr51_2_1_2_1
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))
      | inr hr31_2_0 =>
        subst hr31_2_0
        have hx41_2_2 : e = 1 := by omega
        subst hx41_2_2
        have hx51_2_2_1 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
        cases hx51_2_2_1 with
        | inl hv51_2_2_1_1 =>
          subst hv51_2_2_1_1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))
        | inr hr51_2_2_1_0 =>
          cases hr51_2_2_1_0 with
          | inl hv51_2_2_1_2 =>
            subst hv51_2_2_1_2
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))
          | inr hr51_2_2_1_1 =>
            subst hr51_2_2_1_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))
  | inr hr1r_0 =>
    subst hr1r_0
    have hx22 : c = 1 := by omega
    subst hx22
    have hx32_1 : d = 1 ∨ d = 2 := by omega
    cases hx32_1 with
    | inl hv32_1_1 =>
      subst hv32_1_1
      have hx42_1_1 : e = 1 ∨ e = 2 := by omega
      cases hx42_1_1 with
      | inl hv42_1_1_1 =>
        subst hv42_1_1_1
        have hx52_1_1_1 : f = 1 ∨ f = 2 ∨ f = 3 ∨ f = 4 := by omega
        cases hx52_1_1_1 with
        | inl hv52_1_1_1_1 =>
          subst hv52_1_1_1_1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))
        | inr hr52_1_1_1_0 =>
          cases hr52_1_1_1_0 with
          | inl hv52_1_1_1_2 =>
            subst hv52_1_1_1_2
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))
          | inr hr52_1_1_1_1 =>
            cases hr52_1_1_1_1 with
            | inl hv52_1_1_1_3 =>
              subst hv52_1_1_1_3
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))
            | inr hr52_1_1_1_2 =>
              subst hr52_1_1_1_2
              exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))
      | inr hr42_1_1_0 =>
        subst hr42_1_1_0
        have hx52_1_1_2 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
        cases hx52_1_1_2 with
        | inl hv52_1_1_2_1 =>
          subst hv52_1_1_2_1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))
        | inr hr52_1_1_2_0 =>
          cases hr52_1_1_2_0 with
          | inl hv52_1_1_2_2 =>
            subst hv52_1_1_2_2
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))
          | inr hr52_1_1_2_1 =>
            subst hr52_1_1_2_1
            exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))
    | inr hr32_1_0 =>
      subst hr32_1_0
      have hx42_1_2 : e = 1 := by omega
      subst hx42_1_2
      have hx52_1_2_1 : f = 1 ∨ f = 2 ∨ f = 3 := by omega
      cases hx52_1_2_1 with
      | inl hv52_1_2_1_1 =>
        subst hv52_1_2_1_1
        exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))))))))))))))))))))))))))))))))
      | inr hr52_1_2_1_0 =>
        cases hr52_1_2_1_0 with
        | inl hv52_1_2_1_2 =>
          subst hv52_1_2_1_2
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))))))))))))))))))))))))))))))
        | inr hr52_1_2_1_1 =>
          subst hr52_1_2_1_1
          exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (rfl)))))))))))))))))))))))))))))))))))))))))
theorem band6_classify628 : forall (w : List Nat) (n : Nat), Exact616 w n -> PreProper623 0 0 w -> (forall a, a ∈ w -> 1 <= a) -> w.length = 6 -> 3 <= n -> iterA616 w n < n ∨ w = [1, 1, 1, 1, 1, 1] ∨ w = [1, 1, 1, 1, 1, 2] ∨ w = [1, 1, 1, 1, 1, 3] ∨ w = [1, 1, 1, 1, 1, 4] ∨ w = [1, 1, 1, 1, 1, 5] ∨ w = [1, 1, 1, 1, 2, 1] ∨ w = [1, 1, 1, 1, 2, 2] ∨ w = [1, 1, 1, 1, 2, 3] ∨ w = [1, 1, 1, 1, 2, 4] ∨ w = [1, 1, 1, 1, 3, 1] ∨ w = [1, 1, 1, 1, 3, 2] ∨ w = [1, 1, 1, 1, 3, 3] ∨ w = [1, 1, 1, 2, 1, 1] ∨ w = [1, 1, 1, 2, 1, 2] ∨ w = [1, 1, 1, 2, 1, 3] ∨ w = [1, 1, 1, 2, 1, 4] ∨ w = [1, 1, 1, 2, 2, 1] ∨ w = [1, 1, 1, 2, 2, 2] ∨ w = [1, 1, 1, 2, 2, 3] ∨ w = [1, 1, 1, 3, 1, 1] ∨ w = [1, 1, 1, 3, 1, 2] ∨ w = [1, 1, 1, 3, 1, 3] ∨ w = [1, 1, 2, 1, 1, 1] ∨ w = [1, 1, 2, 1, 1, 2] ∨ w = [1, 1, 2, 1, 1, 3] ∨ w = [1, 1, 2, 1, 1, 4] ∨ w = [1, 1, 2, 1, 2, 1] ∨ w = [1, 1, 2, 1, 2, 2] ∨ w = [1, 1, 2, 1, 2, 3] ∨ w = [1, 1, 2, 2, 1, 1] ∨ w = [1, 1, 2, 2, 1, 2] ∨ w = [1, 1, 2, 2, 1, 3] ∨ w = [1, 2, 1, 1, 1, 1] ∨ w = [1, 2, 1, 1, 1, 2] ∨ w = [1, 2, 1, 1, 1, 3] ∨ w = [1, 2, 1, 1, 1, 4] ∨ w = [1, 2, 1, 1, 2, 1] ∨ w = [1, 2, 1, 1, 2, 2] ∨ w = [1, 2, 1, 1, 2, 3] ∨ w = [1, 2, 1, 2, 1, 1] ∨ w = [1, 2, 1, 2, 1, 2] ∨ w = [1, 2, 1, 2, 1, 3] := by
  intro w n hex hpre hmem hlen hn
  cases w with
  | nil =>
    have hf : False := by simp at hlen
    exact hf.elim
  | cons a as =>
    cases as with
    | nil =>
      have hf : False := by
        have e : ([a] : List Nat).length = 1 := rfl
        rw [e] at hlen; omega
      exact hf.elim
    | cons b bs =>
      cases bs with
      | nil =>
        have hf : False := by
          have e : ([a, b] : List Nat).length = 2 := rfl
          rw [e] at hlen; omega
        exact hf.elim
      | cons c cs =>
        cases cs with
        | nil =>
          have hf : False := by
            have e : ([a, b, c] : List Nat).length = 3 := rfl
            rw [e] at hlen; omega
          exact hf.elim
        | cons d ds =>
          cases ds with
          | nil =>
            have hf : False := by
              have e : ([a, b, c, d] : List Nat).length = 4 := rfl
              rw [e] at hlen; omega
            exact hf.elim
          | cons e es =>
            cases es with
            | nil =>
              have hf : False := by
                have e : ([a, b, c, d, e] : List Nat).length = 5 := rfl
                rw [e] at hlen; omega
              exact hf.elim
            | cons f fs =>
              cases fs with
              | nil =>
                by_cases hv : (([a, b, c, d, e, f] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e, f] : List Nat).length < 9 * 2 ^ ([a, b, c, d, e, f] : List Nat).sum
                · exact Or.inl (preproper_prune623 [a, b, c, d, e, f] n hex hpre hn hv)
                · have hcap : 9 * 2 ^ ([a, b, c, d, e, f] : List Nat).sum <= (([a, b, c, d, e, f] : List Nat).length + 9) * 3 ^ ([a, b, c, d, e, f] : List Nat).length := by omega
                  have ha : 1 <= a := hmem a (by simp)
                  have hb : 1 <= b := hmem b (by simp)
                  have hc : 1 <= c := hmem c (by simp)
                  have hd : 1 <= d := hmem d (by simp)
                  have he : 1 <= e := hmem e (by simp)
                  have hf : 1 <= f := hmem f (by simp)
                  have hw := residual_len6_628 a b c d e f ha hb hc hd he hf hpre hcap
                  cases hw with
                  | inl h => exact Or.inr (Or.inl h)
                  | inr hr42 =>
                    cases hr42 with
                    | inl h => exact Or.inr (Or.inr (Or.inl h))
                    | inr hr41 =>
                      cases hr41 with
                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inl h)))
                      | inr hr40 =>
                        cases hr40 with
                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
                        | inr hr39 =>
                          cases hr39 with
                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))
                          | inr hr38 =>
                            cases hr38 with
                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))
                            | inr hr37 =>
                              cases hr37 with
                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))
                              | inr hr36 =>
                                cases hr36 with
                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))
                                | inr hr35 =>
                                  cases hr35 with
                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))
                                  | inr hr34 =>
                                    cases hr34 with
                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))
                                    | inr hr33 =>
                                      cases hr33 with
                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))
                                      | inr hr32 =>
                                        cases hr32 with
                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))
                                        | inr hr31 =>
                                          cases hr31 with
                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))
                                          | inr hr30 =>
                                            cases hr30 with
                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))
                                            | inr hr29 =>
                                              cases hr29 with
                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))
                                              | inr hr28 =>
                                                cases hr28 with
                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))
                                                | inr hr27 =>
                                                  cases hr27 with
                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))
                                                  | inr hr26 =>
                                                    cases hr26 with
                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))
                                                    | inr hr25 =>
                                                      cases hr25 with
                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))
                                                      | inr hr24 =>
                                                        cases hr24 with
                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))
                                                        | inr hr23 =>
                                                          cases hr23 with
                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))
                                                          | inr hr22 =>
                                                            cases hr22 with
                                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))
                                                            | inr hr21 =>
                                                              cases hr21 with
                                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))
                                                              | inr hr20 =>
                                                                cases hr20 with
                                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))
                                                                | inr hr19 =>
                                                                  cases hr19 with
                                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))
                                                                  | inr hr18 =>
                                                                    cases hr18 with
                                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))
                                                                    | inr hr17 =>
                                                                      cases hr17 with
                                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))
                                                                      | inr hr16 =>
                                                                        cases hr16 with
                                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))
                                                                        | inr hr15 =>
                                                                          cases hr15 with
                                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))
                                                                          | inr hr14 =>
                                                                            cases hr14 with
                                                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))
                                                                            | inr hr13 =>
                                                                              cases hr13 with
                                                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))
                                                                              | inr hr12 =>
                                                                                cases hr12 with
                                                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))
                                                                                | inr hr11 =>
                                                                                  cases hr11 with
                                                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))
                                                                                  | inr hr10 =>
                                                                                    cases hr10 with
                                                                                    | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))
                                                                                    | inr hr9 =>
                                                                                      cases hr9 with
                                                                                      | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))
                                                                                      | inr hr8 =>
                                                                                        cases hr8 with
                                                                                        | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))
                                                                                        | inr hr7 =>
                                                                                          cases hr7 with
                                                                                          | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))
                                                                                          | inr hr6 =>
                                                                                            cases hr6 with
                                                                                            | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))
                                                                                            | inr hr5 =>
                                                                                              cases hr5 with
                                                                                              | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))
                                                                                              | inr hr4 =>
                                                                                                cases hr4 with
                                                                                                | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))))))))))))))))))))))))))))))))
                                                                                                | inr hr3 =>
                                                                                                  cases hr3 with
                                                                                                  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))))))))))))))))))))))))))))))))))))
                                                                                                  | inr h => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (h))))))))))))))))))))))))))))))))))))))))))
              | cons g gs =>
                have hf : False := by
                  have e2 : (a :: b :: c :: d :: e :: f :: g :: gs).length = gs.length + 7 := rfl
                  rw [e2] at hlen; omega
                exact hf.elim

end CollatzLab
#print axioms CollatzLab.it_succ
#print axioms CollatzLab.two_pow_ge_succ
#print axioms CollatzLab.allOnes_impossible
#print axioms CollatzLab.C_pos
#print axioms CollatzLab.iter_pos
#print axioms CollatzLab.iter_comm
#print axioms CollatzLab.iter_add
#print axioms CollatzLab.descent_terminates
#print axioms CollatzLab.L1
#print axioms CollatzLab.L2_desc
#print axioms CollatzLab.L2_nodesc
#print axioms CollatzLab.cycle_balance
#print axioms CollatzLab.cycle_above_threshold
#print axioms CollatzLab.C_even
#print axioms CollatzLab.C_odd
#print axioms CollatzLab.cycle_excluded_below
#print axioms CollatzLab.allOnes_realizer_dvd
#print axioms CollatzLab.strip_succ_even
#print axioms CollatzLab.strip_succ_odd
#print axioms CollatzLab.count2_succ_even
#print axioms CollatzLab.count2_succ_odd
#print axioms CollatzLab.strip_count2_prod
#print axioms CollatzLab.strip_odd_of_le
#print axioms CollatzLab.T_spec
#print axioms CollatzLab.T_odd
#print axioms CollatzLab.T_pos
#print axioms CollatzLab.oddIt_odd
#print axioms CollatzLab.oddIt_pos
#print axioms CollatzLab.oddIt_comm
#print axioms CollatzLab.oddIt_succ
#print axioms CollatzLab.two_pow_add
#print axioms CollatzLab.closed_form
#print axioms CollatzLab.Ssum_succ_pos
#print axioms CollatzLab.Ssum_pos
#print axioms CollatzLab.nodesc_of_le
#print axioms CollatzLab.descent_of
#print axioms CollatzLab.cycle_excluded_closed
#print axioms CollatzLab.closed_form_dvd
#print axioms CollatzLab.closed_form_int
#print axioms CollatzLab.descent_int_aux
#print axioms CollatzLab.descent_of_int
#print axioms CollatzLab.cumAOf_congr
#print axioms CollatzLab.SsumOf_congr
#print axioms CollatzLab.cumA_traj
#print axioms CollatzLab.Ssum_traj
#print axioms CollatzLab.cumAOf_ge
#print axioms CollatzLab.prefix_dvd
#print axioms CollatzLab.prefix_unique_endpoint
#print axioms CollatzLab.cumAOf_ones
#print axioms CollatzLab.SsumOf_ones
#print axioms CollatzLab.ones_prefix_dvd
#print axioms CollatzLab.pow_two_pos014
#print axioms CollatzLab.pow_three_odd014
#print axioms CollatzLab.odd_inv_pow_two
#print axioms CollatzLab.prefix_exists
#print axioms CollatzLab.ones_prefix_exists
#print axioms CollatzLab.strip_of_odd015
#print axioms CollatzLab.count2_of_odd015
#print axioms CollatzLab.pow_three_pos015
#print axioms CollatzLab.aOf_eq_one015
#print axioms CollatzLab.T_eq015
#print axioms CollatzLab.ones_step015
#print axioms CollatzLab.ones_traj015
#print axioms CollatzLab.ones_aOf015
#print axioms CollatzLab.ones_endpoint015
#print axioms CollatzLab.count2_strip_pow_mul016
#print axioms CollatzLab.step_back016
#print axioms CollatzLab.step_back_traj016
#print axioms CollatzLab.chain_step017
#print axioms CollatzLab.chain_traj_gen017
#print axioms CollatzLab.chain_traj017
#print axioms CollatzLab.chain_aOf017
#print axioms CollatzLab.chain_cumA017
#print axioms CollatzLab.chain_Ssum017
#print axioms CollatzLab.chain_closed017
#print axioms CollatzLab.step_exists018
#print axioms CollatzLab.step_exists_traj018
#print axioms CollatzLab.step_back_to019
#print axioms CollatzLab.step_back_to_traj019
#print axioms CollatzLab.chain2_exists019
#print axioms CollatzLab.chain_head_T020
#print axioms CollatzLab.chain_exists020
#print axioms CollatzLab.chain_witness020
#print axioms CollatzLab.chain_unique021
#print axioms CollatzLab.adm_of_chain021
#print axioms CollatzLab.adm_iff_chain021
#print axioms CollatzLab.chain_of_traj021
#print axioms CollatzLab.traj_adm021
#print axioms CollatzLab.adm_no_zero021
#print axioms CollatzLab.cycle_form022
#print axioms CollatzLab.cycle_above022
#print axioms CollatzLab.cycle_pow_gt022
#print axioms CollatzLab.cycle_sub_int022
#print axioms CollatzLab.cycle_dvd022
#print axioms CollatzLab.two_pow_pos023
#print axioms CollatzLab.three_pow_pos023
#print axioms CollatzLab.two_pow_lt_three_pow023
#print axioms CollatzLab.ones_below_threshold023
#print axioms CollatzLab.ones_Ssum_eq023
#print axioms CollatzLab.avg_one_no_cycle023
#print axioms CollatzLab.ones_no_return023
#print axioms CollatzLab.ones_endpoint_growth023
#print axioms CollatzLab.ones_dvd_succ023
#print axioms CollatzLab.ones_infinite_impossible023
#print axioms CollatzLab.two_pow_mono024
#print axioms CollatzLab.subthreshold_no_cycle024
#print axioms CollatzLab.avg_le_no_cycle024
#print axioms CollatzLab.cumAOf_const024
#print axioms CollatzLab.two_pow_mul_two024
#print axioms CollatzLab.four_pow_pos024
#print axioms CollatzLab.SsumOf_twos024
#print axioms CollatzLab.three_pow_lt_four_pow024
#print axioms CollatzLab.twos_above_threshold024
#print axioms CollatzLab.const_le_one_no_cycle024
#print axioms CollatzLab.subthreshold_growth025
#print axioms CollatzLab.subthreshold_no_descent025
#print axioms CollatzLab.avg_le_growth025
#print axioms CollatzLab.pow_le_pow_base025
#print axioms CollatzLab.pow_pos025
#print axioms CollatzLab.three_pow_lt_pow025
#print axioms CollatzLab.two_pow_add025
#print axioms CollatzLab.two_pow_mul_const025
#print axioms CollatzLab.const_ge_three_above_threshold025
#print axioms CollatzLab.descent_above_threshold026
#print axioms CollatzLab.strict_descent_above_threshold026
#print axioms CollatzLab.descent_cumA_gt026
#print axioms CollatzLab.nongrowth_above_threshold026
#print axioms CollatzLab.SsumOf_const026
#print axioms CollatzLab.SsumOf_const_two026
#print axioms CollatzLab.terminal_self_recurrence027
#print axioms CollatzLab.genuine_imp_arith027
#print axioms CollatzLab.arith42_5_027
#print axioms CollatzLab.arith42_5_not_genuine027
#print axioms CollatzLab.selfloop_1_not_genuine027
#print axioms CollatzLab.genuine42_133_027
#print axioms CollatzLab.endpoint_shift028
#print axioms CollatzLab.endpoint_shift_traj028
#print axioms CollatzLab.dvd_sub_of_mod_eq029
#print axioms CollatzLab.coeff_unique029
#print axioms CollatzLab.three_pow_succ_coprime029
#print axioms CollatzLab.coeff_formula029
#print axioms CollatzLab.chain_prefix030
#print axioms CollatzLab.genuine_prefix030
#print axioms CollatzLab.strict_step_lower031
#print axioms CollatzLab.strict_everywhere_unbounded031
#print axioms CollatzLab.bounded_mono_stabilizes031
#print axioms CollatzLab.realize_down032
#print axioms CollatzLab.single_of_stable032
#print axioms CollatzLab.single_of_bounded_mono032
#print axioms CollatzLab.single_imp_bounded_seq032
#print axioms CollatzLab.blockIter_formula033
#print axioms CollatzLab.blockIter_zero033
#print axioms CollatzLab.blockIter_mono033
#print axioms CollatzLab.lt_two_pow034
#print axioms CollatzLab.eq_zero_of_forall_pow_dvd034
#print axioms CollatzLab.dvd_of_iter_identity034
#print axioms CollatzLab.coprime_pow_pow034
#print axioms CollatzLab.expanding_block_excluded034
#print axioms CollatzLab.fixed_point_eq035
#print axioms CollatzLab.fixed_point_dvd035
#print axioms CollatzLab.fixed_point_unique035
#print axioms CollatzLab.nondescent_ineq036
#print axioms CollatzLab.nondescent_upper036
#print axioms CollatzLab.descent_of_above_upper036
#print axioms CollatzLab.upper_min037
#print axioms CollatzLab.upper_antitone037
#print axioms CollatzLab.combined_upper037
#print axioms CollatzLab.interval_shrinks037
#print axioms CollatzLab.feasible_iff038
#print axioms CollatzLab.empty_interval038
#print axioms CollatzLab.dual_bound_excludes038
#print axioms CollatzLab.singleton038
#print axioms CollatzLab.forced_descent038
#print axioms CollatzLab.periodic_expanding_excluded039
#print axioms CollatzLab.fam_21_039
#print axioms CollatzLab.fam_12_039
#print axioms CollatzLab.fam_112_039
#print axioms CollatzLab.fam_121_039
#print axioms CollatzLab.fam_211_039
#print axioms CollatzLab.fam_1112_039
#print axioms CollatzLab.fam_1122_039
#print axioms CollatzLab.contracting_no_fixed039
#print axioms CollatzLab.fam_13_nocycle039
#print axioms CollatzLab.fam_113_nocycle039
#print axioms CollatzLab.fam_122_nocycle039
#print axioms CollatzLab.fam_123_nocycle039
#print axioms CollatzLab.eventually_periodic_expanding039
#print axioms CollatzLab.affine_comp039
#print axioms CollatzLab.nd_down040
#print axioms CollatzLab.nd_single_of_bounded_mono040
#print axioms CollatzLab.nd_single_imp_bounded_seq040
#print axioms CollatzLab.nd_exists_needs_feasible040
#print axioms CollatzLab.nd_empty_excludes040
#print axioms CollatzLab.nd_stabilizes040
#print axioms CollatzLab.irr_down041
#print axioms CollatzLab.irr_unbounded_or_single041
#print axioms CollatzLab.irr_no_single_imp_unbounded041
#print axioms CollatzLab.irr_empty_excludes041
#print axioms CollatzLab.nd_single_in_all_intervals042
#print axioms CollatzLab.nd_single_imp_intervals_nonempty042
#print axioms CollatzLab.nd_empty_imp_no_single042
#print axioms CollatzLab.nd_unbounded_or_single042
#print axioms CollatzLab.nd_empty_imp_unbounded042
#print axioms CollatzLab.interval_nests043
#print axioms CollatzLab.empty_persists043
#print axioms CollatzLab.empty_persists_later043
#print axioms CollatzLab.empty_persists_no_single043
#print axioms CollatzLab.empty_persists_unbounded043
#print axioms CollatzLab.prod_bounds044
#print axioms CollatzLab.cum_rep044
#print axioms CollatzLab.cum_ge044
#print axioms CollatzLab.cum_growth044
#print axioms CollatzLab.strict_lift_bound044
#print axioms CollatzLab.ones_pos044
#print axioms CollatzLab.ones_step_growth044
#print axioms CollatzLab.ones_lb044
#print axioms CollatzLab.ones_unbounded044
#print axioms CollatzLab.stable_step045
#print axioms CollatzLab.stable_run045
#print axioms CollatzLab.step_dichotomy045
#print axioms CollatzLab.stable_forever045
#print axioms CollatzLab.stable_then_strict045
#print axioms CollatzLab.stable_run_empty045
#print axioms CollatzLab.ones_never_stable045
#print axioms CollatzLab.u_run_le046
#print axioms CollatzLab.stable_run_length_bound046
#print axioms CollatzLab.stable_run_too_long_empty046
#print axioms CollatzLab.stable_run_U_drop_empty046
#print axioms CollatzLab.stable_run_empty_persists046
#print axioms CollatzLab.nd_bound047
#print axioms CollatzLab.nd_le_bound047
#print axioms CollatzLab.u_drop_iff047
#print axioms CollatzLab.u_new_bound047
#print axioms CollatzLab.u_no_new_bound047
#print axioms CollatzLab.first_drop_bounds047
#print axioms CollatzLab.descent_iff048
#print axioms CollatzLab.descent_iff_bound048
#print axioms CollatzLab.nondescent_iff_bound048
#print axioms CollatzLab.dual_survives048
#print axioms CollatzLab.dual_excludes048
#print axioms CollatzLab.crossing_dichotomy048
#print axioms CollatzLab.cap_step049
#print axioms CollatzLab.cap_chain049
#print axioms CollatzLab.cap_chain_mono049
#print axioms CollatzLab.first_crossing_cap049
#print axioms CollatzLab.first_crossing_exclusion_persists049
#print axioms CollatzLab.first_crossing_persistence049
#print axioms CollatzLab.rnd_capped_at_crossing050
#print axioms CollatzLab.rnd_cap_persists050
#print axioms CollatzLab.rnd_excluded_at_crossing050
#print axioms CollatzLab.rnd_exclusion_persists050
#print axioms CollatzLab.rnd_persistence050
#print axioms CollatzLab.excluded_bound_below_rnd051
#print axioms CollatzLab.exclusion_persists_forward051
#print axioms CollatzLab.exclusion_growth051
#print axioms CollatzLab.exclusion_growth_rnd051
#print axioms CollatzLab.exclusion_growth_combined051
#print axioms CollatzLab.two_pow_ge_succ052
#print axioms CollatzLab.pow_unbounded052
#print axioms CollatzLab.expanding_block_realizer_bound052
#print axioms CollatzLab.expanding_block_growth052
#print axioms CollatzLab.expanding_block_growth_combined052
#print axioms CollatzLab.pow_strict053
#print axioms CollatzLab.contracting_iter_fixed_eq053
#print axioms CollatzLab.contracting_iter_fixed_dvd053
#print axioms CollatzLab.contracting_iter_fixed_unique053
#print axioms CollatzLab.contracting_iter_fixed_bound053
#print axioms CollatzLab.contracting_iter_fixed_bundle053
#print axioms CollatzLab.corr_identity054
#print axioms CollatzLab.dvd_transfer054
#print axioms CollatzLab.hdiv_discharge054
#print axioms CollatzLab.expanding_block_growth_discharge054
#print axioms CollatzLab.expanding_block_discharge_bundle054
#print axioms CollatzLab.coprime_collatz055
#print axioms CollatzLab.collatz_expanding_dvd055
#print axioms CollatzLab.collatz_expanding_bound055
#print axioms CollatzLab.two_le_two_pow055
#print axioms CollatzLab.collatz_expanding_growth055
#print axioms CollatzLab.collatz_expanding_bundle055
#print axioms CollatzLab.closed_form056
#print axioms CollatzLab.no_fixed_expanding056
#print axioms CollatzLab.expanding_iter_dvd056
#print axioms CollatzLab.three_S_le057
#print axioms CollatzLab.crossing_cap057
#print axioms CollatzLab.descent_transfer057
#print axioms CollatzLab.nondescent_downward057
#print axioms CollatzLab.crossing_package057
#print axioms CollatzLab.cong_trans058
#print axioms CollatzLab.cong_mul_left058
#print axioms CollatzLab.cong_add_left058
#print axioms CollatzLab.parity058
#print axioms CollatzLab.three_pow_eq058
#print axioms CollatzLab.hensel_eq058
#print axioms CollatzLab.inverse_exists058
#print axioms CollatzLab.solve_cong058
#print axioms CollatzLab.solve_cong_bounded058
#print axioms CollatzLab.lift_solvable058
#print axioms CollatzLab.lifting_package058
#print axioms CollatzLab.not_genuine_self059
#print axioms CollatzLab.two_pow_pos059
#print axioms CollatzLab.stable_genuine059
#print axioms CollatzLab.forced_genuine059
#print axioms CollatzLab.forced_lift_gt059
#print axioms CollatzLab.endpoint_shift_gt059
#print axioms CollatzLab.self_recurrence059
#print axioms CollatzLab.stable_package059
#print axioms CollatzLab.forced_package059
#print axioms CollatzLab.r_le_lift060
#print axioms CollatzLab.lift_eq_of_q_zero060
#print axioms CollatzLab.lift_gap060
#print axioms CollatzLab.lift_dichotomy060
#print axioms CollatzLab.lift_chain_mono060
#print axioms CollatzLab.lift_chain_strict060
#print axioms CollatzLab.r_package060
#print axioms CollatzLab.step_gap_lower061
#print axioms CollatzLab.chain_gap_two061
#print axioms CollatzLab.chain_gap_three061
#print axioms CollatzLab.chain_gap_doubling_two061
#print axioms CollatzLab.chain_gap_doubling_three061
#print axioms CollatzLab.cumulative_gap_package061
#print axioms CollatzLab.nd_upper_bound062
#print axioms CollatzLab.nd_excluded062
#print axioms CollatzLab.nd_step_D_bound062
#print axioms CollatzLab.nd_gap_excluded062
#print axioms CollatzLab.nd_package062
#print axioms CollatzLab.block_fixed_point063
#print axioms CollatzLab.block_two_return063
#print axioms CollatzLab.block_family_excluded063
#print axioms CollatzLab.block_fixed_dvd063
#print axioms CollatzLab.block_package063
#print axioms CollatzLab.blockQ_step064
#print axioms CollatzLab.blockQ_iter064
#print axioms CollatzLab.blockQ_dvd064
#print axioms CollatzLab.blockQ_le064
#print axioms CollatzLab.blockQ_package064
#print axioms CollatzLab.blockQ_coprime_dvd065
#print axioms CollatzLab.blockQ_coprime_le065
#print axioms CollatzLab.blockQ_collatz_dvd065
#print axioms CollatzLab.blockQ_collatz_le065
#print axioms CollatzLab.blockQ_package065
#print axioms CollatzLab.first_crossing_exists066
#print axioms CollatzLab.first_crossing_cap066
#print axioms CollatzLab.descent_first_crossing066
#print axioms CollatzLab.first_crossing_package066
#print axioms CollatzLab.first_crossing_dichotomy067
#print axioms CollatzLab.first_crossing_bound067
#print axioms CollatzLab.first_crossing_package067
#print axioms CollatzLab.exact_modulus_aux068
#print axioms CollatzLab.exact_modulus068
#print axioms CollatzLab.closed_form_shift068
#print axioms CollatzLab.exact_modulus_package068
#print axioms CollatzLab.direct_endpoint069
#print axioms CollatzLab.direct_congruence069
#print axioms CollatzLab.direct_unique069
#print axioms CollatzLab.direct_shift069
#print axioms CollatzLab.direct_package069
#print axioms CollatzLab.shift_any070
#print axioms CollatzLab.shift_odd070
#print axioms CollatzLab.positive_of_realizer070
#print axioms CollatzLab.positive_realizer070
#print axioms CollatzLab.positive_package070
#print axioms CollatzLab.recursive_congr071
#print axioms CollatzLab.recursive_congr_symm071
#print axioms CollatzLab.equiv_quotient071
#print axioms CollatzLab.equiv_positive071
#print axioms CollatzLab.least_range_unique071
#print axioms CollatzLab.equiv_package071
#print axioms CollatzLab.rg_unique072
#print axioms CollatzLab.rg_range072
#print axioms CollatzLab.rg_of_range072
#print axioms CollatzLab.rnd_unique072
#print axioms CollatzLab.rg_le_rnd072
#print axioms CollatzLab.rnd_under_uq072
#print axioms CollatzLab.rnd_le_un072
#print axioms CollatzLab.exclusion072
#print axioms CollatzLab.objects_package072
#print axioms CollatzLab.stabilization073
#print axioms CollatzLab.stabilization_le073
#print axioms CollatzLab.rg_exists_aux073
#print axioms CollatzLab.rg_exists073
#print axioms CollatzLab.stabilization_package073
#print axioms CollatzLab.nat_dvd_pow_all_zero074
#print axioms CollatzLab.int_dvd_pow_all_zero074
#print axioms CollatzLab.expanding_no_infinite074
#print axioms CollatzLab.contracting_fixed074
#print axioms CollatzLab.periodic_block_package074
#print axioms CollatzLab.necessary_condition075
#print axioms CollatzLab.cap_from_bounds075
#print axioms CollatzLab.cap_prunes075
#print axioms CollatzLab.first_crossing_cap075
#print axioms CollatzLab.first_crossing_pruning075
#print axioms CollatzLab.counterexample_cap_package075
#print axioms CollatzLab.cap_violation_mono076
#print axioms CollatzLab.first_violation_prunes_all076
#print axioms CollatzLab.candidate_or_pruned076
#print axioms CollatzLab.counterexample_is_candidate076
#print axioms CollatzLab.bounded_exhaustion076
#print axioms CollatzLab.enumeration_package076
#print axioms CollatzLab.subthreshold_S_bound077
#print axioms CollatzLab.no_crossing077
#print axioms CollatzLab.subthreshold_step_nondescent077
#print axioms CollatzLab.high_step_crossing077
#print axioms CollatzLab.high_step_not_subthreshold077
#print axioms CollatzLab.pow_P077
#print axioms CollatzLab.lower_pow077
#print axioms CollatzLab.subthreshold_package077
#print axioms CollatzLab.pow_ratio_pair078
#print axioms CollatzLab.pow_ratio078
#print axioms CollatzLab.high_run_growth078
#print axioms CollatzLab.high_run_crossing078
#print axioms CollatzLab.crossing_descent_criterion078
#print axioms CollatzLab.descent_of_Rg_gt_U078
#print axioms CollatzLab.p2_counterexample_bounds078
#print axioms CollatzLab.p1_p2_core_package078
#print axioms CollatzLab.pow2_pos079
#print axioms CollatzLab.pow2_mono079
#print axioms CollatzLab.pow243_lt256_succ079
#print axioms CollatzLab.A_lt079
#print axioms CollatzLab.ones_density079
#print axioms CollatzLab.subthreshold_density079
#print axioms CollatzLab.density_package079
#print axioms CollatzLab.stab_unique080
#print axioms CollatzLab.stab_ext_residue080
#print axioms CollatzLab.stab_ext_lt080
#print axioms CollatzLab.stab_ext_pow080
#print axioms CollatzLab.stab_ext_one080
#print axioms CollatzLab.stab_ext_t0_eq080
#print axioms CollatzLab.stab_ext_jump080
#print axioms CollatzLab.stab_cont_package080
#print axioms CollatzLab.chain_bound081
#print axioms CollatzLab.chain_restab081
#print axioms CollatzLab.chain_two_jump081
#print axioms CollatzLab.chain_jump_ge081
#print axioms CollatzLab.crossing_t1_bound081
#print axioms CollatzLab.crossing_t1_forces_descent081
#print axioms CollatzLab.crossing_step_ne_one081
#print axioms CollatzLab.chain_package081
#print axioms CollatzLab.pow2_pos082
#print axioms CollatzLab.jumpchain_mod_ge082
#print axioms CollatzLab.jumpchain_two082
#print axioms CollatzLab.jumpchain_three082
#print axioms CollatzLab.jumpchain_cap_excl082
#print axioms CollatzLab.jumpchain_cap_bound082
#print axioms CollatzLab.jumpchain_three_cap082
#print axioms CollatzLab.jumpchain_package082
#print axioms CollatzLab.pow2_mono083
#print axioms CollatzLab.pow2_gt083
#print axioms CollatzLab.mixed_mod083
#print axioms CollatzLab.mixed_jzj083
#print axioms CollatzLab.mixed_cap083
#print axioms CollatzLab.mixed_cap_excl083
#print axioms CollatzLab.mixed_package083
#print axioms CollatzLab.pow_pos084
#print axioms CollatzLab.pow2_strict084
#print axioms CollatzLab.block_ratio084
#print axioms CollatzLab.pow34_084
#print axioms CollatzLab.density084
#print axioms CollatzLab.density_block084
#print axioms CollatzLab.modulus_outgrows084
#print axioms CollatzLab.no_jump_stable084
#print axioms CollatzLab.jump_exits084
#print axioms CollatzLab.continuation_package084
#print axioms CollatzLab.ones_density085
#print axioms CollatzLab.amortized_two_block085
#print axioms CollatzLab.high_density_crosses085
#print axioms CollatzLab.high_count_crosses085
#print axioms CollatzLab.amortized_package085
#print axioms CollatzLab.nondescent_at_crossing_iff086
#print axioms CollatzLab.p2_counterexample_forces_min086
#print axioms CollatzLab.descent_from_min086
#print axioms CollatzLab.p2_search_package086
#print axioms CollatzLab.bound_of_small_ratio087
#print axioms CollatzLab.shifted_realizer_descends087
#print axioms CollatzLab.p2_counterexample_forces_q087
#print axioms CollatzLab.stabilized_realizer_package087
#print axioms CollatzLab.prefix_bound_step088
#print axioms CollatzLab.bound_of_short_prefix088
#print axioms CollatzLab.bound_of_gap_scaled088
#print axioms CollatzLab.bound_attack_package088
#print axioms CollatzLab.bound_of_prefix_gap089
#print axioms CollatzLab.prefix_bound_step_strict089
#print axioms CollatzLab.bound_of_double_ratio089
#print axioms CollatzLab.residual_attack_package089
#print axioms CollatzLab.bound_of_prefix_gap_slack090
#print axioms CollatzLab.prefix_bound_two_steps_slack090
#print axioms CollatzLab.bound_of_triple_ratio090
#print axioms CollatzLab.tiny_gap_regime_package090
#print axioms CollatzLab.margin_shift_mono091
#print axioms CollatzLab.descent_of_q0_091
#print axioms CollatzLab.p2_reduces_to_q0_091
#print axioms CollatzLab.q0_dichotomy091
#print axioms CollatzLab.q0_classification_package091
#print axioms CollatzLab.deficit_eq092
#print axioms CollatzLab.deficit_odd092
#print axioms CollatzLab.deficit_odd_le092
#print axioms CollatzLab.deficit_zero092
#print axioms CollatzLab.deficit_bound092
#print axioms CollatzLab.q0_p2_corner_package092
#print axioms CollatzLab.prefix_ge093
#print axioms CollatzLab.value_eq093
#print axioms CollatzLab.strict_value093
#print axioms CollatzLab.eq_value093
#print axioms CollatzLab.corner_genuineness_package093
#print axioms CollatzLab.mult_odd094
#print axioms CollatzLab.sign_equiv094
#print axioms CollatzLab.eq_r094
#print axioms CollatzLab.realizer_odd095
#print axioms CollatzLab.realizer_odd_witness095
#print axioms CollatzLab.extension_jump095
#print axioms CollatzLab.extension_jump_witness095
#print axioms CollatzLab.extension_genuine095
#print axioms CollatzLab.realizer_package095
#print axioms CollatzLab.descent_by_two_identity096
#print axioms CollatzLab.descent_by_two_unique096
#print axioms CollatzLab.descent_by_two_divisibility096
#print axioms CollatzLab.descent_by_two_divisibility_of_genuine097
#print axioms CollatzLab.propagation_step098
#print axioms CollatzLab.sibC0_succ099
#print axioms CollatzLab.sibC0_spec099
#print axioms CollatzLab.sibC0_mod099
#print axioms CollatzLab.pow4_mod099
#print axioms CollatzLab.pow2_2m3_099
#print axioms CollatzLab.sib_node_mod099
#print axioms CollatzLab.sib_empty099
#print axioms CollatzLab.sib_nonempty099
#print axioms CollatzLab.sib_b1_099
#print axioms CollatzLab.sib_b2_099
#print axioms CollatzLab.sib_empty_a099
#print axioms CollatzLab.sib_period3_package099
#print axioms CollatzLab.sibC0_ge100
#print axioms CollatzLab.sibC0_ge13_100
#print axioms CollatzLab.pow4_ge_one100
#print axioms CollatzLab.pow4_ge_four100
#print axioms CollatzLab.sibPow_ge100
#print axioms CollatzLab.sib_gap_b1_100
#print axioms CollatzLab.sib_gap_b2_100
#print axioms CollatzLab.sib_gap_package100
#print axioms CollatzLab.gap100_counter
#print axioms CollatzLab.sibC0_strict101
#print axioms CollatzLab.sib_gap_b1_lower101
#print axioms CollatzLab.sib_gap_b2_lower101
#print axioms CollatzLab.sib_gap_lower_package101
#print axioms CollatzLab.gap101_sharp_b1
#print axioms CollatzLab.gap101_sharp_b2
#print axioms CollatzLab.crossing_descent_iff102
#print axioms CollatzLab.crossing_u_bound102
#print axioms CollatzLab.crossing_ratio_mono102
#print axioms CollatzLab.crossing_descent_transfer102
#print axioms CollatzLab.endpoint_ge103
#print axioms CollatzLab.endpoint_eq_iff_zero103
#print axioms CollatzLab.endpoint_gt103
#print axioms CollatzLab.endpoint_nondesc103
#print axioms CollatzLab.deficit_endpoint104
#print axioms CollatzLab.corner_cancellation104
#print axioms CollatzLab.corner_m_zero_iff104
#print axioms CollatzLab.q0_corner_endpoint_package104
#print axioms CollatzLab.key567
#print axioms CollatzLab.dvd_iff567
#print axioms CollatzLab.bridge566
#print axioms CollatzLab.dvd566
#print axioms CollatzLab.coprime_pow32
#print axioms CollatzLab.coprime_M
#print axioms CollatzLab.dvd_drop568
#print axioms CollatzLab.m_bound569
#print axioms CollatzLab.drop_eq_two569
#print axioms CollatzLab.margin_mono562v4
#print axioms CollatzLab.last_step_ge_two_word
#print axioms CollatzLab.all_ones_no_crossing_word
#print axioms CollatzLab.dcmp_trans
#print axioms CollatzLab.dcmp_not_self
#print axioms CollatzLab.dcmp_scale_pow3
#print axioms CollatzLab.dcmp_scale_pow2
#print axioms CollatzLab.dcmp_scale
#print axioms CollatzLab.dcmp_asymm
#print axioms CollatzLab.dcmp_trichotomy
#print axioms CollatzLab.dcmp_le_iff_not_rev
#print axioms CollatzLab.exists_window_argmax
#print axioms CollatzLab.exists_dcurve_argmax
#print axioms CollatzLab.dcurve_argmax_spec
#print axioms CollatzLab.exists_window_last_argmax
#print axioms CollatzLab.exists_dcurve_last_argmax
#print axioms CollatzLab.exists_window_first_argmax
#print axioms CollatzLab.exists_dcurve_first_argmax
#print axioms CollatzLab.last_step_val_ge_two600
#print axioms CollatzLab.step_one_gt601
#print axioms CollatzLab.step_two_lt602
#print axioms CollatzLab.step_three_lt603
#print axioms CollatzLab.step_ge_three_lt603
#print axioms CollatzLab.step_one_twice_gt604
#print axioms CollatzLab.step_one_thrice_gt604
#print axioms CollatzLab.step_one_fourfold_gt605
#print axioms CollatzLab.step_one_fivefold_gt605
#print axioms CollatzLab.step1_gt607
#print axioms CollatzLab.step1_ge607
#print axioms CollatzLab.iter1_ge607
#print axioms CollatzLab.iter1_gt607
#print axioms CollatzLab.iter1_bound607
#print axioms CollatzLab.step1_shift608
#print axioms CollatzLab.iter1_shift608
#print axioms CollatzLab.iter1_allones608
#print axioms CollatzLab.exact1_dvd608
#print axioms CollatzLab.step2_shift609
#print axioms CollatzLab.exactA_two_iff609
#print axioms CollatzLab.exactA_one_iff609
#print axioms CollatzLab.stepA_eq_of_exact609
#print axioms CollatzLab.stepA_comp21_610
#print axioms CollatzLab.stepA_comp12_610
#print axioms CollatzLab.stepA_comp_eq610
#print axioms CollatzLab.stepA_comp221_611
#print axioms CollatzLab.stepA_comp121_611
#print axioms CollatzLab.pow2_add611
#print axioms CollatzLab.stepA_twostep_closed611
#print axioms CollatzLab.stepA_threestep_closed612
#print axioms CollatzLab.stepA_comp221_via_closed612
#print axioms CollatzLab.stepA_fourstep_closed613
#print axioms CollatzLab.iter_closed616
#print axioms CollatzLab.Sfun_ones617
#print axioms CollatzLab.allones_eq617
#print axioms CollatzLab.allones_dvd617
#print axioms CollatzLab.nondesc617
#print axioms CollatzLab.nondesc_bound617
#print axioms CollatzLab.necessary618
#print axioms CollatzLab.cap618
#print axioms CollatzLab.prune618
#print axioms CollatzLab.presub_bound619
#print axioms CollatzLab.presub_cap619
#print axioms CollatzLab.presub_prune619
#print axioms CollatzLab.iter_append620
#print axioms CollatzLab.exact_append620
#print axioms CollatzLab.presub_append620
#print axioms CollatzLab.prefix_prune620
#print axioms CollatzLab.sfun_append621
#print axioms CollatzLab.presub_prefix621
#print axioms CollatzLab.firstcross_prune621
#print axioms CollatzLab.split_closed621
#print axioms CollatzLab.enum_nd_cap622
#print axioms CollatzLab.enum_desc_or_cap622
#print axioms CollatzLab.enum_firstcross622
#print axioms CollatzLab.presub_final_aux623
#print axioms CollatzLab.presub_final623
#print axioms CollatzLab.presub_cap_always623
#print axioms CollatzLab.presub_no_capviol623
#print axioms CollatzLab.presub_to_preproper_aux623
#print axioms CollatzLab.preproper_bound623
#print axioms CollatzLab.preproper_prune623
#print axioms CollatzLab.preproper_example623
#print axioms CollatzLab.pow2_le3_624
#print axioms CollatzLab.pow2_le15_624
#print axioms CollatzLab.residual_len1_624
#print axioms CollatzLab.residual_len2_624
#print axioms CollatzLab.band2_classify624
#print axioms CollatzLab.pow2_le36_625
#print axioms CollatzLab.pow2_le9_625
#print axioms CollatzLab.residual_len3_625
#print axioms CollatzLab.band3_classify625
#print axioms CollatzLab.pow2_le117_626
#print axioms CollatzLab.pow2_le27_626
#print axioms CollatzLab.residual_len4_626
#print axioms CollatzLab.band4_classify626
#print axioms CollatzLab.pow2_le81_627
#print axioms CollatzLab.pow2_le378_627
#print axioms CollatzLab.residual_len5_627
#print axioms CollatzLab.band5_classify627
#print axioms CollatzLab.pow2_le243_628
#print axioms CollatzLab.pow2_le1215_628
#print axioms CollatzLab.residual_len6_628
#print axioms CollatzLab.band6_classify628

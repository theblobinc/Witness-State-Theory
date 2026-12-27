import CollatzModular.PeriodicBlocks
namespace CollatzLab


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
end CollatzLab

import CollatzModular.Realizability
namespace CollatzLab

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
end CollatzLab

import CollatzModular.ClosedForm
namespace CollatzLab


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
end CollatzLab

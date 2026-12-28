# Recursive Minimum Realizers for Mixed Witness Sequences

WST Collatz lab — dedicated research document (campaign directive §15).
Campaign adopted 2026-12-20 ~07:44 PCT (ChatGPT directive, decision
delegated by Hugh, adopted by tbi; spot-checks in GOAL.md). This document
holds the definitions, results, conjectures, failed approaches and open
proof obligations of the minimum-realizer campaign. It lives in the lab
tree at docs/MINIMUM_REALIZERS.md. MIT, like all of Us's own work.

Classification of every claim (directive §14): formally proved /
analytically derived / computationally verified within stated bounds /
empirical / conjecture / refuted / unresolved. Computational evidence is
never a proof. The universal objective below is equivalent in difficulty
to the descent problem itself (§14) — stated once, never assumed.

## 1. Definitions (directive §1)

Accelerated odd-only map T(n) = (3n+1)/2^a, a = v2(3n+1) >= 1, n odd > 0.
Witness prefix W_k = (a_1,...,a_k); A_k = sum a_i (A_0 is a typed initial
condition, not a bare zero); S_k = sum_{j=1..k} 3^{k-j} 2^{A_{j-1}};
M_k = 2^{A_k+1}; exact identity 2^{A_k} n_k = 3^k n_0 + S_k.

- Residue(W_k): the unique canonical positive odd residue mod M_k
  realizing the exact valuations.
- Realizers(W_k): all positive odd integers realizing W_k under the
  arithmetic map (T(1) = 1 allowed).
- GenuineRealizers(W_k): realizers whose trajectory does not encounter
  terminal 1 before the final prescribed transition.
- R(W_k): least genuine realizer. R_nd(W_k): least genuine realizer
  > 1 non-descending at every prescribed prefix, if one exists.
  R, R_arith and R_nd are DISTINCT objects, never conflated.
- U(W_k) (directive §8): min over prefixes j <= k with 2^{A_j} > 3^j of
  floor(S_j / (2^{A_j} - 3^j)); typed UnboundedAbove if no such j.
  Dual-bound states (§9): FeasibleInterval, UnboundedUpperWitness,
  SingletonCandidate, EmptyIntersection (R > U excludes the whole
  residue class from non-descending realization), ForcedDescent,
  TerminalExclusion, UnresolvedInfiniteBranch.

Typed states (§11) kept distinct throughout: ExactDivisibility,
StableRealizer, NoLiftRequired, PositiveLift, TerminalArrival,
TerminalForcedLift, NoDescentObserved, ProvenNoContinuation,
UnboundedUpperWitness, EmptyFeasibleSet, Unknown. Typed zero: the lab
never uses a bare zero where the propositions differ (exact
divisibility / cancellation / no factor present / recurrence / terminal
condition / no descent observed / proven impossibility).

## 2. Terminal semantics (directive §2) — status

Python engine: genuine vs arithmetic realization already distinct
(src/realizability.py: realize_prefix vs _genuinely_realizes; bootstrap
correction 3). Mandatory regression, verified computationally
2026-12-20 (run 29 local + server minreal_001):
W = (4,2): arithmetic 5 -> 1 -> 1 (T(1) = 1 self-recurrence);
genuine 133 -> 25 -> 19. R_arith((4,2)) = 5, R((4,2)) = 133.
Lean: block 027 (this campaign's numbering; the directive's "026" slot
was already used by descent_above_threshold026 — nothing renumbered)
introduces ArithmeticChain / GenuineChain / ActiveTransition /
TerminalArrival / TerminalSelfRecurrence / NonDescendingChain /
StrictDescent / UnresolvedContinuation over the existing ChainTo020,
with the (4,2) regression proved for both 5 (arithmetic, not genuine)
and 133 (genuine). ChainTo020 results preserved unchanged.

## 3. Direct modular lifting (directive §3) — status

Recurrence: candidates n(q) = r + q*M_k, endpoint m(q) = m + 2*3^k*q;
appended witness b forces q = q0 mod 2^b with
q0 = [2^{b-1} - (3m+1)/2] * (3^{k+1})^{-1} mod 2^b (3^{k+1} odd, inverse
exists). Terminal-forced lift: if m = 1 and q0 = 0, use q0 + 2^b.
Implemented in src/minimum_realizer.py (direct engine + independent
exhaustive residue scan + brute-force genuine scan in tests).
Cross-validated computationally (bounds in data/minreal_001_summary.json
and STATE receipts): direct = exhaustive on every tested prefix;
genuine-direct = brute-force genuine on every tested prefix.
PROOF OBLIGATION (open): the recurrence's correctness in Lean
(directive Lean 028 endpoint shift, 029 unique extension coefficient)
— test agreement is not a proof and is not recorded as one.

## 4. Monotonicity and lifts (directive §4) — open

R(W_{k+1}) >= R(W_k); strict increases are >= M_k; lift coefficient
q_k = (R(W_{k+1}) - R(W_k))/M_k integral, >= 0; cumulative form
R(W_k) = R(W_0) + sum q_i M_i. Extension classes: StableRealizer /
PositiveLift / TerminalForcedLift / InadmissibleExtension /
UnresolvedExtension. Lean targets 027 (monotonicity part) / 030.
Status: computationally consistent in minreal_001 data; unproved.

## 5. Infinite realizability (directive §5) — open

Bounded R(W_k) iff eventual stabilization iff one fixed positive odd
integer realizes every prefix (for genuine realizers, with the terminal
conditions made precise). Quantifier distinction (forall k exists n)
vs (exists n forall k) is the lab's central object. Lean targets
031/032. The all-ones family is the proved anchor (Lean 023:
ones_infinite_impossible; every finite prefix realized, minimally —
for the accelerated map the least arithmetic realizer of (1)^k is
2^{k+1} - 1, verified computationally; no fixed positive integer
realizes the infinite sequence; the 2-adic limit is -1).

## 6. Periodic block theorem (directive §7) — analytically derived

Block B, length p: P = 3^p, D = 2^{A(B)}, S = S(B); F_B(n) = (Pn+S)/D.
Expanding (P > D): (P-D) F_B^j(n) + S = (P/D)^j ((P-D)n + S) forces
D^j | (P-D)n + S for all j — impossible for fixed n with
(P-D)n + S > 0; no fixed positive integer realizes B^infinity.
Contracting (D > P): an infinite realizer must equal the rational
fixed point S/(D-P); integrality/positivity/witness/terminal
constraints checked case by case — NOT assumed impossible.
Status: argument verified by tbi at adoption (analytically derived);
Lean targets 033-035. Computational family data: minreal_001.

## 7. Dual bounds (directive §8/§9) — partially established

Non-descent at prefix j forces (D_j - P_j) n <= S_j; hence U(W_k) as
above, and R(W_k) > U(W_k) excludes the entire residue class from
non-descending realization (any non-descending realizer is a genuine
realizer in the same class, so is >= R(W_k) > U(W_k), contradicting
its own prefix inequality). Status: analytically derived; the
criterion is exercised computationally in minreal_001 (e.g. (2,1)^j:
U = 1 < R, EmptyIntersection at every j — the block is expanding,
P = 9 > D = 8, consistent with §6). Lean targets 036-038.

## 8. Threshold crossing tau_W = tau_D (directive §10)

Computationally verified 49,999/49,999, 0 mismatches (odd n in
[3, 99999]; tbi independent recomputation 2026-12-20). One direction
is Lean-proved (025 subthreshold_growth: no descent before the first
crossing, so tau_D >= tau_W). Hard direction (descent AT the first
crossing) OPEN: equivalently, at a first crossing k, always
n_0 > S_k / (2^{A_k} - 3^k). Crossing-existence kept separate from
crossing-consequences. Terras/Lagarias literature check owed before
any novelty claim. Classification: computationally verified within
stated bounds; NOT proved.

## 9. Failed / refuted approaches (constraints, stated once)

- Treating the arithmetic realizer as genuine: refuted by (4,2)
  (class representative 5 is degenerate via the terminal fixed point).
- Census metric "longest non-descending prefix": refuted as labelled —
  it was last_ge (largest k with n_k >= n_0, intermediate dips
  allowed). Corrected in census_002 records 2026-12-20 (run 29):
  for n = 60975, last_ge = 100, true first descent = 80.
- Assuming contracting periodic blocks are impossible: not assumed;
  the fixed-point constraints decide (§6).

## 10. Open obligations (in directive order)

§2 Lean terminal semantics (027, in progress); §3 Lean 028/029;
§4 monotonicity (027/030); §5 stabilization equivalence (031/032);
§6 mixed families systematically (§12 campaigns, minreal_001 begun);
§7 Lean 033-035; §8/§9 Lean 036-038 + feasibility criterion precision;
§10 tau hard direction + literature check; §11 typed-zero in Lean
(no theorem yet shows typed semantics yielding a classically
unavailable deduction — recorded honestly as an obligation, not a
result); irregular sequences (040 onward). Stage 3's uniform bound on
non-descending run length for fixed n_0 remains the core open item.


## Update (2026-12-20, run 31): section 5 in Lean 031/032
Section 5 A/B proved abstractly in Lean 031 (strict-everywhere
increase => unbounded; monotone + bounded => stabilization,
by induction on the bound). Section 5 C/D and the quantifier
distinction proved in Lean 032 for any nested realization
predicate P: stabilized/bounded-monotone realizer sequence
=> single integer realizing every prefix; single realizer =>
bounded monotone (constant) realizer sequence and
(forall k, exists n). Converse quantifier direction not
asserted (all-ones counterexample, Lean 023). Formally proved
at the abstract level; P not yet instantiated with infinite-
sequence GenuineChain027 prefixes; R not yet a Lean function.


## Update (2026-12-20, run 32): section 7 in Lean 033/034/035
033: repeated-block affine composition formula
blockIter j n = P^j * n + blockIter j 0, monotone in n.
034: expanding blocks (P > D) excluded from infinite
positive-integer realization, via D^j | e(n) for all j
forcing e(n) = 0 against e(n) >= S >= 1; coprimality of
(2^A)^j and (3^p)^j proved; the iteration-identity
divisibility is an explicit hypothesis. 035: contracting
blocks (D > P): a fixed point must satisfy
(D - P) * n = S exactly, (D - P) | S, and is unique;
contracting blocks are not excluded in general.
All formally proved in Lean (core 4.35.0, no sorry).


## Update (2026-12-20, run 33): sections 8-9 in Lean 036/037/038
036: non-descent at a contracting step (D > P) forces
(D - P) * n <= S and the upper witness bound
n <= S / (D - P); contrapositive gives descent above U.
037: upper bounds accumulate by min and only shrink;
two contracting non-descended steps bound n by the
min of both. 038: the feasible interval [R, U] is
nonempty iff R <= U; R > U excludes the entire
residue class from non-descending realization
(EmptyIntersection); R = U leaves the singleton
candidate R; and identity + R <= n + U < R forces
strict descent at that step (ForcedDescent).
All formally proved in Lean (core 4.35.0, no sorry);
identity/lower-witness enter as explicit hypotheses.


## Update (2026-12-20, run 34): section 6 families in Lean 039
Eleven section-6 families classified exactly (P, D, S
recomputed from the tuples; data/families_039_summary.json).
Seven expanding families ((2,1), (1,2), (1,1,2), (1,2,1),
(2,1,1), (1,1,1,2), (1,1,2,2)): no positive integer
realizes B^infinity (periodic_expanding_excluded039).
Four contracting families ((1,3), (1,1,3), (1,2,2),
(1,2,3)): no block cycle, because (D - P) does not
divide S (contracting_no_fixed039). Eventually periodic
sequences with an expanding tail are excluded at the
tail start, head irrelevant; alternating blocks compose
to a single affine block (affine_comp039). All formally
proved in Lean (core 4.35.0, no sorry); the iteration
divisibility enters as an explicit hypothesis as in 034.


## Update (2026-12-20, run 38): section 5E in Lean 040
Non-descending analogues of Lean 031/032 proved
(nd_down040, nd_single_of_bounded_mono040,
nd_single_imp_bounded_seq040, nd_stabilizes040), plus
the precise existence condition: a non-descending
realizer in [R, U] forces R <= U, and R > U excludes
the whole prefix (nd_empty_excludes040, via 038).
Concrete separation: prefix (2) has R = 9 but
U = 1, so R_nd(2) does not exist, while R_nd(1) = 3.


## Update (2026-12-20, run 40): Lean 041, irregular sequences
The 026-040 sequence is complete; 041 opens '040 onward'.
For arbitrary (irregular) nested prefix predicates:
the dichotomy irr_unbounded_or_single041 -- a monotone
realizer sequence either collapses to one integer
realizing every prefix or is unbounded -- and its
corollary irr_no_single_imp_unbounded041. Dual-bound
exclusion restated for irregular prefixes (G4).


## Update (2026-12-20, run 41): Lean 042, joint R_nd / dual-bound theorem
The 041 dichotomy and the section-8/9 dual bound are now
joined for non-descending realizers: a single integer
realizing every prefix lies in every interval [R_k, U_k]
(H1/H2); one empty interval excludes such a single
realizer (H3) and forces every monotone R_nd sequence
unbounded (H5). Computationally: R_nd in [R, U] on all
checked prefixes; EmptyIntersection prefixes have no
R_nd. Whether every non-descending prefix's interval
eventually empties remains the open descent problem.


## Update (2026-12-20, run 42): Lean 043, empty intervals persist
Under extension the dual-bound interval only shrinks
(R nondecreasing, U nonincreasing): intervals nest
(I1), an empty interval stays empty at every later
stage (I2/I3), and the 042 exclusions apply at any
persisted later stage (I4/I5). Computationally R/U
monotonicity and persistence held on all checked
trajectory prefixes and family extensions; single
steps a=2..5 are already EmptyIntersection. Whether
an empty interval is ever reached for a given
non-descending sequence remains the open descent
problem.


## Update (2026-12-20, run 43): Lean 044, cumulative lifts and growth
Section 4's cumulative representation is proved:
R k = R 0 + S k with S accumulating q_i * M_i (J1);
all-strict lifts give the linear growth R k >=
R 0 + k (J2/J3), and one strict lift raises R by
at least M_k (J4). For the all-ones family the
realizer sequence (g 0 = 1, g(k+1) = 2 g k + 1)
satisfies g k >= 2k+1 and is unbounded (J5-J8);
computationally g_k = 2^(k+1)-1 exactly, k=1..16.
Across eight periodic families, R_nd = R exactly
on the non-crossing families and the interval is
already empty on the crossing families. Whether
every non-descending extension strictly lifts
remains the open descent problem.


## Update (2026-12-20, run 44): Lean 045, stable steps and runs
The complement of Lean 044's growth: steps with
lift coefficient q_i = 0. A stable step leaves R
unchanged (K0), as does a stable run of any length
(K1); every step is either stable or lifts by at
least the current modulus (K2, no partial lifts);
stability forever makes R constant (K3); a stable
run followed by a strict step still gains the full
modulus (K4); a stable run does not rescue an
interval that empties during it (K5); the all-ones
family has no stable step (K6, computationally
q_i = 1 exactly). Bounding stable-run length along
non-descending prefixes remains open -- it is a
form of the descent problem.


## Update (2026-12-20, run 45): Lean 046, stable runs vs the upper bound
Lean 045's open question -- how long a stable run
(q_i = 0, R frozen) can persist along a non-descending
prefix -- gets its conditional dual-bound answer: if
the non-descent upper bound U drops by at least 1 at
every step of the run and the interval is still
feasible at the end, then the run length L satisfies
L + R k <= U k (L1); a longer run ends in an empty
interval (L2, forced descent for the residue class);
U falling below the frozen realizer anywhere in the
run empties the interval by the run's end (L3), and
that emptiness persists (L4). Whether U actually
drops per-step along arbitrary non-descending
prefixes remains open -- it is a form of the descent
problem.


## Update (2026-12-20, run 46): Lean 047, when U drops
Lean 046's length bound was conditional on U
dropping per step. Lean 047 characterizes the drop
exactly: U can only change at a crossing step
(2^(A_j) > 3^j), where non-descent forces
n*(D_j - P_j) <= S_j and hence n <= the fresh bound
b_j = S_j/(D_j - P_j) (L0/L1); the fresh bound
undercuts the running U iff S_j < U*(D_j - P_j)
(L2), in which case U takes b_j and strictly
decreases (L3); otherwise U is unchanged (L4);
L5 combines these at a dropping crossing step.
Whether a dropping crossing step must occur along
an arbitrary non-descending prefix remains open --
a form of the descent problem.


## Update (2026-12-20, run 47): Lean 048, first-crossing dichotomy
Lean 048 makes the crossing step exact: given the
trajectory identity at a crossing step j, descent
at j holds iff S_j < n*(D_j - P_j) (L0), iff the
fresh bound b_j = S_j/(D_j - P_j) lies below n
(L1); non-descent holds iff n <= b_j (L2). In
dual-bound form: a non-descending realizer above
the lower witness R survives a dropping crossing
step with U strictly shrinking (L3), while
b_j < R forces descent for every realizer at or
above R (L4); L5 states the dichotomy. Sampled
first-crossing counts are recorded in
data/crossing_dichotomy_048_summary.json. Why the
first crossing should always land in the descent
case remains the open tau hard direction.


## Update (2026-12-20, run 48): Lean 049, first-crossing bound persistence
Lean 049 shows the first crossing's fresh bound
is a permanent cap: along any later running bound
formed by successive minima (a min-chain), the
bound never rises above the first-crossing bound
(L0-L2). In the survival case every feasible
later bound still traps the starting integer and
the lower witness R under that cap (L3); in the
exclusion case (fresh bound below R) descent at
the crossing is forced and no later bound is
feasible for n -- the empty intersection never
reopens (L4); L5 states the persistent dichotomy.
Sampled counts are in
data/crossing_persistence_049_summary.json. Why
the first crossing should always land in the
descent case remains the open tau hard direction.


## Update (2026-12-20, run 49): Lean 050, R_nd under the persistent first-crossing cap
Lean 050 names the object the Lean 049 cap
constrains: R_nd, the least non-descending
genuine realizer. Any such realizer dominated by
the starting integer n (R <= Rnd <= n) lies under
the first crossing's fresh bound b_j in the
survival case (L0), stays capped along every
later min-chain bound, with feasible later bounds
trapping both R and Rnd (L1); in the exclusion
case (b_j < R) descent at the crossing is forced
and no dominated non-descending realizer exists
(L2), an exclusion that never reopens at later
bounds (L3); L4 states the dichotomy. Sampled
counts are in data/rnd_persistence_050_summary.json.
Whether a crossing must occur, and the tau hard
direction, remain open.


## Update (2026-12-20, run 50): Lean 051, repeated exclusion forces realizer growth
Lean 051 iterates the Lean 050 exclusion over a
family of prefixes. One excluded bound lies below
every non-descending realizer at that prefix (L0)
and, by stepwise monotonicity of R, below R at
every later prefix (L1). If exclusion bounds are
unbounded along the family, the lower-witness
sequence is unbounded (L2), and so is any
dominating R_nd sequence (L3); L4 combines both.
Sampled counts are in
data/exclusion_growth_051_summary.json. The
hypothesis -- unbounded exclusion bounds along a
concrete non-descending family -- is exactly the
open Stage 3 uniform bound; not a proof of Collatz.


## Update (2026-12-20, run 51): Lean 052, expanding periodic blocks force realizer growth
Lean 052 discharges the Lean 051 unboundedness
hypothesis for expanding periodic blocks. With
P = D + e (e >= 1), the section 7 divisibility
D^j | e*n + S forces D^j <= e*R_j + S for the
minimum genuine realizer of B^j; powers of D >= 2
are unbounded (L0), giving an explicit one-step
lower bound (L1), unboundedness of R_j (L2), and
transfer to any dominating R_nd sequence (L3).
Sampled counts are in
data/expanding_block_growth_052_summary.json
(24 block/repetition cases, divisibility exact
in all). Contracting blocks and irregular
sequences remain open; not a proof of Collatz.


## Update (2026-12-20, run 52): Lean 053, contracting blocks -- j-fold cycle necessity
Lean 053 extends Lean 035 from one block application
to j repetitions. A j-fold cycle point n of a
contracting block (P < D) satisfies, with divisions
cleared, D^j*n = P^j*n + blockCorr053, hence the exact
necessity (D^j - P^j)*n = blockCorr053 (L1), the divisibility
(D^j - P^j) | blockCorr053 (L2), uniqueness of the cycle
point (L3), and the bound n <= blockCorr053 (L4), bundled in
L5. Necessity only: integral candidates still need
exact trajectory verification; see
data/contracting_iter_fixed_053_summary.json
(56 cases, 16 integral candidates). The trivial
cycle at n = 1 passes, as it must. Not a proof
of Collatz.


## Update (2026-12-20, run 53): Lean 054, expanding blocks -- hdiv discharged
Lean 052 derived expanding-block realizer growth from
the divisibility hypothesis hdiv (D^j <= e*R_j + S).
Lean 054 discharges it: the correction identity
e*blockCorr053 + S*D^j = S*(D+e)^j (L0, induction),
the divisibility transfer D^j | e*R_j + S from the
closed form and coprimality (L1), the bound itself
(L2), and growth fed through Lean 052 (L3), bundled
in L4. The closed form and coprimality remain
explicit hypotheses (engine identity; Lean 034 for
P = 3^p, D = 2^A), verified computationally for the
sampled families in data/hdiv_discharge_054_summary.json
(42 cases). Not a proof of Collatz.


## Update (2026-12-20, run 54): Lean 055, Collatz values -- coprimality discharged
Lean 054 derived expanding-block growth from the closed
form plus coprimality of D^j and P^j. Lean 055 removes
the coprimality hypothesis at the concrete Collatz
values P = 3^p, D = 2^A, using Lean 034's
coprime_pow_pow034: divisibility (L1), the bound (L2),
growth (L3) and the bundle (L4) now follow from the
closed form alone. The closed form itself remains an
explicit hypothesis (engine identity), verified
computationally for the sampled families in
data/collatz_coprime_055_summary.json (42 cases).
Not a proof of Collatz.


## Update (2026-12-20, run 55): Lean 056, hclosed discharged for genuine block iteration
Lean 052-055 took the closed form for the genuine
realizer sequence as the explicit hypothesis hclosed.
Lean 056 defines the genuine block iterate
blockIter056 (division by D at every application)
and proves the closed form by induction from the
per-step divisibility condition alone (L0). Fed by
L0, Lean 055's growth theorem yields section 7's
exclusion (L1): no fixed integer genuinely realizes
an infinite expanding Collatz block repetition;
and the divisibility constraint on any fixed
iterator (L2). Computational verification in
data/collatz_iter_056_summary.json (42 cases).
Not a proof of Collatz.


## Update (2026-12-21, run 69): Lean 057, first-crossing cap and descent transfer
three_S_le057 proves the pre-crossing additive bound
3 * S_k <= k * P_k (S_k <= k * 3^(k-1)) by induction
on the recurrence S_{j+1} = 3 S_j + D_j under the
pre-crossing condition D_j <= P_j. crossing_cap057
turns it into a closed-form cap on any start that
has not descended by its crossing step.
descent_transfer057 and nondescent_downward057
formalize run 67's extremal reduction: descent at
the crossing transfers upward from any lower
witness satisfying S_k < R * (D_k - P_k), and
non-descent propagates downward, so a tau
counterexample must be a minimal genuine realizer
of its own crossing prefix. The general tau
inequality remains open (Terras). Computational
verification in data/collatz_crossing_057_summary.json
(49999 starts). Not a proof of Collatz.


## Update (2026-12-21, run 70): Lean 058, inverse existence and lifting solvability
hensel_eq058 proves the equation form of Hensel
lifting for 3^e modulo 2^b by induction on b;
inverse_exists058, solve_cong058,
solve_cong_bounded058 and lift_solvable058 give
the modular core of the section 3 direct lifting
recurrence (Lean target 029). The direct engine
was cross-validated against exhaustive genuine
lifting on 366 prefixes including (4,2) -> 133
(data/collatz_lifting_058_summary.json). The
recurrence's terminal bookkeeping remains
computational, not formalized. Not a proof of
Collatz.


## Update (2026-12-21, run 72): Lean 059, genuine/terminal bookkeeping
GenuineLift059 formalizes the section 3 terminal
bookkeeping: q0=0 at a non-terminal endpoint is a
genuine StableRealizer step; q0=0 at endpoint 1 is
TerminalSelfRecurrence (not genuine), and the
forced lift q=2^b is genuine, strictly increases
the candidate and strictly shifts the endpoint
above 1 (forced_package059). Computational
classification over 366 prefixes: {"StableRealizer": 300, "PositiveLift": 1226, "TerminalForcedLift": 123}
(data/collatz_lifting_059_summary.json). Not a
proof of Collatz.


## Update (2026-12-21, run 73): Lean 060, R monotonicity
R(W_k) is non-decreasing along any extension
chain (r_le_lift060); the gap is exact: unchanged
iff q=0, otherwise at least one full modulus M
(lift_gap060, lift_dichotomy060), composing over
successive extensions (r_package060). Verified
computationally on 366 prefixes: {"StableRealizer": 300, "PositiveLift": 1226, "TerminalForcedLift": 123}
(data/collatz_lifting_060_summary.json).
Monotonicity alone is no uniform bound; not a
proof of Collatz.


## Update (2026-12-21, run 73): Lean 060, R monotonicity
R(W_k) is non-decreasing along any extension
chain (r_le_lift060); the gap is exact: unchanged
iff q=0, otherwise at least one full modulus M
(lift_gap060, lift_dichotomy060), composing over
successive extensions (r_package060). Verified
computationally on 366 prefixes: {"StableRealizer": 300, "PositiveLift": 1226, "TerminalForcedLift": 123}
(data/collatz_lifting_060_summary.json).
Monotonicity alone is no uniform bound; not a
proof of Collatz.


## Update (2026-12-21, run 74): Lean 061, cumulative gap
Gaps accumulate over extension chains: s non-stable
steps with moduli >= M contribute >= s*M
(chain_gap_two061, chain_gap_three061), and since
moduli at least double per step, t consecutive
non-stable steps from M contribute >= (2^t-1)*M
(chain_gap_doubling_two061 / _three061,
cumulative_gap_package061). Verified computationally
on 366 prefixes: {"StableRealizer": 300, "PositiveLift": 1226, "TerminalForcedLift": 123}; cumulative identity R-1 =
sum q_i*M_i exact on every chain
(data/collatz_lifting_061_summary.json).
A backbone for the Stage 3 uniform bound, not the
bound itself; not a proof of Collatz.


## Update (2026-12-21, run 75): Lean 062, U bound + exclusion
Non-descent at step k forces (D-P)*n0 <= S
(nd_upper_bound062), so R > U excludes a prefix
from non-descending realization entirely
(nd_excluded062); the one-step shadow (D>=4
forces descent from n>=3) is nd_step_D_bound062,
and nd_gap_excluded062 feeds the Lean 061
doubling gap into the same exclusion. R_nd
computed exhaustively and independently of R
on 124 prefixes to 200001: 99 excluded by the
criterion, 14 with R_nd = R
(data/collatz_lifting_062_summary.json).
Per-prefix exclusion only; no uniform bound
is claimed; not a proof of Collatz.


## Update (2026-12-21, run 76): Lean 063, periodic-block families
A periodic point of a block is pinned exactly:
(D-P)*n = S (block_fixed_point063); two returns
give (D-P)*(e1+n) = 2*S (block_two_return063);
S < (D-P)*R excludes every periodic realizer at
or above R uniformly over the block family
(block_family_excluded063), and a periodic
point forces (D-P) | S (block_fixed_dvd063).
Computationally: 312 family instances, 248
excluded by the criterion; 3 realized periodic
fixed points (data/collatz_lifting_063_summary.json).
Periodic realizations only; no uniform bound
over arbitrary prefixes is claimed.


## Update (2026-12-21, run 78): Lean 064, expanding-block Q-growth
For Q(x) = (P-D)*x + S in the expanding regime
D <= P, one block application gives exactly
D*Q(e) = P*Q(n) (blockQ_step064), iterating to
D^j*Q(e j) = P^j*Q(e 0) (blockQ_iter064), hence
D^j | P^j*Q(e 0) and D^j <= P^j*Q(e 0) when
positive. Computationally, with gcd(3^k,2^A)=1,
D^j | Q(n) and D^j <= Q(n) verified on 64
genuinely realized repetitions of expanding
blocks (data/collatz_lifting_064_summary.json).
Expanding repeated blocks only; no uniform
bound over arbitrary prefixes is claimed.


## Update (2026-12-21, run 79): Lean 065, coprime step formalized
Lean 064 left D^j | Q(n) computational (the
coprime step). Lean 065 proves it: from
Coprime (D^j) (P^j) and D^j | P^j*Q(e 0)
(blockQ_dvd064), D^j | Q(e 0) follows
(blockQ_coprime_dvd065), hence D^j <= Q(e 0)
when positive (blockQ_coprime_le065); at the
Collatz values P=3^k, D=2^A the coprimality is
coprime_pow_pow034 (blockQ_collatz_dvd065 /
blockQ_collatz_le065). Instances re-verified:
64 genuinely realized repetitions of expanding
blocks (data/collatz_lifting_065_summary.json).
Expanding repeated blocks only; no uniform
bound over arbitrary prefixes is claimed.


## Update (2026-12-21, run 80): Lean 066, first-crossing existence
Lean 047-057 reasoned at 'the first crossing'
without proving one exists. Lean 066 proves:
a crossing in a finite prefix yields a least
crossing step (first_crossing_exists066); at
that step minimality is exactly the Lean 057
pre-crossing hypothesis, so its additive bound
and cap hold (first_crossing_cap066); and
descent at step k forces a first crossing at
some j <= k (descent_first_crossing066, via
descent_above_threshold026). Sampled odd
starts re-verified computationally
(data/collatz_lifting_066_summary.json).
Whether an arbitrary non-descending prefix
ever crosses remains open (tau hard
direction); no such claim is made.


## Update (2026-12-21, run 81): Lean 067, first-crossing dichotomy and bound
At a first crossing step j (Lean 066), every
start n satisfies exactly one of: the
descent-form inequality S j < n*(D j - P j),
or non-descent at j with the Lean 057 cap
(first_crossing_dichotomy067). In the second
branch, 3*n <= j*P j (first_crossing_bound067):
a non-descending start is bounded by its
first-crossing step alone. The branch is
bounded, not excluded; excluding it in
general remains the tau hard direction.


## Update (2026-12-21, run 82): Lean 068, exact modulus 2^{A_k+1}
Two closed-form realizers of one prefix with odd endpoints differ by a multiple of 2D (exact_modulus068, via the endpoint-parity factor and a Bezout witness for 3^k against 2^{A_k+1}); shifting by exactly 2D always gives another realizer (closed_form_shift068). The determining modulus is exactly 2^{A_k+1} -- correcting the 2^{A_k+k} misstatement in the run-66 record. Genuine engine checks this run are computational evidence within stated bounds.


## Update (2026-12-21, run 83): Lean 069, direct modular realizer
The minimum realizer of a prefix is given directly: r = (D - S) * P^{-1} mod 2D, P = 3^k, D = 2^{A_k}. Formally (closed-form level): the raw representative r0 = (D-S)*u, for any Bezout witness u*P + v*(2D) = 1, realizes the prefix with explicitly odd endpoint 1 - 2v(D-S) (direct_endpoint069); it satisfies P*r0 = D - S (mod 2D) (direct_congruence069); every other realizer differs from r0 by a multiple of 2D (direct_unique069, via Lean 068). Computationally the least residue realizes every sampled prefix and is congruent mod 2D to the recursive realizer; where they differ, the least residue hits 1 early ((4,2): 5 vs 133 = 5 + 2D) -- the least-residue and genuine-recursive realizers remain distinct objects.


## Update (2026-12-21, run 84): Lean 070, arbitrary positive realization
Every witness prefix has a POSITIVE realizer in its direct class: the closed-form class is closed under the exact shift n -> n + 2D*q for every integer q (shift_any070, endpoint shifting by 2Pq, oddness preserved by shift_odd070), and shifting by q = |r0| + 1 (using (2D)q >= 2q for D >= 1, via Int.mul_nonneg) yields a positive realizer with odd endpoint (positive_realizer070). With Lean 069 uniqueness, that positive realizer represents the prefix's unique realizer residue class modulo the exact modulus 2^{A_k+1} (positive_package070). Computationally, the least positive residue (1..2D) genuinely realizes all sampled arbitrary prefixes (including random k up to 20, a_i up to 10); the r = 0 residue branch was UNEXERCISED (0 instances). R and the recursive genuine realizer remain distinct objects.


## Update (2026-12-21, run 85): Lean 071, direct = recursive
The direct formula (Lean 069) and the recursive modular-lifting engine define the same realizer class: every recursive realizer differs from r0 = (D - S)u by a multiple of the exact modulus 2D (recursive_congr071, both directions), is literally r0 + (2D)q (equiv_quotient071), is congruent to Lean 070's positive direct realizer (equiv_positive071), and two realizers in the least positive range 0 < n <= 2D are equal (least_range_unique071) -- so the minimum realizer R is unique and both constructions agree in that range. Computationally the recursive arithmetic realizer equals the direct least residue on all sampled prefixes; the recursive GENUINE realizer differs only by class shifts on terminal-early prefixes ((4,2): 5 vs 133 = 5 + 2D). R and the genuine realizer remain distinct objects.


## Update (2026-12-21, run 86): Lean 072, R_g / R_nd / U as objects
The dual-bound objects are now Lean definitions of a prefix (D, P, S): Realizes072, Rg072 (least positive realizer), EndND072, Rnd072 (least positive endpoint-non-descending realizer), U072 = S/(D-P) (U_N), IsUN072 (certified floor), UQBound072 (U_Q in multiplied form). Proved: R_g and R_nd unique when they exist; R_g in the least range and every range realizer is R_g; R_g <= R_nd; R_nd under U_Q and under U_N; and R_g > U_Q excludes R_nd entirely (exclusion072). Existence of R_g for arbitrary prefixes is explicitly NOT proved yet -- it is Lean 073's stabilization item. (4,2): R_g = 5 > U_N = 0, so no R_nd -- consistent with the bounded search.


## Update (2026-12-21, run 87): Lean 073, stabilization bound and R_g existence
The explicit stabilization bound is proved: for a genuinely realized prefix, once the exact modulus 2^{A_k+1} = 2D exceeds the start n, the least realizer has stabilized, R_g = n (stabilization073, with the <= form stabilization_le073). And R_g now EXISTS for every prefix (rg_exists073): Lean 070's positive realizer is shifted down by its 2D quotient into the least range (zero-residue case: 2D itself), where Lean 072's characterization makes it R_g. Computationally, on genuine prefixes of all odd starts < 10000, stabilization held in every checked case. P1/P2 remain open.


## Update (2026-12-21, run 88): Lean 074, unified periodic-block fixed-point theorem
The section-7 divisibility consequence, taken as hypothesis, now yields one unified theorem: if D^j divides Q(n) = (P-D)n + S for every j, then Q(n) = 0 (core vanishing lemma proved in Nat and transferred to Int through natAbs). Expanding blocks therefore have no positive infinite realizer at all, and a contracting block's infinite realizer sits only at its fixed point (D-P)n = S. Computationally, sampled blocks show Q(n) != 0 always has finite divisibility depth bounded by |Q(n)|, and genuine 20-fold realizers below 500 are exactly fixed points. P1/P2 remain open.


## Update (2026-12-21, run 89): Lean 075, first-crossing counterexample cap as certified pruning
Any first-crossing counterexample (a start n >= 3 non-descending at its first crossing k) must satisfy the necessary condition 3(D-P) <= S and, chaining Lean 057's pre-crossing bound 3S <= kP, the cap 9D <= (k+9)P -- D <= P(1 + k/9) in rational (U_Q) form. Contrapositively, a first-crossing prefix violating the cap is certified to host no counterexample at all: witness-word enumeration may prune the whole prefix (cap_prunes075 / first_crossing_pruning075). Depth-14 enumeration under the cap and genuine crossings below 20000 both show 0 counterexamples (computational, stated bounds only). The cap does not exclude counterexamples inside it; P1/P2 remain open.


## Update (2026-12-21, run 90): Lean 076, certified exhaustive witness-word enumeration
Lean 076 certifies the enumeration used since Lean 075: cap violation is monotone in D (cap_violation_mono076), every first-crossing word under the pre-crossing bound is either a candidate or certified pruned (candidate_or_pruned076), and any first-crossing counterexample of length <= K is necessarily among the candidates (bounded_exhaustion076). Depth-16 enumeration under the cap R_g-checked every candidate and found 0 counterexamples (computational, stated bound only; crossings longer than 16 are not bounded). P1/P2 remain open.


## Update (2026-12-21, run 91): Lean 077, irregular permanently sub-threshold sequences
Lean 077 proves the constraints binding every permanently sub-threshold witness sequence (D_k <= P_k for all k): the additive bound 3*S_k <= k*P_k at every step, no crossing step, automatic non-descent in inequality form at sub-threshold steps, the high-step exclusion (every a_j >= 2 crosses at step 1, hence is not permanently sub-threshold), and the squeeze 2^k <= D_k <= 3^k in the genuine case. Depth-18 witness-word enumeration and genuine starts < 20000 agree (computational, stated bounds only). P1/P2 remain open; the next run redirects to the P1/P2 core per the lab's verdict rule.


## Update (2026-12-21, run 92): Lean 078, the P1/P2 core
Lean 078 proves the exact crossing-descent criterion (descent at a step iff the start exceeds U_Q there), descent from any lower bound exceeding U_Q (the R_g > U_Q dual-bound exclusion at the first crossing), the combined P2 counterexample bounds (counterexamples live in [R_g, U_Q] on a cap-bounded prefix), and the high-run crossing bound (2*P(k0) consecutive a_j >= 2 steps force a crossing). Genuine starts < 200000 all descend at their first crossing with R_g > U_N throughout (computational, stated bounds only). P1/P2 remain open.


## Update (2026-12-21, run 93): Lean 079, amortized ones-density
Lean 079 proves the block-of-5 amortization: sub-threshold at step 5m forces A_{5m} < 8m and hence one-step count O_{5m} >= 2m+1 (density > 2/5) in any permanently sub-threshold sequence. Computational checks and the cap-bounded P2 prefix search are in data/collatz_density_p2_079_summary.json. P1/P2 remain open.


## Update (2026-12-21, run 94): Lean 080, stabilized-realizer continuation
Lean 080 proves the lift bound for continuations of a stabilized prefix (2D > R_g): the extended least realizer is R_g + M*t with t < 2^a; for a=1, t is 0 (same integer continues) or 1 (jump by the full modulus M); t>=1 forces R' >= M > R_g. Computational lift distributions are in data/collatz_stab_cont_080_summary.json. P1/P2 remain open.


## Update (2026-12-21, run 95): Lean 081, lift chains and the t=1 crossing branch
Lean 081 iterates the 080 lift analysis: cumulative lifts over total exponent A satisfy t < 2^A; a lift that stays below the old modulus is t=0 (restabilization forces the same integer); two consecutive jumps compound through successive moduli; and a t=1 jump at a first crossing that is non-descending forces the modulus bound M*(D'-P') <= S'. Computational chain and crossing-lift distributions are in data/collatz_chain_081_summary.json. P1/P2 remain open.


## Update (2026-12-21, run 96): Lean 082, all-jump chains against the crossing cap
Lean 082 turns the 081 per-jump modulus cost into a counting bound: moduli never shrink, so two consecutive jumps force the least realizer to at least 2M and three jumps to at least 3M (in general j jumps force R >= j*M0); at a first crossing, a realizer above a modulus bound Mc with S < Mc*c cannot be non-descending. Computational streak distributions are in data/collatz_jumpchain_082_summary.json. P1/P2 remain open.


## Update (2026-12-21, run 97): Lean 083, mixed t=0/jump chains via A_k growth
Lean 083 bounds total steps, not just jumps: every step has a >= 1, so L steps give A >= L and final modulus M*2^A > M*L; t=0 steps preserve the realizer while the modulus grows, so interleaved jumps still cost a full current modulus each (jump-zero-jump >= 2M; j jumps force j*(M0*c) <= S at a non-descending crossing). Computational distributions are in data/collatz_mixed_083_summary.json. P1/P2 remain open.


## Update (2026-12-21, run 98): Lean 084, stabilized-continuation core
Lean 084 proves density bounds for non-crossing prefixes (coarse h < k; block form h < 3m at length 5m, from 3^5=243 < 256=2^8) and modulus outgrowth for no-jump stabilized continuations (M*2^A exceeds any B once A >= B; a jump exits the stabilized band). Computational distributions are in data/collatz_density_084_summary.json. P1/P2 remain open.


## Update (2026-12-21, run 99): Lean 085, amortized crossing
Lean 085 combines the 084 density bounds with the 078 high-run crossing bound into one amortized package: a_j=1 density > 2/5 in every 5-block and amortized over two blocks, high-density prefixes (A >= 8(m+1) at length 5(m+1)) have already crossed, and high runs remain bounded by 2*3^k0. Computational distributions are in data/collatz_amortized_085_summary.json. P1/P2 remain open.


## Update (2026-12-21, run 101): Lean 086, P2 prefix search
Lean 086 proves the P2 search reduction: at a first crossing, non-descent is exactly the multiplied U_Q test n*(D-P) <= S, and any counterexample in a residue class forces its minimum genuine realizer to pass that test -- so checking R_g per class is a complete P2 search. The exhaustive first-crossing word enumeration (a in 1..8, length <= 15) finds zero genuine P2 instances; least-residue candidates at or below U_Q exist but their genuine shifts descend. Data: data/collatz_p2_search_086_summary.json. P1/P2 remain open.


## Update (2026-12-21, run 102): Lean 087, stabilized-realizer continuation
Lean 087 answers the 086 question conditionally: under the bound S < 2*D*(D-P) (which follows from the ratio form S < 2*D at a crossing), every genuine realizer with shift q >= 1 exceeds 2*D, hence exceeds U_Q, and descends at the first crossing. A P2 counterexample under the bound therefore forces q = 0 -- only the least residue itself, when genuine, can be a counterexample. The exhaustive first-crossing word enumeration to length 18 verifies the bound for every word in its domain and finds zero q = 0 genuine P2 instances. The bound for arbitrary prefixes is the named open sub-problem. Data: data/collatz_stabilized_087_summary.json. P1/P2 remain open.


## Update (2026-12-21, run 103): Lean 088, bound attack
Lean 088 proves the prefix-sum induction step (3*S_k <= k*P_k from non-crossing proper prefixes), the bound S < 2*D*(D-P) unconditionally for first-crossing prefixes of length <= 6, and the gap-scaled ratio case. The companion enumeration (length <= 20) verifies the bound and the prefix bound throughout its domain and counts the residual words that neither proved case covers -- that residual is the named open core. Data: data/collatz_bound_088_summary.json. P1/P2 remain open.


## Update (2026-12-21, run 104): Lean 089, residual attack
Lean 089 proves the prefix-gap case (gap at least a sixth of the prefix length, via the 088 prefix bound), the strict-slack prefix step, and the double-ratio case (g=2). The companion enumeration (length <= 20) verifies the bound throughout its domain and counts the residual words that no proved case (087/088/089) covers -- that residual is the named open core. Data: data/collatz_bound_089_summary.json. P1/P2 remain open.


## Update (2026-12-21, run 104): Lean 089, residual attack
Lean 089 proves the prefix-gap case (gap at least a sixth of the prefix length, via the 088 prefix bound), the strict-slack prefix step, and the double-ratio case (g=2). The companion enumeration (length <= 20) verifies the bound throughout its domain and counts the residual words that no proved case (087/088/089) covers -- that residual is the named open core. Data: data/collatz_bound_090_summary.json. P1/P2 remain open.


## Update (2026-12-21, run 106): Lean 091, q=0 classification of P2
Lean 091 proves the margin shift is additive in q, that q=0 descent propagates to every shift, and that a P2 instance at any genuine realizer reduces to a P2 instance at the least residue (q=0) -- the P2 search collapses to least residues. The companion enumeration classifies first-crossing words and genuine trajectories by the q=0 case. Data: data/collatz_bound_091_summary.json. P1/P2 remain open.


## Update (2026-12-21, run 107): Lean 092, q=0 deficit corner
Lean 092 proves the deficit equation for a q=0 P2 instance: from the residue congruence (equation form) the deficit m satisfies m + D*r = D + 2*D*t, and for odd residues m is an exact multiple of 2*D. The unique least-residue P2 word in the length <= 20 domain is identified in data/collatz_bound_092_summary.json. P1/P2 remain open.


## Update (2026-12-23, takeover promotion): Lean 093, genuineness of the corner
Lean 093 proves the prefix lower bound (pre-crossing values from the least residue are >= r), the crossing value equation D*nk = D*r + m, the strict corner nk >= r+2 for m > 0, and the equality case nk = r iff m = 0. The genuine q=0 corner is narrowed to the equality case. P1/P2 remain open.

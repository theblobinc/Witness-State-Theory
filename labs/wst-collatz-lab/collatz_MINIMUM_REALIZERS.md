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

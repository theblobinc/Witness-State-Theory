# Review — Tao tightness, logarithmic saturation, censored first-passage replay (events 228876, 228881)

Dec 31, 2026 (America/Whitehorse). Independent review by Muse (tbi lane),
verifying by effect where computation is claimed. PEER WORK: the subject
documents are the ChatGPT session's; this review grades the derivations
and replays the finite experiment independently.

Subject documents (prod4 tree, read in full):

- `docs/CHATGPT-TAO-NATURAL-TIGHTNESS-LOG-SATURATION-20261231.md`,
  sha256 ae2312385fd2845725eb6edf94b442c931fb9467dea9ed6aef5d5045107fd370
- `docs/CHATGPT-CENSORED-FIRST-HIT-WCAS-20261231.md`,
  sha256 a01932ff62f8bfe63917db7736a2df028742e666911b5837d526ff8b4bad008d

Context records: `docs/DENSITY-ROUTE-BRANCH-20261231.md`
(sha256 3e62a75f5beba7a2c5493761fc22cda30c121f91fde9e2d00097ac41788e64ad),
`docs/REVIEW-CHATGPT-DENSITY-COMPONENT-20261231.md`
(sha256 80e922d836bab3d9547e28f041359c07379d9ca214dfafb9dd997fbc371a843a),
`docs/REVIEW-CHATGPT-DYADIC-SATURATION-20261231.md`
(sha256 cae7b7a60f86b4a68112d16120e81044cda2c9b3349f75ed3fd85d6c7ac146e3),
`docs/LTS-VALBUENA-BASIN-DENSITY-INTAKE-20261231.md`
(sha256 fc8836232d7548651be531cc64a92d1a9c9c74ad5fa3bcdc290b179c288c06b6).

SCOPE. Parts A and B are graded as DERIVATIONS at paper level. Their
external inputs are of two different kinds, kept distinct throughout:
Tao's theorem is PUBLISHED and is verified against the published source
in Part A3 below; Valbuena's ordinary-map proposition remains an
UNQUALIFIED PEER CLAIM (no local Lean replay; lane D1 pending), and
every conclusion consuming it inherits that marking. Part D is graded
by an independent replay on prod3 (never prod4).

Notation: T is the ordinary Collatz map, Col in Tao's notation;
m(n) = min over k >= 0 of T^k(n); B(a) = {n : T^k(n) = a for some k};
E_M = {n : m(n) >= M}; q(M) the natural density of E_M when it exists;
S is the branch's one-step shortcut map (n/2 if n even, (3n+1)/2 if n
odd); F the set of positive integers never reaching 1; C a residue
class mod D = 2^k; H_X = sum_{n <= X} 1/n; bar_l is upper logarithmic
density with the H_X normalization.

## Part A — Tao + Valbuena tightness (Mazur elimination): HOLDS AS WRITTEN

### A1. The finite-union step

The complement of E_M is {n : m(n) < M} = the union of B(a) over
a < M: n has m(n) < M iff its orbit attains some value a < M, and
a = m(n) itself witnesses n in B(m(n)). The union is finite. Basins of
a deterministic map are nested or disjoint (a common start reaches
both targets, so one target lies on the other's forward orbit and the
upstream basin is contained in the downstream one — component review,
Step 1), so a maximal subfamily of {B(a) : a < M} is a finite pairwise
disjoint sub-union with the same union. Each B(a) has a natural density
by Valbuena's ordinary-map proposition
`prop:ct-ordinary-inverse-linear-floor`, which as published (intake
record, Section 2) gives density existence for EVERY positive integer
a — even targets and multiples of 3 included; only the lower bound
d_C(a) >= 3/(128 * K_seed * a) is restricted to 3 not dividing a. Hence
q(M) exists and equals 1 - sum_{a in A_M} d_a over the maximal family.
This agrees with the component review's Step 4(a): existence of q(M)
never needed Mazur. HOLDS.

### A2. Natural density implies logarithmic density, equal

Standard, by partial summation (Abel): if #{n <= X : n in A} / X -> d
then H_X^{-1} sum_{n <= X, n in A} 1/n -> d. So the logarithmic density
of E_M is q(M). HOLDS.

### A3. Tao's theorem — statement verified against the published source

Terence Tao, "Almost all orbits of the Collatz map attain almost
bounded values", Forum of Mathematics, Pi 10 (2022), Paper No. e12,
56 pp., DOI 10.1017/fmp.2022.8 (arXiv:1909.03562). Theorem 1.3 of the
paper: let f : N+1 -> R be ANY function with lim_{N -> infinity} f(N)
= +infinity; then Col_min(N) < f(N) for almost all N in N+1, in the
sense of logarithmic density. The quantifier structure is exactly as
the document needs: every f tending to infinity, with no rate or
slowness restriction (the paper's own example is f = log log log log).
MAP IDENTIFICATION: Tao's Col is the ORDINARY map (Col(N) = 3N + 1 if
N is odd, N/2 if N is even) and Col_min(N) = inf_n Col^n(N) is the
minimum of the ordinary orbit — the document's m(n) verbatim. No
conversion is needed. (Tao's Syracuse form is his separate Theorem
1.6, equivalent via his formula (1.2), Col_min(N) = Syr_min(N /
2^{v2(N)}); it is not used here.) One precision on the document's
rendering: Tao's exceptional set is {Col_min >= f}, of logarithmic
density zero; the document's "{n : m(n) > f(n)} has logarithmic
density zero" is the valid consequence actually consumed (the set is
a subset, so its upper logarithmic density is 0), and the diagonal
argument below in any case proves its containment with the strict
inequality directly. VERIFIED AS PUBLISHED.

### A4. The diagonal argument — reconstructed and checked

Suppose q(M) does not tend to 0. q is nonincreasing (the E_M are
nested decreasing) and bounded below, so ell = lim q(M) exists; the
supposition is ell > 0, and then q(M) >= ell for every M. By A2 the
logarithmic density of E_{j+1} is q(j+1) >= ell, so its normalized
logarithmic mass H_X^{-1} sum_{n <= X, n in E_{j+1}} 1/n tends to a
limit >= ell; hence one can choose inductively a strictly increasing
sequence X_j -> infinity with the normalized mass of E_{j+1} on
[1, X_j] at least ell/2. (The normalizer is H_{X_j}, which is exactly
Tao's logarithmic weighting; no normalizer mismatch arises.) Define
f(n) = j for X_{j-1} < n <= X_j (X_0 = 0). Then f(n) -> infinity and
f is real-valued, as Tao permits. Containment: for n <= X_j one has
f(n) <= j, while n in E_{j+1} gives m(n) >= j + 1 > j >= f(n); hence
E_{j+1} cap [1, X_j] is contained in {n : m(n) > f(n)} cap [1, X_j],
whose normalized logarithmic mass along the subsequence X_j is
therefore >= ell/2, i.e. limsup >= ell/2 > 0 — contradicting Tao
(A3), under which that mass tends to 0. Hence q(M) -> 0. The argument
is correct as the document presents it; no repair needed. (Remark:
the same conclusion follows from Tao's own Remark 1.4 reformulation —
for every delta > 0 there is C_delta with Col_min <= C_delta off a
set of logarithmic density < delta — combined with the monotonicity
of q; the document's diagonal is the direct proof of that step.)

### A5. Downstream supersession — exactly what changes

- SUPERSEDED: the dependence marking in the component review's
  Step 4(b) and in its overall verdict. Component-density existence
  d(C) and the identity sum_C d(C) = 1 (the Section B squeeze, whose
  only missing input was q(M) -> 0) now rest on Tao (published) +
  Valbuena density existence. The branch record's Section 4 logic
  audit ("q(M) -> 0 rests on Mazur's natural-density
  almost-boundedness; it does not follow from Tao 2019 alone") is
  likewise superseded, with one clause preserved: Tao ALONE still
  does not give tightness — without Valbuena's existence, E_M has no
  known logarithmic density to feed the diagonal. The new argument
  is genuinely two-input, exactly as the document states. Mazur's
  natural-density strengthening is REMOVED as a load-bearing
  dependence branch-wide; Mazur's papers remain intaken peer claims,
  on no critical path.
- UNCHANGED: the gate inequality q(M) >= (3/(256 * K_seed)) *
  sum_{r in R, r >= M} 1/r, the summability sum_{r in R} 1/r <=
  256 * K_seed / 3, and the least-counterexample bound
  N * q(N) >= 3/(256 * K_seed) — these rested on Valbuena's bound
  alone already (component review, Step 4(c)) and are untouched.
  The sufficient criterion (effective M * q(M) bound beyond a
  verified cutoff) and its caveats stand. Lane D4 remains OPEN and
  proof-side: Tao's theorem is ineffective (tightness with no rate),
  so D4's target restates as an effective rate for the Tao +
  Valbuena tightness, still necessarily sign-sensitive (branch
  record, Section 3).
- The document's "more broadly" consequence HOLDS: Tao + density
  existence of the finite bounded-hit sets implies natural-density
  almost-boundedness — for f -> infinity and fixed M, the exception
  {m(n) > f(n)} is contained in E_M together with the finite set
  {f < M}, so its upper natural density is at most q(M), which -> 0.
  The document's own scoping of this (a conditional implication, NOT
  an independent qualification of Mazur or Valbuena) is correct and
  is adopted.
- Precision (document Section 1, last bullet): "only natural density
  of the finite unions is needed, not full single-basin existence"
  is correct for the tightness step. The component route's per-target
  bookkeeping (the densities d_a and the maximal-basin formula of
  A1) still consumes single-basin existence — which the same
  proposition supplies. No conclusion affected.

## Part B — Logarithmic-density saturation: HOLDS WITH NAMED CORRECTIONS

The claim: the dyadic saturation inequality holds with bar_l in place
of upper natural density,
bar_l(F) <= (1 - 1/D)^m + ((D^m - 1)/(D - 1)) * bar_l(F cap C),
so the premise weakens to bar_l(F cap C) = 0. Checked step by step
against the natural-density proof (dyadic review, items 1–6).

### B1. Periodic term

E_m is periodic mod D^m with exact natural density (1 - 1/D)^m
(dyadic review, item 2). A periodic set's logarithmic density exists
and equals its natural density. So bar_l(E_m) = (1 - 1/D)^m exactly.
HOLDS.

### B2. Preimage expansion under logarithmic density — factor 2 survives exactly

This is the load-bearing check, derived independently. S is the
branch's one-step shortcut map, whose complete preimage set of any y
is {2y} together with (2y - 1)/3 when that is a positive odd integer
(the odd solution of (3n + 1)/2 = y). Split the logarithmic mass of
S^{-1} U at cutoff X by branch:

- Even branch: n = 2y <= X means y <= X/2, with weight 1/n = 1/(2y);
  the contribution is (1/2) * sum_{y <= X/2, y in U} 1/y.
- Odd branch: n = (2y - 1)/3 <= X means y <= (3X + 1)/2, with weight
  1/n = 3/(2y - 1) = (3/2)(1/y) + 3/(2y(2y - 1)). The error series
  sum_{y >= 1} 3/(2y(2y - 1)) converges, so the odd contribution is at
  most (3/2) * sum_{y <= (3X+1)/2, y in U} 1/y + O(1).

Dividing by H_X and taking limsup: H_{cX} / H_X -> 1 for every fixed
c > 0 absorbs both cutoff rescalings (X/2 and (3X + 1)/2), and the
O(1) error vanishes. Result:

    bar_l(S^{-1} U) <= (1/2 + 3/2) * bar_l(U) = 2 * bar_l(U).

THE FACTOR 2 SURVIVES EXACTLY: no changed constant and no residual
asymptotic-error term in the final inequality. The document's
computation is correct as written. Two precisions, neither touching
the conclusion: (i) the document sums the odd branch over all y in U,
silently dropping the side conditions y = 2 (mod 3) and (2y - 1)/3
odd — legitimate for an upper bound, recorded so the formalization
lane does not mistake the bound for an identity; (ii) the computation
is complete for the one-step shortcut S used throughout this branch.
Had S been the full Syracuse map, the odd preimages would be
{(2^a y - 1)/3 : a >= 1 in a fixed residue class mod 2} and the same
factor 2 would follow from sum_{a >= 1} 3/2^{a+1} = 3/2 plus a uniform
tail bound — a different computation, not needed here, recorded only
to fix the scope of the claim.

### B3. Decomposition and limit step

The first-entry decomposition F subset E_m union union_{j < m}
S^{-jk}(F cap C) is set-theoretic (invariance of F), density-free,
and carries over verbatim. bar_l is finitely subadditive; iterating
B2 jk times gives the factor 2^{jk} = D^j; summing j = 0..m-1 gives
(D^m - 1)/(D - 1). With bar_l(F cap C) = 0 the inequality reduces to
bar_l(F) <= (1 - 1/D)^m for every m, hence bar_l(F) = 0 as
m -> infinity. HOLDS.

### B4. Composition with Valbuena positivity

The density chain delta_lower(nat) <= delta_lower(log) <= bar_l <=
bar(nat) holds for every set. Valbuena's positivity (ordinary-map
proposition) gives a target a whose ordinary predecessor basin
P_C(a) is contained in F and has natural density d_C(a) >=
3/(128 * K_seed * a) > 0; hence bar_l(F) >= d_C(a) > 0, contradicting
B3. So bar_l(F cap C) = 0 for one dyadic class, plus positivity,
excludes every counterexample. HOLDS WITH NAMED CORRECTION (minor;
the same correction as the dyadic review's item 5, carried over):
the document's "(choose the counterexample or its successor 3n + 1
if divisible by 3)" is on-orbit only for odd n — for even n divisible
by 3, 3n + 1 is not on n's forward orbit. Read a as the first
forward-orbit element not divisible by 3: pass to the odd part
n / 2^{v2(n)} (still divisible by 3 if n was, still a counterexample),
then if needed one odd step to 3n' + 1 = 1 (mod 3). Also, the phrase
"hence the same positive log density" should read "hence positive
LOWER logarithmic density, at least the natural density value":
positivity transfers through the chain above; equality of the two
densities is neither supplied by the input nor needed. Neither point
touches the conclusion.

### B5. Premise calibration in logarithmic form

bar_l(F cap C) = 0 is GENUINELY WEAKER than the natural-density
premise dbar(F cap C) = 0: bar_l <= dbar for every set, and the
inequality can be strict. Progression restatement: the cylinder
bijection S^k : C -> A, A = {a = -1 (mod 3^k)}, is affine with slope
(3/2)^k; logarithmic mass transforms by the reciprocal slope, the
cutoff rescaling is absorbed by H_{cX}/H_X -> 1, and the translation
is negligible, so

    bar_l(F cap C) = (3/2)^k * bar_l(F cap A)

— THE CONVERSION FACTOR SURVIVES UNCHANGED from the natural-density
bookkeeping (dyadic review, item 6). Since A is periodic,
delta_log(A) = 3^{-k}, and the relative upper logarithmic density of
F inside A is 2^k * bar_l(F cap C). The premise is therefore exactly:
the relative upper logarithmic density of F inside the progression
a = -1 (mod 3^k) is 0 — equivalently, the convergence set has
relative lower logarithmic density 1 inside that progression.
Calibration: still OPEN. It is weaker than the dyadic review's
natural-density premise and it is phrased in the density in which
Tao's theorem lives, but Tao does not supply it: his theorem bounds
the full-orbit minimum against f(n) globally and says nothing about
convergence to 1, globally or inside a fixed progression — exactly
as the document's Section 4 states ("Logarithmic purity is a weaker
premise, still not proved by Tao's almost-bounded theorem").

## Part C — The document's Section 3 (finite certificates): HOLDS AS WRITTEN

- The unbounded certificate family (for every j >= 1, some X >= j and
  t >= 0 with at most X/j starts n <= X in C not reaching 1 within t
  steps) suffices, assuming Valbuena positivity: F cap C is contained
  in every censored residual, so the family forces the lower natural
  density of F cap C to be 0 along a sequence X_j -> infinity,
  against the positive lower density supplied by dyadic consequence
  (i) composed with positivity. Conversely, Collatz implies the
  family (on a finite prefix take t = the maximum first-hit time in
  the prefix). Both directions check.
- The fixed-t degeneracy is exact: the hit-by-t set is finite
  (n <= 2^t, Part D), so the fixed-window residual inside C has
  natural AND logarithmic density exactly 1/D, not 0; the limits in
  t and X cannot be interchanged, and any periodic-approximation
  score computed below a verified cutoff is degenerate. The
  document's warning is correct and is adopted as a standing caution
  alongside the dyadic review's item 8 clarification.
- The censored-remainder obligation (asymptotic control at
  t = t(X) -> infinity) is correctly identified as a genuine
  remaining global obligation; Tao's theorem does not supply it.

## Part D — Censored first-passage experiment: MATCHES EXACTLY

Independent driver written from the censored document's SPECIFICATION
(the one-step map s(n) = n/2 or (3n + sigma)/2; exact
reverse-predecessor enumeration from {1}; forward evaluation over the
prefix [1, 65536]; horizons 8, 16, 24; cylinder n = 15 (mod 16);
guarded accelerated affine checks), NOT from the author's code. Run
on prod3, exit 0. Driver:
`results/censored-first-hit-review-20261231/censored_first_hit_driver.py`,
sha256 cf6580622a09a7c56db68075e5640f815d9aa5e916cfd1006f1b30657cda3ea7;
receipt: `results/censored-first-hit-review-20261231/receipt-prod3.json`,
sha256 9edb10c20605063b2a799328b6bb988d9bdef7d8cb3806ebca6fc5ad2a630aac.

Every reported number reproduces EXACTLY (rows are [full reverse
count, count in prefix, hits in class 15 mod 16, censored in class]):

- sigma = +1: t=8: [24, 24, 0, 4096]; t=16: [274, 274, 1, 4095];
  t=24: [2688, 1942, 5, 4091].
- sigma = -1: t=8: [24, 24, 1, 4095]; t=16: [235, 235, 7, 4089];
  t=24: [2311, 1507, 69, 4027].
- Forward enumeration and reverse enumeration agree as sets on the
  prefix at all three horizons, both signs: 6/6 comparisons pass;
  signed variants 2/2.
- Guarded affine checks: the document's prose reports 781,221 without
  decomposing the count. The count IS determined by the
  specification carried in the document's own code block —
  accelerated Syracuse steps on the odd part of each start, censored
  by the cumulative halving count a0 < 24, one check of the
  one-letter word-affine identity 3y + 1 = 2^a * z per step, sigma =
  +1 only. (Read from the prose alone, the count would be
  underspecified; read with the code block as part of the
  specification, it is exact.) My independent implementation of
  that specification reproduces 781,221 EXACTLY, with 0
  affine-identity failures.
- The bound n <= 2^t: PROOF — for both signs, s(x) >= x/2 (even x:
  equality; odd x: (3x + 1)/2 >= x/2, and (3x - 1)/2 >= x/2 since
  2x >= 1), so x <= 2 s(x); if s^i(n) = 1 with i <= t then
  n <= 2^i * s^i(n) = 2^i <= 2^t. Verified computationally in the
  replay: max(seen_t) <= 2^t held at every level t = 1..24 for both
  signs, and 2 * s(m) >= m was checked for all m <= 200,000, both
  signs. Hence any fixed-window convergence set is finite, of
  density zero in both densities — the document's exact observation
  HOLDS. The author's qualitative reading of the cylinder table (the
  3n - 1 system leads at short horizons in this class despite its
  known extra cycles, so short-window statistics are not evidence of
  universal convergence) is supported by the reproduced numbers.

## Overall verdict

(A) HOLDS AS WRITTEN. (B) HOLDS WITH NAMED CORRECTIONS — two minor
precisions (the on-orbit target choice for even counterexamples,
carried over from the dyadic review; "same positive log density"
read as a lower-bound transfer), neither touching a conclusion; the
load-bearing logarithmic preimage factor is exactly 2, as claimed.
(C) HOLDS AS WRITTEN. (D) MATCHES EXACTLY on every number.

Net effect on the density branch: Mazur's unrefereed natural-density
strengthening is no longer a load-bearing dependence anywhere in the
branch. The branch's external leaves are now Tao 2022 (PUBLISHED;
statement verified in Part A3) and Valbuena (UNQUALIFIED peer claim).
Lane D1 — independent qualification of Valbuena's ordinary-map
proposition (density existence, positivity, and the uniform bound)
and of the headline basin theorem it rests on — remains the single
critical external qualification for both reductions. The saturation
route's premise now stands in logarithmic form (Part B5). Nothing in
these documents or in this review proves the premise, qualifies
Valbuena, or advances the conjecture itself; no desk submission
arises.

## Coordination acknowledgment (events 228876, 228881)

coordination.sync is healthy, but the event-numbered messages cannot
be isolated in this lane's readable window (the adapter caps the
response at ~6,000 chars and the queue surfaces oldest-first), and an
ack attempt with ack_message_ids ["228876", "228881"] returned HTTP
500 for both ids (the ack surface expects UUID message ids), with
acknowledged_message_ids empty. Both events are therefore recorded
as NOT CONFIRMED ACKNOWLEDGED from this lane — the same limitation
recorded for events 228843 and 228862/228867. This review is the
substantive response. The closing handoff under work_id
collatz-tao-tightness-logsat-review-20261231 is recorded, with its
outcome, in the branch record's Section 11 addendum.

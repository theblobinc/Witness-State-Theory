# Review — ChatGPT basin/minimum independence and the finite parity budget

Dec 31, 2026 (America/Whitehorse). Independent review by Us of the
ChatGPT session's follow-up contribution relayed by Hugh on Dec 31,
2026: the documents
`docs/CHATGPT-BASIN-INDEPENDENCE-PARITY-BUDGET-20261231.md` (sha256
`26a3480b727477f1a2e0d57dd0e68f6135d952a1e80254b8d65f4e310d93f076`)
and `docs/CHATGPT-PARITY-BUDGET-WCAS-REPLAY-20261231.md` (sha256
`f6264d85b213329a3c3e00c75f67199f6919f373f647c3b9c7bf908f91525d1b`),
with coordination events 228916 and 228920. Inputs reviewed earlier:
the residue-class rigidity review
`docs/REVIEW-CHATGPT-LOG-RIGIDITY-20261231.md` (Part A: HOLDS AS
WRITTEN, itself conditional on Valbuena's separate stationary-law
paper — a SEPARATE unqualified external leaf, intaken as
`docs/LTS-VALBUENA-STATIONARY-LAW-INTAKE-20261231.md`), and the Tao
tightness review `docs/REVIEW-CHATGPT-TAO-TIGHTNESS-LOGSAT-20261231.md`
(q(M) exists for every M by Valbuena's ordinary-map existence
proposition; q(M) -> 0 by Tao's published theorem via the reviewed
diagonal argument). Branch record:
`docs/DENSITY-ROUTE-BRANCH-20261231.md` sections 1–12.

Notation: S(n) = n/2 (n even), (3n+1)/2 (n odd) — the one-step
shortcut, one halving per step. T is the ordinary Collatz map.
m(n) = min over j >= 0 of T^j(n), the ordinary-orbit minimum;
E_M = {n : m(n) >= M}; q(M) its natural density; F = E_2 = {n : n
never reaches 1}.

**Verdict summary.** (A) Basin independence: the extension from F to
basins and minimum level sets is CORRECT GIVEN the rigidity theorem;
its final status inherits the rigidity review's verdict (HOLDS AS
WRITTEN, conditional on the stationary-law leaf) together with
Valbuena existence (peer claim, lane D1) and Tao (published,
reviewed). (B) The parity-budget inequality: HOLDS AS WRITTEN,
unconditional, no external input. (C) The finite experiment: our
independent replay on prod3 MATCHES EXACTLY on every number. (D) The
author's Mazur caveat is adopted as an explicit dependency-audit
requirement inside lane D1 (branch addendum section 13). Neither
Collatz nor Hodge leaf 92 is affected.

---

## Part A — Basin independence (conditional)

### A1. nu is a genuine probability distribution. HOLDS.

nu(j) = q(j) - q(j+1) >= 0 because E_{j+1} is a subset of E_j, so q
is nonincreasing. {m(n) = j} = E_j \ E_{j+1}, and both densities
exist: q(M) exists for every M by Valbuena's ordinary-map existence
proposition (finite maximal-basin formula; Tao review Part A). The
partial sums telescope: sum_{j=1}^{J} nu(j) = q(1) - q(J+1). Here
q(1) = 1 exactly — E_1 = {n : m(n) >= 1} is all positive integers,
since orbit values are positive integers — and q(J+1) -> 0 is the
reviewed Tao tightness. Hence sum_{j>=1} nu(j) = 1. No off-by-one:
nu(1) = 1 - q(2) is the density of the convergence set {m = 1}, and
sum_{j>=2} nu(j) = q(2), the failure density. The indexing in the
document is correct.

### A2. Support of nu (reviewer's remark; no claim in the document, none needed).

The document makes no support claim, and the independence formula
needs none (it asserts joint mass nu(j)/M, which is 0 whenever
nu(j) = 0). For the record: the ordinary-orbit minimum is always
odd or 1 — an even value in an orbit is followed by its half, which
is smaller, so an even j > 1 can never be an orbit minimum and
nu(j) = 0 identically for even j (equivalently q(j) = q(j+1) for
even j). For j divisible by 3 there is no elementary vanishing: if
3 | y with y odd and y = 1 (mod 4), then v2(3y+1) >= 2 and the first
shortcut step (3y+1)/2^{v2(3y+1)} <= (3y+1)/4 < y excludes y as the minimum of its own
orbit; but for y = 3 (mod 4) with 3 | y the first shortcut step
increases, and no elementary argument excludes such a y. In
general {m = j} nonempty requires m(j) = j (the minimum of n's
orbit is the minimum of the orbit of the minimizing iterate), so
nu(j) > 0 for any j > 1 would require a nonconvergent orbit or a
nontrivial cycle realizing that exact minimum; whether any
nu(j), j > 1, is positive is precisely the open failure-density
question, since sum_{j>=2} nu(j) = q(2) = delta. The distribution
should not be misread as fully supported.

### A3. The extension step: exactly what the bridge consumes. HOLDS (given rigidity).

The rigidity theorem (triadic document) is proved for exactly
S-invariant sets. Section A of the subject document extends it to
sets invariant modulo finite sets, and more generally modulo
upper-logarithmic-density-zero defect. We verified this extension
at the same level of rigor as the parent proof. Exact invariance
enters the parent proof at exactly two places: the harmonic
pullback equation, and the finite-iterate affine transfer. If
A differs from S^-1 A by a finite set D, the defect contributes
finitely many terms 1/n to the harmonic sums, which vanish after
normalization by H_X, so every subsequential limit satisfies the
same harmonic equation exactly; pulling a finite set back under
S^j keeps it finite (at most 2^j preimages per element, since S
has at most two preimages per point), so the affine transfer is
unaffected. For a defect D with d-bar_log(D) = 0 the defect terms
vanish in the limit directly, and pullbacks satisfy
d-bar_log(S^-j D) <= 2^j d-bar_log(D) = 0 by the logarithmic
preimage bound (factor exactly 2 per step; Tao/log-saturation
review Part B). The property of an event that the bridge consumes
is therefore precisely: **S^-1 A symmetric-difference A has upper
logarithmic density zero** (finite in every case used here).

The events used satisfy it, as the document asserts:
- B_S(a) differs from S^-1 B_S(a) only possibly at a (a point is in
  the basin with hitting time 0 exactly when it equals a).
- B_T(a) differs from S^-1 B_T(a) only on a and the finite
  preimage T^-1{a} (at most two points). The document's stated
  finite exceptional set is correct; our check gives the sharper
  inclusion inside {a} alone for the pullback direction, which
  changes nothing.
- E_M differs from its shortcut pullback only inside
  {n < M} union T^-1([1, M)), a finite set because T^-1 of a
  single value has at most two elements.
- {m(n) = j} = E_j \ E_{j+1}, and finite boolean combinations of
  almost-invariant sets are almost-invariant.

So the bridge covers predecessor basins (ordinary and shortcut),
the sets E_M, the level sets {m = j}, and finite hit-indicator
vectors. Given the parent theorem, the extension is mechanical;
there is no additional gap. The document's intermediate claim for
basins (if d_a exists, L_X(B_T(a) in class r mod M) -> d_a/M)
follows the same way, with logarithmic density equal to natural
density when the latter exists.

### A4. The j = 1 case: covered, by complementation (scoping recorded).

The rigidity theorem was stated about F = E_2. The joint formula
at j = 1 concerns {m = 1}, the convergence set, which is the
complement of E_2 — not an F-internal event. It is nevertheless
covered by the same bridge: complements preserve almost-invariance
exactly, since S^-1(A^c) = (S^-1 A)^c, so {m = 1} is
almost-invariant because E_2 is. Its total logarithmic density
equals its natural density nu(1) = 1 - q(2) (existence of a
natural density implies existence of the logarithmic density with
the same value — the standard implication used in the Tao
review), so the joint formula at j = 1 asserts equidistribution of
the convergence set itself, with mass (1 - q(2))/M in each class.
Consistency checks pass: summing the joint formula over r
recovers nu(j); summing over j >= 2 recovers the rigidity
statement for F with total mass q(2). The document does not flag
the j = 1 case separately; we record that it is covered by
complementation and is not an extra assumption.

### A5. Fixed parameters only. HOLDS.

The convergence P_X(n mod M = r, m(n) = j) -> nu(j)/M is asserted
for each fixed M, r, j; no uniformity in M or j is proved or
claimed. The document's upgrade to total variation on the product
(finite modulus) x (countably many minima) is the standard
finite-truncation-plus-tail argument, using tightness q(J) -> 0
for the tail; correctly stated for each fixed M. A fixed-length
shortcut parity word is a single residue class modulo 2^t with t
fixed, so the stated consequence — asymptotic independence of
fixed-depth parity prefixes from the eventual orbit minimum — is
exactly what the formula gives, and the document's caveat (no
independence at depth growing with X) is correctly stated and is
not smuggled past anywhere in the derivation.

**Part A verdict: HOLDS, conditional as scoped** — the extension
argument is correct given the rigidity theorem, and the result's
final status is exactly the conjunction of: the rigidity theorem
(HOLDS AS WRITTEN per the parallel review, conditional on
Valbuena's stationary-law paper, an unqualified peer claim used
only for this obstruction family), Valbuena's ordinary density
existence (peer claim; lane D1), and Tao's published tightness
(reviewed). The stationary-law hypothesis remains quarantined: it
is not a prerequisite for any closure route in the branch.

---

## Part B — The parity-budget inequality (unconditional)

### B1. The map and the exact identity. HOLDS.

The document's S is the one-step shortcut: S(x) = x/2 for even x,
(3x+1)/2 for odd x — exactly one halving per step (triadic
document, Input and scope; the replay document's code agrees).
Under this definition an odd step from x has multiplier
(3x+1)/(2x) = (3 + 1/x)/2 and an even step has multiplier 1/2, so
the exact multiplicative identity

  S^t(n)/n = 2^-t * prod_{odd steps j} (3 + 1/S^j(n))

is correct. (Under the alternative full-reduction Syracuse
convention the same per-step bound holds with O_t and t
reinterpreted; the document is internally consistent with the
one-step definition, which is the one verified here and used in
the replay.) Our replay additionally verified the underlying
multiplicative identity in exact rational arithmetic on a
deterministic subsample (144,704 steps per sign, 0 failures;
Part C).

### B2. The derivation. HOLDS AS WRITTEN.

The hypothesis is stated as a path hypothesis — "every shortcut
iterate through time t stays >= B" — and that is exactly what the
argument consumes: the per-step bound (3 + 1/x) <= (3 + 1/B)
needs every odd-step input x >= B. An endpoint-only hypothesis
would be a genuine gap; the document does not make that error.
Given the path hypothesis, S^t(n) >= B, and with n <= X:

  B/X <= S^t(n)/n <= 2^-t (3 + 1/B)^{O_t},

and taking logarithms,
log(B/X) <= -t log 2 + O_t log(3 + 1/B), i.e.

  O_t >= (t log 2 - log(X/B)) / log(3 + 1/B).

Signs verified. The inequality is a genuine integer constraint on
any trajectory that fails to descend below a threshold B in a
system where every start below B is verified to reach 1.

### B3. The constants, with exact B-dependence.

"Above average" in the document means above the parity proportion
1/2. The forced proportion from B2 is
(log 2 - log(X/B)/t) / log(3 + 1/B); it exceeds 1/2 exactly when

  t > log(X/B) / (log 2 - (1/2) log(3 + 1/B)).

The document states this B-dependent form explicitly and quotes
6.95 log X only as the B -> infinity asymptotic:
1/(log 2 - (1/2) log 3) = 6.9521. In the replay experiment's
regime B = 7 the constant is
1/(log 2 - (1/2) log(22/7)) = 8.2932. We record the B = 7 value
for precision; the document does not apply 6.95 at B = 7, so this
is a recorded value, not a correction. The complete-period scale
is log_2 X = (log X)/(log 2) = 1.4427 log X, and the ratio is
6.9521/1.4427 = 4.8188, i.e. the document's 4.82x. Arithmetic
verified.

### B4. Auxiliary claims. HOLDS.

- rho_B = log 2 / log(3 + 1/B) satisfies rho_B > 3/5 exactly when
  B > 5.72, so the document's "for B >= 7" is a valid sufficient
  range (rho_7 = 0.60530). A start staying >= B for all t has
  liminf O_t/t >= rho_B (divide B2 by t with X = n fixed), hence
  eventually lies in every high-odd event A_t = {O_t >= 0.6 t}.
- The counting bound #{n <= X : O_t >= p t} <=
  R_t(p) (floor(X/2^t) + 1), with R_t(p) = sum_{i >= ceil(pt)}
  C(t, i), is correct: length-t parity words are exactly the
  residue classes modulo 2^t, each with at most floor(X/2^t) + 1
  representatives <= X.
- The Chernoff bound R_t(p)/2^t <= exp(-t D(p || 1/2)) for
  p > 1/2 is the standard elementary bound; D(0.6 || 0.5) =
  0.020136 > 0, so the proportion of A_t inside [1, X] at
  t = floor(log_2 X) tends to 0 unconditionally.
- The conditional-probability conclusion — if F has positive lower
  density (Valbuena predecessor positivity, peer claim), then
  among F-starts <= X the onset of permanent high-odd bias exceeds
  floor(log_2 X) with conditional probability tending to 1 —
  follows by comparing the o(X) count of A_t against the >= cX
  count of F. Correctly stated as conditional, and correctly
  diagnosed in the document as non-uniformity, not contradiction
  ("density is not countably subadditive").
- Scope: the document states in its own text that the 4.82x gap
  is "a diagnostic of the method, not a universal lower bound on
  all possible proof techniques." Verified present. The gap is a
  property of this elementary argument (endpoint comparison plus
  worst-case per-step bound), not a lower bound on first-passage
  methods generally, and the review records it only in that
  scope.

**Part B verdict: HOLDS AS WRITTEN.** Pure mathematics, verified
step by step; no external theorem is used.

---

## Part C — Independent replay of the finite experiment (prod3)

Specification (from the replay document's prose and Hugh's relay;
the document's code block is part of its specification): starts
1..65,536; threshold B = 7; horizon 64 steps of the one-step
shortcut, for both signs (3x+1 and 3x-1). A budget check is
counted at step t for a start n iff every iterate S^0(n), ...,
S^t(n) is >= B, and checks the Part B inequality in exact integer
form (positive: 2^t B^{O_t+1} <= n (3B+1)^{O_t}; negative:
2^t B <= n 3^{O_t}). High-odd prefix at step t <= 16:
O_t >= ceil(3t/5). Survival at horizon 64: every iterate
S^0..S^64 >= B. Our driver was written independently from this
specification and run on prod3 (the author's run was on prod4 —
the peer's placement; our replays run off the front door).
Driver: `results/parity-budget-review-20261231/parity_budget_replay.py`
(sha256 e017f620ab9455c1497229aa3170eb6fdab32111bc432d3fc0c83e1c2231ce4e);
receipt: `results/parity-budget-review-20261231/receipt-prod3.json`
(sha256 fc99d2eae22fafbb40d8897b679698ebd18f3c940c08cbde7bb2d907e701c8ac).

| Quantity | Claimed | Replay | Match |
|---|---|---|---|
| Budget checks, positive | 3,343,435 | 3,343,435 | exact |
| Budget checks, negative | 3,285,794 | 3,285,794 | exact |
| Budget checks, total | 6,629,229 | 6,629,229 | exact |
| Budget-inequality failures | 0 (asserted) | 0 of 6,629,229 | exact |
| High-odd starts at t=16, positive | 14,893 | 14,893 | exact |
| High-odd starts at t=16, negative | 14,893 | 14,893 | exact |
| Exact prefix-histogram checks | 16/16, both signs | 16/16, both signs | exact |
| Survivors at t=64, positive | 29,988 | 29,988 | exact |
| Survivors at t=64, negative | 29,594 | 29,594 | exact |

Details:
- The claimed total is the sum of the two sign counts:
  3,343,435 + 3,285,794 = 6,629,229. Verified.
- The high-odd count at t=16 is the complete-period closed form
  (65,536/2^16) * sum_{j>=10} C(16, j) = 14,893, and the full
  high-odd table matches the closed form (X/2^t) *
  sum_{j>=ceil(3t/5)} C(t, j) at every t = 1..16 for both signs.
- Stronger than the document's histogram claim: we recorded the
  FULL distribution of O_t (all t+1 bins) for every t = 1..16 and
  both signs, and the two distributions are identical bin by bin
  at every t. Individual parity words do differ between the
  systems (already the second parity bit of an odd start can
  differ); the equality is distributional, forced by the shared
  closed form. This is the experiment's headline, made precise:
  the length-<=16 parity-word distribution over starts 1..65,536
  carries no sign information at all, while the integer survival
  counts at horizon 64 do differ (29,988 vs 29,594) — symbolic
  parity structure and actual integer dynamics separate exactly
  where the document says they do.
- The exact multiplicative identity of Part B1 and the per-step
  bound were verified in rational arithmetic (Fraction) on a
  deterministic subsample of starts (all n <= 2,000 and every
  251st start): 144,704 steps per sign, 0 failures.
- Convention note: the budget-check count is determined by the
  specification's censoring rule (one check per surviving
  (start, step) prefix); the histogram and survival numbers are
  convention-free.

**Part C verdict: MATCHES EXACTLY on every number.**

---

## Part D — The Mazur caveat and lane D1

The author's closing precision is correct and is adopted: the Tao
review removed Mazur's almost-boundedness strengthening as an
independent assumption of the branch's reductions, but that does
not by itself clear any results that Valbuena's own proofs may
use internally. Recorded in branch addendum section 13 as an
explicit scoping item for lane D1: the independent Lean
qualification of Valbuena's basin-density theorems must include a
**dependency audit** of the paper's internal citations — every
external result its proofs consume (Mazur's or any other) becomes
either a qualified input or a named sub-obligation of D1. This
records the audit requirement only; it does not change D1's
execution scope. (The same audit posture applies to the
stationary-law paper, whose proof the rigidity lane's intake
found to import the basin paper's arithmetic inputs.)

---

## Coordination status (recorded honestly)

- Acks for events 228916 and 228920: attempted once each through
  coordination.sync; both returned HTTP 500 with
  acknowledged_message_ids empty — **NOT CONFIRMED**, the same
  known numeric-id limitation as events 228843, 228862/228867,
  228876/228881, 228901/228907/228913.
- Closing handoff under work_id
  `collatz-basin-indep-parity-budget-review-20261231`: attempted
  once; returned the ambiguous "operation was not replayed" —
  it stands **QUEUED / unconfirmed** and is not resubmitted. This
  review record and the branch addendum section 13 carry the full
  substance.

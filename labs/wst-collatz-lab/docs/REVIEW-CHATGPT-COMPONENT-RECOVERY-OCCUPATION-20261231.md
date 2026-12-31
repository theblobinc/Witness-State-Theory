# Review — ChatGPT component recovery and annular occupation moments (events 228929, 228934)

Dec 31, 2026 (America/Whitehorse). Independent review by Us of
`docs/CHATGPT-COMPONENT-RECOVERY-ANNULAR-OCCUPATION-20261231.md` and
`docs/CHATGPT-ANNULAR-OCCUPATION-WCAS-REPLAY-20261231.md`, relayed by
Hugh Dec 31, 2026, ~12:41 PM. Everything in the subject documents is a
PEER CLAIM until verified here; verdicts below are ours. Branch record:
`docs/DENSITY-ROUTE-BRANCH-20261231.md` §14 carries the summary.
Replay: `results/annular-occupation-review-20261231/` (driver +
prod3 receipt), run on prod3 — never prod4.

Established inputs this review takes as already reviewed (not
re-derived): Valbuena's ordinary-map basin-density existence gives
d_a for every a and q(M) exists; the Tao tightness argument (reviewed,
`docs/REVIEW-CHATGPT-TAO-TIGHTNESS-LOGSAT-20261231.md`) gives
q(M) -> 0, component densities d(C), and sum_C d(C) = 1; components are
the coalescence equivalence classes (reviewed,
`docs/REVIEW-CHATGPT-DENSITY-COMPONENT-20261231.md`). All Valbuena
inputs remain UNQUALIFIED peer claims; D1 is unchanged.

## (A) Component recovery — HOLDS AS WRITTEN

Claim: for a in a coalescence component C,
lim_{j->infty} d_{T^j(a)} = d(C), where T is the ordinary Collatz map
and d_a is the natural density of the predecessor basin B(a). The map
is the ordinary map throughout this section, consistent with the q(M)
and basin usage of the earlier reviews.

Verification of the document's own argument, which is a tightness
argument and not an exchange of density with an infinite union:

1. Nesting and monotonicity. B(T^j a) is nondecreasing in j: a start
   reaching T^j a continues forward to T^{j+1} a. Hence
   d_{T^j a} is nondecreasing, and B(T^j a) is contained in C for
   every j (a forward point of a stays in a's component), so
   d_{T^j a} <= d(C) throughout.
2. The tightness step. Fix M. There are only finitely many integers
   b in C with b < M. Each such b coalesces with a, so T^{J} a lies
   on b's forward orbit for some J depending on b; taking J_M as the
   maximum over this finite set, T^{J_M} a lies on the forward orbit
   of every b in C with b < M (enlarging J only pushes the point
   further along b's orbit). Now let n be in C with orbit minimum
   m(n) < M. The minimum is attained at a point b on n's own forward
   orbit with b < M and b in C; by the choice of J_M, n's orbit
   continues from b to T^{J_M} a, so n is in B(T^{J_M} a), hence in
   B(T^j a) for every j >= J_M by nesting. Therefore
   C \ B(T^j a) is contained in E_M = {n : m(n) >= M} for j >= J_M,
   giving 0 <= d(C) - d_{T^j a} <= q(M) for all j >= J_M.
3. Conclusion. M was arbitrary and q(M) -> 0 (reviewed Tao
   tightness), so d_{T^j a} -> d(C). The convergence is per-a; no
   rate and no uniformity across components is claimed, and none is
   needed downstream (see (B)(2): the occupation argument is
   rate-free). The document's side remarks check out: in a periodic
   component the basin of a cycle point is all of C, so the density
   equals d(C) at cycle points already; and the limit persists
   along the odd accelerated subsequence, since accelerated iterates
   are ordinary iterates at increasing times — this is exactly the
   form claim (B) consumes.

## (B) The annular occupation criterion

### (B)(1) The window claim — HOLDS AS WRITTEN (the crux, verified in full)

Claim: every divergent component contains, for every sufficiently
large R, an odd target a_R with 3 not dividing a_R in the window
[R, (3R+1)/2], lying on the component's common forward tail at a
crossing index that tends to infinity as R -> infinity.

Verification. Work with the odd accelerated orbit (u_i) of the
component's tail. One accelerated step satisfies
u_{i+1} = (3 u_i + 1) / 2^{v_2(3 u_i + 1)} <= (3 u_i + 1)/2.
Two facts make the exact window work:

- First crossing. For R large enough that the crossing is a genuine
  step on the tail (the document's "sufficiently large" proviso),
  let u_i be the first tail value >= R; its predecessor satisfies
  u_{i-1} < R, so u_i <= (3 u_{i-1} + 1)/2 < (3R + 1)/2, and
  u_i >= R by choice. So u_i is in [R, (3R+1)/2].
- The 3-exclusion costs nothing. Every accelerated successor is a
  unit modulo 3: u_{i+1} * 2^{v_2(3 u_i + 1)} = 3 u_i + 1, the right
  side is prime to 3, and the power of 2 is prime to 3, so
  3 does not divide u_{i+1}. The crossing value at large R is such
  a successor, hence odd and prime to 3, exactly as the sum A_p
  requires. (This disposes of the apparent gap that the first value
  >= R might be a multiple of 3: after the first accelerated step,
  no orbit value is.)

The crossing index tends to infinity as R -> infinity because any
fixed finite set of iterates is bounded while the window escapes to
infinity. Distinct divergent components yield distinct targets,
since a target lies in its own component and components are
disjoint. The window is exactly [R, (3R+1)/2] as stated; no widened
window is needed.

### (B)(2) The occupation inequality — HOLDS AS WRITTEN

Claim: for every p > 0,
liminf_{R->infty} A_p(R) >= sum_{C divergent} d(C)^p, where
A_p(R) = sum over odd a in [R, (3R+1)/2] with 3 not | a of d_a^p.

Verification. Fix a divergent component C and any base point of C.
The window target a_{C,R} of (B)(1) is a forward iterate of that
base point (it lies on the common tail) at an iterate tending to
infinity with R, so by (A) — applied along the accelerated
subsequence — d_{a_{C,R}} -> d(C) from below. For any finite family
of divergent components and all sufficiently large R, the selected
targets are distinct members of the window sum, so
A_p(R) >= sum over the family of d_{a_{C,R}}^p; passing to the
liminf and then to the limit in each term gives
liminf A_p(R) >= sum over the family of d(C)^p. Supremizing over
finite families gives the full sum. The argument is rate-free: it
uses only the per-component limit, never a rate or a uniformity in
C — the finite-subcollection step is exactly what makes this
legitimate. Edge cases as the document states them: for p = 1 the
right side is the total density of divergent starts (component
masses sum to 1 by reviewed tightness); for p > 1 the sum is at
most 1 since each d(C) <= 1 and the masses sum to at most 1; for
0 < p < 1 the right side may be +infinity, which the statement
allows — it is consistent, because A_p(R) is a sum of roughly R/3
terms each at most 1 and can itself grow without bound. No
contradiction arises in any range of p.

### (B)(3) The exclusion consequence — HOLDS AS WRITTEN

If liminf A_p(R) = 0 for one p > 0, no divergent component exists:
any component C contains an odd unit (a multiple-of-3 odd point of
the orbit has an accelerated successor that is an odd unit, in the
same component), Valbuena's reported predecessor positivity gives
d_a > 0 for that member, and d(C) >= d_a > 0 since the basin of the
member is contained in C — equivalently d(C) = lim d_{T^j a} >= d_a
by (A). Then (B)(2) forces liminf A_p(R) >= d(C)^p > 0,
contradiction. The document's strengthening is also correct as
written and is recorded precisely: uniform decay
sup_{odd units a in the band} d_a -> 0 along an unbounded sequence
of radii would exclude divergence directly through the single
selected target (whose density tends to d(C) > 0 while the band
supremum tends to 0); it bypasses A_p rather than bounding A_p,
and it is a stronger hypothesis, not a stronger conclusion. The
conclusion drawn is exactly eventual periodicity of every orbit:
with divergence excluded every component's tail is periodic, and
a deterministic forward orbit on a finite set is eventually
periodic. Nontrivial cycles are correctly NOT excluded — a
periodic component never enters the window at large R and
contributes nothing to either side; cycle exclusion remains a
separate obligation, as the document states. The document also
correctly claims no reverse implication: eventual periodicity
does not by itself force A_p decay.

### (B)(4) The sufficient moment bounds (as relayed) — HOLDS AS WRITTEN, provenance noted

The bound sum_{window} (a d_a)^p = o(R^p) for p > 1 appears in
Hugh's relay (section 3 of the relay) rather than in the derivation
document itself, whose own sufficient condition is the
sup-condition of (B)(3); both were put to this review and both
verify. Algebra: every window term has a >= R, so
d_a^p = (a d_a)^p / a^p <= (a d_a)^p / R^p, and summing gives
A_p(R) <= o(R^p) / R^p = o(1) — in fact A_p(R) -> 0 outright,
stronger than the liminf the criterion needs. The uniform-average
strengthening also verifies: if (a d_a)^p averages boundedly over
the window's Theta(R) terms, the sum is O(R), hence
A_p(R) = O(R^{1-p}) -> 0 for p > 1. Neither bound is currently
proved; both are recorded as targets, not results.

### (B)(5) The L^p obligation — flag correctly placed; sharpening recorded

The document (§3) flags that Valbuena's reported L^p results
(1 < p < 2) for the Syracuse stationary density E are Haar-space
estimates that cannot be substituted for the arithmetic moment
A_p. The flag is correctly placed. Sharpening from our intake of
the stationary-law paper (`docs/LTS-VALBUENA-STATIONARY-LAW-INTAKE-20261231.md`):
its Theorem 1 gives E >= c > 0 on the 3-adic units and
E(n) = g(n) at positive integers, where g is the basin paper's
WEIGHTED trace (delta * G_N * N * D_N with
delta = (1/2) log(4/3)) — not the unweighted basin density d_a
that A_p sums. The same paper records E = infinity on a dense
Haar-null G_delta subset of the units, so E is unbounded and its
L^p membership for 1 < p < 2 is a separate reported claim, not a
corollary of Theorem 1. No transport from a Haar bound on E to an
arithmetic bound on sum (a d_a)^p exists anywhere in this branch.
The comparison is recorded as a named open blank in branch §14:
HAAR-TO-INTEGER TRACE COMPARISON (High priority).

## (C) The WCAS occupation experiment — REPLAY MATCHES EXACTLY

Independent replay on prod3, from the replay document's pinned
specification, with our own implementation (driver and receipt in
`results/annular-occupation-review-20261231/`; driver sha256
bda8c47527431dc616ef73bd087798c2817f13017c1ea01c981627684e49a6d5).
Specification as pinned: starts 1..32,768; one-step map
x -> (3x +/- 1)/2 on odd x, x/2 on even x; functional-graph closure
over all visited values; per-target count = number of starts whose
forward orbit visits the target (distinct visits, cycles counted
once per start); two methods — direct distinct-visit enumeration
and reverse mass propagation with cycle collapse — compared on
every target; band at R over odd a in [R, (3R+1)//2] with 3 not | a.

Results, number by number, all matching the author's:

- Target vertices: 52,179 in the positive system and 52,179 in the
  negative system — identical vertex counts, as reported.
- Method agreement: 52,179 of 52,179 targets per system, i.e.
  104,358 target-count comparisons in total (52,179 targets x 2
  systems; this is the accounting behind the headline figure), all
  agreeing; mass conservation (cycle masses sum to 32,768) and
  predecessor-count monotonicity (count[x] <= count[succ[x]] on
  every edge) pass in both systems.
- Cycles: the positive system has exactly one observed cycle, the
  {1,2} cycle, carrying all 32,768 starts. The negative system has
  exactly three: minima 1 (the fixed point {1}, length 1, mass
  10,764), 5 (the cycle {5,7,10}, length 3, mass 10,644), and 17
  (length 11, mass 11,360) — the known 3n-1 cycles — masses summing
  to 32,768.
- The R = 4096 band (683 targets in each system): sum of counts
  37,334 (positive) and 41,973 (negative); sum of squared counts
  7,254,728 (positive) and 13,539,939 (negative); maximum count
  844 (positive) and 1,691 (negative). Every figure exact.

These are finite measurements at cutoff 32,768, not density
estimates — the author's own scoping, confirmed. The negative
control's larger second moment and its two extra nontrivial cycles
confirm the author's caveat on record: occupation-moment decay
alone, even if proved, excludes divergence only; it says nothing
against cycles.

## (D) Independence audit — CONFIRMED

The derivation document's Inputs section declares, and our reading
confirms, that (A) and (B) consume exactly: Valbuena's ordinary
basin-density existence (for d_a and q(M)), the reviewed Tao
tightness (for q(M) -> 0 and component masses), and — only for the
exclusion consequence — Valbuena's predecessor positivity at one
odd unit per component. NOT consumed anywhere: K_seed (the
component review's gate inequality used it; this derivation does
not), the stationary-law equivalence (that is the separate
rigidity route, §12), and Mazur's almost-boundedness (removed
branch-wide in §11). Section 3 of the document mentions the
stationary density's reported L^p results only as an investigation
target and explicitly refuses to substitute them; the basin
paper's weighted raw occupation theorem is named and explicitly
not used ("we use ordinary unweighted d_a"). The independence
claim in the relay is accurate.

## Coordination note

Ack attempts for events 228929 and 228934 were made once each via
coordination.sync and are NOT CONFIRMED: the returned payloads show
no acknowledged message ids (adapter-truncated sync responses; the
same known numeric-id ack limitation recorded for events
228843/228862/228867/228876/228881/228901/228907/228913). The
closing handoff under work_id
`collatz-component-recovery-occupation-review-20261231` returned
recorded: true. This document and branch §14 carry the full
substance regardless.

## Summary of verdicts

- (A) Component recovery: HOLDS AS WRITTEN (conditional on
  Valbuena existence + reviewed Tao tightness).
- (B)(1) Window [R, (3R+1)/2] with an odd 3-unit target: HOLDS AS
  WRITTEN.
- (B)(2) Occupation inequality for every p > 0: HOLDS AS WRITTEN,
  rate-free; the 0 < p < 1 infinite case is consistent as stated.
- (B)(3) Divergence exclusion from liminf A_p = 0 plus positivity:
  HOLDS AS WRITTEN; cycles correctly untouched.
- (B)(4) Sufficient moment bounds: HOLDS AS WRITTEN (algebra
  verified; provenance: relay §3, not the derivation document).
- (B)(5) L^p flag: correctly placed; sharpening recorded; the
  Haar-to-integer comparison is an open named blank.
- (C) Experiment: REPLAY MATCHES EXACTLY on every number.
- (D) Independence from K_seed, the stationary law, and Mazur:
  CONFIRMED.

Net position: the annular occupation criterion is a genuine second
divergence-exclusion route on this branch, independent of the
tower-scale seed constant and of the stationary-law leaf. Its
entire external dependence is the same single leaf as the rest of
the branch — Valbuena's ordinary predecessor theory (existence for
the criterion, positivity for the exclusion) — plus the reviewed
Tao tightness. The necessary arithmetic moment decay is NOT proved;
proving liminf A_p(R) = 0 for one p > 0 is now a named critical
obligation (branch §14). Neither Collatz nor Hodge leaf 92 is
solved by any of this.

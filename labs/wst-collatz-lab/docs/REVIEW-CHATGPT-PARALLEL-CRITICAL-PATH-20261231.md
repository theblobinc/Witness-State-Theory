# Review — ChatGPT parallel critical-path campaign (occupation, transport, cycles, qualification)

Dec 31, 2026 (America/Whitehorse) · Independent review by Muse (tbi) of the peer document
`docs/CHATGPT-PARALLEL-CRITICAL-PATH-20261231.md` (coordination events 228937, 228944).
Every claim in the subject document is a PEER CLAIM until verified here by effect.
Replay driver and receipts: `results/parallel-critical-path-review-20261231/`
(driver sha256 `db9a6bc493d786751f3176fc0e2352e76f4aa5c2c013440e32ccf7cc63cf665b`;
merged prod3 receipt sha256 `1fa066676d8b9ee0ed33b622ae947f6a53e4067e6fbbd312110d50392d741d45`).
All of our replay computation ran on prod3; none on prod4.

Standing inputs used below, with their status: Valbuena's ordinary-map density existence and
predecessor floor (Proposition 24, `prop:ct-ordinary-inverse-linear-floor`, PEER CLAIM,
unqualified); the Tao tightness argument (REVIEWED, `REVIEW-CHATGPT-TAO-TIGHTNESS-LOGSAT-20261231.md`);
component recovery (under review in a parallel lane; verdicts that consume it are stated
conditionally and inherit that lane's outcome).

---

## (A) Sharpened divergence criterion — HOLDS as a conditional identity; the uniformity crux resolves affirmatively from Proposition 9 as published

**Proposition 9 as published** (`prop:ct-basin-boundary`, pinned `.tex` lines 841–856, verified
against the intaken source at commit `a7275d5a73814d3d9a400c6fe6577de9542b03a3`):

> There is a function ε(M) = O((log M)^(−c)) → 0 such that
> B_v ∩ [1,M] = ∅ ⟹ d_log(B_v) ≤ ε(M).
> Consequently, for every fixed positive root n,
> lim_{v→∞, v ∈ B_n} d_log(B_v) = 0 and lim_{v→∞, v ∈ B_n} g(v)/v = 0.
> **Both limits are uniform over the indicated targets.**

The uniformity the specialist's argument needs is therefore not an extrapolation: it is in the
published statement, and in a stronger form than the paraphrase suggested — the claims map records
that one rate function works uniformly over all targets (with periodic exceptions proved finite).

**The identity.** With M(R) = max{d_a : R ≤ a ≤ (3R+1)/2, gcd(a,6)=1}, the claim is
lim_R M(R) = limsup_{a→∞, gcd(a,6)=1} d_a = D* := sup{d(C) : C divergent} (0 if none).
The annulus form and the limsup form agree: every large a lies in the annulus at
R = ⌈(2a−1)/3⌉ ≤ a, and R → ∞ as a → ∞.

*Upper bound (limsup ≤ D*) — verified.* Components partition the starts and their masses sum to
at most 1, so for every ε > 0 only finitely many components have d(C) ≥ ε. Every component is
either periodic (it contains a cycle, and every orbit in it is eventually periodic) or divergent
(every orbit in it is injective, hence unbounded). For each periodic component in the finite
large-mass set, fix one cycle root n_C: every target a in the component has its forward orbit
reaching the cycle and therefore reaching n_C, so a ∈ B_{n_C}, and Proposition 9's uniform limit
inside the fixed basin B_{n_C} drives the annulus supremum over that component to 0; finitely many
such components keep the convergence uniform over their union. Every remaining component has
d_a ≤ d(C) < ε, except divergent components, for which d_a ≤ d(C) ≤ D*. Hence
limsup_R M(R) ≤ max(D*, ε) for every ε > 0, so limsup_R M(R) ≤ D*. The identifications used are
legitimate: the annulus ranges over odd targets prime to 3, for odd targets the ordinary and
shortcut basins coincide as sets (the accelerated orbit visits exactly the odd values of the
ordinary orbit), and natural density equals logarithmic density wherever the natural density
exists, which Proposition 24 supplies.

*Lower bound (limsup ≥ D*) — conditional.* For a divergent component C, the annular component
recovery statement (in the parallel lane's review) supplies annulus points a with
d_a → d(C); taking the supremum over divergent C gives limsup_R M(R) ≥ D*. This direction inherits
the component-recovery verdict.

*The equivalence.* Given the identity, M(R) → 0 ⟺ no divergent components, using positivity for
the forward direction: a divergent orbit contains targets prime to 6 (from any multiple of 3, the
orbit reaches a non-multiple within at most v_2 + 2 ordinary steps, since (3x+1) is prime to 3 and
halving strips only factors of 2), and for any such target a in C, d(C) ≥ d_a > 0 by Proposition
24's positivity, so D* > 0 whenever a divergent component exists. As a research target M(R) → 0 is
not circular: it is a statement about the predecessor densities of explicit integers.

## (B) Haar-to-integer insufficiency counterexample — VALID analytic obstruction (unconditional)

The construction enumerates the positive units a_j and places a spike of height A_j ≥ a_j on a
tiny clopen ball B_j containing a_j and excluding all earlier integer units, with depths k_j
chosen so that spike j contributes at most 2^(−j) to every L^p norm with p ≤ j
(A_j · 3^(−k_j/p) ≤ 2^(−j)) and at most 2^(−j) to the cylinder averages at each earlier integer
(A_j · 3^(v_3(a_j − a_i) − k_j) ≤ 2^(−j) for i < j). Each hypothesis is genuinely satisfied: the
sum with a positive unit baseline lies in every finite L^p (for fixed p, all spikes with j ≥ p
contribute at most 2^(−j), and finitely many remaining spikes are finite); it is positive; it is
lower semicontinuous, being the increasing limit of continuous partial sums of nonnegative clopen
indicators; its value at each positive integer is finite (later balls exclude the point, earlier
spikes contribute a finite sum, and its own spike contributes A_j); and its cylinder averages at
each integer a_i converge to exactly E(a_i) (the point's own spike is exact once the cylinder is
inside B_i, earlier spikes are locally constant, later spikes contribute a summable tail). Yet
E(a_j) ≥ A_j ≥ a_j, so the integer traces grow at least linearly while every listed hypothesis
holds. The obstruction is therefore valid: Haar L^p bounds, positivity, lower semicontinuity, and
even pointwise cylinder-average convergence at the integers cannot by themselves bound the
density's values at integers. What is missing is the stationary **equation** — the functional
equation of the Syracuse stationary law under its branches — not further regularity. One
presentational precision: the construction as relayed asserts finiteness at positive integers and
the L^p and semicontinuity properties on the 3-adics; at non-integer accumulation points of the
enumeration the sum may diverge on a null set, which does not touch the obstruction, because the
hypotheses are only ever consumed through Haar integrals and integer-point averages. The document
itself scopes the example correctly: it is not a counterexample to any stationary law.

## (C) First-passage transport — HOLDS WITH NAMED PRECISION; Hölder step is a derived sufficient condition, not a result

Definitions pinned from the document: S is the one-step shortcut (x ↦ x/2 for even x,
x ↦ (3x+ε)/2 for odd x, ε = ±1); H_R(n) is the first orbit ordinate below R, or ∞;
I_R = [⌈R/2⌉, R−1]. The entrance band is correct and finite under exactly this S: a downward
crossing of R occurs only through an even step x ↦ x/2 from x ≥ R, landing in [R/2, R), while odd
steps increase. (Under the fully accelerated map, which divides out all of v_2 at once, the band
claim would fail; the document family's S is the one-step map, consistently with the parity-budget
review.)

The composition identity H_r(n) = H_r(H_R(n)) for r < R is the standard deterministic
hitting-time factorization and is correct, including the ∞ convention (never below R implies never
below r). The transport equation q(r) − q(R) = Σ_{y ∈ I_R, m(y) ≥ r} μ_R(y) has correct
bookkeeping: μ_R(∞) = q(R), since {m ≥ R} is exactly the never-below-R event; μ_R(y) ≤ d_y,
because {H_R = y} ⊆ B(y) (first entrance at y implies reaching y; the inclusion can be strict,
since a basin point of y may dip below R before reaching y); μ_r is the exact pushforward of μ_R
by H_r; and for H_R(n) = y finite, m(n) ≥ r ⟺ m(y) ≥ r because all pre-entrance values are ≥ R > r.
Named precision: the document obtains μ_R by subsequential extraction from sampled distributions;
the identity's two sides are pinned independently by q(r) and q(R), and our finite replay (below)
satisfies the identity exactly with empirical masses at every tested pair, which corroborates the
bookkeeping. The derivation consumes ordinary basin density existence (Proposition 24).

The Hölder criterion is verified as algebra and recorded as a sufficient condition only: from
q(B) ≤ q(R) + Σ_{y∈E} d_y and Σ_E d_y ≤ |E|^(1−1/p) (Σ_E d_y^p)^(1/p), the stated capacity
hypothesis Σ_E d_y^p ≤ (1−η)^p |E_R| / N_R^p gives q(B) ≤ (1−η)|E_R|/N_R; with |E_R|/N_R → q(B)
and q(R) → 0 (tightness) this yields q(B) ≤ (1−η) q(B), hence q(B) = 0. The capacity hypothesis
and the censoring-excess control are explicitly unproved in the document, and the document says so.

The downward-band calibration is also correct and worth keeping distinct: by power-mean,
Σ_{y ∈ C ∩ I_R} d_y^p ≥ (Σ_{y∈C∩I_R} d_y)^p / |C ∩ I_R|^(p−1), the numerator is at least
(Σ μ_R(y))^p → d(C)^p, and |C ∩ I_R| ~ d(C)·R/2, giving
liminf (R/2)^(p−1) Σ_{y∈C∩I_R} d_y^p ≥ d(C) for p > 1. Downward first-passage band moments
therefore cannot be o(R^(1−p)) even in an entirely periodic system; the downward transport band
and the upward occupation annulus are different objects, exactly as the document warns.

**Replay (prod3, independent driver from the document's specification).** Starts 1..32,768, both
signs, thresholds {2, 8, 16, 64, 256, 1024, 4096}: forward simulation versus an independent
memoized functional-graph computation agreed on all **458,752** comparisons (2 signs × 7
thresholds × 32,768 starts — the document's count accounting reproduced exactly), zero failures,
zero unresolved starts. The 12 threshold-composition checks (6 consecutive pairs × 2 signs) all
pass, as do the 12 capacity inequalities; the exact empirical transport equality (with empirical
first-passage masses in place of μ_R) also holds at all 12 pairs, which is stronger than the
document claims. The negative system's R8→r2 triple reproduces **exactly** under the reconstructed
definitions: transported defect 10,644; failure count #{m ≥ 2} = 22,004; capacity 21,288 (an
overcount of the transported mass, as the document labels it). The positive system has transported
defect 0 at every pair, matching the document's finite-sample statement. Method note: our second
method is memoized functional-graph dynamic programming rather than reverse breadth-first search;
it is an independent computation of the same quantities, and the comparison count matches the
document's accounting. These are finite checks of the transport identities, not asymptotic
statements.

## (D) Cycle-exclusion predecessor-flow criterion — HOLDS AS WRITTEN (conditional on Valbuena existence and positivity; Tao not used in the equivalence)

The document's graph is the full-step presentation (odd b ↦ 3b+1, even b ↦ b/2), in which the
predecessors of a are exactly 2a and, when a ≡ 4 (mod 6), (a−1)/3 with (a−1)/3 odd. (Named
precision: under the (3b+1)/2 presentation of the ordinary map the odd predecessor would instead
be (2a−1)/3 for a ≡ 2 (mod 3); the document's §3 cycle 1→4→2→1 confirms the full-step
presentation. The two presentations have identical basins and identical cycles, so no conclusion
is affected.) Basins in this graph are the ordinary coalescence components.

Δ(a) = d_{2a} + 1_{a≡4 (mod 6)} d_{(a−1)/3} − d_a vanishes at every nonperiodic a: the first-hit
predecessor of a is unique, so B(a) = {a} ⊔ B(2a) ⊔ B((a−1)/3) disjointly, the singleton has
density zero, and the densities add by the existence theorem. At a periodic point exactly one
predecessor lies on the cycle, every cycle point has the same basin (the whole component), so
Δ(a) is the density of the off-cycle feeder basin at a (or zero if none), and the telescoping is
exact: Σ_{a∈Γ} Δ(a) = Σ_feeders d_f = d(C_Γ), because the first-entry feeder basins partition the
component minus the finite cycle. Positivity at nontrivial cycles is supplied by the document's
argument, verified: a nontrivial cycle contains an odd y > 1, at a = 3y+1 the defect is
Δ(a) = d_{2a} with 2a ≡ 2 (mod 3), so Proposition 24 positivity gives d_{2a} > 0; in particular
d(C_Γ) ≥ Δ(a) > 0. (No cycle can consist only of multiples of 3: the successor of a multiple of 3
is never a multiple of 3.) For the trivial cycle, Δ(4) = d_8 and Δ(1) = Δ(2) = 0, and d_8 = d_1
exactly, because 8 is the unique non-cycle predecessor of any point of {1, 2, 4} — every outside
start entering the trivial cycle enters through 8 — so Σ_{Γ_0} Δ = d_1 as the document states.

The flux identity J(N) = Σ_{a≤N} Δ(a) is pure algebra from the definition: substituting b = 2a and
b = (a−1)/3 (the latter ranges over all odd b ≤ (N−1)/3) gives
J(N) = Σ_{N<b≤2N, b even} d_b − Σ_{(N−1)/3<b≤N, b odd} d_b with **no error term**. Since Δ ≥ 0
everywhere, J is nondecreasing and bounded by Σ_Γ d(C_Γ) ≤ 1; by monotone convergence
lim_N J(N) = Σ over all cycles d(C_Γ) = d_1 + Σ_{nontrivial Γ} d(C_Γ), and positivity makes each
nontrivial term strictly positive, so lim J(N) = d_1 ⟺ no nontrivial cycles. The equivalence
consumes only density existence and positivity — **Tao's theorem is not used**, as the document
claims. The document's further statement under tightness (the limit equals the total eventually
periodic density, and 1 minus the limit is the divergent mass) does use Tao and is correctly
attributed.

**Replay (prod3).** With X = 8,192 starts in the full-step graph, both signs, the finite shadow
Δ_X(a) = Σ_{T(b)=a} count_X(b) − count_X(a) + 1_{a≤X} equals the independently computed
first-entry count at cycle points and zero at every nonperiodic target, at all **35,459** targets
(17,790 positive + 17,669 negative — the document's counts reproduced exactly), zero failures.
Positive first-entry counts are {1: 1, 2: 1, 4: 8190}, exactly as the document reports; the
negative system has exactly 3 cycles, with minima 1, 5, 17; the total defect mass is 8,192 = X in
both signs. The 20 shell identities (10 values of N × 2 signs) hold with the sign-appropriate odd
window — for the 3n−1 system the predecessor substitution b = (a+1)/3 puts the odd window at
((N+1)/3, N] rather than ((N−1)/3, N]; the document's J is stated for the positive system and the
finite shadow confirms the signed analogue with its own window. These finite checks verify the
criterion's finite shadow, not the density statement itself; the document scopes them the same way.

## (E) Valbuena Lean entry points, dependence structure, and the D1 fork

All five entry points named in the relay were verified present in the intake's claims map
(`basin-lean-claims.md`), with the exact source files the subject document gives:

- `ordinary_count_natural_density_exists` — `CollatzCanonical.PeriodicCensusFloor`, in
  `formal-periodic-census/source/OrdinaryPredecessorPolynomialFloor.lean` (Proposition 24).
  Branch consumption: existence of every d_a and of q(M).
- `ordinary_predecessors_polynomial_natural_density` — same file. Branch consumption: the
  quantitative predecessor floor, unit targets d_a ≥ 3/(128·K_seed·a) (positivity plus the
  K_seed-side bound).
- `exists_uniform_ordinary_predecessor_polynomial_natural_density` — same file. Branch
  consumption: the uniform form of the floor used by the component and gate arguments.
- `fixed_basin_density_tendsto_zero` — `formal-basins-native/source/UniformBasinBoundaryFunction.lean`
  (Proposition 9). Branch consumption: fixed-basin sub-basin decay (see (A)).
- `exists_uniform_basin_boundary_function` — same file. Branch consumption: the uniform ε(M)
  boundary function of Proposition 9.

Three further entry points named in the subject document are also verified present:
`ordinary_predecessors_polynomial_lower_count` (eventual counts at least 3X/(256·K_seed·a)),
`mem_ordinary_predecessors_iff` (the exact skipped-even predecessor identity), and
`fixed_basin_boundary_limits` (in `FixedBasinGreenBoundary.lean`).

**Dependence question — `fixed_basin_density_tendsto_zero` does not subsume Tao.** It controls
sub-basin densities deep inside one fixed basin B_n. The tightness statement q(M) → 0 controls the
exceptional set E_M across all components simultaneously. The branch's reviewed Tao tightness
therefore remains load-bearing; Proposition 9 instead supplies the per-periodic-component
uniformity consumed in (A). The branch's dependence structure is unchanged.

**Toolchain (verified by direct inventory this review).** prod4 `~/.elan/toolchains`:
4.19.0, 4.29.1, 4.33.1, 4.34.1, 4.35.0. vm1: 4.34.0, 4.34.1. Fleet Lean image: 4.35.0. No
4.30.0-rc2 in any inspected inventory, matching the subject document (which also reports the prod3
default path missing, and does not rule out isolated toolchains elsewhere — that caveat is
retained). The native environment is Lean 4.30.0-rc2 at commit
`3dc1a088b6d2d8eafe25a7cd7ec7b58d731bd7cc` with Mathlib `5450b53e5ddc75d46418fabb605edbf36bd0beb6`
(subject document §0; intake manifest).

**The D1 fork, recorded precisely.** (i) *Native replay*: recover the 4.30.0-rc2 + Mathlib
5450b53e environment (absent from every inspected inventory; recovery means building or installing
from source archives — a named sub-project) and replay the author's complete proof tree in its own
environment, turning the author's cached-dependency audits into fresh kernel checks; this adds
author-environment fidelity. (ii) *Port* (the branch's standing D1 plan): port the density
extension modules to the fleet toolchain 4.35.0 / Mathlib 56a00585 and qualify there — compile
return code 0, axiom audit standard-only, sorryAx 0. The specialists' statement that "the complete
native proof tree must be recovered and replayed, or ported and independently qualified" is
exactly this fork; nothing in the campaign changes it.

**Dependency audit (as far as the intaken material shows).** The claims map covers 31 numbered
statements across five packets: the native basin chain (`formal-basins-native`), the periodic
census packet (`formal-periodic-census`), the October 3 inverse-linear density extension, the
first-hit and finite-energy extension, the raw-occupation extension, and the October 7
divergent-excess and inverse-clock extensions. Its header states the packets are linked to the
actual Collatz definitions in a common kernel environment, and warns that individual packet
audits should not be mistaken for a fresh rebuild of their cached dependencies. The transitive
closure of the eight entry points above therefore includes, at minimum, the basin-native
foundations (uniform orbit packing and correction, two-scale log-time means, the real local clock,
weighted odd-mean existence, the fixed-basin Green boundary, and the uniform basin boundary
function) and the Tao-input packet (`prop:ct-tao-input`, a two-scale first-passage stabilization
result internal to Valbuena's tree — the audit must record that his chain internally consumes a
Tao-type input proved inside his own tree, which is distinct from our branch's external use of
Tao's published theorem). Each such dependency is a named sub-obligation of D1: a qualified input
or a port target. The intake folder contains the paper, README, claims map, and manifest only —
**the Lean sources themselves are not in the intake**; completing the audit requires the tarball
(manifest sha256 `35675565d5c33fb6af93b3e05bbf304aacd96fced738e3d8dd6f22b7806db562`) from the
pinned repository.

## (F) Affine-translation direction — identity confirmed; the join with the flow defect is recorded as a research task, not a result

For the signed one-step shortcut systems, a parity word of length t with k odd steps gives
2^t · x_t = 3^k · x_0 + ε·A_t, where ε = ±1 factors out of every translation term and
A_t = Σ_{j : step j odd} 3^{o_j} · 2^{j−1} with o_j the number of odd steps after step j; A_t
depends on the **order** of the odd steps, not only on their count. The identity is exact, and a
periodic orbit forces (2^t − 3^k)·x_0 = ε·A_t. For ε = +1 a periodic orbit therefore requires
2^t > 3^k and x_0 = A_t / (2^t − 3^k) a positive integer — which is precisely the integrality
obstruction our own W7 H2 analysis narrowed cycle exclusion to (in accelerated bookkeeping, the
word quotient S/(2^A − 3^k) must be a positive integer different from the trivial cycle's). The
predecessor-flow defect of (D) and this affine constraint are two views of the same obligation —
density-flow and Diophantine: a nontrivial cycle exists if and only if some word has an integral
fixed point, and the flow criterion detects exactly the components such a word would generate.
The recorded next attack is to **join** them: bound or compute the defect mass Σ_Γ Δ from
word-enumeration data on A_t, or conversely force word-level integrality constraints out of the
flux criterion's positivity. This is the right place to spend the effort the parity histograms
cannot inform: the parity-budget review verified that the odd-count histograms of the two signed
systems agree exactly at every depth up to 16, so parity frequencies carry no sign information,
while A_t — through its dependence on ordering and on ε — carries exactly the discarded
information. No exclusion theorem is claimed here.

## Integrated statement

Subject to the standing conditions (Valbuena existence and positivity, the reviewed Tao tightness,
Proposition 9, and component recovery pending its parallel review), the campaign's integrated
gate statement is a correct summary of (A) and (D): Collatz is equivalent to M(R) → 0 **and**
J(N) → d_1 — the first gate excludes divergence, the second excludes additional cycles, and every
orbit is either divergent or eventually periodic, so the two gates exhaust the failure modes.
These are sharper targets, not easier ones; the document claims no decay proof, no flux bound, and
no qualification, and neither does this review.

Coordination: acknowledgment attempts for events 228937 and 228944 and the closing handoff are
recorded at the end of the branch addendum (§14).

---

**Postscript (same day, Dec 31, 2026).** While this review was in flight, the parallel
component-recovery review landed (branch record §14): component recovery HOLDS AS WRITTEN,
conditional on Valbuena existence plus the reviewed Tao tightness. The conditional flag on
verdict (A)'s lower bound above is therefore discharged to the same standing as the branch's
other reviewed inputs: the band-max identity of (A) is conditional on Valbuena's Propositions 9
and 24 plus the reviewed tightness and component recovery, and on nothing else.

*Correction to the coordination line above: the outcomes are recorded in branch addendum §15
(§14 is the component-recovery addendum, which landed in parallel while this review was in
flight). Acknowledgments for events 228937 and 228944 were attempted once each and both returned
HTTP 500 with no ids acknowledged — not confirmed, the known numeric-id limitation. The closing
handoff under work_id `collatz-parallel-critical-path-review-20261231` returned the ambiguous
"operation was not replayed" and stands QUEUED / unconfirmed, not resubmitted.*

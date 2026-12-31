# Haar-to-integer trace comparison — attack on the sharpened blank (Dec 31, 2026)

Work identity: `collatz-haar-integer-trace-20261231`. Lane: Muse
(main-chat subagent), Dec 31, 2026. All Valbuena inputs below are
UNREFEREED PEER CLAIMS; the derivation attempts, the refutation, and
the finite checks are ours. Nothing here is a proof of any infinite
statement; finite checks are labelled finite shadows throughout.

Sources read in full or in the relevant sections: branch record
`docs/DENSITY-ROUTE-BRANCH-20261231.md` (§14 blank, §15 gates, §24
sharpening), `docs/REVIEW-CHATGPT-COMPONENT-RECOVERY-OCCUPATION-20261231.md`
(§§B, D), `docs/REVIEW-CHATGPT-PARALLEL-CRITICAL-PATH-20261231.md`
(§B, the insufficiency counterexample),
`docs/REVIEW-VALBUENA-TWO-PAPERS-20261231.md` (Paper Q, Q1–Q5 and
branch-supply), `docs/LTS-VALBUENA-STATIONARY-LAW-INTAKE-20261231.md`
(Theorem 1 and its corollaries), `docs/LTS-VALBUENA-BASIN-DENSITY-INTAKE-20261231.md`
(the trace floor).

## 1. The blank, restated precisely post-sharpening

Objects. λ is Haar probability on Z_3; μ is the Syracuse stationary
law; ρ is its density (μ = ρλ). ρ_k(x) = 3^k μ(x + 3^k Z_3) is the
level-k cylinder density; for an integer n, ρ_k(n) is the average of
ρ over the cylinder n + 3^k Z_3. The envelope paper (peer claim)
constructs a lower-semicontinuous representative E of ρ with
E(n) = g(n) at every positive integer, where g is the basin paper's
weighted trace, g(N) = δ · G_N · N · D_N with δ = (1/2)·log(4/3),
G_N the cycle factor, and D_N the weighted first-hit density. The
branch's occupation criterion (reviewed, §14) sums the UNWEIGHTED
ordinary-map basin densities: A_p(R) = Σ_{a ∈ W_R} d_a^p over the
window W_R = {odd a ∈ [R, (3R+1)/2], 3 ∤ a}, and divergence is
excluded if liminf A_p(R) = 0 for one p > 0. The reviewed sufficient
form is Σ_{a ∈ W_R} (a·d_a)^p = o(R^p) for one p > 1.

Paper Q (peer claim, reviewed Dec 31) fixes the Haar side exactly:
ρ ∈ L^p(λ) for every 1 ≤ p < 2 with sup_k ‖ρ_k‖_p < ∞, and
ρ ∉ L^2(λ), the exclusion proved from the stationary equation
ρ = a + b, a(x) = ½ρ(2x), b(x) = (3/2)(Lρ)(x). E = ρ a.e.,
conditional on the envelope paper's identification of E as a
density of μ.

**The blank, exact form.** The branch needs an inequality of the
following shape, for some p ∈ (1, 2):

  (CMP)  Σ_{a ∈ W_R} (a·d_a)^p  ≤  Φ_R(ρ) + o(R^p),

where Φ_R is a functional of the Haar-side density that the known
estimates control at the scale o(R^p) — e.g. Φ_R = C·Σ_{a ∈ W_R}
ρ_{k(R)}(a)^p with 3^{k(R)} = O(R), which §3 shows is O(R), hence
o(R^p). No ingredient currently available bounds the left side by
anything on the Haar side. Two distinct gaps compose the blank:

  (GAP-A, arithmetic) d_a (unweighted basin density) vs D_a
  (weighted first-hit density) and G_a (cycle factor): the trace
  sees g(a) = δ·G_a·a·D_a; the criterion sums d_a. No comparison
  between d_a and G_a·D_a, in either direction useful here, exists
  in the branch. (The known floors point the wrong way: the basin
  paper's companion floor gives g(N) ≥ 3δ/(128·K_seed·P_0) > 0 and
  d_a ≥ 3/(128·K_seed·a), both lower bounds — peer claims.)

  (GAP-B, analytic) g(a) = E(a) is a pointwise value of a chosen
  representative at a Haar-null point. The Haar-side data (the a.e.
  class of ρ, its L^p norms, the stationary equation read a.e.)
  do not determine it — §2.1. The only bridge in the literature of
  this branch is the envelope construction itself,
  E(x) = sup_k inf{g(n) : n ≥ 1, n ≡ x mod 3^k}, together with its
  corollary that the Cesàro means of ρ_k(n) converge to g(n)
  (peer claim) — Cesàro, per-integer, with no rate and no
  uniformity in n.

Which branch step consumes (CMP): the occupation A_p sums, via the
sufficient form Σ (a·d_a)^p = o(R^p), p ∈ (1, 2) — note the p-range
of the sufficient form and Paper Q's subcritical range now match
exactly, which is what the sharpening bought. The band-max target
M(R) → 0 does NOT consume this blank: it is a statement about d_a
directly (§15 (A), reviewed) and needs neither the stationary law
nor any Haar input. The cycle-flux gate J(N) → d_1 likewise does
not consume it.

## 2. The derivation attempt, and where it breaks

### 2.1 Refutation of the naive form (representative obstruction)

Proposed form P0: "the stationary equation (a.e.) plus ρ ∈ L^p,
p < 2, yields a bound on the density's values at integers."

P0 is REFUTED, by a general argument, not by the spike alone: the
stationary equation as an identity in L^p, every L^p norm, and
every cylinder integral are invariants of the a.e. equivalence
class of ρ. The integers are a Haar-null set. Redefining ρ on the
integers (or on any null set) changes none of those data and
changes the "values at integers" arbitrarily. Hence no argument
whose hypotheses are exactly {stationary equation a.e., L^p
control} can conclude any bound on pointwise integer values of ρ.
The integer trace g(n) is not ρ(n): it is defined arithmetically
and reaches E only through the envelope theorem (peer claim).
Any valid comparison must therefore route through the envelope
representative — i.e. through the arithmetic definition of g —
and not through ρ pointwise. This is the precise sense in which
"the stationary equation must be used" is necessary but not
sufficient: the equation lives on the Haar side of the bridge;
the trace lives on the arithmetic side; the envelope construction
is the bridge, and it is a peer claim with Cesàro-only convergence.

### 2.2 Does the stationary equation rule out the reviewed spike?

YES — and the excluding step is exactly Paper Q's Q4 step. The
reviewed spike σ (§B of the parallel-path review) lies in L^p for
EVERY finite p, in particular σ ∈ L^2, is positive, lower
semicontinuous, and has pointwise cylinder-average convergence at
every positive integer with σ(a_j) ≥ a_j. Suppose σ satisfied the
stationary equation a.e., σ = a_σ + b_σ with the same branch
operators. Q4's argument applies verbatim to any L^2 solution:
∫ a_σ² = ¼∫σ² and ∫ b_σ² = ¾∫σ² (change of variables; doubling is
a Haar-preserving bijection of Z_3 and preserves the support,
and L is the lift branch), while the support-overlap lemma gives
∫ a_σ b_σ > 0 (σ > 0 on the units, a set invariant under doubling
and met by the lift branch). Squaring σ = a_σ + b_σ then forces
∫ a_σ b_σ = 0 — contradiction. So the spike is NOT a stationary
density: the equation excludes it at the squaring step, through
the same overlap integral that proves ρ ∉ L^2.

Two honest limits on this exclusion. (i) It is an L^2 argument:
it shows no stationary density lies in L^2; it gives no
subcritical (p < 2) pointwise or trace information, and the
branch's sums live exactly at subcritical p. (ii) The actual
stationary representative E is itself unbounded — infinite on a
dense Haar-null G_delta (envelope paper, peer claim) — so
"stationarity excludes blow-up" is false at the pointwise level;
what it excludes is L^2-integrable blow-up profiles of spike
type. The integers are protected not by the equation but by the
arithmetic definition E(n) = g(n), whose finiteness at each n is
the envelope theorem's content.

### 2.3 The cylinder-average route, pushed to its breaking point

The natural candidate: bound Σ_{a ∈ W_R} (a·d_a)^p by cylinder
data. The Haar-side numerology is favourable (§3): for every
fixed p < 2, Σ_{v mod 3^k} ρ_k(v)^p = 3^k ‖ρ_k‖_p^p ≤ C_p·3^k
uniformly in k, so with 3^k ≍ R the window sub-sum is O(R) =
o(R^p). IF a pointwise comparison a·d_a ≤ C·ρ_{k(a)}(a) (or the
same with g(a) in place of ρ_k(a)) held, (CMP) would follow. The
derivation breaks at three successive steps, each named:

  (B1) No pointwise comparison exists or is derivable from the
  equation: ρ_k(a) is the μ-mass of a 3-adic cylinder; a·d_a is an
  archimedean basin quantity. The stationary equation relates
  ρ_{k+1} to ρ_k (the finite-level recursion, exact — §3), i.e.
  it propagates cylinder data across 3-adic scales at the SAME
  point; it says nothing relating cylinder data at a to the
  basin of a. By §2.1, no a.e. argument can supply the missing
  pointwise link.

  (B2) Even with g in place of ρ_k, the transfer g(a) ↔ ρ_k(a)
  is Cesàro-only and non-uniform (GAP-B). The window sum needs
  simultaneous control at ~R/3 integers; a per-integer Cesàro
  limit with no rate admits, for each k, an exceptional set of
  integers covering the whole window. The L^p bound limits the
  3-adic COUNT of bad classes at level k (Markov:
  #{v : ρ_k(v) > T} ≤ 3^k ‖ρ_k‖_2² / T²), but at 3^k ≍ R that
  allowance is a positive proportion of the window for every
  fixed T — it cannot certify the window sum.

  (B3) The arithmetic comparison (GAP-A) is missing
  independently: (CMP) sums d_a; every Haar-adjacent quantity
  involves D_a and G_a through g. Even a perfect analytic
  transfer would land on Σ (a·D_a·G_a)^p-type sums, not on A_p.

### 2.4 The sharpened blank — the exact missing lemmas

The blank is hereby sharpened from "a comparison" to the
conjunction of two named lemmas; (CMP) follows from ML-1 + ML-2
by the numerology of §2.3 (triangle inequality in L^p over the
window, then the global cylinder bound). Both are statements
about peer-claim objects and are themselves unproved.

  ML-1 (arithmetic comparison). There exist p ∈ (1, 2) and
  C_1 < ∞ such that for all R,
      Σ_{a ∈ W_R} (a·d_a)^p ≤ C_1 · Σ_{a ∈ W_R} g(a)^p + o(R^p).
  A pointwise sufficient form: d_a ≤ C·G_a·D_a for all units a
  (then a·d_a ≤ (C/δ)·g(a)). Status: OPEN; no direction of this
  comparison is in the branch. The known floors (g ≥ const > 0,
  a·d_a ≥ 3/(128·K_seed)) are consistent with ML-1 and give it
  no content.

  ML-2 (window-uniform trace approximation). For the same p and
  some k(R) with 3^{k(R)} = O(R),
      Σ_{a ∈ W_R} |g(a) − ρ̄_{k(R)}(a)|^p = o(R^p),
  where ρ̄_k(a) is the Cesàro mean (1/k)Σ_{j≤k} ρ_j(a) — the
  mode of convergence the envelope paper actually supplies.
  Status: OPEN; the envelope corollary gives the per-integer
  limit with no rate and no uniformity, which by (B2) is
  insufficient as stated.

With ML-1 and ML-2, (CMP) follows and the Haar line feeds the
occupation criterion at every p ∈ (1, 2) — and, by Paper Q,
at no p ≥ 2: the subcritical restriction is now a theorem-shaped
boundary of the route, not a technicality. Without ML-1, the
analytic side is irrelevant to A_p; without ML-2, the arithmetic
side cannot be reached from Haar data. Neither lemma is
advanced by the finite checks below; they are consistency and
mechanism checks only.

## 3. Finite checks (exact, prod3 + vm1, byte-identical)

Driver: `results/haar-integer-trace-20261231/haar_checks.py`
(sha256 151916d9…), stdlib Fractions throughout (floats only for
the 3/2 powers), reusing the two-papers review's exact recursion
X =d 2^{−a_1}(1 + 3X′) for the cylinder probabilities p_k,
k ≤ 5. Receipt: `results/haar-integer-trace-20261231/haar-checks-20261231.json`
(sha256 043acef1…), produced independently on prod3
(tbi-production-3) and vm1, outputs byte-identical (sha256sum and
cmp both agree); nothing ran on prod4 beyond light reads.

(F1) Haar-side numerology (consistency of the (CMP) target
scale). N_k = ‖ρ_k‖_2² exact: 5/3, 15/7, 177005/67963,
≈ 3.0686 (k = 4), ≈ 3.5342 (k = 5) — the k ≤ 4 values reproduce
the two-papers review exactly. ‖ρ_k‖_{3/2}^{3/2}: 1.276, 1.423,
1.540, 1.639, 1.725 for k = 1..5 — growing slowly, consistent
with sup_k ‖ρ_k‖_p < ∞ at p = 3/2 with the mass escaping toward
the critical exponent (finite shadow only; N_k's growth is the
shadow of ρ ∉ L^2). Window sums at 3^k = R: Σ_{a ∈ W_R} ρ_k(a)²
is 8.80 (R = 27, 5 terms), 93.34 (R = 81, 14 terms), 118.04
(R = 243, 41 terms) — i.e. Σ/R = 0.33, 1.15, 0.49, all O(R) as
the global bound requires, hence o(R^p) for every p > 1.
Max ρ_k over the window: 1.98, 5.41, 4.72 — no decay, as expected:
the route needs moment sums, not sup control.

(F2) Successive-level window error (the finite shadow of
(B2)/ML-2's difficulty). Σ_{a ∈ W_R} |ρ_k(a) − ρ_{k−1}(a)|² is
5.82 (R = 27), 6.99 (R = 81), 40.29 (R = 243): the level-to-level
movement over the window is NOT small relative to the window's
own ρ² sums (ratios 0.66, 0.075, 0.34), and at fixed integers the
successive differences |ρ_k(n) − ρ_{k−1}(n)| do not decrease
monotonically (e.g. n = 13: 0.571, 0.827, 0.303, 1.122 for
k = 2..5 — the last is the largest; n = 10: 0.143, 0.635, 0.929,
0.348). Cesàro means at k = 5 are still visibly moving
(n = 13: 1.850; n = 10: 1.798). Finite levels only — this does
not disprove convergence; it exhibits, at the levels computable
exactly, the absence of the uniformity ML-2 needs. Also
ρ_k(n) = 0 exactly at every level for 3 | n (n = 3, 9, 21, 27,
45), matching E vanishing on 3Z_3.

(F3) The spike mechanism at finite level (the finite shadow of
§2.1). (a) Mass-preserving redistribution inside one level-4
cylinder: splitting the class v ≡ 1 (mod 27) masses
(0.928, 1.469, 0.580) into (1.488, 0.744, 0.744) leaves ρ_3
literally unchanged, changes the level-4 pointwise values by
O(1) factors, costs Δ‖ρ_4‖_2² = −0.000402 exactly, and breaks
the finite-level stationary recursion at 6 of 81 residues
(unmodified pair: 0 mismatches) — level-k data are blind to
sub-cylinder pointwise changes; the equation detects them only
at their own depth. (b) An 8× pointwise spike at one level-4
class raises Σρ_4^{3/2} by 14.6% and breaks the recursion at 2
residues. Per-spike L^p cost at depth k scales as
3^{−k}·(value)^{p} relative to the global sum — the analytic
reason the reviewed spike can hide at increasing depth, and the
reason the exclusion of §2.2 has to come from the equation's
global overlap integral rather than from any level-wise bound.

## 4. Verdict

Typed outcome: SHARPENED BLANK, with one REFUTATION on record.

- REFUTED: the naive form P0 (stationary equation a.e. + L^p,
  p < 2 ⇒ bounds on integer values of the density) — §2.1; and
  the reviewed spike is excluded from stationarity at Q4's
  squaring/overlap step specifically — §2.2 — so any future
  candidate argument must use the equation AND the envelope
  representative, not the equation alone.
- SHARPENED: the blank is now exactly ML-1 ∧ ML-2 (§2.4), with
  the consuming step identified (occupation A_p via
  Σ (a·d_a)^p = o(R^p), some p ∈ (1, 2)) and the non-consuming
  steps identified (band-max, cycle flux). Paper Q's sharpening
  is absorbed: the route is subcritical-only, and at p ≥ 2 it is
  closed by Q4, not merely unproved.
- No branch theorem changes status. ML-1 and ML-2 are OPEN.
  The D1 qualification of the basin paper (which would qualify
  d_a, D_a, G_a as objects) remains the critical external leaf
  beneath ML-1; ML-2 sits beneath the envelope paper's
  qualification, downstream of D1.

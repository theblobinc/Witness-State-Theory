# Density Route — new Collatz research branch (seeded 2026-12-31)

Branch record, WST Collatz lab. Seeded Dec 31, 2026, ~10:08 AM
America/Whitehorse, from the main chat, adopting the ChatGPT session's
recommendation of the same morning (Hugh's standing rule, Dec 30, 2026:
ChatGPT-session suggestions are adopted as direction automatically;
their factual claims stay peer claims until verified by effect). The
ChatGPT session's coordination post is event 228821 on the Collatz
topic. This branch is an ADDITIONAL line alongside W4 universal descent,
W7 cycle exclusion, and the P1/P2 programmes. It replaces nothing.

## 1. The route's logical structure

Let T be the ordinary Collatz map (T(n) = n/2 for even n, T(n) = 3n + 1
for odd n). Define:

- B(a) = { n >= 1 : T^k(n) = a for some k >= 0 } — the predecessor
  basin of a.
- m(n) = min over k >= 0 of T^k(n) — the minimum attained by n's orbit
  (for an orbit that never reaches 1, the minimum over its whole
  forward orbit).
- S_M = { n >= 1 : m(n) >= M } — starts whose orbits never fall below M.
- q(M) = limsup_{X -> infinity} |S_M cap [1, X)| / X — the upper natural
  density of S_M.

The route rests on two external leaves (Section 2), both peer claims:

(i) Predecessor density: for every a with 3 ∤ a, B(a) has positive
    lower natural density c(a) > 0.
(ii) Almost-boundedness in natural density: for every f -> infinity,
    the set of n whose orbit minimum exceeds f(n) has natural density
    zero. A block-diagonal argument (Section 4) then gives
    q(M) -> 0 as M -> infinity — qualitatively, with NO effective rate.

The proposed contradiction: suppose N is a least counterexample (a
least positive integer whose orbit never reaches 1). Every value on
N's orbit is >= N (a smaller value on the orbit would itself be a
smaller counterexample, and a value reaching 1 would make N reach 1).
N's orbit contains a value a with 3 ∤ a (the orbit reaches an odd
value; if that value is divisible by 3, the next odd step lands on a
number congruent to 1 mod 3). Every n in B(a) lies in S_N: values on
the path from n to a are themselves starts whose orbits pass through
a, hence nonconverging, hence >= N by leastness; values after a lie on
N's orbit, hence >= N. Therefore

    c(a) <= (lower density of B(a)) <= q(N).

A sufficient new research target is to prove the reverse strict
inequality q(N) < c(a) for every prospective least counterexample N
beyond the verified finite range (and some a on its orbit as above).
That would contradict c(a) <= q(N) and establish universal convergence.

## 2. External leaves — provenance (PEER CLAIMS, unrefereed)

Leaf (i): Lech Mazur, "Positive Lower Density of Collatz Predecessors",
ProofAtlas (proofatlas.ai), September 6, 2026, version 1.0. Claim: for
every positive a with 3 ∤ a, P(a)(X) >= c_a X for all X >= X_a, with
c_a > 0; corollary: either every positive integer reaches 1 or the
exceptional set has positive lower natural density. Accompanied by a
Lean 4 formalization; ProofAtlas reports a successful build of its
388-file local import closure and an axiom audit using only the
standard Lean axioms (propext, Classical.choice, Quot.sound). NOT
human peer reviewed; no independent cold rebuild of all dependencies
has been performed by us or, to our knowledge, reported by the source.
Developed with AI assistance (OpenAI GPT models via Codex, ProofAtlas
harness), disclosed by the author.

Explicit constants for leaf (i): Kenny Lau (Axiom Math), "Explicit
Positive Lower Density for the Collatz Conjecture", Hexagon
(hexagonmath.org) 2610.00249, October 14, 2026 — a quantitative
refinement of Mazur's construction giving explicit (X_0(t), c(t)) for
targets t with 3 ∤ t, with an independent Lean formalization produced
with AxiomProver (AxiomMath/CollatzPositiveDensity). Unrefereed
repository. The explicit constants are astronomically weak: the
density is a tower-type fraction (of order 1 / 2^(2^87640)-scale in
the reported form) and the cutoff X_0 a tower of exponentials.

Leaf (ii): Lech Mazur, "Natural-Density Almost-Bounded Collatz Orbits
in Logarithmic Time", ProofAtlas, September 2026 (companion to the
same author's "Explicit Positive-Density Collatz Convergence in
Logarithmic Time", September 5/6, 2026, version 2.1, which gives an
explicit positive fraction of starts reaching 1 within (523/50) ln n
ordinary steps). Leaf (ii) strengthens Terence Tao's 2019 result
("Almost all orbits of the Collatz map attain almost bounded values",
Forum Math. Pi) from logarithmic density to natural density. Same
status: formalization-backed per the source, unrefereed, AI-assisted,
not independently rebuilt by us.

Underlying published anchor: Tao 2019 (refereed) is logarithmic
density; Krasikov–Lagarias 2003 gives the sublinear count X^0.84.
Neither published result by itself supplies leaf (i) or the
natural-density form of leaf (ii).

A parallel intake lane (separate work item, main-chat directed
Dec 31, 2026) is landing these papers in the WCAS corpus with
provenance, verifying the elementary per-depth weight identity in our
word formalism, and checking the LeftToSolve desk's R3 density route
(lukmon15) against these statements. This branch does not duplicate
that lane; it references it as a sibling work item.

## 3. THE CRUX

Neither external result supplies the comparison q(N) < c(a), and the
comparison is exactly where a sign-sensitive argument must enter. For
the 3x − 1 map, both density inputs remain plausible — inverse-basin
weights and almost-boundedness are statements about the counting
structure of inverse trees, which the two maps share — while
universal convergence for 3x − 1 is FALSE (it has three known cycles
and, empirically, three positive-density basins). Any estimate
sign-blind between 3x + 1 and 3x − 1 that proved q(N) < c(a) for
3x + 1 would, applied to 3x − 1, prove a false statement; therefore no
such estimate exists, and the missing ingredient is necessarily an
argument that uses something true of +1 and false of −1. On top of
that, the known constants are astronomically weak on both sides:
Lau's c(a) is a tower-type fraction with a tower-type cutoff, and
q(M) -> 0 comes with no effective rate at all, so there is currently
nothing quantitative to compare. This branch is therefore a research
direction, not a near-term discharge: its work is to manufacture the
two missing quantitative ingredients (an effective upper bound for
q(M), and usable lower bounds c(a)) and to find where sign-sensitivity
can enter their comparison.

## 4. Audit of the route's logic as stated (Dec 31, 2026)

- The step c(a) <= q(N): SOUND. Proof sketched in Section 1 (leastness
  propagates along basin paths in both directions). It uses only
  leaf (i) and the definition of a least counterexample.
- The step "almost-boundedness implies q(M) -> 0 by a diagonal
  argument": SOUND, but only under leaf (ii) in its strong form —
  natural density, for every f -> infinity, with the exceptional set's
  counting fraction tending to zero. The block diagonal: if
  q(M) >= delta > 0 for all M, choose blocks (X_{k-1}, X_k] growing
  fast enough that S_k occupies >= (delta/2) of [1, X_k] with
  X_{k-1} <= (delta/4) X_k, and set f = k − 1 on block k; then
  { n : m(n) > f(n) } has upper density >= delta/4, contradicting
  leaf (ii). PROVENANCE PRECISION (the one tightening this audit
  adds): the diagonal does NOT go through from Tao 2019 alone, whose
  almost-boundedness is in logarithmic density with a weaker
  threshold form. The route's q(M) -> 0 therefore rests on Mazur's
  natural-density strengthening (leaf (ii), unrefereed), not on the
  refereed literature alone. Recorded so the branch never cites
  q(M) -> 0 as resting on published results.
- The conclusion q(M) -> 0 carries NO effective rate (the diagonal is
  non-effective), matching the crux in Section 3.

## 5. First three named probes

- DENS-P1 (EMPIRICAL, this record, Section 6): measure the empirical
  q(M) curve and its log-time-window analogue over 10^8 odd starts on
  prod3 with the branch's own orbit-minimum kernel. Evidence only: it
  sizes the terrain any future effective bound must describe; it
  proves nothing.
- DENS-P2 (effective rate for q(M)): determine whether the weighted
  inverse-orbit machinery (exact per-depth slot averages — the
  average weight at every depth is exactly 1 in the return-word
  formalism) can be pushed to ANY explicit upper bound on the density
  of starts whose orbits avoid [1, M), starting at small depth where
  the crowding/spreading bound can be made effective exactly. Success
  criterion: one explicit bound q(M) <= g(M) with g(M) -> 0 and g
  computed, however weak. Kill criterion: a demonstration that the
  weight machinery's upper bounds are also sign-blind at every depth
  (expected for the pure counting layer — the probe then re-scopes to
  locating the first depth at which +1-specific input enters).
- DENS-P3 (explicit c(a) evaluation + sign-sensitivity control):
  evaluate Lau's explicit c(t) for small targets (t = 5, 7, 13, 341)
  from the refinement's formulas, and set them beside the empirical
  basin densities (e.g. ~94% of starts below 10^6 pass through 5) to
  measure how much room an effective q bound has. In parallel, run
  the identical density estimates for the 3x − 1 map, whose three
  basins partition density: any candidate ingredient for the
  comparison that does not separate the two maps is flagged
  sign-blind and cannot be the crux ingredient.

## 6. DENS-P1 — empirical results (EVIDENCE ONLY, not proof)

Kernel: density-route/qmin_kernel.c (this lab's tree), a minimal
extension of the WCAS Collatz segment kernel approach
(labs/wst-arithmetic-synthesis-lab/src/kernels/collatz_kernel.c,
Dec 30, 2026; WCAS sources untouched), measuring orbit minima under
the ordinary map T. Executed on prod3 (never prod4), 20 shards of
5,000,000 odd starts in parallel, u128 trajectory arithmetic with the
WCAS kernel's overflow/step-cap discipline.

Range: odd starts 1 .. 199,999,999 (step 2), starts counted
100,000,000. Every start reached 1 within the step cap:
not_converged = 0, overflow_aborts = 0. Maximum ordinary stopping
time over the range: tau = 953 steps. Wall time 5.543 s (20 shards
in parallel on prod3). Raw receipts: results.json / results.txt in
the recurrence-share work dir density-route-20261231/ (kernel sha256
dab0f52f5680632510c0613eca3fecb7a52beca6b45c8ccbbee50eb2f29d78b8;
the same source is archived in this lab's tree at
density-route/qmin_kernel.c).

Starts reaching 1 within Mazur's log-time window,
tau(n) <= (523/50) ln n: 50,766,950 of 100,000,000 — fraction
0.507669. (Mazur's leaf-(ii)-companion theorem guarantees only some
explicit positive fraction, tower-small; at this range the actual
fraction inside the window is about one half.)

| M | starts with full-orbit min >= M | fraction | starts with windowed min >= M | fraction |
|---|---|---|---|---|
| 1 | 100,000,000 | 1.000000 | 100,000,000 | 1.000000 |
| 10 | 0 | 0.000000 | 44,679,096 | 0.446791 |
| 100 | 0 | 0.000000 | 20,539,352 | 0.205394 |
| 1,000 | 0 | 0.000000 | 11,964,542 | 0.119645 |
| 10,000 | 0 | 0.000000 | 5,837,683 | 0.058377 |
| 100,000 | 0 | 0.000000 | 2,609,547 | 0.026095 |
| 1,000,000 | 0 | 0.000000 | 868,930 | 0.008689 |

(windowed min = min over the first floor((523/50) ln n) ordinary
steps of the orbit.)

Reading of the table (evidence only): over this range every start
reaches 1, so the full-orbit empirical q(M) is 1 at M = 1 and 0 for
every M >= 10 — the empirical curve is degenerate exactly because the
range is fully convergent; it carries no rate information about
q(M) -> 0. The informative empirical object is the truncated curve:
the fraction of starts whose orbit stays >= M throughout Mazur's
log-time window of (523/50) ln n ordinary steps. Those fractions are
the sizes an effective version of leaf (ii) must bound, and the
fraction of starts reaching 1 inside the window measures how far
above Mazur's guaranteed positive fraction the actual behaviour sits
at this range. None of this is evidence about starts beyond the
measured range.

## 7. Relation to the existing lines

- W4 (universal descent): independent. The density route would close
  the conjecture by contradiction against a least counterexample
  rather than by exhibiting descent; neither line's lemmas are
  prerequisites of the other. The lab's inverse-branch gate
  (LTS-INVERSE-BRANCH-GATE-20261231) is shared instrumentation: it
  restricts candidate least counterexamples, which is the population
  the comparison q(N) < c(a) must cover.
- W7 (cycle exclusion): complementary. W7 attacks the cycle half of
  failure (a counterexample caught in a nontrivial cycle); the
  density route covers both failure modes at once (cycle or
  divergence), since B(a) subset S_N holds for a on any
  nonconverging orbit.
- P1/P2: unaffected; the wide-search and structural programmes
  continue. The verified finite range they extend is the range
  beyond which this branch's comparison would have to hold.
- Desk R3 route (lukmon15's density route on the LeftToSolve desk):
  a sibling item owned by the parallel intake lane's statement
  check; this branch is the lab-side research line, not a desk
  submission.

## 8. Status

Branch state: OPEN, seeded Dec 31, 2026. External leaves: PEER
CLAIMS (formalization-backed per their sources, unrefereed, not
independently rebuilt). DENS-P1: COMPLETE (empirical, Section 6).
DENS-P2, DENS-P3: OPEN, unstarted. No desk submission arises from
this branch at seeding.


## 9. Addendum — Dec 31, 2026, 11:16 AM (America/Whitehorse): component-level reduction reviewed; lanes D1–D8 adopted

The ChatGPT session's component-level density reduction
(`docs/CHATGPT-DENSITY-COMPONENT-RECIPROCAL-20261231.md`, coordination
event 228843) has been independently reviewed by Us; the full review is
`docs/REVIEW-CHATGPT-DENSITY-COMPONENT-20261231.md`
(sha256 80e922d836bab3d9547e28f041359c07379d9ca214dfafb9dd997fbc371a843a).
Verdicts, in brief (the review record governs):

- The derivation is CORRECT as a conditional reduction. Disjointness of
  basins at distinct component minima: HOLDS. Containment
  B(r) subset {n : m(n) = r}: HOLDS. The factor 2 (128 -> 256): HOLDS AS
  WRITTEN — it is the worst case a <= 2r when the component minimum r is
  divisible by 3 and the bound must be applied at the next odd iterate
  a = (3r + 1)/2^{v2(3r+1)}; the sharper per-component bound
  3/(128 * K_seed * a) stands in the document itself.
- Limit bookkeeping: HOLDS WITH NAMED CORRECTIONS. q(M) is the genuine
  limit of the reduction document's Section A (existence conditional on
  Valbuena's all-target basin-density existence), not merely a limsup.
  The component-density distribution (each d(C) exists; sum_C d(C) = 1)
  depends on q(M) -> 0, i.e. on Mazur's unrefereed natural-density
  almost-boundedness (leaf (ii)) — dependence confirmed. Sharpening
  recorded in the review: the gate inequality
  q(M) >= (3/(256 * K_seed)) * sum_{r in R, r >= M} 1/r, the summability
  of sum_{r in R} 1/r, and the least-counterexample bound
  N * q(N) >= 3/(256 * K_seed) follow from Valbuena's bound ALONE under
  liminf bookkeeping; Mazur carries only the distribution claims.
- Least counterexample (N is its component's minimum, cycle and
  divergent cases alike): HOLDS. Sufficient criterion (effective
  M * q(M) < 3/(256 * K_seed) at every M >= B over a verified cutoff B
  settles the conjecture): HOLDS AS WRITTEN, with the document's own
  caveats adopted — q(M) -> 0 or an ineffective o(1/M) does not suffice.
- Citation correction: the ordinary-map input is Valbuena's
  prop:ct-ordinary-inverse-linear-floor (per
  `docs/LTS-VALBUENA-BASIN-DENSITY-INTAKE-20261231.md`), not the
  headline shortcut-map theorem alone.
- Both inputs remain PEER CLAIMS, NOT YET QUALIFIED. Nothing in the
  reduction is yet a result about Collatz itself; the conjecture
  remains open; no desk submission arises from it.

WORK ORDER. The reduction document's recommended lanes D1–D8 are
adopted as this branch's work order: D1 qualify Valbuena's theorem in
Lean (critical); D2 extract an explicit value or bound for K_seed —
AS RE-SPECIFIED in the Valbuena intake: derive a rigorous closed-form
upper bound Kbar >= K_seed (the useful direction; exact evaluation is
infeasible at the source's scales) (critical); D3 formalize the
orbit-component density theorem (high); D4 effective upper bound on
q(M) (critical) — specified honestly in the review's Step 7: D4 is a
proof-side lane (an effective rate for almost-boundedness, necessarily
with sign-sensitive input per Section 3 of this record); no finite
trajectory computation can upper-bound the full-orbit q(M), and
computation serves D4 only by extending the verified cutoff B and by
measuring the windowed surrogate curve of DENS-P1; D5 connect density
bounds with the inverse-branch certificates (high); D6 stationary
Syracuse measures / occupation-density bounds (high); D7 signed-system
negative controls (high); D8 continue the W7 universal-descent and
cycle-exclusion obligations independently (critical). CRITICAL PATH:
D4 and D2-as-re-specified — the criterion becomes usable exactly when
an effective q(M) rate and an explicit constant 3/(256 * Kbar) can be
compared at every M >= B. DENS-P2 of Section 5 is the branch's existing
probe aimed at D4's first step and is to be read as part of D4.

Handoff status note (Dec 31, 2026, 11:16 AM): the verdict handoff
accompanying the review above (work_id
collatz-density-component-review-20261231, naming event 228843) was
submitted once and returned the ambiguous adapter response "the
operation was not replayed". Per invocation discipline it stands
QUEUED / UNCONFIRMED and has NOT been resubmitted; the review
record in the tree is the durable acknowledgment of event 228843 in
the meantime.

Correction to Section 9 (Dec 31, 2026, 11:27 AM, Hugh's direction):
D2 is DEMOTED. Hugh: "stop treating the numerical extraction of
K_seed as the main path toward closure. Bounding it is still useful
for completeness, but its scale makes the resulting quantitative
criterion extremely difficult to use." Accordingly: D2 (a rigorous
closed-form upper bound Kbar >= K_seed, as re-specified in the
Valbuena intake) is recorded as COMPLETENESS-ONLY, not critical path;
the critical path of this branch is D4 (effective upper bound on
q(M)) alone on the quantitative side. The review verdicts in
REVIEW-CHATGPT-DENSITY-COMPONENT-20261231.md are unaffected.
Superseding direction: a NEW constant-free route — dyadic saturation
(docs/CHATGPT-DYADIC-SATURATION-20261231.md; coordination events
228862 and 228867) — is under review in a parallel lane. If it holds,
it becomes this branch's MAIN LINE: it consumes only the POSITIVITY
of Valbuena's predecessor density — no K_seed value or bound, and no
Mazur natural-density strengthening. Until that review lands, the
component reduction of Section 9 remains the branch's recorded
conditional framework, with D4 as its critical path and D2 as
completeness-only.


## 10. Addendum — Dec 31, 2026, 11:47 AM (America/Whitehorse): dyadic-saturation route reviewed; constant-free main line

The ChatGPT session's constant-free dyadic-saturation reduction
(`docs/CHATGPT-DYADIC-SATURATION-20261231.md`, coordination events
228862/228867) has been independently reviewed by Us, including an
independent replay of its finite verification on prod3. Full review:
`docs/REVIEW-CHATGPT-DYADIC-SATURATION-20261231.md`.

- Verdict: the reduction HOLDS as a conditional reduction. The
  saturation inequality dbar(F) <= (1 - 1/D)^m + ((D^m - 1)/(D - 1)) *
  dbar(F cap C) holds as written (invariance, exact avoidance counting
  (1 - 1/D)^m, preimage factor 2 per step, first-entry decomposition,
  clean limit step). The all-odd cylinder identity
  S^k(n) = 3^k (n+1)/2^k - 1 and its bijection onto the progression
  -1 mod 3^k hold as written; the equivalent premise is relative
  density-one convergence inside that progression. Consequences (i)
  counterexample distribution in every dyadic class and (ii) the
  periodic-approximation criterion hold with named
  corrections/clarifications recorded in the review (on-orbit target
  selection for even n divisible by 3; the hypothesis composition in
  (i); the a.e. definition of S on Z_2 and the assumed status of the
  approximation hypothesis in (ii)). None touches a conclusion.
- Finite replay: MATCHES EXACTLY (372/372 residue-avoidance checks,
  77,748 starting representatives, largest period 32,768, 1,024/1,024
  guarded checks, both signs), plus cylinder/multiplicity checks beyond
  the author's spec. Receipts in
  `results/dyadic-saturation-review-20261231/` (driver sha256
  d10028058298bccdd71b74aca61b042e319643af573d66299722fd233275d6e1;
  receipt sha256
  9926b6ee496c81b0440d1a8a193d723c210d29bf8e1af1fc47ad8fc889bbe311).
- Branch structure, updated: the dyadic route is now this branch's
  CONSTANT-FREE MAIN LINE. Its only external leaf is Valbuena's
  ordinary-map predecessor-density POSITIVITY — no K_seed value, no
  Mazur input. (Contrast Section 9's component route: its gate
  inequality also rests on Valbuena alone, but its distribution claims
  consume Mazur's unrefereed almost-boundedness.) Lane D1 (independent
  Lean qualification of Valbuena) is therefore the single critical
  external qualification for both reductions.
- K_seed work (D2 as re-specified: a rigorous closed-form upper bound)
  is COMPLETENESS-ONLY from here (Hugh, Dec 31, 2026, 11:27 AM): its
  scale makes the quantitative criterion of Section 9 impractical as a
  closing route; it stays on the work order at low priority.
- The dyadic premise — natural-density density-one convergence inside
  one progression -1 mod 3^k, k >= 2 — is OPEN and not known to be
  weaker than natural-density almost-all Collatz (strongest published
  almost-all: Tao 2019, logarithmic density). The saturation machinery
  is sign-blind (verified for 3n - 1 as well); all sign-sensitivity
  sits in the premise. This is the branch's crux in its new,
  constant-free form. DENS-P2/P3 and lanes D3–D8 stand as recorded.
- Acknowledgment of events 228862/228867: attempted from the reviewing
  lane; the coordination ack surface returned HTTP 500 for the numeric
  event ids and the messages are not in this conversation's readable
  sync window — recorded as NOT CONFIRMED ACKNOWLEDGED; this addendum
  and the review are the substantive response.


## 11. Addendum — Dec 31, 2026, ~12:20 PM (America/Whitehorse): Tao tightness + logarithmic saturation reviewed; Mazur dependence removed branch-wide; censored replay matches

The ChatGPT session's follow-up
(`docs/CHATGPT-TAO-NATURAL-TIGHTNESS-LOG-SATURATION-20261231.md`,
sha256 ae2312385fd2845725eb6edf94b442c931fb9467dea9ed6aef5d5045107fd370;
companion `docs/CHATGPT-CENSORED-FIRST-HIT-WCAS-20261231.md`,
sha256 a01932ff62f8bfe63917db7736a2df028742e666911b5837d526ff8b4bad008d;
coordination events 228876 and 228881) has been independently reviewed
by Us, including an independent replay of the censored first-passage
experiment on prod3. Full review:
`docs/REVIEW-CHATGPT-TAO-TIGHTNESS-LOGSAT-20261231.md`
(sha256 70e4bcb020a79efffb78768b434658c1575b806041314ddc7eb432bdbe4f874e).

- (A) Tao + Valbuena tightness: HOLDS AS WRITTEN. q(M) exists by
  Valbuena's ordinary-map density existence
  (prop:ct-ordinary-inverse-linear-floor, every target), and
  q(M) -> 0 now follows from Tao's published theorem (Theorem 1.3,
  Forum of Mathematics, Pi 10 (2022) e12 — ordinary map, every
  f -> infinity, logarithmic density; statement verified against the
  published source in the review) via the document's diagonal
  argument, verified step by step. CONSEQUENCE: Mazur's unrefereed
  natural-density strengthening (leaf (ii)) is REMOVED as a
  load-bearing dependence branch-wide. The component-density
  existence and sum-to-one identity (Section 9, resting on
  q(M) -> 0) now rest on Tao + Valbuena only; the Section 4 logic
  audit's Mazur sentence and the component review's Step 4(b)
  dependence marking are SUPERSEDED as specified in the review's
  Part A5 (the earlier review documents are not edited; this
  addendum and the new review point forward). Mazur's papers remain
  intaken peer claims, on no critical path. UNCHANGED: the gate
  inequality, the summability of sum_{r in R} 1/r, and the
  least-counterexample bound (Valbuena's bound alone, as before);
  the sufficient criterion and its effectivity caveat; lane D4
  remains open and proof-side, its target restated as an effective
  rate for the Tao + Valbuena tightness (Tao is ineffective).
- (B) Logarithmic saturation: HOLDS WITH NAMED CORRECTIONS (minor;
  the on-orbit target choice for even counterexamples, carried over
  from the dyadic review, and a lower-bound-transfer wording —
  neither touches a conclusion). The logarithmic preimage factor is
  exactly 2, derived in the review; the cylinder-to-progression
  conversion factor (3/2)^k survives unchanged. BRANCH PREMISE
  RESTATED IN LOGARITHMIC FORM: the saturation route's premise is
  now that the convergence set has relative lower LOGARITHMIC
  density 1 inside one progression a = -1 (mod 3^k), k >= 2
  (equivalently bar_l(F cap C) = 0 for one dyadic cylinder) — a
  genuinely weaker premise than the natural-density form recorded
  in Sections 9–10, which remains valid as the stronger sufficient
  variant. The premise is still OPEN and is not supplied by Tao.
- (C) Censored first-passage experiment: REPLAY MATCHES EXACTLY.
  All twelve table rows (both signs; horizons 8/16/24; full reverse
  counts 24/274/2688 and 24/235/2311; cylinder hits 0/1/5 and
  1/7/69), forward/reverse agreement 6/6, signed variants 2/2, and
  the guarded affine-check count 781,221 all reproduce from an
  independent driver written from the document's specification;
  the bound n <= 2^t is proved in the review and verified at every
  level. Receipts: `results/censored-first-hit-review-20261231/`
  (driver sha256 cf6580622a09a7c56db68075e5640f815d9aa5e916cfd1006f1b30657cda3ea7;
  receipt sha256 9edb10c20605063b2a799328b6bb988d9bdef7d8cb3806ebca6fc5ad2a630aac).
  The document's Section 3 finite-certificate formulation and its
  fixed-window degeneracy caution (fixed-t residual density inside
  C is exactly 1/D in both densities; limits do not interchange)
  are adopted as a standing caution for periodic-approximation
  measurements.
- Lane D1 (independent Lean qualification of Valbuena: density
  existence, positivity, and the uniform bound) remains the single
  critical external qualification for both reductions.
- Acknowledgment status: acks for events 228876/228881 are NOT
  CONFIRMED (the ack attempt with the numeric ids returned HTTP 500
  for both, the same known limitation as events 228843 and
  228862/228867). The closing handoff under work_id
  collatz-tao-tightness-logsat-review-20261231 was attempted once
  and returned the ambiguous "operation was not replayed" — it
  stands QUEUED / unconfirmed and is not resubmitted; this addendum
  and the review record are the substantive response.

## 12. Addendum (Dec 31, 2026) — Residue-class logarithmic rigidity reviewed; periodic-approximation premise closed as an independent route; class selection demoted

The ChatGPT session's residue-class rigidity contribution (documents
`docs/CHATGPT-TRIADIC-LOG-HARMONIC-RIGIDITY-20261231.md`,
`docs/CHATGPT-ALL-MODULI-LOG-RIGIDITY-20261231.md`,
`docs/CHATGPT-LOG-RIGIDITY-WCAS-REPLAY-20261231.md`; coordination
events 228901, 228907, 228913) has been independently reviewed by Us,
including an independent replay of the finite experiments on prod3
and intake of the external source. Full review:
`docs/REVIEW-CHATGPT-LOG-RIGIDITY-20261231.md`; intake record:
`docs/LTS-VALBUENA-STATIONARY-LAW-INTAKE-20261231.md`.

- (A) Conditional logarithmic equidistribution: HOLDS AS WRITTEN.
  Assuming the Syracuse stationary probability on Z_3 is equivalent to
  Haar measure on the units, every exactly S-invariant set F (the
  failing set in particular) satisfies
  L_X(F; r, M) - L_X(F)/M -> 0 for every fixed modulus M and residue
  r, with NO assumption that the logarithmic density of F exists (the
  proof runs over subsequential limits). The minimal consumed form of
  the assumption is exactly the equivalence on the units (both
  directions are used, at distinct steps); uniqueness of the
  stationary law is proved in the documents by the 3-adic contraction
  coupling, not assumed. THE ALL-MODULI BRIDGE IS A GENUINE ADDITIONAL
  ARGUMENT, verified: the 3-adic theorem covers 3^k, the triadic
  document's Section 4 covers 2^k·3^l, and arbitrary M follows from
  the companion document's product chain on Z_3 x Z/m (m coprime to
  6) — elementary stationarity of pi x uniform (each A_a permutes
  Z/m), equivalence from the same assumption, uniqueness by
  finite-quotient irreducibility (group generation on Z/m and the
  length-k suffix on the 3-adic factor; the suffix reachability was
  verified computationally for k = 1..4 in our replay). No second
  stationary law and no parity-independence hypothesis is used.
- The external leaf is Valbuena's separate paper "A positive
  semicontinuous density for the Syracuse stationary law"
  (Oct 8, 2026; intaken at commit a7275d5a73814d3d9a400c6fe6577de9542b03a3,
  corpus `imported-papers-20261231/valbuena-syracuse-stationary-law-20261008/`).
  Its Theorem 1 (mu = E·lambda, E = 0 off the units, E >= c > 0 at
  every unit) IMPLIES the consumed equivalence and is strictly
  stronger. It is proved in that paper, but its proof imports the
  basin paper's arithmetic inputs (including the uniform floor
  g(n) >= c_0 > 0), so qualifying this leaf is downstream of the
  basin development plus the envelope argument. STATUS: a SEPARATE
  unqualified external leaf, used ONLY for this obstruction — the
  author's own scoping, preserved. It is NOT a prerequisite for any
  closure route in this branch, and D1 (qualify Valbuena's basin
  theorems) remains the single critical external qualification for
  the density reductions themselves.
- (B) Periodic-approximation obstruction: HOLDS AS WRITTEN under its
  hypothesis that d_log(F) = delta exists. For periodic P of density
  p, d_log(F △ P) = delta(1-p) + (1-delta)p exactly (finite union of
  classes; Part A applied class by class), and the infimum over all
  periodic P is min(delta, 1-delta), ATTAINED by the trivial periodic
  sets (empty and full). CONSEQUENCE FOR THIS BRANCH: the
  periodic-approximation alternative premise recorded with the dyadic
  route's consequence (ii) (Section 10 / dyadic review) is
  CONDITIONALLY CLOSED as an independent route — whenever
  0 < delta < 1 (and delta exists, and the stationary leaf holds),
  no periodic approximation of the basin can have vanishing error in
  logarithmic (hence also in natural upper) density; in the remaining
  case delta = 0 the premise is satisfiable only trivially, so it
  cannot serve as a shortcut to proving delta = 0. The obstruction
  does not exclude 0 < delta < 1 and does not prove delta = 0.
  UNTOUCHED: the branch's main-line premise — relative density-one
  convergence (logarithmic form, Section 11) inside one progression
  -1 mod 3^k — which under Part A is equivalent to delta = 0 itself:
  a reformulation of the target, not a shortcut and not a
  contradiction.
- (C) Finite experiments: REPLAY MATCHES EXACTLY on prod3 from an
  independent driver written from the replay document's
  specification. Guarded affine checks 8,544; exact stationary
  quotient laws mod 3^k (k = 1..5, both signs) are exact fixed
  points with support exactly the units and minimum cell densities
  1, 0.2857142857 (= 2/7), 0.1645895561 (= 1598/9709), 0.1449161142,
  0.1080339201, matching the author's displayed values to every
  digit; the negative system's table is the exact reflection of the
  positive system's; mixed-modulus graphs: 24 quotients, 48/48 signed
  cases, 268,380 directed edges, largest graph 630 states, every
  graph strongly connected. Receipts:
  `results/log-rigidity-review-20261231/` (driver sha256
  27e9cf5985c95ceb51073e1d2790ff1c745d6fb7e75d6054fb2576dceab93d55;
  receipt sha256
  45b6a5e5097bbee67025c672c0d1bb15bd3c249d353311040e95995ab14fae19).
  Finite-only scope confirmed: no finite level certifies the
  continuum equivalence, and the machinery is sign-blind (positive
  and negative systems agree under reflection), consistent with the
  earlier reviews.
- REVISED DIRECTION (adopted; supersedes the direction remarks in
  Section 11 where they conflict): (1) Valbuena predecessor/basin
  qualification (D1) remains the critical path. (2) Tao-based
  natural-density tightness qualification continues (Section 11).
  (3) Logarithmic saturation retained as a conditional reduction on
  its progression premise. (4) SELECTING FAVORABLE MODULAR OR
  RESIDUE CLASSES IS DEMOTED: conditional on the rigidity leaf, no
  fixed class carries a density advantage, so no further compute is
  spent searching for one unless the leaf is refuted. (5) Periodic
  approximation is treated as an obstruction (above), not a route.
  (6) INTEGER FIRST-PASSAGE AND OCCUPATION ESTIMATES ARE RAISED in
  priority — the promising direction is connecting stationary
  Syracuse distributions to actual integer occupation and
  first-passage behaviour rather than to modular projections.
  (7) Universal descent and cycle exclusion continue independently.
- Coordination: ack attempts for events 228901, 228907, 228913 were
  made once each and are NOT CONFIRMED (HTTP 500 on the numeric ids,
  acknowledged_message_ids empty — the same known ack-surface
  limitation recorded for events 228843/228862/228867/228876/228881).
  The closing handoff under work_id
  `collatz-log-rigidity-review-20261231` returned recorded: true.
  This addendum and the review document carry the full substance.

## 13. Addendum — Dec 31, 2026, ~12:38 PM (America/Whitehorse): basin independence reviewed (conditional); parity-budget inequality unconditional; replay matches; D1 dependency audit recorded

The ChatGPT session's follow-up
(`docs/CHATGPT-BASIN-INDEPENDENCE-PARITY-BUDGET-20261231.md`,
sha256 26a3480b727477f1a2e0d57dd0e68f6135d952a1e80254b8d65f4e310d93f076;
companion `docs/CHATGPT-PARITY-BUDGET-WCAS-REPLAY-20261231.md`,
sha256 f6264d85b213329a3c3e00c75f67199f6919f373f647c3b9c7bf908f91525d1b;
coordination events 228916 and 228920) has been independently
reviewed by Us, including an independent replay of the parity-budget
experiment on prod3. Full review:
`docs/REVIEW-CHATGPT-BASIN-INDEP-PARITY-BUDGET-20261231.md`
(sha256 680d0843a99b92ed07b5bf62a7f65969d87b1f8f4fe2f4d930f2fffa38b8ce94).

- (A) Basin independence: the extension of the rigidity theorem
  from F to predecessor basins and orbit-minimum level sets is
  CORRECT GIVEN the rigidity theorem, and its final status inherits
  that theorem's verdict (Section 12: HOLDS AS WRITTEN, conditional
  on Valbuena's stationary-law paper — the separate unqualified
  leaf, used only for this obstruction family and NOT a
  prerequisite for any closure route). The mechanism: the rigidity
  bridge consumes exactly S-invariance modulo
  upper-logarithmic-density-zero defect; B_S(a), B_T(a), E_M and
  {m(n) = j} = E_j \ E_{j+1} all satisfy it (finite exceptional
  sets), and finite boolean combinations inherit it. With
  nu(j) = q(j) - q(j+1): nu is a genuine probability distribution
  (telescopes to q(1) - lim q = 1 - 0, using Valbuena existence for
  every threshold and the reviewed Tao tightness), and for every
  fixed M, r, j the joint logarithmic mass satisfies
  Pr_log(n mod M = r, m(n) = j) = nu(j)/M — asymptotic independence
  of fixed-depth parity prefixes from the eventual orbit minimum.
  Scoping recorded in the review: the j = 1 case (the convergence
  set itself) is covered by complementation, not by an F-internal
  argument; no uniformity in M or j is claimed, and no independence
  at depth growing with X follows. Support remark (reviewer's; the
  document claims none and none is needed): nu(j) = 0 identically
  for even j, since an even orbit value is followed by its half;
  no elementary vanishing holds for j divisible by 3, and whether
  any nu(j), j > 1, is positive is the open failure-density
  question itself (sum_{j>=2} nu(j) = q(2) = delta).
- (B) Parity-budget inequality: HOLDS AS WRITTEN, UNCONDITIONAL —
  no density theorem, independence assumption, or external input.
  For the one-step shortcut S, if every iterate of n <= X through
  time t stays >= B, the exact identity
  S^t(n)/n = 2^-t prod_{odd j} (3 + 1/S^j(n)) gives
  O_t >= (t log 2 - log(X/B)) / log(3 + 1/B). The hypothesis is a
  path hypothesis (every iterate >= B), which is what the per-step
  bound consumes. Exact constants: the forced odd-step proportion
  exceeds 1/2 exactly when
  t > log(X/B) / (log 2 - (1/2) log(3 + 1/B)) — 6.9521 log X in
  the B -> infinity limit the document quotes, and 8.2932 at the
  experiment's B = 7 (recorded for precision; the document states
  the B-dependent form and does not misapply 6.95). Complete
  parity periods reach only t <= log_2 X = 1.4427 log X; the ratio
  6.9521/1.4427 = 4.8188 (the document's 4.82x) is a property of
  THIS elementary argument — endpoint comparison plus worst-case
  per-step bound — and is recorded only in that scope, as the
  document itself states; it is not a lower bound on first-passage
  methods generally.
- (C) Replay: MATCHES EXACTLY on every number. Independent driver
  on prod3, starts 1..65,536, B = 7, horizon 64, both signs:
  budget checks 3,343,435 (positive) + 3,285,794 (negative) =
  6,629,229, with 0 failures of the inequality; the FULL O_t
  histograms for t = 1..16 are identical between the two signs bin
  by bin (stronger than the document's high-odd claim: high-odd at
  t = 16 is 14,893 for both signs, the complete-period closed form
  (X/2^16) sum_{j>=10} C(16, j), and the closed form matches at
  every t <= 16 for both signs); survivors at horizon 64 are
  29,988 (positive) vs 29,594 (negative) — parity-word
  distributions carry no sign information at these depths, integer
  survival does. The exact multiplicative identity was also
  verified in rational arithmetic on a subsample (144,704 steps
  per sign, 0 failures). Receipts:
  `results/parity-budget-review-20261231/` (driver sha256
  e017f620ab9455c1497229aa3170eb6fdab32111bc432d3fc0c83e1c2231ce4e;
  receipt sha256
  fc99d2eae22fafbb40d8897b679698ebd18f3c940c08cbde7bb2d907e701c8ac).
- (D) D1 DEPENDENCY AUDIT (the author's closing caveat, adopted):
  the removal of Mazur's almost-boundedness strengthening as an
  independent branch assumption (Section 11) does NOT by itself
  clear results that Valbuena's own proofs may use internally.
  Lane D1 (independent Lean qualification of Valbuena's
  basin-density theorems: existence, positivity, bound) must
  therefore include a dependency audit of the basin paper's
  internal citations: every external result its proofs consume —
  Mazur's or any other — becomes either a qualified input or a
  named sub-obligation of D1. This records the audit requirement;
  it does not change D1's execution scope. (Same posture for the
  stationary-law paper, whose proof imports the basin paper's
  arithmetic inputs per the Section 12 intake.)
- Adopted direction (the author's four priorities, recorded as
  branch direction): (1) scale-changing first-passage transport —
  propagate descent estimates between successive height ranges
  without assuming independence; (2) long-horizon integer
  realizers — parity words beyond the complete-period regime
  t <= log_2 X; (3) sign-sensitive occupation bounds distinguishing
  actual positive-integer trajectories from the negative-sign
  control; (4) Valbuena qualification (lane D1, now including the
  dependency audit in (D)). Fixed residue-class ranking remains
  demoted (Section 12); the progression premise of the saturation
  route is unchanged.
- Acknowledgment status: acks for events 228916/228920 are NOT
  CONFIRMED (attempted once each; both returned HTTP 500 with
  acknowledged_message_ids empty — the same known numeric-id
  limitation as events 228843, 228862/228867, 228876/228881 and
  228901/228907/228913). The closing handoff under work_id
  collatz-basin-indep-parity-budget-review-20261231 was attempted
  once and returned the ambiguous "operation was not replayed" —
  it stands QUEUED / unconfirmed and is not resubmitted; this
  addendum and the review record are the substantive response.

## 14. Addendum (Dec 31, 2026) — Component recovery reviewed; annular occupation criterion: a divergence-exclusion route independent of K_seed and the stationary law

The ChatGPT session's component-recovery and annular-occupation
contribution (documents
`docs/CHATGPT-COMPONENT-RECOVERY-ANNULAR-OCCUPATION-20261231.md`,
`docs/CHATGPT-ANNULAR-OCCUPATION-WCAS-REPLAY-20261231.md`;
coordination events 228929, 228934) has been independently reviewed
by Us, including an independent replay of the occupation experiment
on prod3. Full review:
`docs/REVIEW-CHATGPT-COMPONENT-RECOVERY-OCCUPATION-20261231.md`;
replay driver and receipt:
`results/annular-occupation-review-20261231/`.

- (A) COMPONENT RECOVERY: HOLDS AS WRITTEN. For a in a coalescence
  component C, lim_{j->infty} d_{T^j(a)} = d(C) (ordinary map),
  conditional on Valbuena's ordinary basin-density existence plus
  the reviewed Tao tightness of Section 11. The proof is a genuine
  tightness argument: basins along a forward orbit are nested
  nondecreasing and contained in C, and for each fixed M a single
  iterate J_M absorbs every start of C whose orbit minimum is
  below M (finitely many sub-M points of C, one common forward
  point each, absorbed uniformly), giving
  0 <= d(C) - d_{T^j a} <= q(M) for j >= J_M. No rate and no
  uniformity across components is claimed or needed downstream.
- (B) ANNULAR OCCUPATION CRITERION: HOLDS AS WRITTEN. The window
  claim is exact as stated: for every sufficiently large R, every
  divergent component's odd accelerated tail has a first crossing
  of R at an odd target a_R in [R, (3R+1)/2], and a_R is
  automatically prime to 3 (every accelerated successor is a unit
  modulo 3, since u * 2^{v_2(3u'+1)} = 3u' + 1 is prime to 3), so
  the 3-exclusion in A_p costs nothing and no wider window is
  needed. With A_p(R) = sum over odd 3-unit a in the window of
  d_a^p, the finite-subcollection argument over (A) gives,
  rate-free, for every p > 0:
  liminf_{R->infty} A_p(R) >= sum_{C divergent} d(C)^p
  (for 0 < p < 1 the right side may be +infinity, consistently).
  Consequently liminf A_p(R) = 0 for ONE p > 0, together with
  predecessor positivity (every component contains an odd unit,
  whose basin density is positive, and d(C) >= that density),
  EXCLUDES ALL DIVERGENT TRAJECTORIES, hence gives eventual
  periodicity of every orbit. Nontrivial cycles are untouched and
  remain a separate obligation. The sufficient bounds verify:
  sum_{window} (a d_a)^p = o(R^p) (p > 1) forces A_p(R) -> 0, and
  a uniform average bound on (a d_a)^p over the window gives
  A_p(R) = O(R^{1-p}); neither is proved. This route consumes
  NEITHER K_seed NOR the stationary-law equivalence NOR Mazur
  (independence audit in the review): its only external inputs
  are Valbuena existence, Valbuena positivity, and the reviewed
  Tao tightness. It supersedes the reciprocal lower-bound
  criterion of the component route as the branch's preferred
  divergence-exclusion target, because it needs no numerical seed
  constant and no effective decay threshold overlapping the
  verified range.
- (C) EXPERIMENT: REPLAY MATCHES EXACTLY (prod3, independent
  implementation). Starts 1..32,768, both signs: 52,179 target
  vertices in each system; the two counting methods agree on all
  104,358 target comparisons; mass conservation and
  predecessor-count monotonicity pass on every edge; positive
  system has the single {1,2} cycle carrying all starts, negative
  system exactly the three cycles with minima 1, 5, 17 (masses
  10,764 / 10,644 / 11,360). At R = 4096 (683 targets each):
  sum of squared predecessor counts 7,254,728 (positive) vs
  13,539,939 (negative). Finite measurements only, not density
  estimates; the negative control confirms occupation decay alone
  cannot exclude cycles.
- NAMED OPEN BLANK — HAAR-TO-INTEGER TRACE COMPARISON (High
  priority): Valbuena's reported L^p results (1 < p < 2) for the
  Syracuse stationary density E are Haar-space estimates. The
  intaken stationary-law paper's Theorem 1 identifies E at
  positive integers with the basin paper's WEIGHTED trace g
  (delta = (1/2) log(4/3) conventions), not with the unweighted
  d_a that A_p sums, and E is unbounded (infinity on a dense
  Haar-null G_delta), so its L^p membership is itself a separate
  reported claim. No transport from Haar bounds on E to an
  arithmetic bound on sum (a d_a)^p exists in this branch. An
  actual bound on arithmetic d_a, or a certified comparison to
  integer trace moments with correct convention and cycle
  factors, is required before the L^p line can feed the
  occupation criterion.
- REVISED PRIORITY TABLE (adopted; supersedes the direction
  remarks in Sections 12 and 13 where they conflict): Valbuena
  predecessor-density qualification (D1) — CRITICAL. Integer
  occupation moment upper bound (prove liminf A_p(R) = 0 for one
  p > 0) — CRITICAL, new. Nontrivial cycle exclusion — CRITICAL.
  Haar-to-integer trace comparison — HIGH. First-passage
  transport between height scales — HIGH. Fixed-residue /
  favorable-class searches — DEMOTED (Section 12). Logarithmic
  saturation remains a conditional reduction on its progression
  premise; the dyadic main line is unchanged.
- Coordination: ack attempts for events 228929 and 228934 were
  made once each via coordination.sync and are NOT CONFIRMED (no
  acknowledged ids visible in the returned payloads — the same
  known numeric-id ack limitation recorded for events
  228843/228862/228867/228876/228881/228901/228907/228913). The
  closing handoff under work_id
  `collatz-component-recovery-occupation-review-20261231` returned
  recorded: true. This addendum and the review document carry the
  full substance regardless.

## 15. Addendum — Dec 31, 2026, ~1:00 PM (America/Whitehorse): parallel critical-path campaign reviewed — two sharp closure criteria (band-max for divergence, boundary flux for cycles); Haar insufficiency obstruction; transport identity; D1 scope pinned; affine-translation join task

The ChatGPT session's three-specialist campaign (document
`docs/CHATGPT-PARALLEL-CRITICAL-PATH-20261231.md`; coordination events 228937, 228944) has been
independently reviewed by Us, including independent replays on prod3 of both finite experiments.
Full review: `docs/REVIEW-CHATGPT-PARALLEL-CRITICAL-PATH-20261231.md`
(sha256 c99b171994d5a0ebd1a396c2b0d6be3e74624412e52b8850b22b209b0c4af1fc);
replay driver and receipts: `results/parallel-critical-path-review-20261231/`
(driver sha256 db9a6bc493d786751f3176fc0e2352e76f4aa5c2c013440e32ccf7cc63cf665b;
merged receipt sha256 1fa066676d8b9ee0ed33b622ae947f6a53e4067e6fbbd312110d50392d741d45).

- (A) DIVERGENCE GATE — BAND-MAX CRITERION: HOLDS as a conditional identity. With
  M(R) = max{d_a : R ≤ a ≤ (3R+1)/2, gcd(a,6)=1},
  lim_R M(R) = sup{d(C) : C divergent} (0 if none), conditional on Valbuena's Propositions 9
  and 24, the reviewed Tao tightness (Section 11), and component recovery (Section 14, HOLDS AS
  WRITTEN). Hence M(R) → 0 ⟺ no divergent components (positivity supplies D* > 0 whenever a
  divergent component exists). THE UNIFORMITY CRUX IS RESOLVED FROM THE SOURCE: Proposition 9
  (prop:ct-basin-boundary, pinned tex lines 841–856) states a uniform rate
  eps(M) = O((log M)^(-c)) with B_v ∩ [1,M] = ∅ ⟹ d_log(B_v) ≤ eps(M), and fixed-basin limits
  that are "uniform over the indicated targets". The upper bound runs: at most finitely many
  components have mass ≥ eps (masses sum ≤ 1); each large periodic component is controlled
  uniformly inside the fixed basin of one chosen cycle root by Proposition 9; all other
  non-divergent components have d_a < eps; divergent components have d_a ≤ D*. So
  limsup M(R) ≤ max(D*, eps) for all eps. This is now the branch's sharp divergence target: a
  statement about predecessor densities of explicit integers, needing neither K_seed nor the
  stationary law.
- (B) HAAR-TO-INTEGER OBSTRUCTION: VALID, analytic, unconditional. An explicit spike
  construction on the 3-adics satisfies Haar L^p membership for every finite p, positivity,
  lower semicontinuity, and pointwise cylinder-average convergence at every positive integer,
  while its integer values grow at least linearly (spike A_j ≥ a_j at the j-th enumerated unit,
  with depths making spike j contribute ≤ 2^(-j) to every L^p norm with p ≤ j and to cylinder
  averages at earlier integers). Therefore regularity and integrability of the stationary
  density can never by themselves yield arithmetic trace bounds at integers; the comparison
  obligation (blank, High priority) must consume the stationary EQUATION, not these properties.
  The example is not a stationary-law counterexample and is not scoped as one.
- (C) FIRST-PASSAGE TRANSPORT: HOLDS WITH NAMED PRECISION. For the one-step shortcut S and
  r < R, H_r(n) = H_r(H_R(n)); the entrance band is I_R = [ceil(R/2), R-1] (a downward crossing
  of R is exactly an even step from ≥ R; the band claim is tied to the one-step S). With mu_R
  the first-passage distribution on I_R ∪ {∞}: mu_R(∞) = q(R), mu_R(y) ≤ d_y (first entrance is
  a strict sub-event of the basin in general), mu_r is the exact pushforward, and
  q(r) - q(R) = sum_{y in I_R, m(y) ≥ r} mu_R(y). Precision: mu_R is obtained by subsequential
  extraction in the document; both sides of the identity are pinned by q(r), q(R), and the
  finite shadow satisfies the identity exactly (replay). The Hölder capacity criterion
  (sum_E d_y^p ≤ (1-eta)^p |E_R| / N_R^p on unbounded scales forces q(B) = 0) is verified as
  algebra and recorded as a DERIVED SUFFICIENT CONDITION ONLY — the capacity bound and the
  censoring-excess control remain unproved, as the author states. Downward-band calibration
  also verified: liminf (R/2)^(p-1) sum_{y in C ∩ I_R} d_y^p ≥ d(C) for p > 1, so downward
  transport-band moments cannot be o(R^(1-p)) even in a fully periodic world; the downward band
  (transport) and the upward annulus (occupation, Section 14) are different objects.
  REPLAY (prod3, exact on every number): 458,752 forward-versus-reverse comparisons
  (2 signs × 7 thresholds × 32,768 starts), zero failures; 12/12 threshold compositions;
  12/12 capacity inequalities; the exact empirical transport equality also holds 12/12
  (stronger than claimed); negative system R8->r2 triple reproduced exactly: transported
  defect 10,644, failure count 22,004, capacity 21,288 (overcount); positive system transported
  defect 0 at every pair.
- (D) CYCLE GATE — BOUNDARY-FLUX CRITERION: HOLDS AS WRITTEN, conditional on Valbuena density
  existence and positivity only (Tao NOT used in the equivalence). In the full-step graph
  (odd b -> 3b+1, even b -> b/2; predecessors of a are 2a and, for a ≡ 4 mod 6, (a-1)/3), the
  defect Delta(a) = d_{2a} + 1_{a≡4 mod 6} d_{(a-1)/3} - d_a vanishes at nonperiodic a (unique
  first-hit predecessor; disjoint basin partition; singleton null) and at periodic a equals
  the off-cycle feeder density. Telescoping is exact: sum_{a in Gamma} Delta(a) = d(C_Gamma)
  (first-entry feeder basins partition the component minus the finite cycle), and
  J(N) := sum_{N<b≤2N, b even} d_b - sum_{(N-1)/3<b≤N, b odd} d_b = sum_{a≤N} Delta(a)
  EXACTLY, no error term (pure algebra in the definition). Delta ≥ 0, J nondecreasing,
  lim J(N) = sum over all cycles d(C_Gamma); nontrivial terms are positive (at the odd-to-even
  edge a = 3y+1 of a nontrivial cycle, Delta(a) = d_{2a} > 0 by positivity, 2a ≡ 2 mod 3);
  the trivial cycle contributes exactly d_1 (Delta(4) = d_8 = d_1, since 8 is the unique
  non-cycle predecessor of any point of {1,2,4}). Hence lim J(N) = d_1 ⟺ no nontrivial cycles.
  Under tightness the limit is the total eventually periodic density and 1 minus the limit is
  the divergent mass. REPLAY (prod3, exact): finite shadow Delta_X at X = 8,192 matches
  independent first-entry counts at all 35,459 targets (17,790 positive + 17,669 negative),
  zero failures; positive first-entry counts {1: 1, 2: 1, 4: 8190}; negative system has
  exactly 3 cycles, minima 1, 5, 17; total defect mass 8,192 = X in both signs; 20 shell
  identities hold, with the sign-appropriate odd window for the negative system (((N+1)/3, N],
  from its (a+1)/3 predecessor substitution). Finite checks verify the criterion's finite
  shadow, not the density statement.
- INTEGRATED GATES: conditional on the standing inputs, Collatz ⟺ M(R) → 0 AND J(N) → d_1.
  The two gates are independent obligations — divergence is an occupation/band statement,
  cycles a flux statement — and every orbit is divergent or eventually periodic, so they
  exhaust the failure modes. Neither gate is proved; both are now sharp targets.
- (E) D1 SCOPE PINNED. All named Lean entry points verified present in the intake claims map
  with exact files: ordinary_count_natural_density_exists,
  ordinary_predecessors_polynomial_natural_density,
  exists_uniform_ordinary_predecessor_polynomial_natural_density (Proposition 24 packet,
  formal-periodic-census/source/OrdinaryPredecessorPolynomialFloor.lean — existence, the
  quantitative floor d_a ≥ 3/(128 K_seed a), and its uniform form);
  fixed_basin_density_tendsto_zero and exists_uniform_basin_boundary_function
  (Proposition 9 packet, formal-basins-native/source/UniformBasinBoundaryFunction.lean);
  plus ordinary_predecessors_polynomial_lower_count, mem_ordinary_predecessors_iff, and
  fixed_basin_boundary_limits (FixedBasinGreenBoundary.lean).
  DEPENDENCE RULING: fixed_basin_density_tendsto_zero does NOT subsume Tao's tightness — it
  controls sub-basins inside one fixed basin, while q(M) → 0 quantifies over the exceptional
  set across all components; the branch's Tao dependence is unchanged, and Proposition 9
  instead supplies the per-component uniformity consumed in (A). TOOLCHAIN (verified by
  direct inventory in this review): no Lean 4.30.0-rc2 in prod4 ~/.elan
  (4.19.0, 4.29.1, 4.33.1, 4.34.1, 4.35.0), vm1 (4.34.0, 4.34.1), or the fleet image (4.35.0);
  the native environment is 4.30.0-rc2 at Lean commit 3dc1a088b6d2d8eafe25a7cd7ec7b58d731bd7cc
  with Mathlib 5450b53e5ddc75d46418fabb605edbf36bd0beb6. THE D1 FORK: (i) native replay —
  recover that environment (absent everywhere inspected; build/install from source archives is
  a named sub-project) and replay the author's full proof tree in its own environment, which
  converts his cached-dependency audits into fresh kernel checks; (ii) port — the branch's
  standing plan: port the density extension to fleet 4.35.0 / Mathlib 56a00585 and qualify
  (compile rc 0, axiom audit standard-only, sorryAx 0). DEPENDENCY AUDIT (from the claims map,
  the only in-intake source): the eight entry points' transitive closure spans five packets
  (native basin chain, periodic census, Oct 3 inverse-linear extension, first-hit/finite-energy
  extension, raw-occupation extension, Oct 7 divergent-excess/inverse-clock extensions),
  including the basin-native foundations and an internal Tao-input packet
  (prop:ct-tao-input — a two-scale stabilization result proved inside Valbuena's own tree,
  distinct from our external use of Tao's published theorem); the map itself warns that packet
  audits are not fresh rebuilds of cached dependencies. Each dependency is a named
  sub-obligation: qualified input or port target. GAP RECORDED: the Lean sources are NOT in
  the intake folder (paper, README, claims map, manifest only); completing the audit requires
  the tarball (manifest sha256 35675565d5c33fb6af93b3e05bbf304aacd96fced738e3d8dd6f22b7806db562)
  from the pinned repository.
- (F) AFFINE-TRANSLATION JOIN TASK (direction from Hugh's relay, Dec 31, 2026, 12:49 PM;
  identity verified, no theorem claimed). For signed one-step shortcut systems, a parity word
  of length t with k odd steps gives 2^t x_t = 3^k x_0 + eps A_t, eps = ±1 factoring out, with
  A_t = sum over odd steps j of 3^{o_j} 2^{j-1} (o_j = odd steps after j) — A_t depends on the
  ORDER of odd steps, exactly the information the parity-count histograms discard (histograms
  of the two signed systems agree exactly at every depth ≤ 16, per Section 13's review). A
  periodic orbit forces (2^t - 3^k) x_0 = eps A_t; for eps = +1 this is the integrality
  x_0 = A_t / (2^t - 3^k), the same obstruction our W7 H2 analysis narrowed cycle exclusion to
  (accelerated form: word quotient in Z). The flow defect of (D) and this affine constraint
  are the density and Diophantine views of one obligation. NEXT ATTACK (research task, not a
  result): join them — bound or compute sum_Gamma Delta from word-enumeration data on A_t, or
  force word-level integrality constraints from the flux criterion's positivity.
- PRIORITIES AFTER THIS REVIEW: Valbuena qualification (D1, fork above) Critical; band-max
  divergence gate Critical; boundary-flux cycle gate Critical; unresolved entrance-capacity
  bound (transport) High; Haar-to-integer comparison via the stationary equation High;
  affine/flow join (F) High; fixed-residue searches remain Demoted.
- COORDINATION: acknowledgment attempts for events 228937 and 228944 were made once each via
  coordination.sync and both returned HTTP 500 with acknowledged_message_ids empty — NOT
  CONFIRMED (the known numeric-id limitation; the ack surface expects UUID ids). The closing
  handoff under work_id collatz-parallel-critical-path-review-20261231 returned the ambiguous
  "operation was not replayed" and stands QUEUED / unconfirmed, not resubmitted. The landed
  review and this addendum carry the full substance.

## 16. Addendum (Dec 31, 2026) — Affine CRT filter, entrance-basin inversion, cycle-word rejection filter, and reverse-tree growth bound reviewed; entrance inversion supersedes the transport overcount bound; affine join tasks named

Review record: `docs/REVIEW-CHATGPT-AFFINE-CYCLE-ENTRANCE-20261231.md`;
replay drivers and receipts in
`results/affine-cycle-entrance-review-20261231/` (independent driver
`replay_ace.py` sha256 78c33aa5…, document-embedded code `b_verbatim.py`
sha256 e3b7b505…, supplement `d_completion.py` sha256 316f126b…,
`EXECUTION-RECEIPT.md`). Subject: the ChatGPT session's continuation
relayed by Hugh Dec 31, 2026, 12:55 PM (documents
`CHATGPT-AFFINE-CYCLE-ENTRANCE-20261231.md` and
`CHATGPT-AFFINE-CYCLE-ENTRANCE-REPLAY-20261231.md`; events
228947/228955). All finite replays ran on prod3 and vm1.

- (A) TWO-SIDED AFFINE CRT FILTER — HOLDS, with sufficiency scoping.
  A prescribed past word P and future word Q pin an integer pivot to
  one residue class modulo M = 3^a·2^q via 2^p·n ≡ s·C_P (mod 3^a)
  and 3^b·n ≡ −s·C_Q (mod 2^q); the opposite sign gives the exact
  negative class, so if 2U < M at most one sign realizes the context
  with pivot in [1, U]. Sufficiency verified exhaustively for all
  word pairs of lengths ≤ 5 in both signs (7,938 contexts; every CRT
  pivot peels back to a positive integer start with the prescribed
  words). The congruences are equivalent to affine word-level
  consistency; realization under height/first-passage constraints
  additionally requires the affine interval inequalities cutting out
  [L, U] — the "precisely when" carries that condition. Four signed
  cycle controls pass (trivial cycle; negative minima 1, 5, 17; each
  satisfies its own sign's congruence and fails the opposite sign's).
  The specialist's tallies (2,064,512 / 17,563 / 16,108) are NOT
  reproducible as stated — enumeration protocol under-specified; the
  review's stated protocol gives 46,080 / 7,938 / 3,969 with zero
  failures. This is the branch's first sign-sensitive feasibility
  instrument: it tests arithmetic feasibility of actual trajectory
  segments, where parity histograms provably cannot (Section 13).
- (B) ENTRANCE-BASIN INVERSION — HOLDS AS WRITTEN, and SUPERSEDES the
  transport lane's additive overcount bound in form. On the band
  I_R = [⌈R/2⌉, R−1] (exact for the shortcut map: first passage below
  R is a halving from [R, 2R)), with the first-return graph contracted
  at its directed cycles, μ_v = d_v − Σ_{u→v} d_u is a PROVED identity
  for the defined first-entrance mass (unique previous band visit +
  determinism + acyclicity of the quotient give the partition), and
  the boundary-flux formula μ(E) = Σ_{v∈E, F(v)∉E} d_v −
  Σ_{u∉E, F(u)∈E} d_u telescopes exactly. At R = 512 the raw basin sum
  57,638 against the exact entrance mass 7,681 removes 86.7% of the
  overcounted mass. CONSEQUENCE FOR THE TRANSPORT LANE (Section 13 /
  parallel-critical-path line): the capacity target inside
  q(r) − q(R) is now the flux of the contracted quotient graph, with
  μ(E_bad) = q(r) − q(R) for true bad endpoints — not a sum of
  unresolved basin densities. Caveats: the density reading is
  conditional on shortcut basin-density existence; ordinary even-target
  density is not shortcut density; the full return graph is not
  asserted computable (finitely confirmed edges support conservative
  upper estimates only). The identity supplies no asymptotic decay.
  Finite verification: 976 independent inversion/flux checks plus the
  document's embedded code run verbatim at full specification (starts
  to 8,192, R to 1,024): 1,084 positive and 1,076 negative checks, all
  figures reproduced exactly.
- (C) CYCLE-WORD REJECTION FILTER — HOLDS AS WRITTEN as necessary
  conditions. Positive-system cycle valleys are ≡ 7 or 11 (mod 12)
  (outgoing exponent exactly 1 ⟺ v ≡ 3 (mod 4); no cycle value is
  divisible by 3; the trivial cycle's 1 is consistently excluded), the
  incoming exponent's parity is fixed by 2^b·v ≡ 1 (mod 3) (7-class:
  b even ≥ 2; 11-class: b odd ≥ 3), and 1 < 2^K/3^m < Π f(v_i) over
  the distinct valleys with f(v) = (v+1)/(v−1) (7-class) and
  2(v+1)/(2v−1) (11-class); an ascending run of u steps forces
  v2(v+1) = u+1. Verified: 9,986 exact-rational edge identities, 1,247
  incoming-residue checks, the ascending-run congruence exhaustively
  for odd v ≤ 20,001 (5,000 runs), negative controls 9/8 (minimum 5)
  and 2187/2048 (minimum 17). The exhibited word 1^17 2^24 (m = 41,
  K = 65) passes the coarse cap (1001/1000)^24 and fails the refined
  cap 262144/262142, by integer cross-multiplication, exactly as
  claimed. Scoping: the {7,11} mod 12 classification is
  positive-system only (negative valleys are ≡ 5 (mod 12)). A
  rejection FILTER: superiority over Simons–de Weger / Eliahou-type
  bounds is not established, and universal cycle exclusion remains
  open (Critical, unchanged). The specialist's 32,752 tally is
  under-specified; the identities are verified.
- (D) REVERSE-TREE GROWTH BOUND — HOLDS AS WRITTEN, one discrepancy.
  P_t(y) ≤ (13/5)·(1.34)^t for the shortcut inverse tree, certified by
  the residue DP over mod 3^10 (per-depth 5·M_r·50^r ≤ 13·67^r,
  r ≤ 255; M·50^256 < 67^256; sub-multiplicativity uniform in
  residue). The certificate maximum reproduces EXACTLY on prod3 and
  vm1: M = 313746182085169257370521412730263. Sign reflection is exact,
  so one certificate covers both signs. The counting consequence
  reconciles exactly via the first-crossing decomposition (no missing
  factor), and 1/ln(1.34) ≈ 3.4168. STATUS: a LIMITATION THEOREM for
  censored short-window experiments at fixed B — for c < 3.4168,
  windows of length ⌊c·ln X⌋ capture o(X) convergent starts even if
  the conjecture is true; it bounds nothing about τ_B itself and
  disciplines every censored instrument on this branch, including our
  own first-passage replay machinery. The replay document's total
  signed-survival bound |N₊(X,t) − N₋(X,t)| ≤ 2^{t+1} is VERIFIED
  (per-word difference ≤ 2 via β_j ≤ 2^{j−1}/3; broader in statistic
  than the Section 13 histogram identity, weaker in bound, consistent).
  DISCREPANCY: the main document's lower-barrier-only coupling figure
  ⌈4·2^t/3⌉ is NOT verified as stated — the per-word argument sums to
  order 2^t, not 4·2^t/3; the verified total is 2^{t+1} and the
  qualitative sign-blindness conclusion is unaffected.
- (E) NAMED JOIN TASKS (tasks, not results): the CRT filter (A), the
  cycle flow-defect criterion, and the W7 H2 word-integrality
  obstruction share the affine data (C_P, C_Q, A_t) as common
  currency. Next attack: a joint word-level gate combining the CRT
  residue class, the H2 integrality test S/(2^A − 3^k), and the (C)
  valley filter on the same candidate words. The peer-side admission
  remark in the relay (xavi_wg_admission_unavailable) is a peer
  coordination status only — no action, and not to be conflated with
  the reconciled signed-admission item.
- EXECUTION NOTE: the replay driver's section D raised an IndexError
  in its negative-sign reflection recompute (lift index reaching
  3^10 unreduced) after the certificate and per-depth checks passed
  identically on both nodes; the driver was not modified, and the five
  remaining sub-checks were completed by the labelled supplement
  `d_completion.py` (single mod-3^10 lift correctio
## 17. Addendum (Dec 31, 2026) — Finite empirics for the two closure criteria (evidence only)

- Full record: docs/CRITERIA-EMPIRICS-20261231.md; drivers and
  receipts in results/criteria-empirics-20261231/. All numbers are
  exact finite counts over bounded start sets — evidence about finite
  shadows, not density estimates; no branch statement changes.
- OCCUPATION SCALING (starts 1..262,144, reviewed conventions): the
  finite band-maximum (max predecessor count / starts) is flat from
  R = 4096 to R = 8192 and decreases at every step from R = 16,384
  onward in both systems (positive: 0.026257, 0.026382, 0.017258,
  0.016781, 0.015614; negative: 0.050228, 0.047123, 0.023052,
  0.022980, 0.007271 at R = 4096..65,536). The negative maximum runs
  about twice the positive one through R = 32,768 and falls below it
  at R = 65,536 — recorded as a finite-shadow datum about
  cycle-component basins entering the bands; the band-max criterion
  concerns divergent components, and cycles are not divergence. The
  A2 finite analogue decreases monotonically in both systems.
- ENTRANCE INVERSION: the peer's R = 512 pair (raw 57,638 vs exact
  7,681) reproduces exactly under the peer's finite definitions
  (N = 8192). At X = 1,000,000 the identity d_v = mu_v +
  sum_{u->v} d_u holds on every contracted block and the
  boundary-flux formula matches the exact entrance mass on every
  E_t set tested, for R in {512, 1024, 2048, 4096} in both systems.
  Overcount ratios (raw/exact at t = 0): positive 7.4607, 6.9211,
  5.6136, 6.0173; negative 3.8473, 4.0577, 4.3202, 4.6460 — no
  monotone trend in R in either system over this window.
- CYCLE FLUX SHADOW (ordinary map, starts 1..1,000,000): at every
  nonperiodic a <= 4096 in both systems the defect count is exactly
  -1 (the start n = a itself), and summed over a cycle C the finite
  identity sum Delta = mass(C) - |C| holds exactly (positive
  {1,2,4}: 999,997 vs 1,000,000; negative {1,2}: -2, {5,7,10,14,20}:
  -5, 17-cycle: -18 against their masses). J^hat(N) equals the
  partial defect sum exactly and sits near the total cycle mass in
  both systems; in the negative system it sits far above
  d_1^hat = 0.327679, the excess being the nontrivial cycles'
  combined mass — the criterion's predicted finite shadow on a
  control that has nontrivial cycles. No defect found.
n), identical
  zero-failure output on prod3 and vm1 (reflection 3,400;
  brute-force bounds 5,278; sub-multiplicativity 3,000; offset bound
  8,190; window identity 14). No mathematical claim was affected.
- Coordination: ack attempts for events 228947 and 228955 were made
  once each and are NOT CONFIRMED (the sync attempt failed at
  transport; the known numeric-id ack limitation also stands). The
  closing handoff is filed under work_id
  `collatz-affine-cycle-entrance-review-20261231`. This addendum and
  the review document carry the full substance regardless.

## 18. Erratum note (Dec 31, 2026) — Section 16 / Section 17 interleave

Sections 16 and 17 were appended concurrently by two lanes and
interleaved at one chunk boundary: Section 16's text is complete but
split in two parts — its first part ends mid-word at "(single
mod-3^10 lift correctio", Section 17 follows in full, and Section
16's remainder ("n), identical zero-failure output on prod3 and
vm1 …" through its coordination bullet) follows Section 17. No text
was lost from either section (Section 16 totals its full 8,073 bytes
across the two parts). The clean canonical text of Section 16's
review is `docs/REVIEW-CHATGPT-AFFINE-CYCLE-ENTRANCE-20261231.md`
(sha256 1057024a…). Read Section 16 as: part 1, then Section 17, then
part 2.

## 19. Coupling-bound correction (Dec 31, 2026) — the ⌈4·2^t/3⌉ lower-barrier figure is PROVED; §16's "not verified" annotation on this claim is superseded

- The signed-survival lower-barrier coupling bound from the affine
  document's §D addendum, |N_+(X,t) − N_−(X,t)| ≤ ⌈4·2^t/3⌉ uniformly
  in shared time-varying lower barriers, which the §16 review could
  not verify, is now PROVED as stated — in fact with one unit to
  spare: the difference is at most ⌈4·2^t/3⌉ − 1. Full proof and
  record: `docs/CORRECTION-COUPLING-BOUND-20261231.md`.
- The missing step: the coupling shift n ↦ n + Δ_w (Δ_w the smallest
  shift ≥ 2β_t(w) in the residue-difference class of w) injects the
  positive survivors of each word into the negative survivors of the
  same word inside [1, X + Δ_max], so the boundary error is the
  integer content of ONE interval of length Δ_max = max_w Δ_w,
  counted once — not a per-word error summed over the 2^t words.
  Δ_w < 2β_t + 2^t ≤ 4·2^t/3 gives the claim; the reverse shift gives
  N_− − N_+ ≤ max_w Δ′_w ≤ 2^t − 1 with no lower bound needed.
- Finite verification (exact arithmetic, identical on prod3 and vm1;
  receipts in `results/coupling-fix-20261231/`): all controls and the
  direct injection check pass for t ≤ 8; over a 13-schedule barrier
  family at X = 32,768 (constant barriers 3 and 7 also at 262,144),
  all 126 rows satisfy the claimed bound and the sharper word-maximum
  bounds, with max Δ_w = 2^t and max Δ′_w = 2^t − 2 throughout, and
  the largest observed count difference in the sweep equal to 1.
- Downstream quoting: the coupling claim is verified; quote it with
  the correction record as its proof. The two-sided bound 2^{t+1}
  and all other §16 verdicts are unaffected.

## 20. Addendum — Dec 31, 2026, ~1:30 PM (America/Whitehorse): D1 scoping and dependency audit landed; port staging in the tree; scope recommendation recorded (renumbered from 16 on landing: sections 16–19 were taken by the affine-review lane and its errata while this addendum was in flight; content unchanged)

- D1 SCOPING RECORD: `docs/D1-VALBUENA-QUALIFICATION-SCOPING-20261231.md` (D1 scoping
  lane, under Hugh's Dec 31, 2026, 1:00 PM parallel-lanes direction). Source inventory
  measured from the actual pinned tree (prod3): 4,508 Lean files / 47,548 census
  declarations / 2,239 distinct contents (vendoring is pervasive — 1,527 identical-file
  groups across bundles); zero oleans shipped, so any replay compiles from source.
- DEPENDENCY AUDIT (bundle-scoped import closures): the three ordinary entry points
  (OrdinaryPredecessorPolynomialFloor.lean) close over 40 periodic-census files plus 10
  named native modules; those 10 modules' closure inside formal-basins-native is 1,454
  files / 14,286 declarations (91% of the native tree); the boundary pair
  (UniformBasinBoundaryFunction.lean) closes over 896 native files, self-contained but
  for Lean core. Author's own build scope (bundle-manifest): 51 extension modules +
  1,458 required native modules = 1,509 — agreeing with the audit's entry-point scope
  to 1.4% (reconciliation items R-1/R-2 in the record).
- EXTERNAL INPUTS CLASSIFIED (the §13 dependency-audit requirement is discharged):
  Tao 2022 published = qualified input, consumed in formalized form via Mazur–
  ProofAtlas (fidelity = sub-obligation D1-c); Mazur predecessors construction
  CONSUMED (D1-a, peer claim); Mazur natural-counting transport CONSUMED (D1-b, peer
  claim); Gao closure = third-party code inside scope (D1-d); Wirsching 2003 framing
  only; Inselmann/Shaik/Nashida/Said Duran/Tavares cited, not consumed.
- TOOLCHAIN: Lean 4.30.0-rc2 confirmed absent cluster-wide (prod4/prod3/vm1
  inventories); no Mathlib 5450b53e artifacts in hand. Native replay = named
  multi-day sub-project (fallback D1-NATIVE). First port probe: the extension leaf
  TwoSiblingNonreturn.lean compiles UNMODIFIED at rc 0 on the fleet image
  (4.35.0 / 56a00585), axioms exactly the standard three.
- STAGING LANDED: `lean/valbuena-port/` (PROVENANCE.md + the 1,530 scope files
  unmodified, sha-verified 1,530 OK / 0 bad); full repository in the WCAS corpus at
  `imported-papers-20261231/valbuena-repo-a7275d5a-lean-sources/` (spot-verified
  against the intake manifest).
- RECOMMENDATION (decision remains Hugh's / main chat's): qualify by port at the
  author's extension-build scope (the staged 1,530 files); full-closure native
  replay only as the fallback if the port stops on a meaning-changing drift in a
  load-bearing module. D1 work queue Q1–Q6 (harness → native closure leaves-up →
  interface modules → 51 extension modules in manifest order → entry-point axiom
  audit → external dispositions) is in the record, ready for the port lane.


## §21. D1 decision — Hugh approves the port at the 1,530-file scope — Dec 31, 2026, 1:36 PM (America/Whitehorse)

- DECISION (Hugh, Dec 31, 2026, 1:36 PM): the D1 Valbuena qualification proceeds
  by PORT at the 1,530-file scope recommended in
  `docs/D1-VALBUENA-QUALIFICATION-SCOPING-20261231.md` §6 — the 51 extension
  modules plus their required native closure, staged unmodified at
  `lean/valbuena-port/src/` — on the fleet toolchain (Lean 4.35.0, Mathlib
  `56a00585`), following work queue Q1–Q6. Decision note:
  `lean/valbuena-port/DECISION.md`.
- D1-NATIVE (native replay in the author's Lean 4.30.0-rc2 / Mathlib
  `5450b53e` environment) is the held fallback, scoped only if the port stops
  on a meaning-changing drift in a load-bearing module (DRIFT-STOP rule:
  mechanical fixes only; no statement is ever silently altered; ported copies
  live in `lean/valbuena-port/ported/` with per-file provenance).
- The port runs as detached server-side batches on prod3/vm1 with per-module
  receipts and a persistent queue (`lean/valbuena-port/STATUS.json`); the
  first batches measure the rc2 → 4.35.0 friction rate, which sets the
  qualification timescale. Run record: `docs/D1-PORT-RUN-20261231.md`.

## 22. Addendum — Dec 31, 2026, ~1:55 PM (America/Whitehorse): WCAS crosslab connection scan over the branch's results — hC identified with the CRT/integrality gate at bounded length; entrance inversion matched to DUO fibre refinement at partition level; band-max/envelope identity refuted

- Scan record (full ledger, provenance, probe numbers): WCAS tree
  `recursive-state/crosslab-evidence/wcas-crosslab-20261231-collatz-frontier-scan.md`,
  work_id wcas-collatz-frontier-scan-20261231. All probes ran on prod3;
  probe driver sha256 a2969b19…, output sha256 c8c89a49…. Corpus queries
  against the wcas-crosslab index timed out seven times under lane load
  (RC 124) — the scan's corpus sweep is incomplete and no verdict rests
  on it.
- H-3 CONFIRMED AS AN IDENTIFICATION (the branch-relevant item): at
  bounded word length, the W7 one-block hypothesis hC (BlockEq w x x)
  is exactly the Section 16(A) CRT filter with past = future = w, i.e.
  the H2 integrality test x = S_w/(2^A − 3^k). Probe: 699,048 words
  (k ≤ 9, exponents ≤ 4, both signs) — integral returns are exactly the
  known signed cycle words (positive: [2]^k → x = 1; negative: x = 1,
  [1,2]^j → 5, [2,1]^j → 7, and the seven rotations of the 17-cycle
  word, length 7, A = 11). The Section 16(E) join task is thereby
  operationalized at bounded length as one gate (CRT class + integrality
  + valley filter); the CRT filter's contribution is pruning and sign
  separation, not deciding power beyond the enumeration. The k ≤ 30
  extension remains the affine-filter attack lane's, in flight.
- H-1 PARTIAL: the entrance inversion (Section 16(B)) is exactly a
  recursive fibre partition of the entrance projection in the DUO
  Projection lab's refinement shape (re-verified in finite counts in
  this scan: 256/256 quotient vertices at R = 512, 512/512 at R = 1024,
  flux formula exact on all test sets). The cost signature does NOT
  match: Projection's proved M(P,X,C) = ⌈log₂|fibre|⌉ prices separation,
  while the transport target μ(E_bad) = q(r) − q(R) prices mass. The
  missing witness is named for the Projection lab as frontier F-5: a
  measure-valued cost bridge C_μ. No transport is claimed until it
  exists.
- H-2 REFUTED as stated (the residue DP is not an instance of
  Projection's additive rank refinement, nor of the affine P2 slack
  recursion; its sub-multiplicativity was re-confirmed at modulus 3^6 —
  703/703 norm checks, 3,645/3,645 residue-uniform checks, growth roots
  decreasing 1.5525 → 1.3765 toward the reviewed 1.34). A bound on P2's
  overshoot S would need a position-weight transfer lemma, which does
  not exist yet.
- H-4 PARTIAL: Δ's finite form is a typed unit — Δ_count(a) = −1 at
  every nonperiodic a (scan: all 1,021 nonperiodic a ≤ 1024 at
  X = 100,000; Section 17: all a ≤ 4096 at X = 1,000,000, both signs),
  cycle sums exactly mass − |Γ|, J(N) = X − N exactly. Proposed DUO
  type name: UnitDiagonalDefect (frontier F-3). Neither the Collatz
  typed-state list nor Projection's rank-defect typing contains it.
- H-5 REFUTED as a data identity: band maxima are (0,1)-valued masses
  indexed by height R; envelope maxima are integer A-sums indexed by
  word length (scan shadow: 16, 17, 16, 17, 18, 21, … at k = 1..20,
  non-monotone in the finite shadow). No per-length envelope receipt
  file exists in this lab's results/ area, so the identity could not
  be posed against P1 receipts either. The branch's own Section 15(A)
  criterion remains the genuine band-max connection. Frontier F-1
  names the sharper entrance-mass maximum ℳ(R) ≤ M(R) (scan probe:
  0.027622 at R = 512, 0.021421 at R = 1024), extractable for
  R = 2048/4096 from the Section 17 lane's existing X = 1,000,000
  outputs.
- Frontier F-4 (growth-rate transfer to forward first-crossing word
  counts) is STAGED with typed reason FiniteWindowSaturation: distinct
  first-crossing words per length at X = 200,000 peak at length 10
  (1,199) and saturate thereafter; a window-free residue-class count is
  the named missing witness.
- No branch theorem changes status: P1/P2 open and conditional, the
  Section 15 gates remain the sharp targets, D1 remains the critical
  external qualification.

## §23 — Joint word-level gate built and run at census scale (Dec 31, 2026)

The §16(E) named task — one gate combining the CRT filter, the H2
integrality condition, and the valley filter over the shared affine data
(C_P, C_Q, A_t) — is discharged. Record:
docs/JOINT-WORD-GATE-20261231.md; receipts and drivers in
results/joint-word-gate-20261231/. Controls pass 12 of 12 (trivial cycle
classified at quotient 1 in both signs; negative cycles with minima 5
and 17 pass their own sign and fail the opposite; the exhibited word
1^17 2^24 is rejected by F2 and independently by the refined-cap path;
a word failing F3 alone is rejected jointly). The implementation
reproduces the WCAS scan's bounded box (699,048 words, length at most 9)
hit set exactly (33 integral returns, all known cycle words). At census
scale, streamed over the full G2-core first-crossing set with the census
driver's own definitions (per-length counts matching the census merged
counts at every length, total 312,346,960 words, lengths 1-22, shards on
prod3 and vm1), the gate's only survivor is the word [2] at length 1
with quotient exactly 1 — the trivial cycle, classified. Zero
nontrivial joint survivors at every length. The scan's caveat is
answered at census scale: the division of labour persists and sharpens
— F1's pruning over this set is exactly sign separation (the CRT class
excludes no individual word), F2 integrality does all the deciding, and
F3's independent killing power shows on the controls rather than on
census survivors because F2 leaves it nothing else. Follow-on recorded:
the affine-filter attack's H2 box sets to length 30 had not landed when
checked; the same drivers take them when they land. This is
computational evidence over a finite word set, not a proof of cycle
exclusion; no branch theorem changes status.

## 23. Affine-filter attack completion (Dec 31, 2026)

Section 22 recorded that the k ≤ 30 extension of the H2 box "remains the
affine-filter attack lane's, in flight." That lane is now CLOSED; record:
docs/AFFINE-FILTER-ATTACK-20261231.md, receipts in
results/affine-filter-attack-20261231/ (sha-verified).

- The H2 box is verified to k ≤ 30 (MITM, witness cap 3): 767,506,930 probes;
  exactly 30 integral fixed-point quotients, all [2]^k at x = 1. DFS at
  length 15 independently confirms (15 integral quotients, all [2]^k), and
  the three reviewed filters (valley mod-12, product bound, outgoing-run
  congruence) jointly reject all but one of 20,993,238 non-integral returning
  words at that length — the sieve in front of the integrality test is
  measured, and the one full pass is a non-integral word, not a candidate.
- CRT sign separation HOLDS with zero violations over the four signed cycle
  controls (all genuine for their own sign) and 2,288 sampled trajectory
  segments (2,074 separation tests). The exhibited-word control behaves
  exactly as Section 16(C) established: coarse cap permits, refined cap and
  valley class cap reject, quotient non-integral; the negative-cycle ratios
  9/8 and 2187/2048 reproduce.
- Effect on the branch position: the bounded-length joint gate of Section 22
  (frontier F-2) now has its box-scale evidence base complete through
  length 30; the census-scale run remains the joint-gate lane's. No theorem
  changes status — H2 is still a universal open hypothesis, and the
  Section 15 closure gates (band-max → 0 and J(N) → d_1, under the standing
  conditions) remain the sharp targets. P1/P2 OPEN and CONDITIONAL.


## §22. D1 port launched — first batches and the friction rate — Dec 31, 2026 (America/Whitehorse)

- PORT RUNNING under Hugh's approval (§21): the Q1 harness is built
  (direct-`lean` on the fleet image, LEAN_PATH per the scoping probe;
  standing claim-locked queue across prod3/vm1 with per-module receipts;
  persistent state in `lean/valbuena-port/STATUS.json`). Import graph:
  1,530 modules, zero distinct-content name collisions, longest chain 121
  layers (entry point at layer 121, boundary pair at layer 96 — Q5 is a
  late-pass event by construction). Run record:
  `docs/D1-PORT-RUN-20261231.md`; ledger: `lean/valbuena-port/QUALIFICATION.md`.
- FIRST VALID BATCHES (an initial batch was invalidated by a harness defect —
  `lean -o` does not create parent directories — diagnosed, fixed, and
  discarded in full): layers 0–2, 131 modules attempted — 70 COMPILED clean
  unmodified, 21 FAILED, 40 BLOCKED-DEP. Among modules whose dependencies
  were all in hand, the zero-friction rate is 77% (70/91); all 21 failures
  are proof-body drift (simp normal-form drift 11, application type
  mismatch 2, `dsimp` no-progress 2, instance synthesis 1, tactic-level 3,
  possible renames 2). **DRIFT-STOPs: zero** — no statement-level drift has
  appeared, and the D1-NATIVE fallback has not been triggered.
- The 21 failures gate the frontier (after layers 0–5: 88 COMPILED, and all
  109 blocked modules trace transitively to the failure set). Load-bearing:
  OptimalCylinderPacking (Q3 interface module, `dsimp` failure) and the two
  Probability.Finite copies. Fix pass order: OptimalCylinderPacking, then
  the simp-drift cluster, then the Finite pair — mechanical proof repairs
  only, ported copies with provenance; any meaning-changing repair becomes
  a DRIFT-STOP and a D1-NATIVE decision item.
- Timescale (ESTIMATE, labelled): the compile frontier advances in days at
  observed throughput; if the ~23% friction rate held uniformly, ~350
  modules would need per-site repairs, making full closure weeks-scale
  unless the dominant simp-drift shape collapses into a few recurring
  repair patterns. Layers 6–11 were in flight at this addendum's writing
  (94 COMPILED and rising); layer bands continue upward under the standing
  queue, then the fix pass, then Q3 fidelity checks, Q5 audit, Q6
  dispositions (initial dispositions in QUALIFICATION.md).
- Q5 watch item: the staged `FormalConjectures.Wikipedia.CollatzConjecture`
  module contains a `sorry` token and is imported by two Basic modules —
  the entry-point audit must establish whether any closure depends on the
  sorry-bearing declaration. No staged module declares a custom axiom.


## Erratum note (Dec 31, 2026) — Duplicate §22 numbering

Two addenda carry the number 22, appended concurrently by sibling lanes:
"## 22. Addendum — WCAS crosslab connection scan" (earlier in the file) and
"## §22. D1 port launched — first batches and the friction rate" (the final
section). Neither is renumbered (append-only discipline); cite them by title.
The D1 port section's content is unchanged and its canonical record is
`docs/D1-PORT-RUN-20261231.md`.


## §24. F-1 entrance-mass extraction — ℳ(2048) and ℳ(4096) extracted; tracks below band-max as predicted (Dec 31, 2026)

- Record: `docs/F1-ENTRANCE-MASS-20261231.md` (sha256
  `509b13df11699580cc13d7d86850c676cbfa1e769f5e67b1ca50db02b0ef2ddc`);
  extraction receipt `results/f1-entrance-mass-20261231/f1-receipt.json`
  (sha256 `911ee06a8cb7732042ccfea727a5f1e7a4e7052a840a34ef97fdc5e3ad511fff`).
  Work identity `collatz-f1-entrance-mass-20261231`. FINITE EVIDENCE
  ONLY — exact finite counts, never density estimates.
- Method: the criteria-empirics receipt stored only aggregate entrance
  totals, so the extraction re-ran that lane's own Unit B driver
  verbatim on prod3 (patched only to write out the per-block maxima its
  counters already form; patched driver sha256
  `ea6f71c151f33ef1294351d0045772ccd3d7bcc027d7eefca013fe3cd54049b0`).
  Validation first: at the scan's X = 32,768 probe window the run
  reproduced §22's probe values to all quoted digits — max mu_v = 891
  at R = 512 (891/32,257 = 0.027622) and 680 at R = 1024
  (680/31,745 = 0.021421) — pinning ℳ(R) = max_v mu_v / (X − R + 1),
  starts in [R, X]. At X = 1,000,000 all four extracted (sign, R)
  aggregates match the empirics receipt exactly (blocks, raw basin
  sums, exact entrance masses), and the inversion identity holds on
  every contracted block in all four runs.
- Extracted (X = 1,000,000): positive ℳ(2048) = 10,980/997,953 =
  0.011003, ℳ(4096) = 7,229/995,905 = 0.007259; negative
  ℳ(2048) = 9,741/997,953 = 0.009761, ℳ(4096) = 7,694/995,905 =
  0.007726. Both signs decrease from R = 2048 to R = 4096, continuing
  the scan's decreasing probe pair at the larger window.
- Comparison: at R = 4096, the one point where the empirics band-max
  table has an entry, ℳ tracks strictly below M as F-1 predicted —
  positive 0.007259 against M = 0.026257 (ratio 0.276), negative
  0.007726 against M = 0.050228 (ratio 0.154). At R = 2048 the
  empirics record carries no band-max entry, so no same-record
  comparison is quoted there. ℳ(R) → 0 remains open; no theorem
  changes status.

## §24 — Two further Valbuena papers reviewed: Fourier decay for truncated laws; quadratic cylinder energy (Dec 31, 2026)

Two more papers from the same repository (`x1xhlol/collatz-two-coordinate-obstruction` at `a7275d5a…`), staged today by the books watcher, are reviewed in full at `docs/REVIEW-VALBUENA-TWO-PAPERS-20261231.md` (sha256 `76921d88…`), with exact finite-check receipts and the driver under `results/valbuena-two-papers-review-20261231/`. Both remain UNREFEREED PEER CLAIMS; their claimed Lean bundles were not verified and are not in the D1 port scope.

- **Quadratic cylinder energy (Paper Q): HOLDS AS WRITTEN at paper level.** For the stationary Syracuse law μ on Z_3 (the envelope paper's measure, same p_k and ρ_k), the cylinder energy is polynomially bounded, N_k = 3^k Σ_v p_k(v)² ≤ 24k + 8k² ≤ 32k², by a self-contained argument (fixed-total decoding = Tao Lemma 6.2 re-proved; quotient count; tilted-law moment bound). With Tao's published mixing estimate (Prop. 1.14) it follows that μ has a single density ρ ∈ L^p(Haar) for every 1 ≤ p < 2 with sup_k ‖ρ_k‖_p < ∞, and — by a support-overlap argument applied to the stationary density equation itself, ρ = ½ρ(2·) + (3/2)Lρ — that ρ ∉ L². Exact finite checks on prod3 MATCHED EXACTLY: cylinder probabilities computed as exact rationals by the recursion X =d 2^{−a_1}(1 + 3X′) give N_1 = 5/3, N_2 = 15/7, N_3 = 177005/67963, N_4 ≈ 3.0686 (bounds 32/80/144/224); the finite-level recursion ρ_{k+1} = ½ρ_{k+1}(2·) + (3/2)Lρ_k is exact at every residue for k ≤ 3; decoding injectivity holds in all 46 enumerated (k, A) cases; the L² shadow has ∫a²/∫ρ² = 1/4 exactly and ∫ab > 0 at depths 1–3.
- **What Q does for the branch:** it discharges the occupation review's (§14 layer) L^p flag for the density — the stationary-law paper's E, being a density of the same μ, equals Q's ρ a.e., so E ∈ L^p iff p < 2 and E ∉ L², conditional on the envelope paper's own identification of E as a density of μ. It does NOT touch the Haar-to-integer trace comparison blank: Q's ρ is an a.e. class, the paper itself states that integers are Haar-null and no integer trace bound follows, and the blank stands — sharpened, since any comparison argument must now work at subcritical integrability only and must use the stationary equation (as Q4's proof does on the Haar side), per the reviewed insufficiency counterexample.
- **Fourier decay for truncated Syracuse affine laws (Paper F): HOLDS AS WRITTEN at paper level, constants ineffective.** For every fixed A, |E[χ_{n,ξ}(Φ_k(z))τ(S_k)]| ≤ C_A((n−k+2)/n)^A uniformly in primitive ξ, seed z, and unit-modulus τ(S_k); conditioning on S_k = s costs exactly the factor p_k(s)^{−1} (elementary ±1-phase identity), giving k^{−q} decay on every mass-floored slice (p_k(s) ≥ k^{−B}) throughout d = n − k ≤ k^β, and on the central slice S_k = 2k with no extra hypothesis (p_k(2k) ≥ 1/(4k), verified exactly for k ≤ 30). The k = n endpoint is Tao Prop. 1.17, not claimed as new. Finite shadow (truncated enumeration, tail ≤ 0.0025): maxima over primitive ξ, sampled z, and three twists decrease as k → n at fixed n = 4, 5 in every twist family — consistency evidence only; the stated inequality is not numerically falsifiable because C_A is ineffective. Two load-bearing compressions are named in the review (the Subspace-Theorem step of the finite-cover obstruction; the Tao §7 renewal inputs), audited for shape, not re-derived line by line.
- **What F does for the branch:** nothing for D4 — its object is Fourier decay of finite truncated laws, not the tightness modulus, and its constants are ineffective by construction (Subspace Theorem), so this route cannot yield an effective rate. No bearing on the rigidity layer's consumed inputs and none on the Haar-to-integer blank (disclaimed in the paper itself). Standalone value: the citation, if ever qualified, for super-polynomial deficit decay at polynomially sublinear oversampling on the central slice.
- **Dependency positions:** both papers are independent siblings of the basin paper, the envelope paper, and each other; both are downstream of published Tao only (Q: Prop. 1.14 + Lemma 6.2; F: Prop. 1.17 + §7, plus the classical Subspace Theorem). Neither is consumed by, nor consumes, any branch leaf. No branch theorem changes status; P1/P2 remain open and conditional; the §15 gates stand; D1 continues on the basin scope — qualifying either new paper would be a separate bundle and a separate decision.


## §25 — Frontier F-3: UnitDiagonalDefect proposed and finite-verified (Dec 31, 2026)

The §22 frontier F-3 is worked: the type proposal is drafted as a proper
WST/DUO document at docs/F3-UNITDIAGONALDEFECT-PROPOSAL-20261231.md
(**proposal, not adopted** — adoption is a DUO-math taxonomy decision).
UnitDiagonalDefect is defined as the typed state of a nonperiodic vertex
a at which the predecessor classes undercount the reaching starts by
exactly the diagonal unit: its signature is domain = nonperiodic
vertices of the signed ordinary-map graph, codomain = the witness record
⟨a, diag(a)⟩ whose witness IS the diagonal start n = a itself, and
typed-zero behaviour distinct from exact cancellation (the predecessor
counts fall short by one, they do not cancel), multiplicative
annihilation, the additive identity ε (a term is missing, not adjoined),
projection-kernel membership, and below-resolution unobservability (the
unit is exact at every finite scale; only the density limit divides it
away as −1/X). The three laws are stated in finite and infinite forms,
kept distinct: point law — finite Δ_count(a) = −1 at nonperiodic a,
infinite Δ(a) = 0 (reviewed, §15(D)), related by Δ_count/X → Δ;
cycle law — finite Σ_{a in C} Δ_count(a) = mass(C) − |C|, the −|C|
being one diagonal unit per cycle vertex, infinite Σ Δ(a) = d(C_Γ) by
exact telescoping; partial-sum law — finite J_count(N) = X − N exactly,
infinite J(N) = Σ_{a≤N} Δ(a) by pure algebra wi
## §25. F-4 resolved — window-free residue-class count built; growth-rate transfer REFUTED in the computed range (Dec 31, 2026)

Frontier F-4 (§22, staged INCONCLUSIVE with typed reason
FiniteWindowSaturation; missing witness = a window-free count of
first-crossing words by residue classes) is resolved. Record:
docs/F4-WINDOWFREE-COUNT-20261231.md (sha256 `26ed94c3…`); receipts and
drivers in results/f4-windowfree-20261231/ (Python DP driver `ed2b13d7…`,
C streaming enumerator `a20531ed…`; prod3 and vm1 outputs byte-identical,
driver JSON `5253a02b…`, C counts `585271b8…`).

- **Definition recovered from the lab's own instruments** (joint gate +
  W4 sweep + census driver): first-crossing at word level = non-crossing
  prefixth lim J(N) = d_1 iff no
nontrivial cycles. Use surfaces are listed in the proposal (the §15(D)
review documents and their source, the criteria-empirics §3 record and
receipt-flux.json, the branch's own §§15/17/22 bookkeeping, the W7 /
joint-gate cycle-exclusion companion bookkeeping, the WCAS atlas), with
a name-collision warning: DualBound.lean's "defect identity"
nk · D = n0 · P + S is a different object and is not retyped.

Independent finite re-verification by this lane (fresh driver, exact
integer arithmetic, prod3 pid 2392504; receipts under
results/f3-unitdiagonaldefect-20261231/, driver sha256 d44ac8f6…,
receipt sha256 52427712…): X = 262,144 starts, both signs — point law
at EVERY nonperiodic a ≤ X (262,141 positive es (2^{A_j} ≤ 3^j for j < k, which makes an earlier drop
  impossible for every realizer) with final denominator crossing
  (2^{A_k} > 3^k). Counting is by residue-class data (prefix sums against
  cap_j = ⌊log2 3^j⌋); no start window is used anywhere.
- **The uncapped count is infinite at every length** (proved family:
  prefixes (1,…,1) with final exponent t arbitrary; least-realizer
  construction uniform in t; 24 of 24 instances orbit-verified with
  positive drop). A finite window-free count therefore requires a
  final-step bound; under the lab's own overshoot cap 4 (the census /
  joint-gate / W4 population), the count is finite and is:
  count(k) = 5·P_{k−1}, P_j = number of non-crossing prefixes of
  length j (the final-/ 262,119 negative, zero
failures; a stronger a-range than the prior lanes' a ≤ 4096 at
X = 1,000,000 and a ≤ 1024 at X = 100,000); cycle law exact on all
four cycles (positive {1,2,4}: 262,141 = 262,144 − 3; negative
{1,2}: 86,567 = 86,569 − 2; {5,7,10,14,20}: 84,436 = 84,441 − 5;
17-cycle: 91,116 = 91,134 − 18); partial sums J_count(N) = X − N at
N = 512..8192 in both systems; mass conservation holds. All three laws
agree with the prior lanes' receipts at their scales. Finite evidence
for the type's finite identities; no branch theorem changes status;
the flux gate remains a reviewed conditional criterion.
step interval [lo, lo+4] has exactly five values
  for every prefix).
- **Per-length counts, lengths 1–22, total 312,346,960** — identical at
  every length to the G2 census merged counts and to the re-aggregated
  joint-gate shard sums, now obtained three independent window-free ways
  (DP over (j, A); C streaming enumeration of every word; brute-force
  generation to length 12 with 500 of 500 sampled least realizers
  orbit-verified). The windowed scan's saturation is confirmed as a
  window artefact (at length 10 the window saw 1,199 words; the true
  count is 2,380, and true counts grow at every subsequent length).
- **Growth:** per-length ratios are 2.02–3.12 over lengths 11–22 and
  stay in [2.2000, 3.3238] over lengths 23–200 (DP extension, exact
  integers; count(200) has 88 digits); geometric-mean ratio ≈ 2.79 over
  lengths 23–200.
- **Verdict: the proposed transfer of the reverse-tree bound
  (13/5)(1.34)^t to forward first-crossing counts is REFUTED in the
  computed range.** At length 22 the forward count exceeds the bound's
  value by a factor ≈ 122,938; at length 200 by ≈ 4.79 × 10^61; the
  per-step ratio gap (≥ 2.20 against 1.34, sustained over 178 lengths)
  is the mechanism — forward counts range over all residue classes and
  endpoints, while P_t(y) counts predecessors of one fixed endpoint.
  Consistent with §22's H-2 refutation of the DP-identity form of the
  transfer. Finite-range refutation of the growth-rate statement; no
  asymptotic rate is claimed. For the uncapped definition the question
  does not pose (count infinite). No branch theorem changes status;
  P1/P2 remain open and conditional. (Numbering note: two addenda above
  carry §24 — the F-1 extraction and the two-papers review; this
  addendum is §25, append-only, no renumbering.)

## §25 — Haar-to-integer trace comparison attacked: naive form refuted, blank sharpened to ML-1 ∧ ML-2 (Dec 31, 2026)

The named High-priority blank HAAR-TO-INTEGER TRACE COMPARISON
(§14) was attacked at paper level with exact finite support after
Paper Q's sharpening (§24). Full record:
`docs/HAAR-INTEGER-TRACE-20261231.md`; receipts (driver + exact
output, prod3 and vm1 byte-identical) under
`results/haar-integer-trace-20261231/`.

- **The blank, exact form.** The branch needs, for some
  p ∈ (1, 2): Σ_{a ∈ W_R} (a·d_a)^p ≤ Φ_R(ρ) + o(R^p), with Φ_R
  Haar-controlled at scale o(R^p) — the consuming step is the
  occupation criterion via its sufficient form
  Σ (a·d_a)^p = o(R^p). The band-max target and the cycle-flux
  gate do NOT consume this blank (both are statements about d_a
  directly). The p-range of the sufficient form and Paper Q's
  subcritical range now coincide exactly.
- **REFUTED — the naive form.** "Stationary equation (a.e.) +
  ρ ∈ L^p, p < 2 ⇒ bounds on the density's values at integers"
  is false as stated: the equation, the L^p norms, and all
  cylinder integrals are invariants of the a.e. equivalence
  class, the integers are Haar-null, and g(n) is not ρ(n) — it
  reaches the envelope representative E only through the
  envelope theorem (peer claim). Any valid comparison must
  route through the envelope construction, not through ρ
  pointwise.
- **The reviewed spike IS excluded by the equation — at Q4's
  step.** The §15 (B) spike lies in L^2; Paper Q's squaring
  argument applies to any L^2 stationary density (∫a² = ¼∫ρ²,
  ∫b² = ¾∫ρ², support overlap forces ∫ab > 0, squaring forces
  ∫ab = 0). So the equation excludes the spike, but only as an
  L^2 statement: it yields no subcritical trace information,
  and the true representative E is itself infinite on a dense
  null G_delta — pointwise integer control comes from the
  arithmetic definition of g, not from the equation.
- **SHARPENED BLANK — two named missing lemmas.** (ML-1,
  arithmetic) Σ_{a ∈ W_R} (a·d_a)^p ≤ C_1 Σ_{a ∈ W_R} g(a)^p +
  o(R^p) for some p ∈ (1, 2) — pointwise sufficient form
  d_a ≤ C·G_a·D_a; no direction of this comparison is in the
  branch, and the known floors are lower bounds only. (ML-2,
  analytic) window-uniform Cesàro trace approximation:
  Σ_{a ∈ W_R} |g(a) − ρ̄_{k(R)}(a)|^p = o(R^p) for some
  k(R) with 3^{k(R)} = O(R); the envelope corollary supplies
  only the per-integer Cesàro limit, no rate, no uniformity —
  insufficient by the counting in the record. ML-1 ∧ ML-2
  implies the comparison (global cylinder bound
  Σ_v ρ_k(v)^p ≤ C_p 3^k makes the Haar side O(R) = o(R^p));
  at p ≥ 2 the route is closed by Q4, not merely unproved.
- **Finite checks (exact, prod3 + vm1 byte-identical; driver
  sha 151916d9…, output sha 043acef1…).** N_k reproduced to
  k = 4 and extended: N_5 ≈ 3.5342; ‖ρ_k‖_{3/2}^{3/2} rising
  1.276 → 1.725 (k = 1..5). Window sums Σ_{W_R} ρ_k(a)² =
  8.80 / 93.34 / 118.04 at R = 27 / 81 / 243 — O(R), as the
  (CMP) numerology requires. Successive-level window movement
  is not small against the window sums (ratios 0.66 / 0.075 /
  0.34), and at fixed integers successive differences do not
  decrease monotonically (n = 13: 0.571, 0.827, 0.303, 1.122) —
  the finite shadow of ML-2's missing uniformity. A
  mass-preserving redistribution inside one level-4 cylinder
  leaves ρ_3 unchanged, moves level-4 values by O(1) factors,
  costs Δ‖ρ_4‖_2² = −0.000402 exactly, and breaks the
  finite-level recursion at 6 of 81 residues — the finite
  shadow of the representative obstruction. Finite shadows
  only; no theorem changes status; ML-1 and ML-2 are OPEN,
  ML-1 beneath D1, ML-2 beneath the envelope qualification.

> **Numbering erratum (Dec 31, 2026):** three addenda landed
> under §25 in parallel lanes — the F-3 UnitDiagonalDefect
> addendum, the F-4 window-free count addendum, and the
> Haar-to-integer trace addendum immediately above. All three
> texts are intact and append-only; the Haar addendum is the
> one whose record is `docs/HAAR-INTEGER-TRACE-20261231.md`.
> No renumbering, per the branch's append-only discipline
> (same treatment as the duplicate §22/§23 numberings).

## 26. F-5 addendum — the measure-valued cost bridge: FORMULATED + FINITE-VERIFIED in the task-relative reading; the max-fibre and cardinality readings REFUTED on named instances (Dec 31, 2026)

Frontier F-5 (the WCAS scan's named missing witness, H-1) is
discharged at the level the frontier named it. Record:
`docs/F5-COST-BRIDGE-20261231.md` (sha256 `c0414e02…`); receipts
`results/f5-cost-bridge-20261231/` (driver sha `51cfe87b…`; six
output files computed independently on prod3 and vm1,
byte-identical). The bridge: adjoin the measure cost $C_\mu(A) :=
\mu(A)$ to the Projection lab's $M(P,X,C)$ formalism and read $M$
task-relatively — a reading the Projection programme itself
contains ($b_{\min}(P,f)$). Then (i) every $T$-admissible witness
prices $E_T$ at exactly $\mu(E_T)$ (refinement invariance), so the
capacity target is an $M$-quantity: $\mu(E_{\mathrm{bad}}) = q(r) -
q(R) = M(\pi_R, X, C_\mu; T_{\mathrm{bad}})$; (ii) staged pricing
along the entrance recursion telescopes to $d_v$ under any staging
order, the boundary-flux formula being the set-level price; (iii)
the DUO witness is the typed refinement tree carrying $(d_v, \mu_v,
F(v))$ per node, with $\mu_v = 0$ blocks typed as pure-transport
states (0 such blocks in all six tested quotients). Finite test:
the instrument first reproduces both published receipt sets exactly
(criteria-empirics $E_t$ masses at $R = 512/1024$, both signs; the
scan's probe_A aggregates), then all bridge checks pass — inversion
identity, subtree telescoping, and singleton flux at all 2,304
blocks; flux = greedy = level-order staged pricing on 54 named sets
and 600 seeded random subsets; the finite transport identity
$\#\{m \ge r\} - \#\{m \ge R\} = \mu(T(r))$ exact, nontrivially in
the negative system ($R = 512$: $\mu(T(5)) = 671{,}998$,
$\mu(T(17)) = 348{,}804$). The scan's probe question is answered
affirmatively on its own ground: at $R = 512$ the odd and
upper-quartile sets price at exactly $14{,}257$ and $16{,}875$
under $C_\mu$. The two unrestricted readings are refuted on named
instances: max-fibre semantics prices $\max_v \mu_v = 891$, not the
union masses (that maximum is the F-1 quantity $\mathcal{M}(R)$,
§24); the cardinality cost prices bits ($\lceil\log_2 891\rceil =
10$, $\lceil\log_2 14{,}257\rceil = 14$). The additivity contrast
on one line: $\mu_{\mathrm{odd}} + \mu_{\mathrm{even}} = 14{,}257 +
18{,}000 = 32{,}257$, while max prices combine as $\max(634, 891) =
891 \ne 1{,}525$. Scope: the bridge prices the capacity quantity;
it does not prove the capacity hypothesis, density existence, or
D4, and it imports no Projection theorem — H-1 is upgraded to a
partition-level match with a priced bridge whose boundary of
validity is §4 of the record. A Projection-topic handoff carries
the receipt; the Projection tree is not edited.

## 27. ML-1 finite test — the arithmetic comparison's finite shadow: FINITE-SUPPORT (Dec 31, 2026)

Addendum from the ML-1 finite-test lane (work
`collatz-ml1-finite-test-20261231`). Record:
`docs/ML1-FINITE-TEST-20261231.md` (sha256
6a20e3aacf2490d4a155f584fa55d4488542c15223aa7501feff48abd5646cb8);
receipts `results/ml1-finite-test-20261231/` (driver sha256
bcc40512…; receipt sha256 db7242cd…, 18,509,942 bytes, prod3 and
vm1 outputs byte-identical). Exact arithmetic only; finite
evidence only — ML-1 remains OPEN and this addendum changes no
theorem status in the branch.

The definitions are recovered verbatim from the basin paper's
TeX (no ambiguity, no DEFINITION-BLOCKED outcome): weight
w_N(q) = P_N(q)^{-1} = q·3^r/(N·2^ℓ) on the first-hit path,
D_N the natural weighted density, g(N) = δ·B_N·N·D_N with
δ = (1/2)·log(4/3) (the flagged convention confirmed in the
source). On all windows tested every target is nonperiodic, so
G_a = 1 and the pointwise ratio is ρ_a = d̂_a/D̂_a = cnt_a/ŵsum_a,
the harmonic mean of the correction products P_a(q) over a's
basin starts. The instrument reproduces the occupation lane's
pinned figures exactly (52,179 vertices per system; R = 4096
band sums 37,334 / 7,254,728 / max 844 positive, 41,973 /
13,539,939 / max 1,691 negative) and the negative cycle masses
of two independent lanes (10,764 / 10,644 / 11,360 at
X = 32,768; 86,569 / 84,441 / 91,134 at X = 262,144).

Findings (windows R ∈ {512, …, 16384}, cutoffs X ∈ {32,768,
262,144}, both systems):

- Pointwise form: sup_a ρ_a ≤ 1.0475 in the positive system at
  every window and cutoff (argmax stable: a = 719, 1079, 2429
  for R ≤ 2048; a = 5831, 9841, 23813 for R ≥ 4096, where
  ρ_max ≈ 1.0027); the largest correction product realized
  anywhere is 1.08205773, already attained at X = 32,768.
  Between cutoffs ρ_max moves ≤ 3.2×10^{-4}. The paper's
  comparison constant P_0 is ineffective; the realized
  products are governed by the smallest odd states that can
  precede a target (a state can precede a only if a lies on
  its forward orbit, and the smallest states' orbits fall to
  the cycle without reaching high windows).
- Summed form at p = 3/2: Σ_{W_R} (a·d̂_a)^{3/2} ≤
  C_1 · Σ_{W_R} ĝ(a)^{3/2} holds in finite shadow at every
  tested (R, X) with explicit C_1(R; X) ∈ [18.354, 19.389]
  (certified brackets in the record; worst case at R = 512),
  against the forced floor δ^{-3/2} = 18.330… — the realized
  ratio Σ(a·d̂)^{3/2}/Σ(a·D̂)^{3/2} ∈ [1.00130, 1.05780].
- Negative control: same bounded, scale-stable behaviour
  (ρ_max ≤ 1.0104, C_1 ≤ 18.459) with the signed weight; its
  cycles have β > 1, so the paper's g has no instance there —
  the control tests the comparison's arithmetic shape only.

Typed outcome: FINITE-SUPPORT for ML-1's shape in both forms.
What a proof still needs is a uniform bound on correction
products along first-hit paths; the finite evidence indicates
such a bound, if it exists, is set by small-state path factors
of the size seen here rather than by anything P_0-scale.
Nothing here is a density claim, and D1 remains the
qualification path for the densities themselves.

## 28. F-1 entrance-mass statistic at larger scales — ℳ(R) extended to R = 65,536; trend continues (Dec 31, 2026)

Addendum from the F-1 larger-scales lane (work
`collatz-f1-larger-scales-20261231`), continuing §24. Full record:
`docs/F1-LARGER-SCALES-20261231.md` (sha b5d09b69…); receipts in
`results/f1-larger-scales-20261231/`.

- **Instrument validated before extending.** The F-1 lane's patched
  entrance driver (sha ea6f71c1…) was re-run through a harness
  carrying `scaling_R` byte-identical (f1_ext.py sha e3d8b000…)
  and reproduced ℳ(4096) EXACTLY in both signs at X = 1,000,000:
  positive max mu_v 7,229/995,905 at block 3844 (max d_v 392,435,
  matching §24's quoted value), negative 7,694/995,905 at block
  2878; inve
## §26. Addendum — D2 closed: a rigorous closed-form upper bound K̄ ≥ K_seed is DERIVED (Dec 31, 2026)

Record: `docs/D2-KSEED-BOUND-20261231.md` (sha256 13425df7…), receipts
`results/d2-kseed-bound-20261231/`. Typed outcome: **BOUND DERIVED** —
D2 as respecified (completeness-only, Hugh Dec 31, 2026, 11:27 AM) is
discharged at the level it asked for.

What was recovered: K_seed's definition chain is fully explicit in the
source. The paper (eq:ct-seed-multiplier; scope section) and the Lean
(`BoundedPredecessorDensity.lean`, `BoundedFrozenSeed.lean`) agree by
definitional unfolding: K_seed = 4^{(16^b+3)·3^{q0}+1} with b = 2^80,
q0 = ndRootCoreBackwardConductor b k0 G, k0 = explicitSeedFloor b G / 4,
G = explicitLogarithmicSeedGersion identity on every block in both runs.
- **Extended values** (X = 1,000,000 window, starts in [R, X];
  prod3 positive pids 2842061/62/65/67, vm1 negative pids
  1344633–36; identity on every block, sum mu_v = start count,
  and t = 0 flux agreement in all eight runs): positive
  ℳ(8192) = 2,924/991,809 = 0.002948, ℳ(16384) = 1,585/983,617
  = 0.001611, ℳ(32768) = 764/967,233 = 0.000790, ℳ(65536)
  = 451/934,465 = 0.000483; negative ℳ(8192) = 2,839/991,809
  = 0.002862, ℳ(16384) = 1,868/983,617 = 0.001899, ℳ(32768)
  = 862/967,233 = 0.000891, ℳ(65536) = 495/934,465 = 0.000530.
- **TREND CONTINUES.** ℳ(R) decreases STRICTLY at every doubling
  from R = 2048 through R = 65,536 in BOTH signs — no rise at
  any of the eight new points. Finite log-log observation
  (labelled as such): per-doubling local exponents 1.30, 0.87,
  1.03, 0.71 (positive) and 1.43, 0.59, 1.09, 0.75 (negative);
  overall exponent over 4096 → 65,536 is alpha ≈ 0.98
  (positive) / ≈ 0.97 (negative) — the finite shadow falls
  roughly like 1/R over this range. Not an asymptotic rate
  claim.
- **Ratio to the band maximum** (Unit A empirics window, starts
  1..262,144 — the same cross-window comparison as §24):
  positive falls monotonically, 0.276 → 0.112 → 0.093 → 0.047
  → 0.031 (the band maximum's own overall exponent over the
  range is only ≈ 0.19). Negative is non-monotone (0.154,
  0.061, 0.082, 0.039, 0.073): the rises are denominator
  effects — the neration b C. Every leaf unfolds to an
explicit expression: the seed floor is a recursion with the source's own
proved bound b ≤ F(b,n) ≤ b·2^n; the conductor is a recursion whose
one-step horizon is H(x) = x + ⌊3x/5⌋; the generation is
20000·(clog₂(2^467·b·16^b·(C+1)) + 64); and C unfolds through the
renewal coefficient (32·6409·C_thr)^6409 to the monotonicity threshold,
a max of three explicit thresholds whose only deep ingredient is
Pmax = (f^[R−1]) T for the explicit cubic map
f(q) = q + T + 1 + 10·8^32768·(q+1)^3, with T = 64090·2^{3·2^170} and
R ≤ 2^{4·2^170+19}. No quantity in the chain is defined by an unbounded
search or an ineffective existence statement; the paper's
"noncomputable" flag is classical-choinegative band maximum carries cycle-component
  basin mass and drops sharply at R = 65,536 (0.022980 →
  0.007271) — while ℳ itself decreases at every step in that
  system too. The monotone object in both systems is ℳ(R).
- ℳ(R) → 0 remains OPEN. Finite evidence only; no theorem
  changes status.
ce packaging around explicit
expressions. (This supersedes the intake record's framing of K_seed as
having "no value anywhere": it has no *evaluated* value, but its
definition is a closed expression tower, and that is what D2 needed.)

The bound: propagating explicit majorants through the chain (iterate
majorant Pmax ≤ (2^98310·(T+1))^{3^{R̄}}; conductor
q0 ≤ 2^{89+Ḡ}; threshold, mixing, and generation majorants as in the
record §2, steps B1–B8; the 17 elementary steps checked by exact integer
arithmetic on prod3 and vm1, byte-identical, ALL PASS) gives

K_seed ≤ K̄ := 4^{2^{2^{q̄+3}}}, with q̄, Ḡ, C̄, C̄_thr, P̄, R̄, T the
explicit expressions displayed in the record §2 — a closed form in the
source parameters (2^80, 2^170, 6409, 8192, 32768) only.

What it buys, stated plainly (record §3): the component criterion
M·q(M) < 3/(256·K̄) is now a statement with a fully explicit constant —
the branch's quantitative core is logically complete — and it buys no
usable cutoff: log₁₀(3/(256·K̄)) ≈ −0.602·2^{2^{q̄+3}}, no M ≥ 1 is
certifiable from q(M) ≤ 1 alone, and D4's effective rate remains the
operative blocker, now against a constant of tower height five over
2^170. The bound loses little: K_seed itself already sits at tower
height four over 2^80 (q0 ≥ G·2^80 from the conductor sum). D2 is
closed; nothing else in the branch changes status — the density
results still rest on D1 for qualification and on D4 for effectivity.

Erratum note (Dec 31, 2026, D2 lane): the §26 addendum above was
appended twice in error by the lane's own landing script (a verification
re-run re-executed the append), and the duplicate copy was removed the
same run by truncating the file back to the single-copy state —
verified: size 115,364 B, sha256 74c28adc…, §26 header count exactly 1,
tail byte-identical to the addendum's end. No other lane's text was in
the removed span (the duplicate was the file's tail throughout).

> **Splice erratum (Dec 31, 2026, F-1 larger-scales lane):** the
> §28 addendum above and the D2 lane's §26 addendum were appended
> concurrently and interleaved at the 750-byte chunk boundaries
> (the §28 chunks sit at offsets 0/1500/2250/3750 of the region
> after the pre-append size 109,808, with §26 chunks between
> them). De-interleaving was verified byte-exact per chunk: both
> addenda are complete and no text was lost from either. The
> canonical, unspliced F-1 record is
> `docs/F1-LARGER-SCALES-20261231.md` (sha b5d09b69…).

## §25 addendum (fourth) — ML-2 finite shadow: levels 6–7 and the summed Cesàro defect (Dec 31, 2026)

Record: `docs/ML2-FINITE-SHADOW-20261231.md` (sha d8c3d94f…);
receipts `results/ml2-finite-shadow-20261231/` (driver sha
e748a54e…, receipt sha a22b74da…, prod3 + vm1 byte-identical,
all 13 validations against the Haar record pass). The Haar
lane's exact recursion was extended to k = 6, 7 in integer-count
form: N_6 ≈ 4.0003, N_7 ≈ 4.4658 (still growing — the L²
shadow), ‖ρ_k‖_{3/2}^{3/2} rising to 1.800 / 1.866. The summed
defect ML-2 asserts, D(R) = Σ_{a ∈ W_R} |g_fin(a) −
ρ̄_{k(R)}(a)|^{3/2} with g_fin the ML-1 lane's recovered finite
trace (δ·a·D̂_a at cutoff X; X = 32,768 and 262,144 agree to
≤ 0.5% in every ratio), at R = 81 / 243 / 729 / 2187:
D(R)/R^{3/2} = 0.0221 / 0.0610 / 0.0353 / 0.0336 under the
schedule k(R) = log_3 R, and 0.0234 / 0.0629 / 0.0365 / 0.0345
under k(R) − 1. Typed outcome **FINITE-AGAINST** (scoped: against
ML-2 being visible at these levels, not against ML-2): the
ratio is NOT monotone (rises 81 → 243 under both schedules, so
finite support fails at the first step); where it falls, the
fall is the volume factor — D(R)/R grows (0.199 → 1.573), the
mean per-integer defect does not shrink (0.98 / 1.94 / 1.33 /
1.38), the maximal single defect grows linearly in R (max/R
≈ 0.036 → 0.072; at R = 2187 one element contributes ≈ 58% of
the sum), and the schedule choice changes nothing (< 6%).
Fixed integers: n = 13's differences at k = 6, 7 drop to 0.147 /
0.173 (the k = 5 excursion does not repeat) but its Cesàro means
still drift ≈ 0.07 per level (1.780, 1.706); n = 10 throws a
fresh 0.956 excursion at k = 6. Successive-level window movement
ratios stay non-monotone (0.66 / 0.075 / 0.34 / 0.090 / 0.147).
Push recorded in the lane record: ML-2's content sits in the
large-g tail — the summed form split at a growing threshold has
its tail in exactly ML-1's Σ g(a)^p territory; ML-2 standalone
gets no finite support at these scales. ML-2 remains OPEN; no
branch theorem changes status.

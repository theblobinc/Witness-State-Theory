# Review — ChatGPT residue-class logarithmic rigidity (triadic + all-moduli + WCAS replay)

Dec 31, 2026 (America/Whitehorse). Independent review by Us of the ChatGPT
session's contribution relayed by Hugh on Dec 31, 2026: the documents
`docs/CHATGPT-TRIADIC-LOG-HARMONIC-RIGIDITY-20261231.md` (sha256
`2ffd788eda387049f2bfddff27eff45afba9ff337fd1a4120665717b9961d4d7`),
`docs/CHATGPT-ALL-MODULI-LOG-RIGIDITY-20261231.md` (sha256
`c79270a7b7c1c32dadef121a489bb478ea76effaa59dda6f868476b2b388ee93`), and
`docs/CHATGPT-LOG-RIGIDITY-WCAS-REPLAY-20261231.md` (sha256
`3fb95d6ac2194f994f8d156c9698b2a62ce2b19271a930bdf92af7d0393ed585`),
with coordination events 228901, 228907, 228913. Context: the branch
record `docs/DENSITY-ROUTE-BRANCH-20261231.md` (§§1–11), the dyadic
saturation review `docs/REVIEW-CHATGPT-DYADIC-SATURATION-20261231.md`,
and the Tao tightness review
`docs/REVIEW-CHATGPT-TAO-TIGHTNESS-LOGSAT-20261231.md`.
External source intaken in this lane:
`docs/LTS-VALBUENA-STATIONARY-LAW-INTAKE-20261231.md`.

**Standing scoping (the author's own, preserved throughout):** the
stationary-law input is a SEPARATE unqualified external leaf used ONLY
for this obstruction. It is not a prerequisite for any existing closure
route, and nothing in this review adds it to one. All external theorems
remain PEER CLAIMS, unrefereed, unqualified by Us. Neither Collatz nor
Hodge leaf 92 is affected by these results.

Notation: S(n) = n/2 (n even), (3n+1)/2 (n odd); F is any set of positive
integers with exact S-invariance (n in F iff S(n) in F) — the failing set
{integers never reaching 1} is the case of interest, and it is exactly
S-invariant, including at n = 1 (S(1) = 2 reaches 1; 1 reaches 1).
L_X(F; r, M) = H_X^{-1} sum_{n <= X, n in F, n = r mod M} 1/n.

---

## Part A — Conditional logarithmic equidistribution

**Verdict: HOLDS AS WRITTEN** (the two documents taken together), with
the structure, the minimal assumption, and the quantifier scope made
explicit below. The derivation is correct at each step we checked.

### A1. What the assumption buys, and what the derivation adds

The single external input is: the canonical Syracuse stationary
probability pi for the chain A_a(x) = (3x+1)/2^a on Z_3, weights
2^{-a}, is **equivalent to Haar measure lambda restricted to the units
U** (and supported on U). This buys exactly one thing: transfer of
almost-everywhere statements between pi and lambda on U, in both
directions, at the two points of §3 of the triadic document where the
transfer is used (A3 below).

Everything else is derived in the documents, and we verified it:

- **Subsequential extraction (§1).** For any sequence X_j -> infinity, a
  diagonal subsequence makes L_X(F; r, 3^k) converge for every (k, r)
  simultaneously (countably many pairs). The limits mu_k(r) are the
  cylinder masses of a finite measure mu on Z_3 dominated by lambda
  (each class mass is at most the class's own logarithmic density
  3^{-k}), so mu = f·lambda with 0 <= f <= 1 a.e. The total mass delta
  is a *subsequential* logarithmic density of F; no existence of a
  global limit is assumed anywhere.
- **The harmonic equation (§2).** Splitting the class {n = r mod 3^k}
  by parity and using exact S-invariance of F (no independence
  assumption between parity and F is used — this is the document's key
  exact step, and it is correct): even n = 2y contribute through
  y = r/2 mod 3^k with weight 1/(2y); odd n correspond bijectively to
  y = (3r+1)/2 mod 3^{k+1} with weight 3/(2y-1) = 3/(2y) + O(1/y^2),
  the error being summable, hence negligible after normalization.
  The limit identity mu_k(r) = (1/2) mu_k(r/2) + (3/2) mu_{k+1}((3r+1)/2)
  is exact, and its Haar change-of-variables form
  f(x) = (1/2) f(x/2) + (1/2) f((3x+1)/2), iterated on the first
  summand, gives f(x) = sum_{a>=1} 2^{-a} f(A_a(x)) lambda-a.e.
- **Rigidity of f (§3).** Stationarity of pi applied to the bounded
  function f^2, together with the harmonic equation, makes the Jensen
  variance integral vanish, so f(A_a x) = f(x) for pi-a.e. x and every
  a simultaneously; hence f·pi is itself a stationary probability
  (after normalization, when its mass is positive). Uniqueness of the
  stationary probability is **proved in the document**, not assumed:
  every A_a contracts 3-adic distance by exactly the factor 1/3
  (A_a(x) - A_a(y) = 3(x-y)/2^a and 2^a is a 3-adic unit), so coupling
  two copies of the chain with the same exponents drives their
  distance below 3^{-t} after t steps. Therefore f is constant pi-a.e.,
  hence lambda-a.e. on U by equivalence. The harmonic equation then
  extends the constant to all of Z_3: for x in 3Z_3 every A_a(x) is a
  unit (3x+1 is prime to 3), so f(x) is an average of the constant.
  Conclusion: mu_k(r) = delta/3^k for **every** convergent subsequence,
  with delta that subsequence's total mass.
- **Removal of the existence assumption.** Since every subsequence has
  a further subsequence on which the difference
  L_X(F; r, 3^k) - L_X(F)/3^k converges, and on each such subsequence
  it converges to 0, the difference tends to 0 along the full sequence.
  The document's headline — equidistribution across 3^k classes
  **without assuming the global logarithmic density of F exists** — is
  correctly proved, not merely stated.

### A2. The all-moduli bridge — the crux

The triadic document alone covers moduli 3^k (§§1–3) and 2^k·3^l (§4:
on a dyadic cylinder the k-step parity word is constant, S^k is the
affine map n -> (3^s n + c)/2^k, a class mod 3^l on the input selects
exactly one class mod 3^{s+l} on the output, and the weight conversion
1/n = (3^s/2^k)(1/y) + O(1/y^2) with constant-factor cutoff changes
being o(1) in normalized logarithmic mass — all verified). **Arbitrary
M does not follow from the 3-adic stationary law alone, and the
companion document does not pretend otherwise: it supplies a genuine
additional argument.** We checked it:

- Work on Z_3 x Z/m, m coprime to 6, with product Haar. The same
  subsequential extraction and the same exact pullback recurrence go
  through with odd moduli q = 3^k·m: multiplication by 2 is invertible
  in both coordinates, and A_a is Haar-nonsingular (multiplication by
  3 is invertible mod m).
- The product law pi x uniform(Z/m) is stationary: each A_a permutes
  the Z/m coordinate (3 and 2 are both units mod m), and pi is
  stationary in the Z_3 coordinate. It is equivalent to product Haar
  on U x Z/m by the **same** external assumption (the Z/m factor is
  finite and uniform, so equivalence there is elementary). No second
  stationary law and no independence hypothesis on F is introduced.
- Uniqueness on the product is proved by irreducibility of the finite
  quotient chains on (units mod 3^k) x Z/m. We verified the group
  identities in the document by hand: with A_1, A_2 the a = 1, 2 maps,
  A_1 ∘ A_2^{-1} is x -> 2x, composing with A_1 gives x -> 3x+1, and
  the commutator-type combination of x -> 6x+2 and x -> 6x+1 is the
  translation x -> x+1 (all maps taken mod m, where 6 is invertible);
  so the generated group is transitive on Z/m. The 3-adic coordinate is
  handled by the length-k suffix: after any k steps the output mod 3^k
  is independent of the input (the 3^k·x term vanishes mod 3^k), and
  every unit residue is achievable from 0 — our replay verified this
  reachability computationally for k = 1..4 (Part C). Non-unit states
  enter the units in one step. Hence a unique stationary probability
  on each finite quotient, and on the projective limit.
- Jensen + uniqueness then give f constant on U x Z/m, the harmonic
  equation extends it to all of Z_3 x Z/m, and crossing with a dyadic
  cylinder (the §4 affine-output argument with modulus 3^s·q) yields
  the stated conclusion for **every** fixed M >= 1 and every r:
  L_X(F; r, M) - L_X(F)/M -> 0.

Assessment: the bridge is legitimate and complete as written. What the
assumption buys is confined to the Z_3 factor; the extension to prime
factors other than 3 is carried by the elementary permutation action
on Z/m plus irreducibility, both supplied and correct.

### A3. Minimal assumption actually consumed

The derivation consumes equivalence on U in **both** directions, at
distinct steps: pi << lambda|_U is used to know the harmonic equation
(which holds lambda-a.e.) holds pi-a.e.; lambda|_U << pi is used to
promote "f constant pi-a.e." to "f constant lambda-a.e. on U". Neither
direction alone suffices for both steps, and support of pi inside U is
also used. So "equivalent to Haar on the units" is exactly the minimal
form; the derivation does not consume the uniform lower bound's
magnitude. The published theorem intaken in this lane is strictly
stronger (a pointwise bound E >= c > 0 on all of U for the canonical
density): see the intake record. Recorded precision: the published
theorem's proof itself imports the basin paper's arithmetic inputs, so
this leaf is not independent of the basin development (intake record
§4) — a dependence of the *external leaf*, not a gap in the rigidity
derivation.

### A4. Quantifiers and edge cases

The statement is for fixed M and fixed r as X -> infinity; nothing
uniform in M is claimed or proved, and no rate is given. All residues
are covered uniformly by the measure argument, including classes with
gcd(r, M) > 1, even classes, and classes divisible by 3: no class is
treated trivially, and none needs to be — F's possible intersection
with a class is never estimated directly; the mass is forced by
invariance plus rigidity. (For orientation only: even classes inherit
their mass through the doubling branch, which is the (1/2) rho term of
the harmonic equation; multiples of 3 in F are unconstrained a priori
and are handled by the same argument.) The claimed consequence is
confirmed with one precision: **if** d_log(F) = delta exists, then for
delta > 0 every fixed class has relative logarithmic failure density
exactly delta (divide the difference statement by L_X(F) -> delta);
for delta = 0 the statement is the absolute one, both sides being 0.
The signed (3n-1) variant satisfies the analogous conditional result
by reflection x -> -x on Z_3, as the document states; the rigidity is
therefore sign-blind, a negative control rather than evidence toward
convergence.

## Part B — Periodic-approximation obstruction

**Verdict: HOLDS AS WRITTEN, with its existence hypothesis made
explicit** (the triadic document states it "with total log density
delta"; the hypothesis is load-bearing and is recorded here as part of
the claim): assume d_log(F) = delta exists, in addition to the Part A
assumption.

- **Algebra verified.** Let P be periodic of period M and logarithmic
  density p (for periodic sets logarithmic and natural density agree
  and equal the class proportion). P is a finite union of classes
  mod M; Part A applies to each class, the finitely many o(1) errors
  sum to o(1), so d_log(F ∩ P) = delta·p. Hence
  d_log(F △ P) = delta + p - 2·delta·p = delta(1-p) + (1-delta)p,
  exactly as claimed. Finiteness of the union is what makes the error
  control work; no uniformity in M is needed or used.
- **Infimum verified.** The right side is linear in p:
  delta + p(1 - 2·delta). Achievable p = a/M are dense in [0,1], and
  the endpoints are themselves periodic (P empty gives p = 0 and
  distance delta; P = all integers gives p = 1 and distance 1-delta),
  so the infimum over all periodic P is min(delta, 1-delta) and is
  **attained** by the two trivial periodic sets; no nontrivial periodic
  set does better. The document's "attained by empty or full" is
  correct.
- **The no-existence caveat.** Without assuming delta exists, Part A
  alone does not yield the formula: d_log(F △ P) need not converge.
  The correct unconditional form is a limsup/liminf statement. This
  does not affect the document, which assumes delta in §5, but any
  quotation of the obstruction must carry the hypothesis.
- **Consequence for the dyadic-saturation branch (recorded in branch
  §12).** The dyadic review's consequence (ii) rested in part on an
  alternative premise: periodic approximability of the true basin.
  Part B **refutes that premise whenever 0 < delta < 1**, conditionally
  on the stationary-law leaf and on delta existing: every periodic P
  then has logarithmic symmetric-difference distance at least
  min(delta, 1-delta) > 0 from F, so no sequence of periodic sets can
  approximate F with vanishing error. The same conclusion covers the
  natural-density reading of approximability, since vanishing upper
  natural density of F △ P would force vanishing upper logarithmic
  density. Scoping, precisely: (i) this closes the periodic-
  approximation premise **as an independent route** — in the remaining
  case delta = 0 it is satisfiable only trivially (P empty already has
  distance 0), so a proof through it would have to exclude
  0 < delta < 1 by other means first; it is a dead end as a shortcut,
  exactly as the author frames it. (ii) It does **not** touch the
  branch's main-line premise — relative density-one convergence inside
  the progression -1 mod 3^k (now in logarithmic form, branch §11):
  under Part A that premise is equivalent to delta = 0 itself, i.e. it
  remains a reformulation of the target, not a shortcut and not a
  contradiction. (iii) It does not exclude 0 < delta < 1, prove
  delta = 0, or advance the conjecture; combined with Valbuena basin
  positivity (which would exclude delta = 1), it says a hypothetical
  intermediate failure density would be invisible to every periodic
  test — the obstruction's actual content.

## Part C — WCAS finite experiments: independent replay on prod3

**Verdict: MATCHES EXACTLY on every number.** The reviewer's own driver
(`results/log-rigidity-review-20261231/log_rigidity_driver.py`, sha256
`27e9cf5985c95ceb51073e1d2790ff1c745d6fb7e75d6054fb2576dceab93d55`),
written from the replay document's specification — not from the
author's code, which was not run — was executed on prod3; receipt
`results/log-rigidity-review-20261231/receipt-prod3.json` (sha256
`45b6a5e5097bbee67025c672c0d1bb15bd3c249d353311040e95995ab14fae19`),
exit code 0. (The author's runs were on prod4, the peer's placement;
ours ran on prod3 per standing rules.)

- **Guarded affine checks: 8,544 — reproduced exactly**, and the count
  is fully determined by the specification (sum over k = 1..5 of
  2 signs · min(L_k, 12) exponents · 3^k residues, L_k = 2·3^{k-1}:
  12 + 108 + 648 + 1,944 + 5,832). In our formulation each check
  verifies the branch value y = (3x + sigma)·(2^a)^{-1} mod 3^k
  satisfies 2^a·y = 3x + sigma (mod 3^k) and is a unit; zero failures.
- **Exact stationary quotient laws, k = 1..5, both signs:** the two
  seed distributions (at 0 and at 1) pushed forward k times coincide
  exactly; the common vector is an exact fixed point of the weighted
  pushforward; its support is exactly the units; total mass is exact.
  Minimum normalized cell densities reproduce the author's displayed
  values to every printed digit — 1, 0.2857142857, 0.1645895561,
  0.1449161142, 0.1080339201 — with exact values recorded in the
  receipt (k = 2: 2/7; k = 3: 1598/9709; k = 4 and 5 in the receipt).
- **Reflection agreement:** the sigma = -1 stationary table is exactly
  the reflection x -> -x of the sigma = +1 table at every level.
- **Mixed-modulus graphs: 24 quotients, 48/48 signed cases, 268,380
  directed edges, largest graph 630 states — all reproduced exactly;**
  every graph's edges stay inside the state set and every graph is
  strongly connected (breadth-first search on the graph and on the
  reversed graph). The edge total is determined by the specification
  (adjacency-set cardinalities summed over all cases); the 630-state
  maximum is the k = 3, m = 35 quotient (945 residues, two-thirds of
  them prime to 3).
- **Reviewer's additional check:** the suffix-reachability step of the
  all-moduli irreducibility argument (Part A2) — from 0, exactly k
  branch steps reach precisely the unit residues mod 3^k — verified
  for k = 1..4.
- **Scoping confirmed.** These are finite quotient computations. The
  minimum cell densities at levels 1..5 are positive but decreasing,
  and no finite level certifies a uniform continuum lower bound; the
  replay neither establishes nor tests the stationary-law equivalence
  (the author's own scope note says the same). The sign-blindness
  conclusion is correctly scoped: the positive and negative systems
  have identical finite stationary and connectivity behaviour under
  reflection, so this modular machinery cannot distinguish them —
  consistent with the dyadic review's sign-blindness finding and with
  the censored first-hit replay (Tao tightness review, Part C).

## Part D — Source intake

**Verdict: paper located and intaken; the published theorem implies the
consumed assumption and is stronger.** Full record:
`docs/LTS-VALBUENA-STATIONARY-LAW-INTAKE-20261231.md`; corpus copy in
the WCAS corpus at
`imported-papers-20261231/valbuena-syracuse-stationary-law-20261008/`
(PDF sha256 `8525cef1cda701874bcea9115670bab915091b0a1e5959b87a44a7c23493388f`,
.tex sha256 `522693c1f61c233f56f7d95e31c58a266ee81729d3628f2656f55a418cd01a78`,
MANIFEST.md), from the pointer given verbatim in the triadic document:
the same GitHub repository as the basin paper, commit
`a7275d5a73814d3d9a400c6fe6577de9542b03a3`, files
`paper/positive-stationary-envelope.pdf` / `.tex`. The paper is
"A positive semicontinuous density for the Syracuse stationary law",
Lucas Valbuena, 8 October 2026. Its Theorem 1 states mu = E·lambda
with E vanishing off the units and E >= c > 0 at every unit, which
implies the equivalence the derivation consumes (intake record §3);
it is proved in the paper, but its proof imports the basin paper's
arithmetic inputs — including the uniform floor g(n) >= c_0 > 0 that
produces the constant c — so the leaf's qualification is downstream of
the basin development plus this paper's own envelope argument (intake
record §4). It remains an unrefereed PEER CLAIM.

## Summary of verdicts

- (A) Equidistribution, all fixed moduli, no density-existence
  assumption: **HOLDS AS WRITTEN** (conditional on the separate
  stationary-law leaf; minimal consumed form = equivalence to Haar on
  the units; the all-moduli bridge is a genuine, verified additional
  argument in the companion document, not a silent extension).
- (B) Periodic-approximation obstruction: **HOLDS AS WRITTEN** under
  its stated hypothesis that d_log(F) = delta exists; infimum
  min(delta, 1-delta), attained by the trivial periodic sets. It
  conditionally closes the dyadic route's periodic-approximation
  premise as an independent route when 0 < delta < 1; the progression
  premise (main line) is untouched.
- (C) Finite experiments: **MATCH EXACTLY** on independent replay on
  prod3 (8,544 guarded checks; 48/48 signed cases; 268,380 edges;
  630-state maximum; reflection agreement; universal strong
  connectivity), with the author's finite-only scoping confirmed.
- (D) Intake: **complete**; published theorem implies and exceeds the
  consumed assumption; dependence on the basin paper's inputs recorded.

## Coordination

Ack attempts for events 228901, 228907, 228913 and the closing handoff
under work_id `collatz-log-rigidity-review-20261231` are recorded at
the end of the branch record §12 addendum; the known numeric-id ack
limitation applies (see §11's record for events 228876/228881). This
review document and the branch addendum carry the full substance
regardless of the ack surface.

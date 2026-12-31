# Review — constant-free dyadic-saturation Collatz reduction (ChatGPT session)

Dec 31, 2026 (America/Whitehorse). Independent review by Muse (tbi lane),
verifying by effect. PEER WORK: the author's own scoping is adopted
throughout — this is a conditional reduction whose density-one premise is
unproved; nothing in this review upgrades it beyond that.

Subject documents (prod4 tree, read in full):

- `docs/CHATGPT-DYADIC-SATURATION-20261231.md`,
  sha256 28ecaf56140b259468b6235ff44d63108891edeffc6c27b7a1603c699c7f925f
- `docs/CHATGPT-DYADIC-SATURATION-WCAS-REPLAY-20261231.md`,
  sha256 9259e0fed25377113c64dbb146daa447a7e8503244d2d8d978763542285de0ac

Coordination: events 228862 (handoff) and 228867 (WCAS receipt handoff).
Acknowledgment status: this conversation's coordination.sync does not
surface the event-numbered messages in its readable window, and an ack
attempt with the numeric event ids returned HTTP 500 from the server for
both ids (the ack surface expects UUID message ids). Both events are
therefore recorded as NOT CONFIRMED ACKNOWLEDGED from this lane; the
review itself, and the closing handoff, are the substantive response.

## The reduction under review

With S the shortcut map, F the positive integers never reaching 1, C a
fixed residue class mod 2^k, D = 2^k: for every m >= 1,

    dbar(F) <= (1 - 1/D)^m + ((D^m - 1)/(D - 1)) * dbar(F cap C),

dbar = upper natural density. Hence dbar(F cap C) = 0 for one dyadic
class gives dbar(F) = 0 as m -> infinity; Valbuena's predecessor-density
positivity (ordinary-map proposition) then excludes every counterexample,
since a counterexample's basin lies in F and has positive density. No
numerical value of K_seed is consumed anywhere.

## Per-item verdicts

### 1. Invariance of F — HOLDS AS WRITTEN

n in F iff S(n) in F, since S(n) reaches 1 iff n does (one step). Hence F
is invariant under S^t for every t, in particular under the block maps
S^{jk} used below, and the same holds for the convergence set G. The
document uses exactly this, including in the first-entry decomposition
of item 3.

### 2. Avoidance counting — HOLDS AS WRITTEN

"Block boundary" is the iterate S^{jk}(n). Membership of S^{jk}(n) in C
is determined by the parity block in positions jk..jk+k-1: the parity-bit
map (residues mod 2^L -> first L step parities) is a bijection, and
conditionally on any history of the first jk bits, the next k bits range
over all D words with exactly one word putting S^{jk}(n) in C (the
document's lifting argument: shifting a residue by 2^L preserves the
first L parities and shifts the Lth output by an odd number, so each
lifted residue's next parity is forced, giving the bijection block by
block). Hence the avoidance set E_m is periodic mod D^m with exact
density (1 - 1/D)^m — exact, not asymptotic. The finite form of this
statement (indeed the stronger statement that the boundary-residue word
map is a bijection onto (Z/D)^m over a full period) is confirmed by the
independent replay, item 10.

### 3. Preimage expansion and the covering decomposition — HOLDS AS WRITTEN

One step: dbar(S^{-1} U) <= 2 dbar(U), because the even preimages 2U
contribute at most (1/2) dbar(U) and the odd preimages n = (2y-1)/3
(y in U, y = 2 mod 3) contribute at most (3/2) dbar(U). Iterating jk
times gives the factor 2^{jk} = D^j, and summing over j = 0..m-1 gives
(D^m - 1)/(D - 1) = 1 + D + ... + D^{m-1}. The decomposition is the
first-entry one: any n in F either avoids C at all m block boundaries
(n in E_m) or has a first boundary j < m with S^{jk}(n) in C, and by
invariance S^{jk}(n) in F cap C, so n in S^{-jk}(F cap C). The two terms
therefore genuinely cover F, and the stated inequality follows.

### 4. The limit step — HOLDS AS WRITTEN

If dbar(F cap C) = 0 for one fixed class, the inequality gives
dbar(F) <= (1 - 1/D)^m for every m, hence dbar(F) = 0. No uniformity
assumption is hidden: m is a free parameter and the bound is applied at
each fixed m after epsilon is already 0. (The document's more general
two-parameter form — classes C_k with m_k, requiring both
(1 - 2^{-k})^{m_k} -> 0 and dbar(F cap C_k) (2^{k m_k} - 1)/(2^k - 1) -> 0 —
is likewise correct as stated, and is a target specification, not an
estimate.)

### 5. Valbuena consumption — HOLDS WITH NAMED CORRECTIONS

(a) Only POSITIVITY is consumed. The final contradiction needs: a
counterexample a with 3 not dividing a, lying on a counterexample orbit;
B(a) subset F for the ordinary map; lower density of B(a) strictly
positive, against dbar(F) = 0. Neither the constant 3/(128 K_seed a),
nor density existence for all targets, nor anything from Mazur is used
by this route. Confirmed.

(b) The consumed input is Valbuena's ordinary-map predecessor-density
proposition (prop:ct-ordinary-inverse-linear-floor in the source paper,
per our intake record docs/LTS-VALBUENA-BASIN-DENSITY-INTAKE-20261231.md),
not the headline shortcut-map theorem alone, because B(a) and F are
ordinary-map objects. The document cites it in exactly this form.
Confirmed.

(c) NAMED CORRECTION (minor; argument unaffected). The target selection
"choose a = n if 3 does not divide n, otherwise a = 3n + 1" is literally
on-orbit only when n is odd. If n is even and divisible by 3, 3n + 1 is
not on n's forward orbit. Repair: first pass to the odd part
n' = n / 2^{v2(n)} — still divisible by 3, on the same orbit, itself a
counterexample — and then take a = 3n' + 1, the next ordinary iterate,
with 3 not dividing a. Equivalently: a is the first forward-orbit element
not divisible by 3, which always exists (repeated halving reaches an odd
orbit element; if it is divisible by 3, one odd step lands on a number
congruent to 1 mod 3). With this reading the step holds.

Dependence marking: Valbuena's proposition remains an UNREFEREED peer
claim, NOT qualified by Us (Lean qualification is lane D1, pending;
source pins Lean 4.30.0-rc2 / Mathlib 5450b53e against our fleet
4.35.0 / 56a00585 — a cross-version port). Every conclusion of this
route inherits that dependence, and only that dependence.

### 6. The all-odd cylinder — HOLDS AS WRITTEN, with the density bookkeeping made exact

Identity: for n = -1 mod 2^k, writing t = (n+1)/2^k, induction on j gives
S^j(n) = 3^j (n+1)/2^j - 1 for j <= k; the first k iterates are odd
because v2(n+1) >= k keeps 3^j (n+1)/2^j even for j < k. At j = k:
S^k(n) = 3^k t - 1. As t ranges over the positive integers, the image is
exactly {3^k t - 1 : t >= 1}, the positive part of the progression
a = -1 mod 3^k (least positive element 3^k - 1), and n <-> t <-> 3^k t - 1
is a bijection C -> A. Verified algebraically and by brute force for
k = 1..10 (replay Part B, zero failures).

Density bookkeeping: phi = S^k restricted to C is a bijection C -> A,
and by invariance it restricts to a bijection F cap C -> F cap A. The
affine slope is 3^k/2^k, so

    dbar(F cap C) = (3/2)^k * dbar(F cap A),

and the relative upper density of F inside A equals 2^k * dbar(F cap C),
which is the relative upper density of F cap C inside C (relative
densities are preserved, as a bijective affine intertwining requires).
The precise premise equivalent to dbar(F cap C) = 0 is therefore:

    the exceptional set F inside the progression a = -1 (mod 3^k) has
    relative upper density 0 — equivalently, the convergence set has
    relative lower density 1 inside that progression.

"Density-one convergence within the progression" in the document means
exactly this relative statement. For k = 1 it is no gain over the global
statement (the document says so itself); for k >= 2 it is the named open
premise (item 9).

### 7. Consequence (i): counterexample distribution — HOLDS WITH NAMED CORRECTIONS

The document's Section 3 derivation is stated under the hypothesis
d_lower(F) = delta_0 > 0. The counterexample form of the claim follows
by composing with Valbuena positivity (a counterexample's basin has
positive density and lies in F, so delta_0 > 0) — the document flags
this as the "(external positivity assumption)" in its own text; the
composition is recorded here so the dependence is explicit, not implicit.

The counting itself checks out: for n <= X and j <= m-1, S^{jk}(n) <=
(3/2)^{jk} (n+1) <= A(X+1) with A = (3/2)^{(m-1)k} (each shortcut step
multiplies by at most 3/2, the +1 slack absorbed); each value has at
most 2^{jk} preimages under S^{jk} (at most 2 per step; spot-verified
for t <= 8 in replay Part C); with H = sum_{j<m} 2^{jk} the decomposition
of item 3 gives #F[1,X] <= #E_m[1,X] + H * #(F cap C)[1, ceil(A(X+1))],
and taking lower limits along X = floor(Y/A) - 1 yields

    d_lower(F cap C) >= (delta_0 - (1 - 1/D)^m) / (A * H),

positive for m large. Weak but explicit, and it uses only delta_0 > 0 —
no magnitude from K_seed. Verdict: derivation HOLDS; the hypothesis
composition in the first paragraph is the named correction.

### 8. Consequence (ii): periodic approximation — HOLDS WITH NAMED CORRECTIONS (clarifications)

The argument: if dyadic-periodic sets P_i satisfy dbar(G symdiff P_i) -> 0,
their indicators are Cauchy in L^1(Z_2, Haar) (a set periodic mod 2^k is
clopen in Z_2 and its Haar measure equals its natural density exactly),
the L^1 limit is an indicator f, the estimate
dbar(P_i symdiff S^{-1} P_i) <= 3 dbar(P_i symdiff G) (triangle inequality
through G, using exact invariance G = S^{-1} G and item 3's preimage
bound) forces f = f o S a.e., ergodicity of S forces f constant 0 or 1,
Valbuena positivity at target 1 (B(1) = G itself has positive density)
excludes 0, hence d(G) = 1, and positivity at the counterexample's target
excludes any element of F. Clarifications, none of which changes a
conclusion:

(a) S on Z_2 is the measure-preserving transformation defined
Haar-almost-everywhere via the parity-bit conjugacy with the one-sided
fair Bernoulli shift; the document's one-line treatment is correct at
paper level, and the a.e. qualification should be kept explicit in any
formalization.
(b) The approximation hypothesis is an ASSUMPTION about the genuine
full-orbit basin, not a consequence of the finite parity statistics —
the document states this itself ("Exact finite parity statistics alone
do not imply the approximation"), and this review adopts that scoping.
Under the hypothesis, the ergodicity step is standard and correct.

### 9. Premise calibration (recorded honestly)

The premise that would close this route — density-one convergence,
in natural density, inside one progression a = -1 (mod 3^k) for some
k >= 2 (equivalently dbar(F cap C) = 0 for the all-odd cylinder) — is
OPEN. Calibration against the published record: the strongest published
almost-all Collatz result is Tao's (2019), which is almost-all in
LOGARITHMIC density, not natural density; Mazur's intaked result is
positive natural density in logarithmic time, not density one. A
natural-density density-one statement inside a fixed progression is not
known to be weaker than natural-density almost-all Collatz in general;
the reduction relocates the difficulty into one arithmetic progression,
it does not diminish it on current knowledge. Signed control: the
saturation counting (item 2) holds verbatim for the 3n - 1 map, which
has additional cycles — the replay confirms both signs — so the entire
saturation machinery is sign-blind and ALL of the route's
sign-sensitivity sits in the premise. This is consistent with the branch
record's standing crux. The route's value is structural: it removes the
tower-scale constant from the critical path and leaves a single,
cleanly stated, constant-free premise plus a single external leaf
(Valbuena positivity).

### 10. Finite verification replay — MATCHES EXACTLY

The author's replay document reports, run on prod4 with WCAS engines:
372 residue-avoidance checks, 77,748 starting representatives, largest
complete residue period 32,768, 1,024 guarded map checks, signs +1 and
-1, finite PASS. Independent replay by this lane: a driver written from
the saturation document's specification (not from the author's code),
run on prod3 (never prod4):

- Part A (equidistribution + avoidance, both signs, k = 1..5, m = 1..3):
  residue_avoidance_checks 372, start_representatives 77,748,
  largest_period 32,768, bijection failures 0, avoidance failures 0.
  EXACT MATCH on every reported count.
- Part B (beyond the author's checks): cylinder identity S^k(n) =
  3^k (n+1)/2^k - 1 verified for k = 1..10 over two full t-periods per k,
  first-k-iterates oddness, image exactly the progression -1 mod 3^k,
  window cardinality bookkeeping: 0 failures.
- Part C: preimage multiplicity of S^t at most 2^t, t = 1..8, 512 spot
  cases: 0 failures.
- Part D: accelerated odd-successor composition agrees with iterating S
  (affine identity (3n+1) = 2^{v2(3n+1)} * y and a-step iteration), odd
  n in [1, 2048): 1,024 checks, 0 failures. EXACT MATCH with the author's
  guarded count, obtained without the WCAS engine (the accelerated data
  re-derived from v2(3n+1) directly).

Receipts: driver
`results/dyadic-saturation-review-20261231/dyadic_replay_driver.py`
sha256 d10028058298bccdd71b74aca61b042e319643af573d66299722fd233275d6e1;
receipt `results/dyadic-saturation-review-20261231/receipt-prod3.json`
sha256 9926b6ee496c81b0440d1a8a193d723c210d29bf8e1af1fc47ad8fc889bbe311
(prod3, exit 0, all_pass true; stderr empty). Independence note: the
finite claim determines the shape of any faithful check, so the two
implementations necessarily resemble each other; the independence here
is separate authorship, a separate node, and Parts B–D, which the
author's replay does not contain.

## Overall verdict

The constant-free dyadic-saturation reduction HOLDS as a conditional
reduction: items 1–4 and 6 as written; items 5, 7, 8 with the named
corrections/clarifications above, none of which touches a conclusion.
It depends on exactly one external leaf — Valbuena's ordinary-map
predecessor-density POSITIVITY (unrefereed, unqualified by Us, lane D1)
— and on one open premise — natural-density density-one convergence
inside a single dyadic cylinder / the progression -1 mod 3^k — which is
not known to be easier than the conjecture's other almost-all forms.
K_seed's value is not consumed; per Hugh's direction (Dec 31, 2026,
11:27 AM) the seed-constant bounding work is completeness-only. The
author's scoping (conditional reduction, premise unproved, no claim the
criterion is easier) is adopted verbatim.

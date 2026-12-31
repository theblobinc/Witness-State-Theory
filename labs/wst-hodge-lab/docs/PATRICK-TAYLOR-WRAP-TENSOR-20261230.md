# Patrick's Taylor-wrap tensor idea — adjudication (Dec 30, 2026)

Work_id: `patrick-taylor-wrap-tensor-20261230`. Source: Patrick Kelava
(S€GF4ULT [BCAN]), relayed by Hugh, Dec 30, 2026, 9:43 PM. Patrick is an
external collaborator; this record is ours, verdicts by our computation,
returned to Hugh to relay. Nothing here was sent to Patrick.

Patrick's words, verbatim: "say we have a taylor series wrapping around a
circle or another algebraic approximator it has to be algebraic you following
/ then we unwrap that polynomial and generate a tensor that describes the
relationship between that polynomial and another taylor series approximation
of it / thus yielding an algebraicity to transcendental relationship? /
similar to that something / or if we / used a line wrapper to fit the circle
/ at its transcendental angles or something, we wrap a line around it that
wiggles around it"

## Our formalization (this is OUR reading of his words, recorded as such)

**Reading W1 (two-approximant discrepancy tensor).** Take a transcendental
parametrization — the circle t ↦ (cos t, sin t), equivalently exp(it) — and
two algebraic approximants of it: Taylor polynomials at different orders, or
at different centers. The "tensor describing the relationship" is the
coefficient-comparison data between the two approximants. We made this
precise as the discrepancy operator on coefficient space: for a polynomial
written in the basis t^i, let S(a) be the exact rational matrix re-expanding
it in the basis (t−a)^j (the Taylor shift, S(a)[j][i] = C(i,j)·a^(i−j) for
j ≤ i); the discrepancy tensor between centers a and b is D(a,b) = S(a) −
S(b), and between orders it is the coefficient-difference vector of P_m and
P_{m+2}. Question posed: does the discrepancy have structure (low rank, a
distinguished kernel/cokernel direction) that detects the transcendental
remainder — an "exceptional direction" phenomenon like our Fermat-114 λ
(exceptional quotient of dimension 1)?

**Reading W2 (line wrapping at a transcendental angle).** A line wrapped
around a circle with angular step α closes if and only if α/π is rational;
for transcendental α the wrap never closes and is dense (Kronecker).
Algebraic approximants are the rational convergents p/q of α; the wrap with
step p/q closes after q steps up to a total closure defect. We fixed α as a
half-turn angle and measured the defect in the same normalization as the
π case the task named: after q windings the accumulated angle is 2p against
the true 2qα, so the defect is the exact symbolic expression
δ_q = 2(qα − p) = c·α + d with integers c = 2q, d = −2p, evaluated in exact
rational arithmetic against a 110-digit α̂. The "wiggling line" is the
wrapped approximant oscillating about the true wrap with envelope δ_q.
Question posed: is the defect exactly computable, and does its sequence
carry a signature of the angle's approximation class?

## Method

All computations in exact rational arithmetic (Python standard library,
`fractions.Fraction`); the only floats anywhere are display exponents
(log10 ratios), IEEE-deterministic. Script:
`results/patrick-taylor-wrap-tests-20261230.py`
(sha256 `d165a0976b5a5c73a0b67c2b794425e2829ee6d8e8f9b1c209dfbfa3b1474605`).
Witness: `witnesses/patrick-taylor-wrap-test-20261230.json`
(sha256 `5307f7b9514b75229335d268f82393d093bc1b38d16468080987c1f5c23b86c5`,
14,811 bytes). The script ran locally and via the fleet dispatcher on prod3
(invocation `bdf85d6dfafed48dbae7b2f65aaa19e7`, job
`wst-python-bdf85d6dfafed48dbae7`) and vm1 (invocation
`b27523ddd566d30114de44b0d864b1d6`, job `wst-python-b27523ddd566d30114de`);
both jobs passed with exit code 0, both run logs are byte-identical
(log sha256 `bd026117e41fc8a2c14ca44e8fe5a060fab03a3c8724215871310cdac6b5a6c6`),
and the output printed by both nodes hashes to exactly the witness sha256
above — local, prod3 and vm1 outputs are byte-identical. Fleet receipt:
`results/patrick-taylor-wrap-fleet-20261230.json`.

## T1 — the W1 discrepancy operator (circle: cos / exp)

**The discrepancy operator does not see the function at all.** D(a,b) is
built from the two centers and the truncation order alone. For coefficient
space dimension N (degrees 0..N−1), at every N ∈ {4, 6, 8, 10, 12, 14, 16}
and for both center pairs (a,b) = (1,0) and (1,2), exact rational row
reduction gives:

- rank D = N−1, right nullity 1, left nullity 1;
- the kernel is spanned by e_0 (the constant polynomials: D·e_0 = 0,
  verified directly, and nullity 1 makes it the whole kernel);
- the left null vector — the unique cokernel direction — is exactly
  e_{N−1}: **the functional that extracts the leading coefficient of the
  polynomial**, which a change of center never changes, for every
  polynomial whatsoever.

Applied at N = 16 to the two test functions, the discrepancy vectors
D(1,0)·c for exp (transcendental) and for √(1+t) (algebraic control) both
have exactly 15 of 16 entries nonzero and top entry exactly 0. There is no
rank, kernel, or cokernel statistic of this operator that differs between
the transcendental case and the algebraic control, because the operator is
literally the same matrix in both cases. The one-dimensional cokernel that
does exist is the leading-coefficient functional — present for every
polynomial, carrying no information about any function.

**The two-orders version is the same story.** Comparing Taylor polynomials
of the same function at orders m and m+2 (same center), the coefficient
difference is supported exactly on the tail degrees: for cos, one index
(degree m+2; m = 10 → {12}, m = 14 → {16}); for √(1+t), two indices
(degrees m+1, m+2). Concentration of the discrepancy is a truncation
artifact common to both cases, not a transcendence signal.

**Two classical statistics on the same coefficient data, for contrast.**
Hankel matrices H_N = (c_{i+j}) have full rank N for exp, cos, and √(1+t)
at every N = 2..8, and rank 1 for the rational control 1/(1−t): Hankel
rank separates rational from non-rational and nothing finer. The
Eisenstein denominator statistic does separate the exemplars: with
A_min(N) the minimal positive integer A such that A^n·c_n is an integer
for all n ≤ N, we computed exactly

- exp: A_min(N) = the primorial of N at every tested N — 30 (N=5), 210
  (10), 30,030 (15), 9,699,690 (20), 223,092,870 (25), 6,469,693,230 (30),
  7,420,738,134,810 (40) — growing without bound;
- cos: the same primorial values from N = 10 on (A_min(5) = 6);
- √(1+t) (algebraic): A_min(N) = 4 at every N from 5 to 40 — bounded,
  exactly as Eisenstein's theorem (1852) requires of an algebraic power
  series;
- 1/(1−t): A_min = 1.

So approximant coefficients do carry an algebraicity signature at finite
range — but it is a property of ONE approximant's coefficient denominators
(the classical Eisenstein test), not a relationship tensor between two
approximants; and at any finite N it distinguishes these exemplars without
certifying transcendence of anything, since a larger unseen A is always
consistent with finite data.

**Verdict W1: REFUTED as stated.** The two-approximant discrepancy tensor
records the change of center and order, identically for algebraic and
transcendental inputs; its only distinguished direction is the
leading-coefficient functional. Holds with correction only in the weaker
form: coefficient data of approximants carries classical algebraicity
signatures (Eisenstein denominators; Hankel rank for rationality) — none
of it new, none of it a tensor between approximants, none of it a finite
certificate.

## T2 — the period reading (classical identification, labelled as such)

An "algebraicity-to-transcendental relationship" mediated by comparing
algebraic data is the classical shape of a **period**: a transcendental
number obtained by pairing algebraic differential forms with algebraic
cycles, constrained by algebraic relations among such pairings
(Kontsevich–Zagier). Our η-periods in the Hodge work are exactly this
shape. This paragraph is the classical identification, not a computation.

The finite piece we did compute: π as the period 4∫₀¹ dx/(1+x²), under two
different algebraic approximant families — family A, the Taylor series of
1/(1+x²) at 0 integrated termwise (the Leibniz series), and family B, the
Machin combination of Taylor series at 1/5 and 1/239. At every N = 1..8
the inter-family discrepancy A_N − B_N is a rational number tending to 0,
and it is exhausted by the worse family's own error: at N = 8 the
discrepancy is −0.124520836517 while the Leibniz error is 0.124520836518
and the Machin error is about 1×10⁻¹² — the discrepancy agrees with the
Leibniz error to eleven significant digits. Comparing two approximant
families to a period yields their common limit and the slower family's
error term, and nothing else: no finite discrepancy carries a residue
pointing at the transcendence of the limit (any finite list of rationals
is consistent with every real in an interval; transcendence of π is
Lindemann's theorem, an asymptotic statement, not a finite computation).
Under either reading, Patrick's construction produces nothing beyond the
known period shape.

## T3 — the W2 closure defects

Defects are exact symbolic expressions δ_q = 2(qα − p); the numbers below
evaluate them against a 110-digit α̂, far inside the defect scales shown.
The standard convergent bounds 1/(q(q+q′)) < |α − p/q| < 1/(qq′) were
verified in exact arithmetic for every convergent computed (q′ the next
denominator). Note: the full convergent sequence of π includes
104348/33215 and 312689/99532 between 103993/33102 and 833719/265381,
which the relayed list skipped; we computed the full sequence.

**α = π (transcendental).** δ_q at the first convergents: 22/7 →
−1.770285×10⁻²; 333/106 → +1.764256×10⁻²; **355/113 → −6.028871×10⁻⁵** —
the famous near-closure, caused by the partial quotient 292 that follows
it; 103993/33102 → +3.825867×10⁻⁵; 1146408/364913 → −1.175560×10⁻⁶. The
per-step exponent −log₁₀|α − p/q| / log₁₀q clusters at 2 (2.0144 at
333/106; 2.0439, 2.0966, 2.0558, 2.1080, 2.0391, 2.1202 further out) with
spikes exactly at large partial quotients (3.4293 at 22/7, 3.2020 at
355/113). The normalized defect δ_q·q does not settle (0.283185,
−0.123920, 1.870111, −0.006813, 1.266439, −0.731728, 1.076234, …):
inverting the defect law recovers the complete quotients of π, i.e. the
defect sequence is the continued-fraction data re-encoded — irregular
because π's partial quotients are irregular.

**α = √2 (algebraic irrational control).** Partial quotients are all 2
after the first, and the constants settle: δ_q·q → 1/√2 = 0.70710678…
(q = 408 gives −0.70710625) and δ_q·q′ → (2+√2)/2 = 1.70710678…
(q = 169 gives 1.70710550). The per-step exponent descends toward 2
(3.5431, 2.6429, 2.4188, 2.3087, 2.2447, 2.2027, 2.1730 over the computed
range).

**α = 355/113 (rational control).** The defect at its own denominator is
exactly zero in exact rational arithmetic (2·(113·(355/113) − 355) = 0) —
closure is exact, not approximate, as Kronecker requires.

**Liouville-style angle L = Σ_k 10^(−k!) (transcendental, extremal).**
With the partial-sum approximants (denominator q = 10^(N!), per-step error
the tail Σ_{k>N} 10^(−k!), summed over its first three terms — the omitted
tail is below 10^(−(N+4)!) and invisible at every displayed digit): the
defect is 2.000000×10⁻⁴ (N=2), 2.000000×10⁻¹⁸ (N=3), 2.000000×10⁻⁹⁶
(N=4); the effective per-step exponent is N+1 (3, 4, 5 at float display
precision), growing without bound, against exponent → 2 for both π and
√2; and δ_q·q² = 2, 2×10⁻⁶, 2×10⁻⁴⁸ → 0, where for π and √2 the same
quantity grows. At these finite scales the three classes separate
cleanly: rational (defect exactly 0 at a finite denominator), exponent-2
angles (with periodic versus irregular quotient patterns separating the
algebraic exemplar from π), and Liouville-type (exponent unbounded).

**Verdict W2: HOLDS WITH CORRECTION.** The closure defect is exactly
computable, the defect law δ_q = 2(qα − p) — number of turns times the
per-step error, in our normalization — holds identically, the 1/q²
per-step scaling with partial-quotient constants is verified, and the
defect sequence is a usable signature of the angle's approximation class
at the computed finite scales. The correction: the signature is exactly
the classical Diophantine data — continued-fraction partial quotients and
the approximation exponent of Roth–Liouville theory — re-encoded, not a
new invariant; and finite defects measure approximation quality only.
They do not certify that an angle is transcendental.

## T4 — relevance to the live obligations

Neither reading touches `lifts_target_hodge` on Fermat-114, the leaf-92
(4,2) middle slot, or the R3.H2 core. This is an independent,
Diophantine/period-flavoured direction with classical content.

The obvious bridge was checked against the definitions and does not
exist: **the Fermat-114 λ is not an instance of W1.** λ is a rational
linear functional on the signed-residue-profile space of one exact
algebraic object — the degree-114 Fermat fourfold's character data —
defined as an annihilator of the divisor-generated profile span inside
the full profile space; its one-dimensional cokernel is the exceptional
quotient of an inclusion of two spans of exact rational vectors. There is
no approximant, no truncation, no second approximant, and no
transcendental quantity being approximated anywhere in its definition.
W1's discrepancy cokernel is the leading-coefficient functional of a
change-of-center operator, present for every polynomial. The two share
only the bare shape "a single functional detecting a one-dimensional
quotient," which they share with every rank-one cokernel in linear
algebra. Do not cite this test in the leaf-92 or R3.H2 lines.

## Verdict summary

- **W1 (discrepancy tensor): REFUTED as stated** — deciding computations:
  the discrepancy operator's rank/nullity table (rank N−1, both nullities
  1, left null vector e_{N−1}) at N = 4..16 for two center pairs, identical
  by construction for transcendental and algebraic inputs; the applied
  discrepancy comparison at N = 16; the two-orders support computation.
  Classical signatures on coefficient data (Eisenstein A_min: primorial
  growth for exp/cos vs the constant 4 for √(1+t); Hankel rank) are
  recorded as the correction.
- **W2 (transcendental-angle wrap): HOLDS WITH CORRECTION** — deciding
  computations: exact symbolic defects and convergent bounds for π (ten
  convergents), √2 (eight), the rational control (defect exactly 0), and
  the Liouville-style angle (exponents 3, 4, 5 against 2). The signature
  is the classical continued-fraction/approximation-exponent data.
- **The "algebraicity-to-transcendental relationship" itself** is the
  classical period shape (T2); the computed finite piece shows
  inter-approximant discrepancy carries nothing beyond the slower
  approximant's own error.

Finite evidence is labelled as such throughout: every distinguishing
statement above is a statement about the computed exemplars at the
computed ranges, not a proof about any function or angle not computed.

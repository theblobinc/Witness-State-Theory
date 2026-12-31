# ML-1 finite test — the arithmetic comparison's finite shadow (Dec 31, 2026)

Work identity: `collatz-ml1-finite-test-20261231`. Lane: Muse
(main-chat subagent), Dec 31, 2026. All Valbuena objects below are
UNREFEREED PEER CLAIMS; the finite computation is ours. Everything
here is a FINITE shadow at stated cutoffs — no density statement,
no theorem, and ML-1 itself remains OPEN (it sits beneath the D1
qualification). This lane tests only whether ML-1's *shape* is
consistent with the finite data, and at what constants.

**Typed outcome: FINITE-SUPPORT** — for both the pointwise form
and the summed form at p = 3/2, in the positive system, with the
negative system as a behaving control. Details and caveats in §4.

## 1. The exact objects (recovered from the source, not invented)

From the basin paper's TeX (`paper/tao-basin-densities.tex`,
intaken at commit a7275d5a; corpus copy
`imported-papers-20261231/valbuena-basin-densities-20261007/`):

- Map: the shortcut map T(x) = x/2 if x is even, (3x+1)/2 if x is
  odd. Basin B_N = {q ≥ 1 : T^j(q) = N for some j ≥ 0}; d_N is its
  natural density. (The branch's d_a is the ordinary-map density
  d_C(a) of `prop:ct-ordinary-inverse-linear-floor`. For odd a the
  two basins coincide as sets of starts — a T-orbit and a Col-orbit
  from the same start visit exactly the same odd states — and the
  window W_R contains only odd a. The occupation lane's pinned
  spec is itself stated in the T map, so the finite shadow below
  is the occupation lane's own d̂_a.)
- Correction product (paper's §"Uniform control of finite
  distinct trajectories", eq:ct-product): for a finite path
  x_0, ..., x_ℓ, P = prod over odd x_i, 0 ≤ i < ℓ (terminal state
  excluded), of (1 + 1/(3 x_i)); the path identity is
  x_ℓ = (3^r / 2^ℓ) · x_0 · P, r the number of odd steps.
- Weight: w_N(q) = P_N(q)^{-1} for q ∈ B_N (P_N(q) the correction
  product on the first-hit path from q to N), w_N(q) = 0 off B_N.
  By the path identity, w_N(q) = q · 3^r / (N · 2^ℓ) in closed
  form (r, ℓ the first-hit path's odd-step count and length).
- Weighted first-hit density: D_N = lim_{X→∞} (1/X) Σ_{q≤X} w_N(q)
  (natural form, `thm:ct-natural-density-upgrade`; the paper
  proves it equals the logarithmic form (1/log X) Σ w_N(q)/q of
  `prop:ct-weighted-density`). Paper bounds (peer claim):
  P_0^{-1} · d_log(B_N) ≤ D_N ≤ d_log(B_N), so in the infinite
  theory d_N / D_N ∈ [1, P_0] — but P_0 = exp(R_b/3) is an
  ineffective packing constant with no numerical value anywhere
  in the source. Measuring the realized ratio is exactly what a
  finite test can do.
- Cycle factor (branch's G_N; the paper's B_N): 1 if N is
  nonperiodic; (1 − β_N)^{-1} if N is periodic, β_N =
  3^{r_N} / 2^{ℓ_N} over N's T-cycle. On every window used here
  (R ≥ 512) all targets are nonperiodic in both systems, so
  G_a = 1 throughout and the pointwise ratio below is exactly
  d̂_a / D̂_a.
- Canonical trace: g(N) = δ · B_N · N · D_N with
  δ = (1/2)·log(4/3) = atanh(1/7) = 0.143841036225… (the
  (1/2)·log(4/3) convention flagged in the occupation review is
  verbatim in the paper: λ = log(4/3), δ = λ/2).

ML-1 (from `docs/HAAR-INTEGER-TRACE-20261231.md` §2.4): there
exist p ∈ (1, 2) and C_1 < ∞ with, for all R,
  Σ_{a ∈ W_R} (a·d_a)^p ≤ C_1 · Σ_{a ∈ W_R} g(a)^p + o(R^p),
W_R = {odd a ∈ [R, (3R+1)/2], 3 ∤ a}. Pointwise sufficient form:
d_a ≤ C · G_a · D_a for all units a.

DEFINITION STATUS: the records determine the finite analogue
unambiguously — no DEFINITION-BLOCKED outcome. The one convention
choice, stated openly: D̂ uses the natural (1/X)Σw form (the paper
proves the two forms agree in the limit; the natural form is the
one normalized like d̂ = cnt/X).

## 2. The finite test

Driver: `results/ml1-finite-test-20261231/ml1_driver.py`
(sha256 bcc40512…), stdlib only, exact integer/Fraction
arithmetic throughout. The two irrational ingredients enter only
through certified rational brackets: δ by its atanh series with
an explicit tail bound, and the 3/2 powers by integer-isqrt
brackets accumulated on a fixed 10^{-12} grid (each term widened
by < 2·10^{-12}; the printed C_1 brackets are rigorous). Run
independently on prod3 (tbi-production-3) and vm1; outputs
byte-identical (§5). Nothing ran on prod4 beyond light reads and
the receipt landing.

Systems: positive (T_+) and negative (T_−, the control; its
weight is the signed path-identity analogue
w_a(q) = a·2^ℓ/(q·3^r) = prod over odd path states of
(3x_i − 1)/(3x_i)). Cutoffs X ∈ {32,768 (the occupation lane's
pinned spec), 262,144}. Windows R ∈ {512, 1024, 2048, 4096, 8192,
16384}. Per target a: cnt_a = #{q ≤ X : orbit of q visits a},
d̂_a = cnt_a/X, ŵsum_a = Σ_{q≤X} w_a(q), D̂_a = ŵsum_a/X,
ρ_a = d̂_a/D̂_a = cnt_a/ŵsum_a (exact rational),
Pmax_a = max_q P_a(q) over contributing starts.

Instrument validation (all exact, in the receipt):
- Occupation replay reproduced at X = 32,768, R = 4096 (683
  targets): positive Σcnt = 37,334, Σcnt² = 7,254,728, max cnt =
  844; negative Σcnt = 41,973, Σcnt² = 13,539,939, max cnt =
  1,691; target vertices 52,179 in EACH system — every figure
  identical to
  `docs/REVIEW-CHATGPT-COMPONENT-RECOVERY-OCCUPATION-20261231.md` §C.
- Cycle masses: positive {1} carries all X starts at both
  cutoffs. Negative masses at X = 32,768 are
  {1}: 10,764, {5,7,10}: 10,644, 17-cycle: 11,360 (occupation
  record), and at X = 262,144 are 86,569 / 84,441 / 91,134 —
  identical to the F-3 lane's independent record
  (`docs/F3-UNITDIAGONALDEFECT-PROPOSAL-20261231.md`). Mass
  conservation Σ = X holds in every configuration.
- Closed-form weight vs the literal product along the path:
  spot-checked on sampled (q, a) pairs — 281/281 (positive,
  X = 32,768), 400/400 (positive, X = 262,144), 214/214 and
  400/400 (negative) agree exactly; zero failures.
- Every window target has cnt_a ≥ 1 (the start q = a contributes
  w = 1), so every ρ_a is a well-defined rational ≥ 1.
- Cross-lane: max_a d̂_a at R = 4096, X = 262,144 is
  6883/262144 = 0.026257 to six places — the criteria-empirics
  lane's band-max value 0.026257 at X = 1,000,000
  (`docs/CRITERIA-EMPIRICS-20261231.md` §22 table).

## 3. Results (positive system; decimals are floor expansions of
the exact values in the receipt)

| X | R | ρ_max (at a) | ρ_min | max_q P_a(q) in window | C_1(R; X), p = 3/2 |
|---|---|---|---|---|---|
| 32,768 | 512 | 1.04626297 (719) | 1.00012255 | 1.08205773 | [19.387013, 19.387014] |
| 32,768 | 1024 | 1.04669073 (1079) | 1.00006872 | 1.08150100 | [19.369522, 19.369523] |
| 32,768 | 2048 | 1.04715546 (2429) | 1.00003680 | 1.08176471 | [19.368219, 19.368220] |
| 32,768 | 4096 | 1.00262819 (5831) | 1.00001894 | 1.00426956 | [18.359429, 18.359430] |
| 32,768 | 8192 | 1.00272682 (9841) | 1.00001017 | 1.00439076 | [18.356261, 18.356262] |
| 32,768 | 16384 | 1.00208286 (23813) | 1.00000508 | 1.00398028 | [18.358624, 18.358625] |
| 262,144 | 512 | 1.04653007 (719) | 1.00008316 | 1.08205773 | [19.389414, 19.389415] |
| 262,144 | 1024 | 1.04698129 (1079) | 1.00005312 | 1.08150100 | [19.363912, 19.363913] |
| 262,144 | 2048 | 1.04747006 (2429) | 1.00002739 | 1.08176471 | [19.361253, 19.361254] |
| 262,144 | 4096 | 1.00268856 (5831) | 1.00001426 | 1.00426956 | [18.359226, 18.359227] |
| 262,144 | 8192 | 1.00279631 (9841) | 1.00000799 | 1.00439076 | [18.354356, 18.354357] |
| 262,144 | 16384 | 1.00208619 (23813) | 1.00000457 | 1.00398846 | [18.353951, 18.353952] |

Negative system (control), same windows and cutoffs: ρ_max
ranges from 1.01034036 (R = 512, X = 262,144, at a = 547) down to
1.00328381 (R = 16384, X = 32,768); the largest realized
correction product is 1.01906528; C_1(R; X) ranges over
[18.348493, 18.458313]. Every value is as stable across the
eightfold cutoff increase as in the positive system (e.g.
R = 512: ρ_max 1.01027806 → 1.01034036, same argmax a = 547;
C_1 18.455211 → 18.458312).

Derived constants: δ^{3/2} = 0.0545536991…, so any summed-form
constant obeys C_1 ≥ δ^{-3/2} = 18.330… (forced by ρ_a ≥ 1). The
realized ratio C_1 · δ^{3/2} = Σ(a·d̂_a)^{3/2} / Σ(a·D̂_a)^{3/2}
ranges over [1.00130, 1.05780] across all positive-system
windows and cutoffs — i.e. the summed comparison at p = 3/2
holds in finite shadow with a constant within 5.8% of the
δ-only floor, the excess concentrated in the smallest windows.

## 4. Reading

- ρ_a is exactly the harmonic mean of the correction products
  P_a(q) over a's contributing starts:
  ρ_a = cnt_a / Σ_q P_a(q)^{-1}. The bounds 1 ≤ ρ_a ≤ max_q
  P_a(q) are automatic from 0 < w ≤ 1; the empirical content of
  this test is the REALIZED size of the products and their
  behaviour in X and R. Over ≈ 2.49 million (start, target)
  first-hit incidences in the positive system at X = 262,144
  alone, the largest correction product anywhere is
  1.08205773 — and it is already attained at X = 32,768, as is
  the maximum in five of the six windows (the sixth agrees to
  five decimals). Between the two cutoffs ρ_max moves by at
  most 3.2×10^{-4} (a slight upward creep in the low windows)
  and C_1 by at most 0.0024, in both directions across windows
  — stability, not drift, at these scales.
- Two regimes, with a mechanism. For R ≤ 2048, ρ_max ≈ 1.047;
  for R ≥ 4096, ρ_max ≈ 1.0027. log P_a(q) ≈ (1/3) Σ 1/x over
  the odd states preceding a on the path, so ρ_a is governed by
  the smallest odd states that can precede a. A small odd state
  x can precede a only if a lies on x's forward orbit; the
  forward orbits of the smallest states fall to the cycle
  without reaching high windows, so before a high-window target
  only moderate states can stand, with factors (1 + 1/(3x))
  correspondingly close to 1. The low-window maxima sit at
  targets (719, 1079, 2429) whose basins are fed by the classic
  high-excursion orbits (e.g. the orbit of 97 passes through all
  three), accumulating many moderate factors.
- The pointwise sufficient form d_a ≤ C·G_a·D_a therefore has,
  in finite shadow, C ≤ 1.0475 at every tested window and
  cutoff — against the paper's ineffective C = P_0. The finite
  data cannot bound P_0 (a single very long, very low path at
  larger scale could in principle accumulate more; the packing
  lemma exists precisely to exclude that uniformly), and this
  test does not claim to. What it shows is that at every scale
  reachable here the realized products are small, extremal
  paths are short and already visible at X = 32,768, and no
  window or scale shows growth in ρ_max, in max P, or in C_1
  beyond the ≤ 3.2×10^{-4} cutoff creep recorded above.
- The summed form at p = 3/2 (the centre of ML-1's range and of
  Paper Q's subcritical range): Σ_{W_R} (a·d̂_a)^{3/2} ≤
  C_1 · Σ_{W_R} ĝ(a)^{3/2} holds in finite shadow at every
  tested (R, X) with C_1 ≤ 19.389415, the worst case at the
  smallest window, improving to ≈ 18.354 at R = 16384. Both
  sides, normalized by R^{3/2}, decrease across the tested
  windows (positive LHS/R^{3/2}: 1.0622 at R = 512 → 0.0860 at
  R = 16384) — recorded descriptively; the o(R^p) slack of the
  infinite statement is not a finite-checkable claim.
- The negative control behaves the same way, slightly closer to
  1 (its weight factors (1 − 1/(3x)) vs the positive system's
  (1 + 1/(3x))^{-1} = (1 − 1/(3x+1))), in the presence of two
  extra cycles whose masses this instrument reproduces exactly
  against two independent lanes. The paper's g has no
  negative-system instance (its cycle factor needs β_N < 1;
  the negative cycles have β = 3/2, 9/8, 2187/2048 > 1), so the
  control tests the arithmetic comparison's shape only — which
  is all ML-1's finite shadow can test anywhere.
- What would have refuted the shape (FINITE-AGAINST): ρ_max or
  C_1 growing across the eightfold cutoff increase, or any
  window's max correction product materially exceeding its
  X = 32,768 value at X = 262,144. None occurred. (Logical
  asymmetry, stated for the record: finite data can refute the
  pointwise form's shape but can never prove the infinite
  comparison; the outcome is FINITE-SUPPORT, not a lemma.)

Scope lines. ML-1 remains OPEN and unproved; this lane changes
no theorem status anywhere in the branch. What it adds: the
exact finite analogue is determined by the source records (no
definition ambiguity); the comparison's finite shadow is
bounded and scale-stable with explicit constants (pointwise
C ≤ 1.0475 in shadow; summed p = 3/2 constant C_1 ≤ 19.389415,
within 5.8% of the forced floor δ^{-3/2}); and the realized
correction products are governed by small-state path factors,
not by anything P_0-scale, at every scale tested. A proof of
ML-1 would still need a uniform bound on correction products
along first-hit paths — the finite evidence says such a bound,
if true, is not tight against P_0 but against products of the
shape seen here.

## 5. Records

- Driver: `results/ml1-finite-test-20261231/ml1_driver.py`,
  sha256 bcc405120b0c8b1e24afd81b6219a87a07984e91d5b03d04636fe6a22d93059f.
- Receipt: `results/ml1-finite-test-20261231/ml1-receipt.json`,
  sha256 db7242cd3c87a8e077720a06545dfb2e467479ebd85fa80e0eab5b540da889a1
  (18,509,942 bytes; the prod3 and vm1 outputs are byte-identical
  to this file and to each other).
- This record: `docs/ML1-FINITE-TEST-20261231.md` (its sha256 is
  pinned in the branch addendum below).
- Branch addendum: §26 of
  `docs/DENSITY-ROUTE-BRANCH-20261231.md`.
- Full per-target exact data (every window target's cnt, d̂, D̂,
  ρ, Pmax as exact rationals) is in the receipt.

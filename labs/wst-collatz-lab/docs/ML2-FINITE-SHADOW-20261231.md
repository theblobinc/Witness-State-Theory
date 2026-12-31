# ML-2 finite shadow — window-uniform Cesàro approximation, levels 6–7 and the summed defect (Dec 31, 2026)

Work identity: `collatz-ml2-finite-shadow-20261231`. Lane: Muse
(main-chat subagent), Dec 31, 2026. All Valbuena objects below are
UNREFEREED PEER CLAIMS; the finite computation is ours. Everything
here is a FINITE shadow at stated levels and cutoffs — no density
statement, no theorem, and ML-2 itself remains OPEN (it sits
beneath the envelope paper's qualification).

**Typed outcome: FINITE-AGAINST** — scoped precisely in §4: the
defect ratio D(R)/R^{3/2} is not decreasing across all computed
scales, and where it decreases the decrease is the volume factor
acting on per-integer defects that do not shrink; the summed
o(R^{3/2}) is not contradicted at these scales, but no Cesàro
approximation of g over the window is visible in the shadow, and
the sum is increasingly dominated by single elements whose defect
grows linearly in R.

## 1. Objects and identifications (the programme's own, pinned)

ML-2 (from `docs/HAAR-INTEGER-TRACE-20261231.md` §2.4): for some
p ∈ (1, 2) and some k(R) with 3^{k(R)} = O(R),

  Σ_{a ∈ W_R} |g(a) − ρ̄_{k(R)}(a)|^p = o(R^p),

where ρ̄_k(a) = (1/k) Σ_{j≤k} ρ_j(a) is the Cesàro mean of the
level-j cylinder densities ρ_j(a) = 3^j μ(a + 3^j Z_3) of the
Syracuse stationary law — the mode of convergence the envelope
paper actually supplies (peer claim).

Finite g: the ML-1 sibling lane's record HAS landed
(`docs/ML1-FINITE-TEST-20261231.md`), and this lane uses its
recovered definition verbatim: g_fin(a) = δ · G_a · a · D̂_a, with
δ = (1/2)·log(4/3) (carried here at 60-digit Decimal precision,
error < 1e-59), G_a = 1 on every window used (all targets
nonperiodic in the positive system), and D̂_a = ŵsum_a / X the
exact rational weighted first-hit density at cutoff X under the
shortcut map, w_a(q) = q·3^r / (a·2^ℓ) on the first-hit path
(closed form per the basin paper, as recovered by ML-1). Two
cutoffs are carried throughout, X = 32,768 and X = 262,144, so the
cutoff looseness of the shadow is measured, not assumed.

Windows W_R = {odd a ∈ [R, (3R+1)/2], 3 ∤ a} at R = 3^k,
k = 4..7 (R = 81, 243, 729, 2187; window sizes 14, 41, 122, 365).
Schedules: s = k(R) = k (the largest level with 3^s ≤ R, equality
here) and s = k(R) − 1 for contrast. Exponent p = 3/2 throughout.

Level densities: the Haar lane's exact recursion
(X =d 2^{−a_1}(1 + 3X′), classes mod 2·3^{k−1}) extended from
k ≤ 5 to k ≤ 7 in integer-count form (identical recursion,
counts over the common denominator Π_j (2^{2·3^{j−1}} − 1)).
Validation inside the driver, all passing: N_1 = 5/3, N_2 = 15/7,
N_3 = 177005/67963 exactly; N_4 ≈ 3.0686, N_5 ≈ 3.5342; the Haar
lane's window sums (8.80 / 93.34 / 118.04) and movement values
(5.82 / 40.29) reproduced; the n = 13 successive differences at
k = 2..5 reproduce (0.571, 0.827, 0.302, 1.122).

## 2. Level densities at k = 6, 7 (exact)

N_k = ‖ρ_k‖_2² continues to grow: 5/3, 15/7, ≈2.6044, ≈3.0686,
≈3.5342, **N_6 ≈ 4.0003, N_7 ≈ 4.4658** — the finite shadow of
ρ ∉ L^2, unchanged in character. The subcritical sums
‖ρ_k‖_{3/2}^{3/2} = 3^{−k} Σ_v ρ_k(v)^{3/2} continue their slow
rise: 1.276, 1.423, 1.540, 1.639, 1.725, **1.800 (k = 6),
1.866 (k = 7)** — still consistent with sup_k ‖ρ_k‖_{3/2} < ∞,
still visibly not converged at these levels.

## 3. The summed defect D(R) — ML-2's own quantity

D(R) = Σ_{a ∈ W_R} |g_fin(a) − ρ̄_s(a)|^{3/2}, X = 262,144
(the X = 32,768 values differ by ≤ 0.5% in every ratio below —
the g-side cutoff looseness is measured and is not the driver):

| R | s = k: D(R) | D/R^{3/2} | s = k−1: D/R^{3/2} | mean |diff| (s=k) | max |diff| (s=k) | max/R |
|---|---|---|---|---|---|---|---|
| 81 | 16.10 | 0.02209 | 0.02337 | 0.977 | 2.87 | 0.036 |
| 243 | 230.96 | 0.06097 | 0.06286 | 1.945 | 17.16 | 0.071 |
| 729 | 693.94 | 0.03526 | 0.03650 | 1.332 | 48.94 | 0.067 |
| 2187 | 3441.00 | 0.03364 | 0.03453 | 1.377 | 157.72 | 0.072 |

Readings:

- **The ratio is not monotone.** It rises from R = 81 to
  R = 243 under both schedules (0.0221 → 0.0610; 0.0234 →
  0.0629), then falls (0.0610 → 0.0353 → 0.0336). FINITE-SUPPORT
  (decrease across all scales) fails at the first step.
- **The fall at the top end is a volume effect, not
  approximation.** D(R)/R — the per-element scale of the sum —
  is 0.199, 0.951, 0.952, 1.573: growing. The mean per-integer
  defect |g_fin − ρ̄| does not decrease at any scale (0.98, 1.94,
  1.33, 1.38). D/R^{3/2} falls only because R^{3/2} outgrows a
  sum of ~R/3 terms of O(1) size — the generic R^{−1/2}
  behaviour of ANY bounded-defect sum at p = 3/2, carrying no
  information about Cesàro convergence.
- **The sum is tail-dominated, increasingly.** The maximal
  single defect grows linearly in R (max/R ≈ 0.036, 0.071,
  0.067, 0.072): at R = 2187 one window element contributes
  157.72^{3/2} ≈ 1,981 of D = 3,441 — about 58% of the whole
  sum. These are window elements with large g_fin (deep-basin
  targets; ρ̄ stays ≈ 2 there). ML-2's margin at p = 3/2 rests
  entirely on the scarcity of such elements; if their count per
  window grew proportionally to R, the ratio would stop falling.
  This is the finite shadow of the spike mechanism the Haar
  record identified analytically.
- **The schedule is not the lever.** s = k and s = k − 1 differ
  by < 6% in every ratio; no schedule choice at these levels
  changes the picture.

Successive-level window movement (the Haar lane's (F2) shadow,
extended): Σ_{W_R} |ρ_k − ρ_{k−1}|² = 5.82, 6.99, 40.29, **64.68
(R = 729), 343.34 (R = 2187)**; ratios against the window's own
Σρ_k²: 0.66, 0.075, 0.34, **0.090, 0.147** — non-monotone, no
decay trend, absolute movement growing with the window.

Fixed integers, extended to k = 7. n = 13: successive differences
0.571, 0.827, 0.302, 1.122, **0.147 (k = 6), 0.173 (k = 7)** —
the k = 5 excursion does NOT repeat at levels 6–7; the
differences drop to the smallest values of the sequence. But
the Cesàro means are still drifting: ρ̄_k(13) = 1.000, 1.286,
1.657, 1.918, 1.850, **1.780, 1.706** — moving ≈ 0.07 per level
with no visible settling, and the level values ρ_k(13) themselves
(…, 1.579, 1.432, 1.258) are still descending through the Cesàro
mean. n = 10: differences 0.143, 0.635, 0.929, 0.348, **0.956
(k = 6)**, 0.153 (k = 7) — a fresh large excursion at k = 6,
damped at k = 7. Verdict on the fixed-integer shadow: the
oscillation is not worsening at n = 13, but it is not settling
either — excursions of size ≈ 1 still occur at level 6 (n = 10),
and Cesàro drift ≈ 0.07/level persists at level 7.

## 4. Typed outcome and what it pushes

**FINITE-AGAINST**, scoped: against ML-2 being *visible* at
levels ≤ 7 under either schedule — not against ML-2 itself. The
summed form is not contradicted: D(R)/R^{3/2} ≤ 0.063 at every
computed scale and falls at the three largest. But every
diagnostic that would distinguish genuine approximation from
the volume artifact points the wrong way: non-monotone ratio,
non-shrinking mean defect, linearly growing maximal defect,
single-element dominance, persistent Cesàro drift at fixed
integers. A finite shadow in which ρ̄_k were actually converging
to g uniformly over the window would show the mean defect
falling; it does not.

Why not SHADOW-ONLY: both identifications are the programme's
own pinned ones (ML-1's g_fin verbatim; the envelope's ρ̄), the
g-side cutoff looseness is measured at ≤ 0.5% across an eightfold
cutoff increase, and the diagnostics above are internal to the
shadow (they compare the shadow's own quantities across scales).
The genuine looseness is named: ρ̄ is truncated at level ≤ 7
while g_fin is a cutoff object — every finite test of ML-2 has
this mixed form, and the truncation is ML-2's subject, not an
artefact separable from it.

What this pushes: ML-2, if it holds, must hold through the
tail, not around it — the natural reformulation splits the sum
at a growing threshold: the bounded part is controlled by any
rate on the typical defect, and the large-g tail is exactly
ML-1's Σ g(a)^p territory. ML-2 as a standalone Cesàro statement
gets no finite support at these scales; the conjunction
ML-1 ∧ ML-2 is where the content sits, and the tail term is the
shared term. No branch theorem changes status; ML-2 OPEN.

## 5. Receipts

Driver: `results/ml2-finite-shadow-20261231/ml2_shadow.py`
(sha256 e748a54e…; integer-count extension of the Haar lane's
driver lineage; stdlib only; δ at 60-digit Decimal; floats only
for the 3/2 powers, as in the Haar lane). Receipt:
`results/ml2-finite-shadow-20261231/ml2-receipt-20261231.json`
(sha256 a22b74da…), produced independently on prod3
(tbi-production-3, pid 2854779) and vm1 (pid 1351693), outputs
byte-identical (sha256sum and cmp agree); all 13 in-driver
validations against the Haar record pass on both nodes; zero
orbit bailouts at both cutoffs. Share staging:
`ml2-finite-shadow-20261231/` on the recurrence share. Nothing
ran on prod4 beyond light reads and bookkeeping writes. One
driver defect was found and fixed in-lane before the recorded
run (a power-table extension bug, IndexError on both nodes at
the first launch; the recorded run is the fixed driver,
sha above).

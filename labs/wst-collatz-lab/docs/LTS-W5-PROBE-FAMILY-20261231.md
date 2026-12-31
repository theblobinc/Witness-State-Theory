# LTS W5 — finite probe family, extension stage (depths to 2000)

2026-12-31 (Muse lane, work_id `collatz-lts-w5-probe-family-20261231`).
Work list: docs/LTS-COLLATZ-WORKLIST-20261230.md, item W5. Desk step:
`CollatzConjecture.collatz_conjecture.R1.H1.R1.H1` (Terras contraction,
@Twalways): for n ≥ 10000 in the 13 residue classes
{27, 31, 39, 47, 63, 71, 79, 91, 95, 103, 111, 123, 127} mod 128, an
orbit that never descends below n and is unbounded must reach a time t
with 3^(#odd steps before t) < 2^(#even steps before t). The worklist
statement of W5 is that every never-descending divergent seed
n ≥ 10000 in the 13 classes reaches a prefix with 3^o < 2^e.

This stage extends the first stage of the W5 finite probe family
(docs/LTS-W5-WINDOW-PROBES-20261231.md, work_id
`collatz-lts-w5-window-probes-20261231`), which probed the eight
terminal-minimum cutoff windows permitted at depths k ≤ 120, and it
formalizes the one analytic inequality the cutoff method rests on.
Everything below is finite computational evidence about the windows
named, plus one kernel-checked lemma. None of it proves the desk
step, P1, or P2; the universal statements remain open, for the reason
stated at the end of this record.

## The extended cutoff scan

The terminal-minimum lemma (docs/P2_TERMINAL_MINIMUM_BOUND.md) permits
a minimal-depth failure at depth k with residual start n only inside a
bounded window (n, k, T), where T is the lemma's cutoff evaluated at
the envelope A = A_min(k) (the least A with 2^A > 3^k). The first
stage's evaluation covered depths k ≤ 120 over the 39 residual starts
(the odd starts in [3, 100001] with no descent in their first 49
accelerated steps) and found exactly eight permitted windows. This
stage re-derived the residual set independently and reproduced the
recorded 39 starts exactly, then extended the same envelope evaluation
to every depth k ≤ 2000 over the same 39 starts. As an internal
control, the k ≤ 120 part of the extended scan reproduces the eight
recorded windows and their bounds (225, 197, 1339, 41, 17, 1132, 941,
574) exactly. The extended scan finds 2,167 permitted windows in
total: the eight known windows plus 2,159 new windows at depths
120 < k ≤ 2000. Permitted windows occur only at near-convergent
depths, where the envelope ratio 2^(A_min(k))/3^k is closest to 1;
the deepest convergent layer inside the scan range is k = 306, where
all 39 residual starts carry a permitted window, with bounds T ranging
from 322 (at n = 99007) to 92,452 (at n = 703). The largest bound
anywhere in the extended scan is T = 590,037. The scan ran as two
independent detached jobs, one on prod3 (host tbi-production-3) and
one on vm1, and the two output files are byte-identical (scan results
sha256 ec16931ab68016843969c8695b191f57356b64d649ce08ea508de785f2ddd31d).

## The extended window probes

Every one of the 2,167 permitted windows was then probed with the
first stage's directed probe, its predicate unchanged: for each odd
start x0 in the window's directed start interval [n, n + 2T], follow
the genuine accelerated trajectory and test the minimal-depth failure
conditions at depth exactly k (genuine to depth k; first crossing
exactly at k; non-descent at k with t = (x_k − x0)/2 ≤ T; terminal
minimum x_k < x_i for 1 ≤ i < k; and the start's own lemma cutoff at
(x0, k, A_k) permitting its t). A hit would be a realized
minimal-depth failure shape inside the window. The probe
implementation uses early termination (a start whose first crossing
precedes depth k, or which reaches 1 before depth k, is skipped by
the predicate in any case; starts crossing exactly at k are re-run
with the full trajectory and evaluated by the identical predicate
code). The fast path was validated against the first stage's verbatim
probe implementation on 261 windows — the eight known windows and
every window cheap enough to run both ways — and the two
implementations agreed on every window. As a further control, the
eight known windows' starts-scanned counts reproduce the first stage's
recorded table exactly (226, 198, 1340, 42, 18, 1133, 942, 575). The
probes ran as full duplications on prod3 and on vm1 (3,709 start-range
chunks, 24 workers per node, no computation on prod4); both runs
finished with return code 0 in 41.4 seconds, and each run's driver
printed the sha256 of its own generated output, both agreeing with
the landed results file (sha256
2457289593245f8326461457656edba04ed373f17c3fa9c56db24f1fe21d64ad).

The result is that all 2,167 windows are empty of failure shapes:
40,612,110 odd starts were scanned across the windows' directed
intervals, with zero hits and zero near misses. A near miss would have
been a start whose first crossing is exactly at the window depth with
non-descent there but failing another condition; there were none at
any depth up to 2000, so no scanned start even reaches a first
crossing exactly at a permitted window depth without descending. The
finite content of this stage is therefore: a minimal-depth failure of
the terminal-minimum shape, with start among the residual 39 and
first-crossing depth at most 2000, does not exist inside any window
the envelope cutoff permits. Both earlier routes to the same windows
(the assembled start bound of docs/SPEEDUP-AND-FRONTIERS-20261230.md
and the first stage's word-shape probes) agree with this outcome
everywhere they overlap.

## The Lean component: the pair-product inequality, kernel-checked

The cutoff formula the whole probe family uses rests on one analytic
inequality from the terminal-minimum lemma, the pair-product
inequality: for every y > 0,
(1 + 1/(3(y+2)))^9 · (1 + 1/(3(y+6)))^9 < (y+6)/y. The lemma's record
established it by an exact integer polynomial computation: after
clearing positive denominators, the difference
(y+6)(3y+6)^9(3y+18)^9 − y(3y+7)^9(3y+19)^9 is a polynomial whose
coefficients in degrees 0 through 17 are all strictly positive and
whose coefficients in degrees 18 and 19 vanish. This stage formalized
that step in Lean as lean/W5PairProduct.lean (sha256
5dc3525f845abd97b51cff9689527b86022cb33bf3146bbfcdba47a5fa53ebaf),
with narrow imports only. The module proves
`CollatzLab.w5_pair_product_pos` (the difference polynomial is
strictly positive at every positive rational, by the exact coefficient
identity, checked by `ring`, followed by positivity of the displayed
sum of positive monomials) and `CollatzLab.w5_pair_product` (the
pair-product inequality itself over ℚ). It compiled on prod3 in the
fleet image wst-lean:v4.35.0 (carrier pattern, detached driver,
return code 0) after one statement-preserving fix cycle: the first
draft's cross-multiplication step named a division lemma that this
Mathlib pin (56a00585) does not carry, and the step was replaced by
denominator clearing with `field_simp` closed by `nlinarith`; no
statement changed. The axiom audit (return code 0) shows both
declarations depending only on propext, Classical.choice, and
Quot.sound, with sorryAx absent; the module contains no sorry, no
admit, and no native_decide. This kernel-checks the one
non-computational ingredient of the cutoff formula. The rest of the
terminal-minimum lemma (the suffix-crossing induction and the
pairing/telescoping argument) remains a paper proof in
docs/P2_TERMINAL_MINIMUM_BOUND.md, exactly as before.

## Files and receipts

- Probe/scan tool: lts-w5-window-probes-extension-20261231.py (lab
  root, sha256 573c35f75b59c362380af79308f8495f898b22b129f7eb4f39d86916a45b0f7b),
  stdlib only, exact integer arithmetic.
- Scan results: lts-w5-window-probes-extension-scan-20261231.json
  (sha256 ec16931ab68016843969c8695b191f57356b64d649ce08ea508de785f2ddd31d),
  byte-identical from prod3 and vm1.
- Probe results: lts-w5-window-probes-extension-20261231.json
  (sha256 2457289593245f8326461457656edba04ed373f17c3fa9c56db24f1fe21d64ad),
  generated identically by the prod3 run (pid 2482985) and the vm1 run
  (pid 642735), each return code 0.
- Lean module: lean/W5PairProduct.lean (sha256
  5dc3525f845abd97b51cff9689527b86022cb33bf3146bbfcdba47a5fa53ebaf);
  compile and audit receipts in the staging folder
  w5probe-20261231/ on the recurrence share (lean.out return code 0,
  audit.out return code 0).
- Staging, drivers, and logs are preserved under w5probe-20261231/ on
  the recurrence share.

## Status of W5

W5 is not discharged, and this stage is not submission-ready. The
finite probe family now covers every terminal-minimum cutoff window
the envelope method permits at depths k ≤ 2000 over the residual 39
starts, and the analytic inequality under the cutoff is
kernel-checked; but the desk step is a universal statement over
never-descending divergent seeds, and no finite probe family
discharges it. The missing step is unchanged and precise: an argument
from "no crossing" to a finite contradiction for an arbitrary
aperiodic non-descending witness word — equivalently, a proof that an
arithmetically consistent non-descending witness sequence of
arbitrary length has no finite positive realizer unless it crosses.
That is the realizability programme's central question, and it is the
same wall that bounds W4 (whose remaining content is recorded there
as the short-vector obstruction W4-G2-CORE and the gate formalization
W4-FORM-GATE). Depths beyond 2000, and hypothetical failure shapes
whose starts lie outside the residual-39 frontier, are outside this
family's coverage, as recorded. Nothing was claimed or posted to the
desk, which remains paused; the qualified bar for a W5 submission
remains a proof of the desk step itself.

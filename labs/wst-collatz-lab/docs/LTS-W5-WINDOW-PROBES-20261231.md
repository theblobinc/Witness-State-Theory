# LTS W5 — window probes for P1 in the desk's form (first stage)

2026-12-31 (Muse lane, work_id `collatz-lts-w5-window-probes-20261231`).
Work list: docs/LTS-COLLATZ-WORKLIST-20261230.md, item W5. Desk step:
`…R1.H1.R1.H1` (Terras contraction, @Twalways) — every never-descending
divergent seed n ≥ 10000 in the 13 classes reaches a prefix with
3^o < 2^e. W5's cheapest first probe: extend the terminal-minimum
cutoff method from starts-in-range to word-shape form — for each of
the eight permitted windows (docs/P2_TERMINAL_MINIMUM_CUTOFF_EVAL.md),
run the directed prefix probes at the bounded depths t the cutoff
allows. This document is that probe run. **All results below are
finite computational evidence about the eight windows only. They do
not prove the desk step, P1, or P2; the universal statements remain
open and need the W4/W5 theory.**

## Probe definition (exact)

Window (n, k, T), envelope A = A_min(k) (least A with 2^A > 3^k):
the terminal-minimum lemma (docs/P2_TERMINAL_MINIMUM_BOUND.md)
permits a minimal-depth failure at depth k with start n only if its
endpoint satisfies x_k = n + 2t with t ≤ T. The directed
residue-class probe scans every odd start x0 in the window's directed
start interval [n, n + 2T] — the starts the endpoint bound allows —
follows each start's genuine accelerated trajectory, and tests the
failure conditions at depth exactly k:

- genuine: no x_i = 1 for i < k;
- first crossing exactly at k: 2^{A_i} < 3^i for 1 ≤ i < k and
  2^{A_k} > 3^k;
- non-descent at k: x_k ≥ x0, with t = (x_k − x0)/2 ≤ T;
- terminal minimum (the lemma's conclusion): x_k < x_i for
  1 ≤ i < k;
- the hit's own lemma cutoff at (x0, k, A_k) also permits its t.

A HIT would be a realized minimal-depth failure shape inside the
window. Internal control: before scanning, the probe recomputed
every window's T from the lemma's cutoff formula at envelope A and
matched all eight recorded bounds exactly (225, 197, 1339, 41, 17,
1132, 941, 574).

## Execution

Script `results/lts-w5-window-probes-20261231.py` (stdlib only, exact
integer arithmetic; sha256 8c3379be0262cf98f324485bda17a059a7932ce44e1c17355f85490a41190e3d),
staged on the recurrence share `w5win-20261231/` and launched as
detached server-side jobs in one batch (Hugh's elastic-compute
directive, Dec 31, 2026): prod3 (host tbi-production-3, pid 1570663,
invocation 0f298b0a63bda90c58ad78e0bec62e3c) and vm1 (pid 278305,
invocation 96cf5543f09d7bb268a853309f4145b0). No computation ran on
prod4. The two nodes' outputs are byte-identical (file sha256
fdc81e55f3a0265a5516590c5f3977f733079dfcce5478e4c846b7026889b92f;
content sha256 9d5decc8e842c9a296c9986d075b64d0b27c49a9cb81374a8228a191efd9d3d5),
and a third independent run on the authoring workstation produced
the identical file. Full results:
`results/lts-w5-window-probes-20261231.json`.

## Per-window verdicts

| window (n, k, T) | A_env | starts scanned | hits | near misses | verdict |
|---|---|---|---|---|---|
| 703, 41, 225 | 65 | 226 | 0 | 0 | NO FAILURE SHAPE IN WINDOW |
| 703, 82, 197 | 130 | 198 | 0 | 0 | NO FAILURE SHAPE IN WINDOW |
| 703, 94, 1339 | 149 | 1,340 | 0 | 0 | NO FAILURE SHAPE IN WINDOW |
| 1055, 41, 41 | 65 | 42 | 0 | 0 | NO FAILURE SHAPE IN WINDOW |
| 1055, 82, 17 | 130 | 18 | 0 | 0 | NO FAILURE SHAPE IN WINDOW |
| 1055, 94, 1132 | 149 | 1,133 | 0 | 0 | NO FAILURE SHAPE IN WINDOW |
| 1407, 94, 941 | 149 | 942 | 0 | 0 | NO FAILURE SHAPE IN WINDOW |
| 2111, 94, 574 | 149 | 575 | 0 | 0 | NO FAILURE SHAPE IN WINDOW |

"Near miss" = a start whose first crossing is exactly at k with
non-descent at k but which fails another condition (terminal
minimum, t bound, or its own cutoff). There were none: no scanned
start even reaches a first crossing exactly at the window depth
without descending. Total scanned: 4,474 odd starts.

Window starts' own trajectories (recorded in the results JSON):
703 first crosses at depth 51 (so at k = 41 it has neither crossed
nor descended: A_41 = 60, x_41 = 22,295); 1055 first crosses at
depth 50; 1407 at 51; 2111 at 50. None of the four window starts has
its first crossing at any of its window depths 41/82/94.

## Relation to prior closures, and what this implies for H1

The Dec 30, 2026 speedup study (docs/SPEEDUP-AND-FRONTIERS-20261230.md)
already closed these windows in the strong sense by a different
route: the assembled start bound B(k) (B(41) = 1,134, B(82) = 1,089,
B(94) = 3,240) plus direct verification that all 1,619 odd starts
≤ 3,240 descend at their first crossing. This probe is an
independent, word-shape confirmation of the same windows: it tests
the failure *shape* (first crossing exactly at k, terminal minimum,
endpoint within the cutoff) rather than the start bound, and its
directed intervals reach slightly past the study's bound in three
windows (starts up to 3,381 for n = 703 at k = 94; 3,319 for
n = 1055 at k = 94; 3,289 for n = 1407 at k = 94), with the same
outcome. The two routes agree everywhere they overlap.

For the H1 formulation (the desk's P1): the eight windows were the
only shapes in which a minimal-depth failure at depth ≤ 120 could
have hidden among the residual starts. Both routes now exclude a
failure of that shape in the windows' directed starts. This is
evidence *for* the crossing-existence pattern P1 asserts — every
examined near-critical configuration crosses and descends — and it
sharpens where a hypothetical H1 counterexample seed would have to
live: not in a minimal-depth failure at depth ≤ 120 in these
windows. It is not, and is not recorded as, a proof of H1: the
statement is universal over divergent never-descending seeds, the
probes are finite, and the missing step remains the argument from
"no crossing" to a finite contradiction for an arbitrary aperiodic
non-descending word (the realizability programme's central
question). W5's submission candidacy attaches only to a proof at
the qualified bar, not to this probe.

## Bookkeeping

- Results JSON + probe script landed in this lab's `results/`
  (shas in the STATE pointer entry).
- Tech-tree nodes TT-P2-WIN-703-41, TT-P2-WIN-703-82,
  TT-P2-WIN-703-94, TT-P2-WIN-1055-41, TT-P2-WIN-1055-82,
  TT-P2-WIN-1055-94, TT-P2-WIN-1407-94, TT-P2-WIN-2111-94: the
  directed residue-class probe named as their next probe has now
  run, with the verdict above; the nodes' underlying statements
  (no minimal-depth failure in the window) remain conditional on
  the terminal-minimum lemma, exactly as the cutoff basis records.

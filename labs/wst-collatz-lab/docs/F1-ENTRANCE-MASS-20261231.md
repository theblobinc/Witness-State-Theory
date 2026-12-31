# F-1 entrance-mass extraction — ℳ(2048) and ℳ(4096) from the criteria-empirics outputs (Dec 31, 2026)

Status: FINITE EVIDENCE ONLY. Every number below is an exact finite count
over an explicitly bounded start set. Finite counts are evidence about
finite shadows of the criteria; they are not density estimates, and no
density conclusion is drawn from them. Work identity:
`collatz-f1-entrance-mass-20261231`.

## The statistic

Frontier F-1 (branch record §22, WCAS frontier scan) names the
entrance-mass maximum ℳ(R) = max_v mu_v(R) over the contracted band
blocks of the first-return quotient on I_R = [ceil(R/2), R-1], with mu_v
the first-entrance mass of block v. Since mu_v ≤ d_v blockwise,
ℳ(R) ≤ M(R) (the band maximum) whenever both are taken in the same
computation, and ℳ(R) is the quantity the transport lane actually
consumes (the capacity target mu(E_bad) = q(r) − q(R) is an entrance
mass, not a basin mass). The scan's probe values were ℳ(512) = 0.027622
and ℳ(1024) = 0.021421 (prod3, starts 1..32,768 window).

## Method — receipt mining plus one exact re-read of the empirics driver

The criteria-empirics receipt
(`results/criteria-empirics-20261231/receipt-entrance.json`, sha256
`14c2817a1e49f0fb7ff7694ab64d60bfc011898a8f83ac424630f55581982ce5`)
stores only aggregate entrance totals (raw basin sum, exact entrance
mass, overcount ratio) per (sign, R) — the per-block mu_v maxima were
computed inside the lane's driver but not written out. The extraction
therefore re-ran the lane's OWN driver
(`results/criteria-empirics-20261231/driver_entrance.py`, sha256
`9f0b64d97c17568c9727e2e05dcf367b7d0d87fb77ff91619ebe749e78307abe`)
on prod3, verbatim except for an output patch that additionally records,
from the driver's own mu/d counters, max mu_v, its argmax block, max d_v,
and sum mu_v (patcher: `results/f1-entrance-mass-20261231/` companions;
patched driver sha256
`ea6f71c151f33ef1294351d0045772ccd3d7bcc027d7eefca013fe3cd54049b0`;
extraction receipt `results/f1-entrance-mass-20261231/f1-receipt.json`,
sha256 `911ee06a8cb7732042ccfea727a5f1e7a4e7052a840a34ef97fdc5e3ad511fff`;
prod3 pid 1995752, detached). No algorithm was changed and no new
mathematical computation was introduced — the run re-reads the existing
X = 1,000,000 empirics computation and writes out the per-block maxima
it already formed. No compute ran on prod4.

Normalization (pinned by the validation below): starts n in [R, X];
ℳ(R) = max_v mu_v / (X − R + 1).

## Validation — the scan's probe values reproduced exactly

Before extracting, the patched driver was run at X = 32,768, positive
system, the scan's probe window. It returned max mu_v = 891 at R = 512
(891/32,257 = 0.0276219, the scan's 0.027622) and max mu_v = 680 at
R = 1024 (680/31,745 = 0.0214207, the scan's 0.021421) — both scan
values reproduced to all quoted digits, which pins both the statistic's
definition and the normalization, and validates the patched driver
against an independent lane's numbers.

Cross-validation at X = 1,000,000: for all four extracted (sign, R)
pairs, the patched driver's aggregate outputs match the empirics
receipt exactly — blocks (1,024 at R = 2048; 2,048 at R = 4096),
t0 raw basin sums (5,602,078 / 5,992,696 positive; 4,311,341 /
4,626,982 negative) and t0 exact entrance masses (997,953 / 995,905,
both signs) — and the inversion identity d_v = mu_v + sum_{u→v} d_u
holds on every contracted block in all four runs
(identity_all_blocks true throughout). sum mu_v equals the full start
count in every run, as it must at t = 0.

## Extracted values (X = 1,000,000, starts in [R, X])

Positive system:
- ℳ(2048) = 10,980 / 997,953 = 0.011003 (argmax block 1256)
- ℳ(4096) = 7,229 / 995,905 = 0.007259 (argmax block 3844)

Negative system:
- ℳ(2048) = 9,741 / 997,953 = 0.009761 (argmax block 1561)
- ℳ(4096) = 7,694 / 995,905 = 0.007726 (argmax block 2878)

Together with the scan probe, the positive-system sequence reads
ℳ(512) = 0.027622, ℳ(1024) = 0.021421 (X = 32,768 window), then
ℳ(2048) = 0.011003, ℳ(4096) = 0.007259 (X = 1,000,000 window) —
decreasing in R across both windows. The two windows differ, so the
four values are two finite-shadow pairs, not one uniform sequence;
within the X = 1,000,000 window both signs decrease from R = 2048 to
R = 4096.

## Comparison against the band maximum

The empirics record's band-maximum table (Unit A, starts 1..262,144)
begins at R = 4096, so R = 4096 is the one point where a same-record
comparison exists:
- Positive: ℳ(4096) = 0.007259 against M(4096) = 0.026257 — the
  entrance-mass maximum is 0.276 of the band maximum.
- Negative: ℳ(4096) = 0.007726 against M(4096) = 0.050228 — a ratio
  of 0.154.

At R = 2048 the empirics record carries no band-maximum entry, so no
same-record comparison is quoted there; the structural bound
mu_v ≤ d_v is confirmed inside the extraction itself (max mu_v is
below max d_v at every extracted (sign, R): e.g. positive R = 4096,
7,229 against 392,435 — noting that this max d_v is over contracted
shortcut-map band blocks, a different object from Unit A's per-target
counts, so it is recorded as an internal consistency check only).

Verdict: as F-1 predicted, the entrance-mass maximum tracks strictly
below the band maximum at the one comparable point, in both systems,
by a factor of roughly 3.6 (positive) to 6.5 (negative); and it
decreases in R over every window measured. This is finite evidence
about the sharper statistic's shadow, nothing more — ℳ(R) → 0 remains
an open asymptotic statement, and no theorem changes status.

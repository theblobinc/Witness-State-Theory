# F-1 entrance-mass statistic at larger scales — ℳ(R) extended to R = 65,536 (Dec 31, 2026)

Status: FINITE EVIDENCE ONLY. Every number below is an exact finite
count over an explicitly bounded start set. Finite counts are evidence
about finite shadows of the criteria; they are not density estimates,
and no density conclusion is drawn from them. Work identity:
`collatz-f1-larger-scales-20261231`. Continuation of
`docs/F1-ENTRANCE-MASS-20261231.md` (work identity
`collatz-f1-entrance-mass-20261231`), whose definitions, normalization,
and instrument this lane reuses unchanged.

## The statistic (unchanged)

ℳ(R) = max_v mu_v / (X − R + 1) over the contracted band blocks of the
first-return quotient on I_R = [ceil(R/2), R−1] for the signed shortcut
one-step map S_s(x) = (3x+s)//2 if x odd, x//2 if x even; mu_v is the
first-entrance mass of block v (block = directed-cycle minimum); starts
n in [R, X] with X = 1,000,000. mu_v ≤ d_v blockwise, so ℳ(R) ≤ the
band maximum whenever both are taken in the same computation.

## Instrument and validation

Instrument: the F-1 lane's patched driver
(`results/f1-entrance-mass-20261231/f1_driver.py`, sha256
`ea6f71c151f33ef1294351d0045772ccd3d7bcc027d7eefca013fe3cd54049b0`,
re-verified on the staged copy this run), driven through a harness
(`results/f1-larger-scales-20261231/f1_ext.py`, sha256
`e3d8b000dc2216503a052377e036133d03d5b95299031fac0b440a10fe72f0be`)
that is the same file with only the original multi-run main replaced
by a single-(R, sign, X) entry point — `step`, `peer_control`, and
`scaling_R` are carried over byte-identical. No algorithm was changed.

Validation gate (run BEFORE any extension, per the work order): the
harness reproduced the F-1 lane's R = 4096 values EXACTLY in both
signs at X = 1,000,000 —
- positive: max mu_v = 7,229 at argmax block 3844, starts 995,905,
  max d_v = 392,435 (the F-1 record's quoted max d_v), identity
  d_v = mu_v + sum_{u→v} d_u on every block;
- negative: max mu_v = 7,694 at argmax block 2878, starts 995,905,
  identity on every block.
Receipts: `results/f1-larger-scales-20261231/val-4096-pos.json`
(sha256 `4ce084f664971847133497f915a460279c4119cc647b19c93a657c616b58afc3`,
prod3 pid 2820281) and `val-4096-neg.json` (sha256
`dedb6a66eb8dda812e40940f137fe450d582566b4cbb26836a89280bf5c9c5a0`,
vm1 pid 1338198). The instrument is validated; the extension below
runs on it.

## Extension runs

Eight detached runs, X = 1,000,000, starts in [R, X]: positive sign on
prod3 (pids 2842061, 2842062, 2842065, 2842067 for R = 8192, 16384,
32768, 65536), negative sign on vm1 (pids 1344633, 1344634, 1344635,
1344636). No compute on prod4. Internal checks in EVERY run: the
inversion identity d_v = mu_v + sum_{u→v} d_u holds on every
contracted block (identity_all_blocks true, 8/8); sum_v mu_v equals
the full start count; the t = 0 boundary-flux formula agrees with the
exact entrance mass (flux_ok true, 8/8); max mu_v < max d_v
throughout, confirming the structural bound mu_v ≤ d_v internally.

## Extended ℳ(R) table (X = 1,000,000 window)

Positive system (new rows in bold positions R ≥ 8192):

| R | max mu_v | starts | ℳ(R) | argmax block | blocks | max d_v |
|---|----------|--------|------|--------------|--------|---------|
| 2048 | 10,980 | 997,953 | 0.011003 | 1256 | 1,024 | — (F-1 lane) |
| 4096 | 7,229 | 995,905 | 0.007259 | 3844 | 2,048 | 392,435 |
| 8192 | 2,924 | 991,809 | 0.002948 | 4984 | 4,096 | 390,796 |
| 16384 | 1,585 | 983,617 | 0.001611 | 10049 | 8,192 | 28,410 |
| 32768 | 764 | 967,233 | 0.000790 | 26146 | 16,384 | 24,833 |
| 65536 | 451 | 934,465 | 0.000483 | 37870 | 32,768 | 16,261 |

Negative system:

| R | max mu_v | starts | ℳ(R) | argmax block | blocks | max d_v |
|---|----------|--------|------|--------------|--------|---------|
| 2048 | 9,741 | 997,953 | 0.009761 | 1561 | 1,024 | — (F-1 lane) |
| 4096 | 7,694 | 995,905 | 0.007726 | 2878 | 2,048 | 75,049 |
| 8192 | 2,839 | 991,809 | 0.002862 | 7307 | 4,096 | 49,368 |
| 16384 | 1,868 | 983,617 | 0.001899 | 8509 | 8,192 | 48,933 |
| 32768 | 862 | 967,233 | 0.000891 | 29960 | 16,384 | 45,170 |
| 65536 | 495 | 934,465 | 0.000530 | 37925 | 32,768 | 21,183 |

(Together with the scan-window pair ℳ(512) = 0.027622 and
ℳ(1024) = 0.021421, positive, X = 32,768 window — a different window,
recorded as such in the F-1 record.)

Decrease pattern: ℳ(R) decreases STRICTLY at every doubling from
R = 2048 through R = 65,536 in BOTH signs — eight of eight new points
continue the decrease, no rise anywhere. Per-doubling step ratios in
the new range: positive 0.406, 0.547, 0.490, 0.611; negative 0.371,
0.664, 0.469, 0.594. As a finite log-log observation (local exponent
alpha in ℳ ~ R^(−alpha) per doubling): positive 1.30, 0.87, 1.03,
0.71; negative 1.43, 0.59, 1.09, 0.75; over the whole extended range
R = 4096 → 65,536 the overall exponent is alpha ≈ 0.98 (positive) and
alpha ≈ 0.97 (negative) — i.e. over this finite range ℳ(R) falls
roughly like 1/R in both systems. This is a finite observation about
the shadow, not an asymptotic rate claim.

## Comparison against the band maximum

Band maxima M(R) from the criteria-empirics record (Unit A, starts
1..262,144, max count / 262,144 — a different window from the
X = 1,000,000 entrance window, so the ratios below are the same
cross-window comparison the F-1 record made at R = 4096):

| R | M(R) pos | ℳ/M pos | M(R) neg | ℳ/M neg |
|---|----------|---------|----------|---------|
| 4096 | 0.026257 | 0.276 | 0.050228 | 0.154 |
| 8192 | 0.026382 | 0.112 | 0.047123 | 0.061 |
| 16384 | 0.017258 | 0.093 | 0.023052 | 0.082 |
| 32768 | 0.016781 | 0.047 | 0.022980 | 0.039 |
| 65536 | 0.015614 | 0.031 | 0.007271 | 0.073 |

Reading, recorded without forcing an interpretation: in the positive
system the ratio falls at every step — the entrance-mass maximum
shrinks steadily relative to the band maximum, reaching about 3% of
it at R = 65,536 (the band maximum's own overall log-log exponent
over 4096 → 65,536 is only alpha ≈ 0.19, against ℳ's ≈ 0.98). In
the negative system the ratio is NOT monotone (0.154, 0.061, 0.082,
0.039, 0.073): the two rises are denominator effects — the negative
band maximum carries the cycle-component basin mass and drops
sharply at R = 65,536 (0.022980 → 0.007271, overall alpha ≈ 0.70),
while ℳ(R) itself decreases at every step in that system too. The
monotone object in both systems is ℳ(R); the ratio's negative-system
wiggle is a property of the band maximum, not of the entrance mass.

## Verdict

TREND CONTINUES. The entrance-mass maximum decreases monotonically
through R = 65,536 in both signs, at a finite log-log rate near
R^(−1) over the extended range, and (positive system) falls steadily
relative to the band maximum. Finite evidence only: ℳ(R) → 0 remains
an open asymptotic statement, and no theorem changes status.

## Receipts (results/f1-larger-scales-20261231/, tree copies sha-verified against the share originals)

- f1_ext.py `e3d8b000…`; analyze_f1.py `31dfaa26…` (table/ratio
  computation, exact fractions).
- val-4096-pos.json `4ce084f6…`; val-4096-neg.json `dedb6a66…`.
- ext-8192-pos.json `53f0c046…`; ext-8192-neg.json `f16ece91…`.
- ext-16384-pos.json `9623e350…`; ext-16384-neg.json `f4cfbff1…`.
- ext-32768-pos.json `303dfc22…`; ext-32768-neg.json `45a8f14e…`.
- ext-65536-pos.json `a52fb5ac…`; ext-65536-neg.json `4c99e897…`.
- Per-run stdout logs alongside (val-*.log, ext-*.log).

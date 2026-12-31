# WCAS compiled kernels — landing note (Dec 30, 2026)

Hugh's directive (Dec 30, 2026, 5:03 PM America/Whitehorse): "Wire the
compiled kernels into the WCAS task." Both kernels below were built and
validated on prod3 (host tbi-production-3) on Dec 30, 2026, and are wired
into the WCAS scheduled task by its COMPILED KERNELS body section. Full
machine-readable receipts: `validation_results.json` in this folder
(verdict: BOTH_KERNELS_VALIDATED).

## What each kernel computes

### collatz_kernel.c — Collatz segment statistic
Reproduces exactly the WCAS Python segment probe: for each odd start in
[LO, HI], iterate the accelerated odd map to first descent, take the
witness word (a_1..a_k), cumulative A_k, envelope value
t(k) = min{ A : 2^A > 3^k }, and s = t(k) − (A_k − a_k); branch on
a_{k−1} = 1 vs a_{k−1} > 1; report per-branch counts, s_min, and the
a_{k−1}=1 branch's counterexamples with s ≤ 2.
Arithmetic discipline: trajectory values in unsigned __int128 with an
explicit overflow guard (a start whose trajectory would exceed
(2^128−2)/3 is counted in `overflow_aborts`, never wrapped); step cap
10,000,000 per start (counted in `step_bailouts`); t(k) evaluated as
floor(k·log2 3)+1 in long double — log2 3 is irrational, and the kernel
is validated against the Python big-integer t(k) on every gate segment.

### cartan_kernel.c — Cartan ladder determinants and GF(2) ranks
For the A_n and D_n Cartan matrices: exact determinant, exact minor
(delete row r, column c), exact principal minor (delete row = col = v),
and GF(2) rank by packed-bitset Gaussian elimination.
Exactness: determinants/minors use the Bareiss fraction-free algorithm,
replicated operation-for-operation from the WCAS Python reference
(including its zero-pivot row search and swap sign); every Bareiss
division is exact over the integers. Entries are held in __int128 and
the kernel aborts with a typed `entry_overflow` error if any entry
reaches 2^62 — orders of magnitude above anything these matrices
produce, and far below any wrap risk. GF(2) rank is exact by
construction.

## Validation (prod3, Dec 30, 2026; gcc -O3; driver validate.py)

Collatz kernel:
- Gate segment 73,800,003..74,000,001 odd (the Python-verified segment):
  C reproduced it EXACTLY — N = 100,000; a_{k−1}=1 count 30,461,
  s_min = 3, counterexamples 0; other branch count 19,539, s_min = 2.
- Fresh segment 74,000,003..74,040,001 odd (20,000 starts): C matched
  Python on every field (count 6,071, s_min 3, counterexamples 0;
  other branch 3,929, s_min 2).
- Rates: C 40,484,207 starts/s on the gate segment and 43,312,131/s
  over a 2,000,000-start bench, vs Python 1,761,691 starts/s on the
  same segment on the same node — about 23× for this statistic
  (the statistic does more per start than the Collatz lab's bare
  first-crossing bench.c, which measured ~51M/s).

Cartan kernel — every compared value matched the Python reference:
- A412: det 413, minor(0,411) −1, GF(2) rank 412.
- D413: det 4, minor(0,412) +2, principal-del-412 = 413,
  principal-del-0 = 4, cofactor gcd 1, GF(2) rank 412 (nullity 1).
- Controls: A411 det 412, minor(0,410) +1; D412 det 4, GF(2) rank 410.
- Timing at n ≈ 413: C det + GF(2) rank ≈ 0.108 s per matrix; the
  full validation value set cost ≈ 0.75 s in C vs 4.83 s for the
  Python reference set on the same node (the Python minor alone —
  dense Bareiss at n = 412 — cost 1.633 s). Per ladder step the
  kernel path is ≈ 0.3–0.4 s vs ≈ 3.3 s Python.

## Build and run

On prod3 or vm1 (never as heavy compute on prod4; the recurrence share
is mounted noexec, so binaries build into a node-local dir):

    sh run_kernels.sh build
    sh run_kernels.sh collatz 73800003 74000001
    sh run_kernels.sh cartan det A 412
    sh run_kernels.sh cartan minor D 413 0 412
    sh run_kernels.sh cartan principal D 413 412

Sources staged for the fleet/carrier at
`/srv/xavi-recurrence-vm1-prepare/wcas-kernels-20261230/` (prod4 view;
prod3: `/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/wcas-kernels-20261230/`).

## Standing rule

The Python implementations (ref_collatz.py, ref_cartan.py here; the run
probes they were copied from) remain the cross-check. Every WCAS run
that uses a kernel spot-validates it against Python on a small slice;
a kernel result that disagrees with Python is a DEFECT to report, with
the Python result standing — kernel output is never silently preferred.

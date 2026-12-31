# WCAS live feed — Collatz lab (wst-collatz-lab), run 1341

First live batch of the WCAS live data feed (Hugh's directive, Dec 30, 2026, 9:03 PM: the labs' live data is fed into WCAS as typed records so WCAS can train off it live and help solve things). Captured Dec 30, 2026, 9:10 PM America/Whitehorse (2026-12-31T04:10:18Z) from the producing lab's own tree records on prod4. The machine-readable record is `wcas-livefeed-20261230-collatz.json` beside this note; every datum there carries its type (domain, codomain, typed-zero behaviour, what it is a witness of) and its status. Provenance for every record: the source files below, with the sha256 each carried at capture time.

## Records

1. **collatz_kernel_segment_statistic** — the compiled-kernel segment statistic for the s_min = 3 iff a_{k-1} = 1 law: segment of 5,000,000 odd starts from 464,400,003 to 474,400,001 on vm1 at 21,226,084 starts per second; the a_{k-1} = 1 branch holds 1,522,296 starts with s_min = 3 and zero counterexamples at s ≤ 2, and the a_{k-1} > 1 branch holds 977,704 starts with s_min = 2; no overflow aborts and no step bailouts; continuous coverage for the statistic now runs from 3 to 474,400,001 odd starts, with an exact Python spot-validation on the first 20,000 starts. The producing run is WCAS run 2053; the Collatz lab's own run 1341 cites the same figures as checked input.
2. **p1_wide_target_lane_state** — the P1 wide-target lane after run 1341: the last remaining wide target k = 240 (at A = 381) is still unattained, and the obstruction-with-range now extends through 102,288,000,001 after the terminal p1wide1339 window on prod3 returned an empty found-set; the successor window to 102,688,000,001 is in flight on prod3. The other wide target, k = 254, stands attained at n = 98,040,568,319 with A = 403. P1 remains CONDITIONAL and OPEN.
3. **p2_joint_bound_lane_state** — the P2 structural lane after run 1341: the 345th consecutive UNEXERCISED pair, with the terminal p2struct1340 check on vm1 finding the joint-bound classes empty both in range (k1771–1774) and out of sample (k1767–1770), and the successor probe in flight on vm1. An empty class set is typed UNEXERCISED, never a successful verification. P2 remains CONDITIONAL and OPEN.

## Provenance

- `labs/wst-collatz-lab/STATE.md` — sha256 `6c0d10bde8fb04d1f82ba0997f72fe426369ebdf1283a162597a8d79d317a446` (run 1341 block).
- `labs/wst-arithmetic-synthesis-lab/recursive-state/crosslab-evidence/wcas-crosslab-20261230-2053.md` — sha256 `d592f5fa78349afcdef4d8fd67f5838b14c648197229e32588678dbe8d04b3c1` (kernel segment statistic).

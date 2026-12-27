# ef28k — native port of the ef28 filtration kernel (Dec 24, 2026)

Built under Hugh's Dec 24, 2026 "do them all" bottleneck-removal order (ef28/ef29 kernel port).

## What ef28 is
ef28.py (sha256 e98c24000147cad38ea87ecae09cf6e3b90a60da1619c78d834581fc760e6bf5) is a pure
interpreted CPython script (prod4 python3 = 3.12.3; no numpy/vectorisation): it streams the
step-21 survivor table (../staging254/tables254.txt.gz, 32,825,181 parents) and, per parent,
runs a 7-deep nested enumeration (steps 22..27) whose inner ops are arbitrary-precision int
arithmetic: modular inverses pow(3^k,-1,2^a) (dict-cached), the CRT-style lift
t = ((2^(a-1) - m0//2) * inv) mod 2^a, v2 via (n & -n).bit_length()-1, plus a descent check
per surviving word at steps 26/27/28. The arithmetic dominates; parsing is minor.

## Port
ef28k.c (sha256 e9d923a7a83765614a1e93fbefb999adf5536e644dc0adae636a6226cbb5a479) — C,
gcc 13.3.0 (rustc absent on prod4), built: gcc -O3 -march=native -o ef28k ef28k.c -lz
(build job 20261224T233428Z-edfa4738d0, rc 0). Binary sha256
19162bbae9fbaa4794e2693ebaa19dfcfc2907ab0b9519b468d829c3c34851cc (25,776 B).
unsigned __int128 arithmetic throughout; all moduli are powers of two, so Python's signed %
is reproduced exactly by low-bit masking. Same input (tables gz), same output contract:
JSON with the checkpoint field names (np, cnt22..cnt27, acnt23..acnt27, ana_bad,
fwd_checked, maxb26/27/28_num, minres26/27/28) for a parent range [start,end).

## Differential tests (bit-exact)
1. Parents [245000,250000) vs the UNMODIFIED stock ef28.py (seeded-resume oracle,
   checkpoint written by the stock script at np=250000): ALL fields PASS
   (cnt27 2,241,199; ana_bad 0; fwd_checked 5; minres28 11,137,023; histograms identical).
2. Parents [0,250000) vs stock ef28.py fresh run: ALL fields PASS incl. np
   (cnt27 137,344,196; ana_bad 0; fwd_checked 213; minres28 114,687; maxb28_num
   105,219,108,708,145; histograms identical).
3. Cross-check vs production: ef28k over [0,2,500,000) gives cnt27 = 979,618,890, exactly
   the production ef28 checkpoint value at np=2,500,000 recorded in the lab run-487 note.

## Benchmarks (prod4, same range, both stream the same gz)
- [0,250000): Python 1,837.6 s (ef28.py's own t print) vs C 11.28 s  -> 162.9x
- [245000,250000): Python 28.4 s (incl. 245k-line skip) vs C 0.389 s (incl. skip) -> 73x
- C [0,2,500,000): 85.74 s (~29,200 parents/s)

## Cutover recommendation
Adopt ef28k as the ef29 kernel (and any step-30+ filtration): at the measured
[0,2.5M) rate a full 32,825,181-parent pass is ~19 min single-core vs ~67 h at the
Python [0,250k) rate (region-dependent; both measured, projection labelled).
Keep ef28.py as the reference oracle; rerun the [0,250000) differential after any
kernel change. Production ef28 (pid 3385019) was NOT touched: it advanced
np 10,500,000 -> 11,250,000 during this work, ana_bad 0 throughout.

Full report: ~/workspace/goals/wst-collatz-lab-typed-witness-arithmetic-and-finite-descent/hidden_files/ef-kernel-port-2026-12-24.md

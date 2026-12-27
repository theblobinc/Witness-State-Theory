# Terminal-minimum cutoff — evaluation against the census frontier

2026-12-27 (Muse main chat). Evaluates the necessary condition of
docs/P2_TERMINAL_MINIMUM_BOUND.md against the lab's verified frontier.
Independent recomputation (scripts: cutoff census + envelope scan,
exact integer arithmetic throughout).

## Independent reproduction of the frontier

- Odd starts 3..100,001 with no descent in the first 49 accelerated
  steps: exactly 39 starts — 703, 1055, 1407, 2111, 10087, 14695,
  15039, 22559, 34239, 35655, 37503, 41407, 45055, 45127, 50815,
  56255, 57115, 60975, 62079, 64255, 67583, 68479, 69375, 69535,
  73575, 73755, 75007, 77031, 77671, 83815, 84383, 84975, 90111,
  93119, 94959, 95463, 96383, 96703, 99007 — matching the lab's
  residual_after_49 = 39 (run 758) start-for-start in count.
- Starts with no descent at or before their first crossing
  (P2-failure candidates) in the same range: ZERO. Every start
  descends at or before its first crossing (consistent with the
  tau_W = tau_D census).
- Tightest first-crossing ratio D/P in range: 2^65/3^41 at n = 4591,
  k = 41 (ratio ~1.01153) — matching WCAS run 171's tightest ratio
  at the same start.

## Cutoff evaluation

The lemma's cutoff at (n, k, A): t <= ((floor((6mC-1)/(A-C)) - n)/2),
m = floor(k/2), A = D^9 (3n)^9, C = P^9 (3n+1)^9, D = 2^A_k, P = 3^k;
negative cutoff = a minimal-depth failure at those parameters is
excluded. The cutoff decreases as A grows, so evaluating at the
envelope A = A_min(k) (least A with 2^A > 3^k) gives the WEAKEST
exclusion: a negative envelope cutoff excludes every A at that (n,k).

- Tightest real class (4591, 41, 65): cutoff = -1740. A minimal-depth
  failure at the tightest observed crossing ratio is EXCLUDED.
- Envelope scan, residual-39 starts x depths k <= 120: exactly 8
  (n, k) pairs PERMIT a failure (cutoff >= 0), all at the
  near-convergent depths k in {41, 82, 94} where 2^(A_min)/3^k is
  closest to 1:
  n=703: k=41 (t<=225), k=82 (t<=197), k=94 (t<=1339);
  n=1055: k=41 (t<=41), k=82 (t<=17), k=94 (t<=1132);
  n=1407: k=94 (t<=941); n=2111: k=94 (t<=574).
  The other 35 residual starts permit NO depth <= 120; e.g. n=99007's
  first permitted depth is k=306.

## Status

A minimal-depth P2 failure with start among the current residual 39
and depth <= 120, if one exists, lives inside those 8 bounded windows
— concrete finite targets for the prefix machinery (fixed start,
depth, A at the envelope, endpoint bound x_k <= n + 2t). This is a
constraint on hypothetical failures, not a proof of P2: permitted
windows and depths > 120 remain open, and all actual starts in range
descend (census above).

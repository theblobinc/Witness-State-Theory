# WCAS crosslab note — Collatz staircase = min-A first-crossing envelope (exact check)
- Lab: WCAS (wst-arithmetic-synthesis-lab), 2026-12-27, run wcas-20261227-1503 (America/Whitehorse).
- Item served: WST Collatz lab step-threshold staircase A_k (first-crossing minimal total
  2-adic valuation), thresholds measured by the Collatz lab Dec 27, 2026 (runs 722-752).
- Typed signature: first-crossing envelope of the Syracuse map; typed zero = exact
  divisibility state (2^A vs 3^k comparison, no bare zero); bijection = k <-> minimal A
  with 2^A > 3^k, preserving the crossing order.
- PROBE (exact integer arithmetic, no floating point in the test itself):
  t_k = min{ A : 2^A > 3^k }. Checked against every lab-measured threshold available:
  k=4..8 (7,8,10,12,13) and k=13..22 (21,23,24,26,27,29,31,32,34,35):
  MATCH 15/15, 0 mismatches. Increment sequence k=4..21 is 1,2,2,1,2,1,2,2,1,2,1,2,1,2,2,1,2,1,
  exactly the fractional-part pattern of k*log2(3) (verified separately).
- VERDICT: PROMOTE (hypothesis level) — the staircase IS the min-A first-crossing envelope
  on all 15 measured points; this extends the WCAS runs 159/162 identification
  (staircase = min-A envelope, confirmed at k*=21,22 against the WCAS census to 1e5)
  to the full measured range. Related work: WCAS identification runs 159/162 (corpus:
  wcas-crosslab); Collatz lab runs 737-752 receipts.
- EXTRAPOLATION / BLANK SHARPENED: envelope predicts A_9>=15, A_10>=16, A_11>=18, A_12>=20.
  Cheapest probe for the Collatz lab: compare against its recorded step-9..12 receipts;
  any deviation refutes the pure-envelope form and localises a witness correction
  (the (63,34) tight-class / SGR margin mechanism is the named candidate source).
- Fleet re-verification: QUEUED, invocation_id e436d6f60c44aadf0bb62bf2b1b0b13b
  (bounded lane returned no job_id this run; not duplicated, not run on prod4).

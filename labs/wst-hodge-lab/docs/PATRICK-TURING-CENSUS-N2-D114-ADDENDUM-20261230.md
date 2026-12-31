# Patrick Turing-reconstruction census — addendum: cell (n=2, d=114)

- **Queue item Q3**, `docs/BACKEND-WORK-QUEUE-20261230.md`, claimed and
  executed by work_id `hodge-fu43-effect-verify-20261230`
  (claimed 2026-12-30 23:21 -0700).
- **Statement.** The census in
  `docs/PATRICK-TURING-RECONSTRUCTION-CENSUS-20261230.md` ran the
  degree-114 anchor only at dimension n=4. This addendum fills the one
  missing degree-114 cell: dimension n=2, degree d=114, under the same
  conventions — ordered tuples; the middle (balance) condition for
  EVERY unit u mod d, Σ(u·a mod d) = (n+2)d/2 = 228; decomposability
  (some proper nonempty sub-multiset summing to 0 mod d) as the FIRST
  filter of the historical method, not the whole method. Leftover
  means unreached by that first filter; it never means non-algebraic.
- **Machinery.** The census's own code,
  `src/patrick_turing_reconstruction_census.py` (sha256
  `448f56609ea4c6f21ac6379153bd9cfdc9bb6a043bd062c744d2725516ef2692`,
  copy sha-verified against the tree before the runs), function
  `census_cell(2, 114)`, driven by a thin deterministic-JSON driver.
  Exact integer arithmetic, stdlib only.
- **Execution.** Sharded as two independent full runs, prod3
  (`tbi-production-3`, detached PID 512086) and vm1 (detached PID
  4142583), via the carrier pattern. The two output files are
  **byte-identical**: sha256
  `0ebc13eccfc7e438ba03a6ab1ba95c2ef2fe0dee6f12bd168d52abfb0d86edce`
  on both nodes. Results JSON landed at
  `results/patrick-turing-census-n2-d114-20261230.json` (same sha).

## The cell (n=2, d=114), tuple length 4, target sum 228

- Plain-sum characters (u = 1 condition only): 41,705 multisets /
  961,969 ordered.
- Middle (balanced for all 36 units): **1,799 multisets / 41,449
  ordered**.
- Reached by the first filter: 37,969 ordered.
- **Leftover: 146 multisets / 3,480 ordered.**
- Orbit structure of the leftover (Galois action of (ℤ/114)×):
  **132 ordered orbits** by canonical forms, **132 by Burnside** —
  the census's two independent orbit methods agree
  (`burnside_agrees: true`); 7 multiset orbits. Ordered orbit-size
  histogram: 12 orbits of size 2, 48 of size 18, 72 of size 36
  (12·2 + 48·18 + 72·36 = 3,480, matching the leftover count).
  The full leftover multiset list (146 entries) is in the results
  JSON.

## Reading against the census

At dimension n=2 the first-filter leftover grows with degree exactly
as the main census found at n=4: 24 ordered at d=6, 312 at d=12, and
now **3,480 at d=114**. The (2,114) cell is the largest n=2 leftover
in the census and completes the degree-114 row of the table at the
dimensions run (n=2 here; n=4 anchor in the main census: 1,931,040
ordered first-filter leftover, of which the full method's later
generation step leaves the 108 exceptional). Nothing here proves or
disproves any Hodge case; all reach/leftover statements are relative
to the implemented first filter, as labelled throughout the census.

Record is Hugh's to relay to Patrick.

# AS06 strict-descent portfolio convergence (2026-12-27)

Follow-up to [bounded strict-descent portfolio](AS06_STRICT_DESCENT_PORTFOLIO_20261227.md). No intermediate source or official incumbent was modified, promoted, or submitted.

The prior 226434 candidate had 24 rows strictly improving at its three-round cap. As that receipt recorded the count but no row IDs, reconstruct the cap set deterministically by replaying the exact 3-round algorithm on the 353 rows shorter than the pinned 227394 input. Assert each reconstructed output equals the corresponding pinned 226434 program, and retain precisely the 24 whose third-round score was strictly lower than their second-round score. The other 647 rows had already stopped at round one. This reconstruction is not an additional search.

For those 24 alone, continue the same strict policy at most ten more rounds. Each round generates alternate-source, basic compaction and next-use variants, verifies each with the exact verifier, chooses the shortest (incoming on ties, then deterministic listed order), accepts only strict improvement, and stops on no improvement. Validate all 1,000 final rows; assert the other 976 programs are unchanged. The result is a fixed point of this **specific** strict descent policy, not a global optimality proof, nor evidence against neutral moves or other transformations.

| Result | Value |
|---|---:|
| Pinned previous candidate | 226434 |
| Final candidate | **226429** |
| Extra instructions saved | 5 |
| Extra rows improved | 2 / 24 |
| Extra pass gains | 4, 1, then 0 |
| Cap-limited rows remaining | 0 |
| Exact verifier | 1000 / 1000 |
| Other rows unchanged | 976 / 976 |
| Total saved vs untouched official 228310 baseline | 1881 |
| Wall-clock execution including reconstruction | 38.482 s |

SHA256 bindings:

- Official baseline CSV: aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa
- Puzzles CSV: b0c70d849eca078a0e1cf9a4f7b47fd40b7435663f6f84de6725f84724500428
- Exact verifier: d37f103bbe266049ad516ba9973418d7ffd01119e37901b5eb003860c49e251f
- 227394 prior alternate-source CSV: 29f55e0198ded17a58323c44a2beb67c1cb18f47543f0770d3004e8cbddb09ea
- 226434 input portfolio CSV: c85ac7409359d0483f9d758f0d57c4f271ade7ac6e98c9aba298324023834934
- 226429 final serialized CSV: 74b85e6b32f6ea8453022e18e1671f72222b6d695752bcb9c36d33198a1ec8a8
- Final canonical compact JSONL [string id,program], sorted lexicographic id, LF: 964b21d5f2d37bd041556e9206cf24ebcc56c6b6ce5f7e70f3264c8f6112f999

All source hashes matched before and after. Isolated final CSV read back losslessly, SHA256 independently rechecked. Private candidate and cap IDs intentionally excluded from repository.

Reproduce by parameterizing the preceding portfolio's loop count (default 3), deriving the exact 24 cap rows as above and re-running the same function with limit 10 only on those rows. In each case check the input hashes and exact candidate replay; retain prior programs for the other rows. Stop this fixed-point lane; owner/collector alone decides candidate adoption.
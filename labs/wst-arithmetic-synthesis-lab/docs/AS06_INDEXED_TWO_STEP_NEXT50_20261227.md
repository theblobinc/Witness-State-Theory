# AS06 indexed two-step disjoint ranks 51–100 (2026-12-27)

Follow-up to [bounded indexed top50](AS06_INDEXED_TWO_STEP_TOP50_20261227.md), not a rerun of the first 50 or a full scan. Freeze descending program-length order on the pinned 226354 input (ties preserve CSV order), use exactly ranks 51–100, and apply the identical cap80 indexed forward two-step algorithm to those rows in the pinned 226273 candidate. Assert that all rows outside prior top50 were identical to 226354 before this pass and disjoint from prior top50; only optimize selected 50. Exact verifier replays all 1,000 input/output programs. Keep incoming on ties; assert the prior top50 and other 900 programs are unchanged.

- 226273 → **226102**, 171 instructions saved across 47 of 50 selected rows.
- 4000 solver calls, all 50 cap-limited; 8.572 s.
- All 1000 exact verified; 950 rows unchanged.
- Combined first and second disjoint batches save 252 vs 226354, and 2208 vs untouched official 228310.
- Input hashes matched before and after; private candidate CSV read back exactly and byte hash independently verified. No promotion/submission, no global optimality claim, no full scan.

Bindings (SHA256):

- Official baseline: aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa
- Puzzles: b0c70d849eca078a0e1cf9a4f7b47fd40b7435663f6f84de6725f84724500428
- Verifier: d37f103bbe266049ad516ba9973418d7ffd01119e37901b5eb003860c49e251f
- Frozen rank source 226354: 10474d21816e387bfbfb91efe2a4bf867e33e738089b19001bd885226cf4b6a5
- Starting candidate 226273: 9a0e65138fa26d7c8f1f16dbffae3485efbc404ceaa6bd3cf6e7a52ec6fd809d
- Ending candidate CSV 226102: cdb9d7ba08ca7c2f8859cd3c90a533f2260ae41516a9c906f6ecb202395ae7db
- Canonical compact JSONL sorted string id [id,program], LF: 997bdab759b66db79bdbe28e487bc3baa98b64c421177e67a74d4a605f9b65f4

Reproduce using the prior indexed method and given bindings: select rank slice [50:100] from rank source sorted by descending program length, then modify only those IDs of the 226273 input via win(S,T,L,P,cap=80). No private puzzle data or candidate artifacts are included here. Stop this run after the second bounded batch.

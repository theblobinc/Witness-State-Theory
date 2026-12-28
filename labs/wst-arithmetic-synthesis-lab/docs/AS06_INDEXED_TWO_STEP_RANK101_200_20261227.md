# AS06 indexed two-step disjoint ranks 101–200 (2026-12-27)

Two additional bounded batches use the exact same [indexed cap80 method](AS06_INDEXED_TWO_STEP_TOP50_20261227.md) on the frozen length-ranking of the original 226354 input, ties in original CSV order. This continues [ranks 51–100](AS06_INDEXED_TWO_STEP_NEXT50_20261227.md); there is no repeat of previously capped rows. Each batch asserts the frozen rank source and current input SHA256, checks prior/selected disjointness, verifies untouched rows outside previous batches still match frozen source, evaluates only the selected 50 rows, and confirms all 1,000 input/output programs with the exact verifier. Keep incoming on equal score, and assert all 950 nonselected programs are unchanged per batch.

| Frozen rank slice | Incoming | Outgoing | Saved | Improved rows | Eligible calls | Seconds |
|---|---:|---:|---:|---:|---:|---:|
| 101–150 | 226102 | 225921 | 181 | 46/50 | 4000 | 12.204 |
| 151–200 | 225921 | **225780** | 141 | 47/50 | 4000 | 8.148 |

All 50 selected rows in each batch reach the cap. All 1,000 pass in each batch. Total saved from current cycle 322 across 93 disjoint rows, cumulative 574 vs frozen 226354 input and **2530** vs untouched official 228310. Both isolated CSVs were read back losslessly and independently byte-hash verified. All source pins remained unchanged. No promoted incumbent, external submission, full scan, or global optimality claim.

SHA256:
- Official baseline: aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa
- Puzzles: b0c70d849eca078a0e1cf9a4f7b47fd40b7435663f6f84de6725f84724500428
- Verifier: d37f103bbe266049ad516ba9973418d7ffd01119e37901b5eb003860c49e251f
- Frozen rank source 226354: 10474d21816e387bfbfb91efe2a4bf867e33e738089b19001bd885226cf4b6a5
- Incoming 226102: cdb9d7ba08ca7c2f8859cd3c90a533f2260ae41516a9c906f6ecb202395ae7db
- Intermediate 225921: c705ebd088dfaa02cc7a03ac50bb953cce2522fd8537f2ddb9fd2e10b2f1eb95
- Intermediate canonical compact JSONL sorted string id [id,program] LF: 703aa853235744dd303965a04398a6ff85c59a807ec9301cf7911876bb8adeda
- Final 225780: 7393ab0dca16ba6b4b6ec6e94aa2ffa6b05d8fde1f1d5c90b8609d1cc46b6a40
- Final canonical: 9fcb52b6eb6f239e2335e8dc05cf8199b30a4ec067d675f7a3b127d451c72a76

Reproduce via the prior indexed method with frozen rank slices [100:150] then [150:200], preserving every other row in each current input. Private candidates are omitted. Stop this pass at rank200; owner/collector alone determines adoption.

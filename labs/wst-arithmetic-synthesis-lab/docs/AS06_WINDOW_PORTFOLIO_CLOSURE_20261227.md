# AS06 narrow window/portfolio closure (2026-12-27)

Follow-up to [forward live-out window replacement](AS06_FORWARD_LIVE_OUT_WINDOW_20261227.md) and [strict-descent portfolio](AS06_STRICT_DESCENT_PORTFOLIO_20261227.md). Identify exactly the 65 shortened rows by comparing the pinned 226429 and 226355 program lengths; assert all other 935 programs are identical. On these 65 alone, apply one forward window rewrite and one existing portfolio round (alternate-source → basic and next-use cache, exact verify each), choose shortest of incoming, window, portfolio, in that tie order, accept strict shortening only, and repeat at most three rounds, stopping on non-improvement. Verify all 1000 final rows and assert the other 935 programs remain identical.

Result: **226355→226354**, one instruction saved on one row (gains [1,0,0]), no rows capped. All 1000 exact verifier pass. Runtime 5.129s. This is 1956 below the pinned official 228310 baseline. Marginal gain negligible; stop this narrow lane. No global optimality claim. No official incumbent mutation or contest submission.

Source and output SHA256:

- Official CSV aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa
- Puzzles b0c70d849eca078a0e1cf9a4f7b47fd40b7435663f6f84de6725f84724500428
- Verifier d37f103bbe266049ad516ba9973418d7ffd01119e37901b5eb003860c49e251f
- 226429 input CSV 74b85e6b32f6ea8453022e18e1671f72222b6d695752bcb9c36d33198a1ec8a8
- 226355 input CSV 87c7e15b62679fa2091d088adf53c2fbcd762c7257c944e90129557abcfd1151
- 226354 candidate CSV 10474d21816e387bfbfb91efe2a4bf867e33e738089b19001bd885226cf4b6a5
- Canonical compact JSONL sorted string ID [id,program], LF: 626aaaf712908c9d821fd6c67dc61dacc22de6c91c38378f278e1070a7b2129f

Input hashes matched before/after, isolated CSV exact readback and independent byte digest verification completed. Private candidate not in Git. Owner/collector review only.

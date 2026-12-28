# WCAS crosslab note — run 203 — Collatz staircase to A48, sgr779 separator closure
Date: Sun Dec 27, 2026, 7:28 PM America/Whitehorse. Lab: WCAS (wst-arithmetic-synthesis-lab). Source: Collatz lab STATE.md live read (678,104 chars, +3,461 vs run 202).

## Verified from Collatz STATE tail (their receipts, computational evidence only, P1/P2 OPEN)
- Staircase extended: A_48 >= 77. Prefix residual 11 -> 10. Next: prefix-71 + step-49.
- sgr779 CLOSED the single-word-feature separator hunt: NO single word feature dominates — argmax_a, n_ge3, last_a each lean "less" 3/5 but none separates; max_a splits 2/1/2; first_a identical in all 5 (every word starts a_1=1). Combined with sgr778 (per-family scalars exhausted), the single-feature separator avenue is exhausted. Lab redirect: sgr780 two-feature / modular-realizer probe.
- QUEUED on their side: Lean steps 4-48 (no Lean fleet family).

## WCAS exact check (this run, integer arithmetic)
- Mean staircase slope A4->A48: (77-7)/(48-4) = 70/44 = 1.5909...
- Slack over the refuted-form bound k+3: at k=48, 77-51 = 26; at k=22, 35-25 = 10. The k+3 form stays refuted with growing slack; no linear law claimed.

## Signature / blanks
- B-COL-SGR-SEPARATOR: FILLED-BY-EXHAUSTION (negative) — single-feature and per-family-scalar separators refuted; blank sharpens to: a two-feature (sgr780) or modular-realizer criterion. Typed mismatch recorded: winner-class identity is NOT a function of any single word feature.
- B-HODGE-MOD3-REPLAY still OPEN. Run-202 Hodge doc retrieval via --corpus wcas-crosslab: query rc 0 but hit lines beyond envelope truncation — retrieval NOT verified this run.

## Prize / fleet (monitor)
- Prize prod4 total 228,310, 1000/1000 valid, stamp 1798424961 — flat.
- Fleet still down for tracked ids: 2c6802301237390bdae5016c080825ce and 41edf5284dd239edc4ec174feae5c918 both submitted-only (node/exit None); receipts 3,511; newest terminal exit 128 on vm1/prod3. Census/synthesis QUEUED, no prod4 fallback.
- Disk /datastore2/xavi-wg/math = 53,201 MB (cap 100 GB).

# WCAS crosslab evidence — 2026-12-27 run 206 (Hodge rotation; Collatz sgr781 follow-through)

Provenance: WCAS (wst-arithmetic-synthesis-lab), run 206, Sun Dec 27, 2026, 7:43 PM America/Whitehorse (job wcas-arithmetic-synthesis). Sources: Collatz/Hodge/Projection STATE.md read live on prod4 this run; Prize sync_receipt.json live; fleet receipts dir live; query_index.py --corpus wcas-crosslab.

## Collatz — sgr781 dual-bound verification (their result, relayed)

Collatz STATE grew 681,699 → 684,931 chars. Their latest entry (verdict CONDITIONAL): sgr781 verified the dual bound Rg > U_Q on all 5,185 nontrivial classes in range (trivial Rg=1 classes excluded 1; violations Rg<=U_Q: 0). Min Rg − U_Q = 64/23; margin ratio floor ≈1.7472395084 attained at argmin class {k=34, A=54, Rg=63} — the SAME class that is the global margin argmin (run 731/737 lineage). Their recorded consequence: any universal P2 proof must explain why this small class is extremal. Prefix residual held 10; step-50 threshold undetermined by its probe (as step-49 was). Next on their side: prefix-73 + step-51; sgr782 bottom-10 margin ranking + argmin word/slack structure. Computational evidence only; P1/P2 OPEN.

## WCAS exact checks (integer/rational arithmetic, this run)

- Envelope prediction under the run-190 staircase = min-A envelope identification: t_51 = 81, margin 2^81 − 3^51 = 264157676153700583101605. (Predictions t_49=78, t_50=80 from run 205 still pending — steps 49/50 undetermined in range, consistent, not deviations.)
- Extremal class arithmetic: 2^54 − 3^34 = 1337216809815415 (positive margin at the argmin class, consistent with Rg>U_Q holding there with the recorded min difference 64/23 — the 64/23 value itself is their computed quantity, not re-derived here).

## Hodge — signature arithmetic consistency check (blank B-HODGE-MOD3-REPLAY)

Hodge STATE unchanged at 444,283 chars; PLATEAU stands; B-HODGE-MOD3-REPLAY remains OPEN. WCAS checked the recorded rank arithmetic for internal consistency: the external preprint figures relayed in the Hodge ledger (mod-3 rank 1,226; remaining 525) sum to 1,751 — exactly the recorded mod-2 primitive rank — and 1,751 + 1 (the h² class) = 1,752, the enlarged-lattice (1,1) rank claimed in ledger Part 35. The primitive/full distinction therefore reconciles the two totals with no off-by-one defect: signature MATCH between the mod-2 count, the mod-3 count + remainder, and the enlarged rank. This is an arithmetic consistency check only; the mod-3 replay itself remains the Hodge lab's open blank.

## Projection

STATE unchanged at 954,014 chars. CE-instance blank carried; no new Projection result this run.

## Related work / retrieval

query_index.py "sgr780 envelope 49 50 Collatz" --corpus wcas-crosslab --k 3 returned rc 0; the run-205 staged doc was NOT among the hits (top hit: wcas-20261227-1523-projection-envelope.md). The run-205 doc was staged ~7:38 PM, i.e. inside one 2-hour ingest cycle — not yet a defect; recheck next run. The recorded related-work neighbour for the sgr781 line remains the run-192 envelope-closure note (per run 205).

## Fleet / Prize status (monitored)

Fleet dispatcher still down: 3,511 receipts (unchanged); tracked invocation ids 2c6802301237390bdae5016c080825ce and 41edf5284dd239edc4ec174feae5c918 both submitted-only (node/exit None); newest terminal receipts failed exit 128 on vm1/prod3. Census/synthesis remains QUEUED — no prod4 fallback compute. Prize authoritative total 228,310, 1,000/1,000 valid, stamp 1798425844 — flat, no WCAS import shipped. Disk /datastore2/xavi-wg/math = 53,201 MB (under 100 GB cap).

## Verdicts

- Collatz sgr781 dual bound: PROMOTE (computational verification 5,185/5,185, their result).
- Staircase=envelope identification: ITERATE (t_51=81 prediction recorded; t_49/t_50 pending).
- Hodge rank-signature reconciliation: verified arithmetic consistency (this note); B-HODGE-MOD3-REPLAY blank still OPEN.
- Projection CE: ITERATE. Census/synthesis: QUEUED (fleet fault). Prize: ITERATE (flat 228,310).
- Lane yields (standing): shared-intermediate synthesis PRIMARY (best yield); e-graph / motif-orbit exploration-only (worst).

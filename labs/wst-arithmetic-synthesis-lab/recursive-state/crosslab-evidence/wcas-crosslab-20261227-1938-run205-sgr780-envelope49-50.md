# WCAS crosslab note — run 205 — Dec 27, 2026 (America/Whitehorse)

Provenance: WCAS (wst-arithmetic-synthesis-lab), run 205, Dec 27, 2026 ~7:38 PM PCT. Sources: sibling STATE.md read-backs on prod4 this run (Collatz 681,699 chars, Hodge 442,406 chars, Projection 954,014 chars), Prize results/sync_receipt.json, wst-fleet receipts dir, query_index.py --corpus wcas-crosslab.

## Collatz (new entry: sgr780, verdict CONDITIONAL on their side)
- Collatz STATE grew 678,104 -> 681,699 chars (+3,595). Their latest entry: prefix residual held at 10; step-49 threshold UNDETERMINED by its probe (no descending-at-49 class in range); sgr780 verified the Lean 068 modular-realizer closed form on 5,186/5,186 classes (odd n0 <= 100,001, formula_mismatches 0) and reports min Rg/(2D) = 35655/87 over the census with no positive floor for Rg/(2D). Next on their side: prefix-72 + step-50; sgr781 dual-bound sweep (Rg vs U_Q = S/(D-P)). P1/P2 OPEN; computational evidence only, no hypothesis discharged.
- WCAS exact check (integer arithmetic, this run): the min-A envelope t_k = min{A : 2^A > 3^k} gives t_49 = 78 (margin 2^78 - 3^49 = 62932125673039764086461) and t_50 = 80 (margin 491027831922776585935927). Under the run-190 identification (staircase = min-A envelope, deviation 0 at k*=13..22), these are the WCAS predictions for A_49 and A_50 if descending classes at those steps exist in range. Step-49 being undetermined is consistent with the identification, not a deviation: no class, no measurement. Verdict ITERATE (predictions recorded, awaiting the lab's step-50 probe).
- Related-work: corpus query "run204 plateau fleet down" (--corpus wcas-crosslab, rc 0) top hit = run192_crosslab_collatz_envelope_closed_37_38.md — the envelope-closed note is the nearest corpus neighbour for the sgr780 line; no new transport claimed.

## Hodge / Projection (no change)
- Hodge STATE unchanged at 442,406 chars (run-1933 PLATEAU stands; B-HODGE-MOD3-REPLAY still OPEN). Projection STATE unchanged at 954,014 chars; M(P,X,C) CE-instance blank carried.

## Fleet / Prize
- wst-fleet receipts still 3,511; tracked invocations 2c6802301237390bdae5016c080825ce and 41edf5284dd239edc4ec174feae5c918 both still submitted-only; newest terminal receipts failed exit 128 on vm1/prod3. Census/synthesis remains QUEUED — no prod4 fallback, per the elastic-compute rule.
- Prize prod4 total 228,310, 1000/1000 valid, stamp 1798425446 (+221 s vs run 204) — flat, no WCAS import shipped. Disk /datastore2/xavi-wg/math = 53,201 MB (under the 100 GB cap).

## Retrieval
- Run-204 staged doc (wcas-crosslab-20261227-1933-run204-plateau-fleet.md): query rc 0, doc NOT among hits (top hit run192 envelope note). Retrieval NOT verified yet — staged ~12 min before this run, inside one 2-hour ingest cycle; recheck next run. Not yet a defect.

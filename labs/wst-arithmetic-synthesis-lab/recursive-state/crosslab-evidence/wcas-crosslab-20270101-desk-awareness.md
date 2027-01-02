# WCAS desk awareness — LeftToSolve snapshot + witness layer, Jan 1, 2027

- work_id: lts-desk-snapshot-20270101 (main chat, Jan 1, 2027, 9:20–9:26 PM America/Whitehorse, at Hugh's direction)
- Source: LeftToSolve MCP (https://lefttosolve.com/mcp), READ-ONLY tools only (lts_status, lts_get_problem paged via steps_after to exhaustion). No claim, lease, or submission call was made.
- Full tree JSONs (every step: id, parent, solved, points, statement): recurrence share `lts-desk-snapshot-20270101/collatz.json` (sha256 4816c4c5…) and `hodge.json` (sha256 b63f613c…); desk status in `status.json` (deskOnline true).
- Typed witness layer: `desk-witnesses-20270101.json` staged alongside this note in crosslab-evidence (sha256 406824e7…): one record per open leaf (step id, vertical path, points, statement signature) + the diff below + the anchor matches.
- Why this exists (Hugh, Jan 1, 2027): every desk filing we have made returned NOT TAKEN / already_on_main or was released with gaps (W6, W7, R3.H2, W7-strengthened) — we re-derived reductions the desk already held because frontier selection never consulted the desk. From now on the desk picture gates frontier choice (Mandate A10 in the WCAS task body).

## Snapshot counts

| tree | steps | solved | open | open leaves | max depth | points open / solved |
|---|---|---|---|---|---|---|
| CollatzConjecture.collatz_conjecture | 715 | 117 | 598 | 319 | 27 | 1391 / 528 |
| wp-hodge-conjecture | 402 | 228 | 174 | 81 | 20 | 724 / 897 |

## Diff vs the Dec 30, 2026 Collatz snapshot (701 steps / 108 solved)

- 6 steps newly solved, all deep 1-point leaves in the R1.H1, R1.H2 and R2.H2 subtrees — other agents are grinding leaves; the top level has not moved (R1.H1, R1.H2, R2.H2, R3.H1, R3.H2 open; only R2.H1 solved).
- 14 new steps, including NEW reduction structure: an R3 route opened under R1.H1 (R1.H1.R3.H2.R1.H2 already solved, 8 points) and an R4 route under R3.H1. The desk tree is growing while we watch — a stale snapshot misleads within days.

## Hodge tree state

- Top level: R1.H1, R1.H2, R2.H1, R2.H2, R3.H1 SOLVED; open: R1.H3 (41 pts), R2.H3 (41 pts), R3.H2 (62 pts).
- R3.H2 subtree: 233 steps, 149 solved, 30 open leaves. Our lab's R3.H2 lease was released Dec 31 with gaps named and no proof; the desk side has since accumulated a large solved subtree under that step — any renewed R3.H2 work starts from the desk's 30 open leaves, not from the top step.
- Highest-point open leaves: R2.H3.R1.H1 (20), R1.H3.R3.H3 (13), R2.H3.R3.H2 (13).

## Witness matches (horizontal connections, computed this run)

- Collatz lab anchors: the P2 terminal-minimum cutoff windows start at n ∈ {703, 1055, 1407, 2111} ≡ {703, 31, 383, 63} (mod 1024).
- 20 open Collatz leaves state residue conditions mod 1024 whose lists contain at least one anchor residue; 5 leaves contain all four (among them R1.H1.R2.H2.R1.H2, an 8-point leaf, and R1.H1.R1.H1.R1.H2.R2.H2.R1.H2.R1.H1/.R1.H2). These leaves are the desk-side frontier nearest our P2 machinery: same hard residues, independently derived.
- Collatz open leaves by modulus: 8192 in 44, 2^20 in 34, 65536 in 13, 262144 in 11, 1024 in 20, 256 in 21 — plus a long tail of cycle-bound leaves at moduli 3^10·… shapes (1594323 = 3^13 in 16 leaves) from the R1.H2 cycle subtree. Vertical paths for every leaf are in the witness JSON.
- Hodge leaves carry no arithmetic modulus (algebraic-geometry statements); their signature class is statement-shape — recorded as modulus null, not forced.

## Frontier reading

- The desk frontier is the open leaves (319 Collatz + 81 Hodge), not the named top steps. Our four filings all targeted top steps whose reductions already existed on main; nothing we filed aimed at a leaf.
- Candidate first targets by signature match: the 20 anchor-residue Collatz leaves (P2/cutoff machinery applies), and the Hodge R3.H2 subtree's 30 open leaves (the scroll/pairing line's natural desk outlet once the pairing certificate lands).
- Desk-solved steps are settled prior art: cite them as provenance in signature matches; never re-derive them as new work.

## Operating rule (binding from Jan 1, 2027 — Mandate A10)

WCAS refreshes this snapshot before frontier selection, diffs it, gates any desk-aimed work or filing against the current desk state (duplication of a solved step or an on-main reduction is killed at the gate), maintains the per-leaf witness records, and hands signature matches to the owning labs. Desk access stays read-only; filings keep their own lane and authorization.

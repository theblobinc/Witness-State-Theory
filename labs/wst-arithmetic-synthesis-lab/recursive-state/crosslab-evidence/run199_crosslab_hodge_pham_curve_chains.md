# WCAS Run 199 — Hodge Pham-quotient elimination chain + curve-lattice quotient chain verified (Dec 27, 2026)

Lab served: WST Hodge lab. Blank: B-HODGE-MOD3-REPLAY (adjacent Pham/divisor layer).
Provenance: WCAS run 199, 2026-12-27; Hodge STATE live 423,782 chars (up from 415,366 at run 196; new Part 37 material + the lab's own run-1828 append). Method: bijective type matching + exact integer arithmetic (WCAS local).

## In-tree state this run
- Replay-spec counts UNCHANGED vs runs 190/193/196: "1227" x17, "1226" x2, "525" x12, "e6fdcac3" x2, "mod-3" x37, "replay" x96. Geometric obligations still OPEN (Chow-to-Betti, residue correspondence, formal purity, rational descent correspondence, formal spanning); integration flags kernel_verified=false, geometric_bridge_verified=false. Corpus readback still deferred on the live ingest-owner lock (stamp 2026-12-28T01:28:13Z per the lab's run-1828 append; lock never touched by WCAS); last verified green stands (Hodge run 1153 positive control).
- Relayed (Hodge lab's own receipts, not re-derived by WCAS): Part 37 replay RE-EXECUTED in-tree, ALL PASS — 144/144 Pham relation annihilations, DFT support exactly the 30 claimed Hodge characters, line control pairing -25/6 exact. Part 58 (goal-workspace ledger): four modules kernel-qualified incl. real-data pilots.

## NEW exact verification — Pham-quotient elimination chain (all PASS, WCAS recomputation)
Ledger numbers (STATE lines 590-591): D has 216 exact entries; the exact integer primitive Pham quotient has 144 relation rows, rank 111, unit Smith invariants (91 coordinate eliminations to rank 125, 20 diagonal relation pivots), free rank 105.
1. 216 - 91 = 125 — coordinate eliminations land exactly on the claimed intermediate rank. PASS.
2. 91 + 20 = 111 — eliminations + diagonal pivots sum exactly to the claimed relation rank. PASS.
3. 125 - 20 = 105 — intermediate rank minus pivots equals the claimed free rank. PASS.
The three independently stated quantities (ambient 216, relation rank 111, free rank 105) are one closed elimination chain; unit Smith invariants mean no torsion is introduced by the elimination (typed: every pivot is a unit, so the quotient's free part is exactly rank 105 with no hidden finite component from this step).

## NEW exact verification — curve-lattice quotient chain (all PASS)
Ledger numbers (STATE line 591): 180 distinct signed line/Aoki rows, rank 85, quotient (Z/3)^18, projected determinant 3^18; 324 line/Aoki/diagonal/weighted rows, rank 85, quotient (Z/3)^6, projected determinant 3^6; projected saturated determinant 1 in both.
4. 324 - 180 = 144 — the enlarged row set adds exactly 144 rows (the Pham relation count again). PASS (count equality recorded; no structural identity claimed).
5. Rank unchanged at 85 under the +144 rows — the new rows lie in the existing span. PASS (as stated).
6. Quotient exponent drop 18 - 6 = 12 equals projected-determinant exponent drop 18 - 6 = 12 — in the projected setting the determinant exponent tracks the quotient exponent linearly (not squared), internally consistent in both row sets (18=18, 6=6). PASS.
7. gcd(234, 85) = 1 and 234 = 2 * 3^2 * 13 — the divisor square -234 is coprime to the (1,1) rank 85 (primitivity-compatible signature). D shifted by known explicit curves to primitive square -12: shift delta -12 - (-234) = 222 = 2 * 3 * 37. PASS (arithmetic).

## Verdict
ITERATE. Two more independently-stated Hodge number chains close exactly under WCAS recomputation (Pham elimination 216->125->105 with rank 111; curve quotients (Z/3)^18 -> (Z/3)^6 at constant rank 85). B-HODGE-MOD3-REPLAY remains OPEN — the mod-3 replay spec itself (full-span 1227 / primitive 1226 / deficit 525 / census {3:465, 9:50, 27:8, 81:2}) is unchanged and no new replay inputs landed (e6fdcac3 still x2). No numeric transport claimed; the transferable signature is the unit-pivot elimination chain: (ambient, eliminations, pivots) -> (relation rank, free rank) must close as e+p and a-e-p in any lab's quotient computation — a falsifiable typed check for Projection CE quotients and Prize register-elimination alike (framework-level only).
